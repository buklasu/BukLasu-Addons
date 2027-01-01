-- Everything worn that is not bought at the auction house, and where it is. From the open WoWSims Forever database (MIT, github.com/wowsims/forever) and Zenial Gear Data (GPL-3.0), game build 1.60.1.71619.
-- Only what is in the game now: raids that are still closed are left out. id|name|icon|quality|level|class|subclass|classes|armor|dps|speed|from|stats
-- from: q quest.zone.side.level, d dungeon.who.chance, R raid.who.chance, o place.who.chance, v vendor.place.side, r faction.standing.side, c profession.skill, p rank, w drops anywhere; the numbers point into ns.WHERE.
local _, ns = ...
ns.WHERE = {
	"Sweet Amber", "Westfall", "Deadmines", "Rhahk'Zor", "Blackfathom Deeps", "Lady Sarevess", "A Pilot's Revenge", "Dun Morogh", "Stormwind Stockade", "Trash", "Raene's Cleansing", "Ashenvale", "Twilight Lord Kelris", "Gilnid",
	"The Coastal Menace", "The Fury Runs Deep", "Dry Times", "Redridge Mountains", "Blisters on The Land", "Wetlands", "Missing In Action", "Tharil'zun", "Morbent Fel", "Duskwood", "Shadowfang Keep", "Razorclaw the Butcher",
	"Underbelly Scales", "The Everstill Bridge", "Earthen Arise", "Stonetalon Mountains", "What Comes Around...", "Howling in the Hills", "Arathi Highlands", "Prince Nazjak", "In Defense of the King's Lands", "Loch Modan", "WANTED: Chok'sul",
	"The People's Militia", "The Temple of Atal'Hakkar", "Sunken Temple", "Into The Temple of Atal'Hakkar", "Worgen in the Woods", "The Killing Fields", "Oh Brother. . .", "Sneed's Shredder", "A Daughter's Love", "To Steal From Thieves",
	"Undercity", "Crime and Punishment", "Collecting Memories", "The Defias Brotherhood", "The Legend of Stalvan", "Red Silk Bandanas", "Elixir of Pain", "Hillsbrad Foothills", "WANTED: Baron Vardus", "Kam Deepfury", "Apprentice's Duties",
	"Stolen Silver", "The Barrens", "Bartolo's Yeti Fur Cloak", "Razorfen Kraul", "Death Speaker Jargba", "Protecting the Herd", "Pyrewood Ambush", "Silverpine Forest", "This Is Going to Be Hard", "Badlands", "A Hunter's Boast",
	"A Dark Threat Looms", "Uncovering the Past", "A Grim Task", "An Audience with the King", "Stormwind City", "Bruegal Ironknuckle", "Cleansing the Eye", "Return the Statuette", "The Demon Scarred Cloak", "Mulgore", "Gathering Idols",
	"Filthy Paws", "Commander Springvale", "Defeat Nek'rosh", "Protecting the Shipment", "Fenrus the Devourer", "A Husband's Revenge", "Deathstalkers in Shadowfang", "Captain Sander's Hidden Treasure", "The Family Crypt", "Tirisfal Glades",
	"A Recipe For Death", "The Weaver", "Scarlet Monastery", "Houndmaster Loksey", "Wand to Bethor", "Assault on Fenris Isle", "Stealing Supplies", "Desolace", "Ormer's Revenge", "Red Leather Bandanas", "You Have Served Us Well",
	"Eight-Legged Menaces", "Bride of the Embalmer", "Search for Incendicite", "Murloc Poachers", "Arugal's Folly", "A Hunter's Challenge", "The Rescue", "Souvenirs of Death", "Dangerous!", "Elixir of Agony", "Wolf Master Nandos",
	"Humbert's Sword", "Costly Menace", "Stormwind Ho!", "Syndicate Assassins", "Alterac Mountains", "Battle of Hillsbrad", "Crushridge Warmongers", "Taretha's Gift", "Stranglethorn Vale", "Mok'rash", "Pearl Diving", "Tiger Mastery",
	"Panther Mastery", "Excelsior", "Mok'thardin's Enchantment", "Stranglethorn Fever", "Keep An Eye Out", "The Defense of Grom'gol", "Akiris by the Bundle", "Message in a Bottle", "Raptor Mastery", "The Curse of the Tides",
	"Hostile Takeover", "The Hidden Key", "Report to Doren", "Return to Corporal Kaleb", "Mai'Zoth", "Bad Medicine", "Colonel Kurzen", "Venture Company Mining", "Cracking Maury's Foot", "Facing Negolash", "Zanzil's Secret", "Headhunting",
	"Saving Yenniku", "Bloody Bone Necklaces", "Split Bone Necklace", "The Bloodsail Buccaneers", "The Crone of the Kraul", "A Vengeful Fate", "Engineering", "The Crown of Will", "The Thandol Span", "Trol'kalar", "Drowned Sorrows",
	"Deep Sea Salvage", "The Book of Ur", "A King's Tribute", "Ironforge", "Foul Magics", "Sunken Treasure", "Death From Below", "Gluggle", "Vorrel's Revenge", "Scrounging", "Stromgarde Badges", "Summoning the Princess",
	"Wanted!  Marez Cowl", "WANTED: Otto and Falconcrest", "Solution to Doom", "Uldaman", "Elder Mystic Razorsnout", "Sister Hatelash", "Rites of the Earthmother", "Skull Rock", "Durotar", "Supervisor Fizsprocket", "Malin's Request",
	"The Real Threat", "A Dwarf and His Tools", "Stone Is Better than Cloth", "Agmond's Fate", "Murdaloc", "Forbidden Knowledge", "An Ambassador of Evil", "Jarl Needs a Blade", "Dustwallow Marsh", "Gesharahan", "Edwin VanCleef", "Mr. Smite",
	"Sneed", "Cookie", "Captain Greenskin", "Wailing Caverns", "Deviate Faerie Dragon", "Beren's Peril", "Rethilgore", "Morganth", "The Disruption Ends", "Serena Bloodfeather", "Cry of the Thunderhawk", "The Guns of Northwatch",
	"Free From the Hold", "Revenge of Gann", "Consumed by Hatred", "WANTED: Murkdeep!", "Darkshore", "Betrayal from Within", "Stolen Booty", "Weapons of Choice", "Supplies to Auberdine", "Samophlange", "The Escape", "Apothecary Zamah",
	"Root Samples", "Raptor Horns", "Centaur Bracers", "Hezrul Bloodmark", "Isha Awak", "Lady Anacondra", "The Demon Seed", "Miner Johnson", "Ursal the Mauler", "Teldrassil", "Bashal'Aran", "Escape Through Force", "Cave Mushrooms",
	"For Love Eternal", "The Tower of Althalaxx", "Mathystra Relics", "The Absent Minded Prospector", "Geomancer Flintdagger", "Ruuzel", "Insane Druids", "Fallen Sky Lake", "Answered Questions", "The Branch of Cenarius",
	"Arugal's Voidwalker", "Lord Serpentis", "Wanted:  \"Hogger\"", "Elwynn Forest", "Return to Kristoff", "Archmage Arugal", "Odo the Blindwatcher", "Baron Silverlaine", "Fel Steed / Shadow Charger", "Arugal Must Die", "Kresh", "Skum",
	"Lord Cobrahn", "Mutanus the Devourer", "Lord Pythas", "Deviate Hides", "Deviate Eradication", "Egg Hunt", "Leaders of the Fang", "Verdan the Everliving", "Deathsworn Captain", "Escape Through Stealth", "Jin'Zil's Forest Magic",
	"Gerenzo's Orders", "Gerenzo Wrenchwhistle", "The Den", "Reclaiming the Charred Vale", "Retrieval for Mauren", "Reception from Tyrande", "Razorfen Spearhide", "Aggem Thorncurse", "Overlord Ramtusk", "Earthcaller Halmgar",
	"Agathelos the Raging", "Charlga Razorflank", "Blind Hunter", "Highperch Venom", "Frostmaw", "Thunder Bluff", "The Lost Tablets of Will", "Safety First", "Thousand Needles", "News for Fizzle", "Parts of the Swarm", "The Sacred Flame",
	"Knowledge in the Deeps", "Alliance Relations", "Orgrimmar", "The Corrupter", "Willix the Importer", "Mortality Wanes", "The Missing Diplomat", "Khan Hratha", "Centaur Bounty", "The Karnitol Shipwreck", "Reagents for Reclaimers Inc.",
	"Questioning Reethe", "... and Bugs", "Into The Scarlet Monastery", "Final Passage", "Galen's Escape", "Swamp of Sorrows", "In the Name of the Light", "Nothing But The Truth", "The Orb of Soran'ruk", "The Completed Robe", "Old Serra'kis",
	"Gelihast", "Ghamoo-ra", "Aku'mai", "The Test of Righteousness", "Weapons of Elunite", "The Shieldsmith", "Grimand's Armor", "Furen's Armor", "Mathiel's Armor", "Klockmort's Creation", "Whirlwind Weapon", "Grey Iron Weapons",
	"Dead-tooth Jack", "Twilight Falls", "Blackfathom Villainy", "Researching the Corruption", "Tailoring", "Look To The Stars", "Heirloom Weapon", "Trial at the Field of Giants", "Brutal Gauntlets", "Brutal Helm", "Brutal Legguards",
	"Brutal Hauberk", "The Shattered Hand", "The Deathstalkers", "Forged Steel", "Mage-tastic Gizmonitor", "The Balnir Farmstead", "Mirror Lake", "Ju-Ju Heaps", "Manaweave Robe", "Spellfire Robes", "Astral Knot Garment",
	"Nether-lace Garment", "Mage's Wand", "Celestial Power", "Underground Assault", "Restoring the Necklace", "Interrogator Vishas", "Bloodmage Thalnos", "Ironspine", "Fallen Champion", "Azshir the Sleepless", "Arcanist Doan", "Herod",
	"High Inquisitor Whitemane", "Scarlet Commander Mograine", "Tharnariun's Hope", "Mythology of the Titans", "Compendium of the Fallen", "Necklace Recovery, Take 3", "Expert Blacksmith!", "Zul'Farrak", "Antu'sul", "Eric \\\"The Swift\\\"",
	"Baelog", "Olaf", "Ironaya", "Ancient Stone Keeper", "Galgann Firehammer", "Archaedas", "Grimlok", "Gnomeregan", "Grubbis", "Electrocutioner 6000", "Crowd Pummeler 9-60", "Viscous Fallout", "Dark Iron Ambassador", "Mekgineer Thermaplugg",
	"Gahz'rilla", "Shadowpriest Sezz'ziz", "Chief Ukorz Sandscalp", "Hungry!", "Call to Arms", "Power Stones", "Tiara of the Deep", "Divino-matic Rod", "A Fine Mess", "Gnome Improvement", "Nogg's Ring Redo", "Druid of the Claw",
	"The Relics of Wakening", "Data Rescue", "The Tome of Valor", "Gyrodrillmatic Excavationators", "Rig Wars", "The Grand Betrayal", "The Hidden Chamber", "The Mark of Quality", "Feralas", "Return to Apothecary Zinge",
	"Deliver to MacKinley", "Tanaris", "Tooga's Quest", "Rescue OOX-17/TN!", "Rescue OOX-09/HL!", "The Hinterlands", "Rescue OOX-22/FE!", "Venom to the Undercity", "Saving Sharpbeak", "The Morrow Stone", "Wandering Shay", "Gordunni Cobalt",
	"The Battle Plans", "Delivering the Relic", "Dark Heart", "Threat From the Sea", "Fresh Meat", "Weapons of Spirit", "Return to Vahlarriel", "Identifying the Brood", "Army of the Black Dragon", "Blacksmithing", "Defias Overseer",
	"Defias Strip Miner", "Did You Lose This?", "The Essence of Eranikus", "Shadoweaver", "The Undermarket", "Sample for Helbrim", "Horde Presence", "In Nightmares", "Heroes of Old", "Blasted Lands", "Enchanted Azsharite Fel Weaponry",
	"The Brood of Onyxia", "Overlord Mok'Morokk's Concern", "Challenge Overlord Mok'Morokk", "Doling Justice", "Return to Tymor", "Betrayed", "Extinguishing the Idol", "Razorfen Downs", "Rise, Obsidion!", "Searing Gorge", "Set Them Ablaze!",
	"Prayer to Elune", "Mazen's Behest", "The God Hakkar", "Ragglesnout", "Plaguemaw the Rotting", "Amnennar the Coldbringer", "Mordresh Fire Eye", "Glutton", "Tuten'kash", "You Are Rakh'likh, Demon", "Balcony Minibosses", "Dreamscythe",
	"Atal'alarion", "Spawn of Hakkar", "Ogom the Wretched", "Jammal'an the Prophet", "Mura Runetotem", "Bring the End", "Bring the Light", "Gahz'ridian", "Shade of Eranikus", "Avatar of Hakkar", "Dig Rat Stew", "Serpentbloom",
	"Tremors of the Earth", "Broken Alliances", "The Captain's Chest", "Blackrock Depths", "Houndmaster Grebmar", "High Interrogator Gerstahn ", "Lord Roccor", "Hedrum the Creeper", "Ok'thor the Breaker", "Golem Lord Argelmach", "Anub'shiah",
	"Eviscerator", "Emperor Dagran Thaurissan", "Grizzle", "Gorosh the Dervish", "Guzzler", "Phalanx", "Magmus", "Pyromancer Loregrain", "Verek", "Lord Incendius", "Warder Stilgiss", "Panzor the Invincible", "Bael'Gar",
	"Ambassador Flamelash", "General Angerforge", "Enchanting", "Fineous Darkvire", "Samophlange Manual", "A Hero's Welcome", "A Grim Discovery", "Ledger from Tanaris", "Bone-Bladed Weapons", "Ribbly Screwspigot", "The Love Potion",
	"Ogre Head On A Stick = Party", "Burning Steppes", "Krom'Grul", "Calm Before the Storm", "Darnassus", "Ancient Spirit", "Felwood", "Further Corruption", "The Bait for Lar'korwi", "Un'Goro Crater", "The Mystery of Morrowgrain",
	"Feathermoon Stronghold", "It's Dangerous to Go Alone", "The Mighty U'cha", "Roll the Bones", "A Little Help From My Friends", "Shizzle's Flyer", "Beware of Pterrordax", "Chest of The Seven", "Dark Coffer", "Hurley Blackbreath",
	"Lost Thunderbrew Recipe", "Abandoned Hope", "The Last Element", "A Little Slime Goes a Long Way", "Operation: Death to Angerforge", "Jail Break!", "A Taste of Flame", "The Smoldering Ruins of Thaurissan", "Stratholme", "Balnazzar",
	"The Rise of the Machines", "Disharmony of Fire", "Incendius!", "Seal of Ascension", "Blackrock Spire", "Dustwraith", "Zerillis", "Bingles' Missing Supplies", "The Princess's Surprise", "The Princess Saved?",
	"Princess Moira Bronzebeard ", "War Master Voone", "Warchief Rend Blackhand", "Solakar Flamewreath", "General Drakkisath", "Jed Runewatcher", "Spirestone Butcher", "Bannok Grimaxe", "Shadow Hunter Vosh'gajin", "The Beast",
	"Cap of the Scarlet Savant", "Winterspring", "Leggings of Arcana", "Breastplate of Bloodthirst", "Breastplate of the Chromatic Flight", "Western Plaguelands", "Legplates of the Chromatic Defier", "Pyroguard Emberseer", "Gyth",
	"Overlord Wyrmthalak", "Highlord Omokk", "The Great Ezra Grimm", "Urok Doomhowl", "Burning Felguard", "Mother Smolderweb", "Crystal Fang", "Ghok Bashguud", "Gizrul the Slavener", "The Active Agent", "Halycon", "Houses of the Holy",
	"The Argent Hold", "Eastern Plaguelands", "Quartermaster Zigris", "Spirestone Lord Magus", "Spirestone Battle Lord", "Scholomance", "Ras Frostwhisper", "The Restless Souls", "Baron Rivendare", "Multiple NPCs", "Ramstein the Gorger",
	"Magistrate Barthilas", "Hearthsinger Forresten", "Cannon Master Willey", "Archivist Galford", "Postmaster Malown", "Skul", "Stonespine", "Darkmaster Gandling", "Timmy the Cruel", "The Unforgiven", "Two Halves Become One", "Locked Away",
	"Goraluk Anvilcrack ", "Alchemy", "Maleki the Pallid", "Nerub'enkan", "Baroness Anastari", "Kirtonos the Herald", "<NYI> <TXT> Necklace of the Dawn", "<NYI> <TXT> Ring of the Dawn", "Warlord's Command", "Maxwell's Mission",
	"For The Horde!", "General Drakkisath's Demise", "The Lich, Ras Frostwhisper", "The Last Barov", "Ragefire Chasm", "Taragaman the Hungerer", "Jergosh the Invoker", "Rattlegore", "Jandice Barov", "Marduk Blackpool", "Vectus",
	"Lord Alexei Barov", "The Completed Orb of Noh'Orahil", "The Completed Orb of Dar'Orahil", "The Blackwood Corrupted", "The Sleeper Has Awakened", "The Fragments Within", "Washed Ashore", "Deep Ocean, Vast Sea", "Fruit of the Sea",
	"In Dreams", "Hidden Enemies", "The Power to Destroy...", "Returning the Lost Satchel", "Hints of a New Plague?", "Grimtotem Spying", "Protect Kanati Greycloud", "Arikara", "Hypercapacitor Gizmo", "Free at Last",
	"Wanted - Arnak Grimtotem", "Clam Bait", "Bodyguard for Hire", "Bone Collector", "Gizelton Caravan", "Kodo Roundup", "Melding of Influences", "Past Endeavors", "The Remains of Trey Lightforge", "A Final Blow", "Shy-Rotam",
	"High Chief Winterfall", "Strange Sources", "The Crystal of Zin-Malor", "Guarding Secrets", "Mission Accomplished!", "Glyphed Oaken Branch", "A Matter of Time", "Hameya's Plea", "Runecloth", "Blackmaw Hold", "Put Her Down",
	"The Pack Mistress", "Dawn's Gambit", "Hidden Treasures", "Bijou's Reconnaissance Report", "Delivery to Ridgewell", "The Darkstone Tablet", "Return to Tinkee", "Ghost-o-plasm Round Up", "Curing the Sick", "Mother's Milk",
	"Drakefire Amulet", "Blood of the Black Dragon Champion", "Garments of the Moon", "Garments of the Light", "Garments of Spirituality", "Garments of Darkness", "Aquatic Form", "Wildkin of Elune", "The Hunt Completed",
	"Je'neu of the Earthen Ring", "The Dunemaul Compound", "The Lost Pages", "Gorn One Eye", "Claim Rackmore's Treasure!", "Book of the Ancients", "Portals of the Legion", "Baron Aquanis", "Torek's Assault", "Arachnophobia",
	"Warsong Supplies", "New Life", "Bloodfury Bloodline", "When Smokey Sings, I Get Violent", "Duskwing, Oh How I Hate Thee...", "The Scarlet Oracle, Demetria", "Order Must Be Restored", "Ramstein", "The Corpulent One",
	"King of the Foulweald", "An Unholy Alliance", "Aurius' Reckoning", "Onyxia's Lair", "Onyxia", "Big Game Hunter", "The Green Hills of Stranglethorn", "Proving Grounds", "Alterac Valley", "Vorsha the Lasher", "Allegiance to the Old Gods",
	"Corruption of Earth and Seed", "Maraudon", "Princess Theradras", "Tinkerer Gizlock", "Rotgrip", "Landslide", "Celebras the Cursed", "Meshlok the Harvester", "Noxxion", "Razorlash", "Lord Vyletongue", "Alas, Andorhal",
	"Vyletongue Corruption", "Shadowshard Fragments", "The Pariah's Instructions", "Twisted Evils", "Rise and Be Recognized", "Honored Amongst the Guard", "Earned Reverence", "Legendary Heroes", "The Eye of Command",
	"Honored Amongst the Clan", "Witch Doctor Zum'rah", "Hyjal Summit", "Bandalar, Summit Guardian", "Sylvestris Dusksong", "The Barrow Deeps", "Chillhowl", "Dire Maul", "Lethtendris", "Pusillin", "Hydrospawn", "Zevrim Thornhoof",
	"Alzzin the Wildshaper", "Tsu'zee", "Illyanna Ravenoak", "The Forging of Quel'Serrar", "Magister Kalendris", "Tendris Warpwood", "Pimgib", "Unfinished Gordok Business", "Immol'thar", "Prince Tortheldrin", "A Hero's Reward", "Azshara",
	"Uncovering Past Secrets", "Moonglade", "For All To See", "Celebrating Good Times", "Pusillin and the Elder Azj'Tordin", "The Treasure of the Shen'dralar", "Stomper Kreeg", "Guard Mol'dar", "Guard Fengus",
	"Garona: A Study on Stealth and Treachery", "Codex of Defense", "Harnessing Shadows", "The Arcanist's Cookbook", "Holy Bologna: What the Light Won't Tell You", "The Emerald Dream...", "Frost Shock and You",
	"The Light and How To Swing It", "The Greatest Race of Hunters", "Tribute", "Lethtendris's Web", "Captain Kromcrush", "King Gordok", "Shards of the Felvine", "Service to the Horde", "Suppression", "Arena Treasure Chest",
	"Lord Hel'nurath", "Death Knight Darkreaver", "Kroshius' Infernal Core", "The Darkreaver Menace", "Look at the Size of It!", "Snapjaws, Mon!", "Arena Grandmaster", "Zukk'ash Report", "Fuel for the Zapping", "Zapped Giants",
	"Improved Quality", "Grunnda Wolfheart", "Jekyll Flandring", "Gaelden Hammersmith", "Thanthaldis Snowgleam", "The Legend of Korrak", "Korrak the Bloodrager", "Hero of the Stormpike", "Hero of the Frostwolf", "Return to Primal Torntusk",
	"Separation Anxiety", "Dark Vessels", "The Final Message to the Wildhammer", "Job Opening: Guard Captain of Revantusk Village", "WANTED: Vile Priestess Hexx and Her Minions", "STOLEN: Smithing Tuyere and Lookout's Spyglass",
	"Fiery Menace!", "Curse These Fat Fingers", "WANTED: Overseer Maltorius", "Incendosaurs? Whateverosaur is More Like It", "Darkmoon Warlords Deck", "Darkmoon Beast Deck", "Darkmoon Elementals Deck", "Darkmoon Portals Deck", "Lhara",
	"1200 Tickets - Orb of the Darkmoon", "1200 Tickets - Amulet of the Darkmoon", "High Inquisitor Fairbanks", "Kelm Hargunth", "Illiyana Moonblaze", "Rare Fish - Brownell's Blue Striped Racer", "Master Angler",
	"Rare Fish - Keefer's Angelfish", "The Azure Key", "Blood of Morphaz", "The Green Drake", "Destroy Morphaz", "The League of Arathor", "Samuel Hawke", "The Defilers", "Rutherford Twing", "Junkboxes Needed", "Voodoo Feathers",
	"Confront Yeh'kinya", "Zul'Gurub", "Da Voodoo", "Forging the Mightstone", "Trolls of a Feather", "Southsea Shakedown", "Oran's Gratitude", "A Terrible Purpose", "Silithus", "WANTED: Deathclasp, Terror of the Sands", "Vyral the Vile",
	"Armaments of War", "Brann Bronzebeard's Lost Letter", "Into The Maw of Madness", "Timbermaw Ally", "Deadwood of the North", "Winterfall Activity", "Timbermaw Hold", "The Root of All Evil", "Falrin's Vendetta", "Watchman Doomgrip",
	"A Better Ingredient", "Sothos and Jarien's Heirlooms", "Lord Valthalak", "Kormok", "Isalien", "Theldren", "Mor Grayhoof", "Taste Testing", "Biding Our Time", "Brought to Heel", "A Lesson in Literacy", "Mokvar", "Deliana",
	"A Wee Bit O' Necromancy", "Pix Xizzix", "A Frightened Request", "The Wrath of Rath'mael", "Ruins of Lordaeron", "Power Overwhelming", "The Grave Knight", "Leatherworking", "Bazil Thredd", "Roogug", "Winter Frontier Fishery",
	"Master Feardred", "Potential Panacea", "Ley of the Land", "Murloc Thieves", "Blackmaw Counter-Offensive", "Vek'zol", "Your Final Reward", "The Head of the Serpent", "Deadliest Catch", "Claws That Rend, Tusks that Gore",
	"Blackmaw Reclamation", "Top of the Post", "Mount Hyjal", "Meddlesome Mages", "Zephras Isle", "Call of Fire", "Nythus the Dreambound", "A Token of Vengeance", "Krol'dok Stronghold", "Old Fire-Eye", "Dala Fairmaw", "Cache of the Warden",
	"Open Season", "The Hall of Thanes", "Faldrim Anvilmar", "Plunder", "Magmatus", "Durgen Dirgehammer", "Witherfang", "The Baron", "The Abandoned", "Bjork", "Viktor the Vile", "Rath'mael", "Horrors in the Highland", "Prehistoric Prism",
	"Excavation Site: Wetlands", "The Drowned City", "Earthen Echo", "Open the Maw", "Fallen in the Fen", "Khan Jehn", "Corpsefeeder's Carapace", "Shen'dralas", "Theramore Expeditionary Force", "Darkspear Raiders", "Creeg Bothunk",
	"Tempered Expectations", "Forlorn Necklace", "Rot and Regret", "Ancient of Decay", "Oggleflint", "Bazzalan", "Saltspine", "Shadetooth", "Relic Guardian", "City of Dalaran", "Arcane Anomaly", "Atrexis the Grave Knight", "Fel Ancient",
	"Mana Devourer", "Arcanic Enigma", "Unstable Sentinel", "Shade of the Archmage", "Lyn the Ignored", "Belle's Ring", "Targorr the Dread", "Hamhock", "Dextren Ward", "Lorgus Jett", "Rites of Respect", "Defias Prisoner",
	"Celastrus the Bitter", "Soldier's Solace", "Obsidian Sentinel", "Brave Stonehide", "Hall of Legends", "Master Sergeant Biggins", "Champions' Hall", "Forgotten Soldier", "Zul'Alai", "Var'Taka", "Captain Dreadrise", "Deathless Marrow",
	"Min'loth the Serpent", "Primeval Elemental", "Theka the Martyr", "Nekrum Gutchewer", "Sergeant Bly", "Hydromancer Velratha", "Ruuzlu", "Sandarr Dunereaver", "Back to the Grind", "Leather for Inclement Weather", "Threading a Solution",
	"Ratchet", "Winklespark", "Booty Bay", "Gezzy Gunkgear", "Gadgetzan", "Rettrick", "Everlook", "Zippie Fizzbolt", "Saving Sunnyglade", "Riverglades", "Snargl's Snout", "The Monster Surfaces", "Jom-jom's Escape", "WANTED: Ghostmaw",
	"WANTED: Old Rot-Chum", "Slavecrusher Grox", "Twilight Commander Zarmok", "War Handler Ashka", "Nar'gurk", "Overlord Mugg", "Death to the Executioner", "Dunston Checks Out", "A Miner Problem", "Drop the Hammer",
	"Farholde Scouting Report", "Bloodmaster's Ring", "Bring Me His Head", "Deeproar Down", "Final Death", "Water of Hyjal", "Blight No More", "Feathers in Flight", "Drawing Down the Malevolent", "Twisted Tools", "A Thorny Solution",
	"Summit Sentries", "Unsealing Blackthorne Pact", "Drum Up Trouble", "Bait the Beast", "Contents Under Pressure", "Work Well Done", "Return to Jereman", "Flags of Our Forebears", "Ewe Wandered Off", "Elderwild", "Tarnished Treasures",
	"The Experimental Method", "Taste of Ash", "A Revenge Now Bitter", "The Watchers", "WANTED: Blademaster Kaijo", "WANTED: Scoutmaster Vargas", "Powderfuse", "Friz Frazzlespark", "Jang", "Wood Remains", "Yashiro's Windwalk",
	"Blind Vengeance", "Kits and Cats", "Prey and Predator", "Ezra Grimm", "Malor the Zealous", "Crimson Hammersmith", "Black Guard Swordsmith", "Alcaz Prison", "Overseer Wrex", "Tidemistress Ca'zass", "Katerina the Cleaner",
	"The Questioner", "Blazeroar", "The Dying Ancients", "Plugger Spazzring", "Past Due", "Thicker Than Water", "A Taste of Home", "Greater Friend of the Library", "Return to Delgren", "Strahnbrad Mystery", "Terror of the Desert Skies",
	"No Honor Among Thieves", "The Horn of Xelthos", "Torn Mystical Scroll", "Dro'zem the Blasphemous", "Wrap Return", "Lost for Words", "Aeonas the Vindicated", "The Eye of Bhossca", "WANTED: Ohk'zi", "Partial Mystical Notes", "The Razza",
	"Skarr the Unbreakable", "Mushgog", "Maul or Nothing!", "The Maul", "Mirage Mirror", "The Offense of Grom'gol", "Noise Complaints", "Vaelorian", "Anara Chillwind", "Elder Minderel", "Tracker Stillwind", "Old Gloomlurker",
	"Gharalis the Abyssal", "Kathris", "Council of Thorns", "Valdrus Blackthorne", "Darlissa", "Scarlet Interrogator", "Umbrinoth", "Amethrax", "Khalith the Dreadspinner", "Well of Sorrow", "Del'lynar's Effects", "Elder Tangleclaw",
	"Del'lynar Songwood", "Blood Red Bandanas", "Shaw Needs To Know", "Thrall Needs to Know", "Eye of Mugg", "A Little Payback", "A Bit of Wet Work", "A Green Sample", "Starving Arcane", "Heart of Disruption", "Opportunistic Education",
	"Source of Power", "Curios of Curiosity", "Tome of Twilight", "Kroog", "Abominable Creatures", "Unending Torment", "Bloodied Insignia", "Remember That I Love You", "Light's Justice", "The New Plague", "The Web of Magic", "Dalaran",
	"Findings for the Explorer's League", "Shady Saltseers", "The Saltseer Captain", "A Tale Spun Around the Fire", "The Only Good Brinescale...", "The Twin Bears", "A Lost Memento", "Old Ironforge Incursion", "The Restless Dead",
	"Important Heirlooms", "An Ancient Grudge", "Digestible Research", "The Shaper's Terrace", "Essence of Seeping Slimes", "Panic at the Digsite", "Crystalline Elements", "Mapping the Way Forward", "Titanosaur", "Tor'Rel", "Venomridge",
	"Thunderhoof", "Direhorn Matriarch", "Nanaya", "King Op", "Cinder", "Bolt", "Impaan the Imprisoner", "Bonesnout the Unbroken", "Withermaw", "Blackmaw Behemoth", "Elder Shaman Bloodmane", "Unbound Spirit", "Varrox Bleakhoof",
	"Gortek the Apprentice", "Moontouched Wanderer", "Mopes", "Sabella No-Eyes", "Tunnelweb Matriarch", "Ravus", "The Tempest's Weapons", "Changing Tastes", "Memories of Rockard", "Microcrystal Contamination", "Mirrorscale", "Halt the Hail",
	"Stormwind's High Order", "Orgrimmar's Windshapers", "Baron Marinous", "Witch Doctor Ti'ik", "Whelps are the Worst!", "Sword in the Slime", "Stopping the Cycle", "Gleaning Our Future", "Too Bad to Bear", "Head Scratcher", "Old Rusthowl",
	"Bannerwing Survivor", "Death Wailer", "Gul'gash", "Scaldaron", "Mad Marrius", "Twilight Forgemaster", "Kargra the Blind", "Mosh'gra", "Kurmokk", "Rippa", "Verifonix", "Lost One Chieftain", "Gilmorian", "Fingat", "Jade",
	"Lord Captain Wyrmak", "Ravage", "Grunter", "Spiteflayer", "Mojo the Twisted", "Akubar the Seer", "Deatheye", "Dreadscorn", "Clack the Reaver", "Magronos the Unyielding", "Malfunctioning Reaver", "Thauris Balgarr", "Deathmaw", "Gruklash",
	"Hahk'Zor", "Gorgon'och", "Terrorspark", "Hematos", "Smoldar", "Slave Master Blackheart", "Faulty War Golem", "7:XT", "Shadowforge Commander", "Rumbler", "Zaricotl", "Anathemus", "Siege Golem", "Rekk'tilac", "Shleipnarr", "Scald",
	"Highlord Mastrogonde", "Emogg the Crusher", "Molok the Crusher", "Needletooth", "Darbel Montrose", "Ruul Onestone", "Foulbelly", "Tamra Stormpike", "Narillasanz", "Razortalon", "Old Cliff Jumper", "Ironback", "Altairus", "The Reak",
	"Witherheart the Stalker", "Jalinde Summerdrake", "Retherokk the Berserker", "Zul'arek Hatefowler", "Grimungous", "Lord Maldazzar", "The Husk", "Foulmane", "Dreadwhisper", "Scarlet High Clerist", "Scarlet Executioner", "Foreman Jerris",
	"Putridius", "Baron Bloodbane", "Duke Ragereaver", "Death Knight Soulbearer", "Deathspeaker Selendre", "Duggan Wildhammer", "Gish the Unmoving", "Ranger Lord Hawkspear", "Warlord Thresh'jin", "Hed'mush the Rotting", "Zul'Brin Warpbranch",
	"Mongress", "Death Howl", "Dessecus", "The Ongar", "Alshirr Banebreath", "Ragepaw", "Lady Hederine", "Kashoch the Reaver", "General Colbatann", "Azurous", "Mezzir the Howler", "Rak'shiri", "Grizzle Snowpaw", "The Evalcharr",
	"Varo'then's Ghost", "Antilos", "Nal'taszar", "Taskmaster Whipfang", "Sister Riven", "Foreman Rigger", "Sorrow Wing", "Sentinel Amarassan", "Brother Ravenoak", "Akkrilus", "Kaskk", "Old Grizzlegut", "Antilus the Soarer", "Diamond Head",
	"Lady Szallah", "Qirot", "Arash-ethis", "Snarler", "Bloodroar the Stalker", "Brimgore", "Rex Ashil", "Oozeworm", "Burgle Eye", "Dart", "The Rot", "Darkmist Widow", "Hayoc", "Vile Sting", "Heartrazor", "Hagg Taurenbane", "Takk the Leaper",
	"Swiftmane", "Humar the Pridelord", "Swinegart Spearhide", "Brontus", "Rocklance", "Captain Gerogg Hammertoe", "Sister Rathtalon", "Thora Feathermoon", "Aean Swiftriver", "Hannah Bladeleaf", "Marcus Bel", "The Reliquary of Tyr",
	"Bossman Toof", "Azzere the Skyblade", "Jin'Zallah the Sandbringer", "Warleader Krazzilak", "Soul of Tanaris", "Greater Firebird", "Haarka the Ravenous", "Soriid the Devourer", "Cyclok the Mad", "Zora", "Huricanian", "Krellack",
	"Gretheer", "King Mosh", "Gruff", "Ravasaur Matriarch", "Clutchmother Zavas", "Uhk'loc", "Ambassador Bloodrage", "High Priestess Hai'watna", "Veyzhak the Cannibal", "Gill", "\"Pyromancer\" Braxton", "Umbra", "Ragged Ghoul", "Skeleton",
	"Fragmented Sentry", "Risen Sentry", "Twilight Outrider", "Strashaz Enchantress", "Lard Lost His Lunch", "Revenge Exacted", "Noggle's Lost Satchel", "Gettin' Buzzed",
}
ns.LOOT = {}
ns.LOOT[1] = [==[
1282|Sparkmetal Coif|133070|2|28|4|3|0|168|0|0|q23.24.1.20|spi=8,str=9
3556|Dread Mage Hat|133116|2|25|4|1|31488|35|0|0|q101.74.1.25|int=7,spi=7
4124|Cap of Harmony|133117|2|35|4|2|0|90|0|0|q138.121.1.32|spi=10,sta=11
4368|Flying Tiger Goggles|133149|2|15|4|1|0|27|0|0|c153.100|spi=4,sta=4
4373|Shadow Goggles|133149|2|19|4|1|0|31|0|0|c153.120|int=5,spi=6
4385|Green Tinted Goggles|133149|2|25|4|1|0|35|0|0|c153.150|spi=7,sta=8
4393|Craftsman's Monocle|133146|2|32|4|1|0|40|0|0|c153.185|int=15
4543|White Drakeskin Cap|133111|2|35|4|2|0|90|0|0|q162.33.2.35|sp=13,spi=10
6686|Tusken Helm|133077|3|29|4|3|0|188|0|0|d62.271.50|barmor=120,str=13
6688|Whisperwind Headdress|133119|3|29|4|2|0|89|0|0|d62.272.50|sp=7,spi=11,sta=11
6720|Spirit Hunter Headdress|133119|2|32|4|2|0|85|0|0|q277.278.2.26|agi=10,spi=9
6971|Fire Hardened Coif|133141|2|26|4|3|1|163|0|0|q313.0.1.20|agi=7,sta=8
7130|Brutal Helm|133070|2|26|4|3|1|163|0|0|q328.0.2.20|agi=7,sta=8
7691|Embalmed Shroud|133130|3|30|4|1|0|42|0|0|d93.349.33|heal=24,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=12,sta=7
7719|Raging Berserker's Helm|133127|3|37|4|3|0|213|0|0|d93.352.25|crit=1,sta=8,str=13
7720|Whitemane's Chapeau|133101|3|39|4|1|0|52|0|0|d93.353.33|heal=20,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=9
9394|Horned Viking Helmet|133127|3|40|4|4|0|303|0|0|d173.362.50|agi=10,sta=15
9470|Bad Mojo Mask|132482|3|44|4|1|0|57|0|0|d360.378.25|int=21,sp_shadow=20
9479|Embrace of the Lycan|132266|3|44|4|2|0|117|0|0|d360.379.20|ap=32,spi=5,sta=16,str=8
9492|Electromagnetic Gigaflux Reactivator|132995|3|31|4|1|0|43|0|0|d370.376.25|int=8,sp=8,spi=9
9534|Engineer's Guild Headpiece|133135|3|44|4|2|0|117|0|0|q384.360.0.40|heal=29,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=22
9664|Sentinel's Guard|133121|2|40|4|4|0|355|0|0|q412.397.1.40|agi=9,spi=6,sta=12
10499|Bright-Eye Goggles|133149|2|30|4|1|0|38|0|0|c153.175|spi=9,sta=9
10500|Fire Goggles|133149|2|36|4|1|0|44|0|0|c153.205|r_fire=17
10502|Spellpower Goggles Xtreme|133149|2|38|4|1|0|46|0|0|c153.225|sp=21
10503|Rose Colored Goggles|133149|2|41|4|1|0|49|0|0|c153.230|int=12,spi=13
10504|Green Lens|133146|3|44|4|1|0|57|0|0|c153.245|sta=10
10506|Deepdive Helmet|133151|2|41|4|1|0|49|0|0|c153.230|sta=4
10542|Goblin Mining Helmet|133127|2|36|4|3|0|190|0|0|c153.205|sta=15
10543|Goblin Construction Helmet|133162|2|36|4|1|0|44|0|0|c153.205|r_fire=15
10545|Gnomish Goggles|133149|2|37|4|1|0|45|0|0|c153.210|agi=9,spi=9,sta=9
10588|Goblin Rocket Helmet|133151|2|42|4|1|0|50|0|0|c153.245|sta=15
10726|Gnomish Mind Control Cap|133151|2|42|4|1|0|50|0|0|c153.235|spi=14
10741|Lordrec Helmet|133090|2|48|4|2|0|113|0|0|q441.442.1.45|agi=16,spi=3,sta=10
10743|Drakefire Headguard|133119|2|46|4|3|0|226|0|0|q443.442.0.40|int=9,spi=15,str=5
10749|Avenguard Helm|133124|3|49|4|4|0|461|0|0|q446.40.0.40|agi=9,spi=10,sta=25
10751|Gemburst Circlet|132767|3|49|4|1|0|63|0|0|q446.40.0.40|heal=13,int=17,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=18,sta=9
10763|Icemetal Barbute|133111|3|40|4|4|0|341|0|0|d440.449.20|int=10,r_frost=10,sta=7,str=14
10782|Hakkari Shroud|133140|2|46|4|1|0|54|0|0|d40.10.0|sp=17,sta=15
10833|Horns of Eranikus|133127|3|51|4|3|0|271|0|0|d40.464.31|heal=11,int=27,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=10
11124|Helm of Exile|133123|3|50|4|3|0|266|0|0|q459.40.0.38|agi=11,int=18,spi=17
11729|Savage Gladiator Helm|133069|3|52|4|3|0|275|0|0|d471.475.25|agi=12,sta=26,str=8
11735|Ragefury Eyepatch|133148|3|52|4|2|0|132|0|0|d471.483.25|crit=2,sta=10,str=6
11746|Golem Skull Helm|133125|3|53|4|4|0|477|0|0|d471.485.20|def=8,sta=18,str=18
11808|Circle of Flame|135805|4|54|4|1|0|74|0|0|d471.492.2|r_fire=15,sta=20
11839|Chief Architect's Monocle|133146|3|50|4|1|0|64|0|0|d471.495.25|hit=1,int=24,spi=3,sta=10
11913|Clayridge Helm|133158|2|50|4|3|0|242|0|0|q518.512.0.50|agi=16,spi=15
11925|Ghostshroud|133143|3|52|4|2|0|132|0|0|d471.521.0|agi=19,r_shadow=5,sta=18,str=10
12018|Conservator Helm|133069|3|49|4|3|0|262|0|0|q525.471.1.48|spi=20,sta=22
12587|Eye of Rend|133148|3|58|4|2|0|143|0|0|d538.546.23|crit=1.5,hit=0.5,sta=17,str=15
12604|Starfire Tiara|132768|3|55|4|1|0|69|0|0|d538.549.33|int=10,r_fire=10,sp_arcane=37,spi=10
12752|Cap of the Scarlet Savant|133161|4|57|4|1|1488|78|0|0|q554.555.0.57|crit=2,int=20,sta=21
12952|Gyth's Skull|133125|3|58|4|4|0|509|0|0|d538.562.20|def=9,sta=20
12953|Dragoneye Coif|133141|3|58|4|3|0|288|0|0|d538.562.20|ap=38,sta=17
12960|Tribal War Feathers|133126|3|58|4|2|0|137|0|0|d538.562.20|heal=33,int=15,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=12
13216|Crown of the Penitent|133074|2|56|4|1|0|64|0|0|q574.532.0.55|heal=10,int=20,mp5=6,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
13359|Crown of Tyranny|133071|3|58|4|3|0|301|0|0|d532.533.19|ap=40,crit=1,spi=-10,sta=25
13390|The Postmaster's Band|133685|3|56|4|1|0|70|0|0|d532.590.17|int=25,sp=15,spi=10,sta=10
13404|Mask of the Unforgiven|133693|3|53|4|2|0|132|0|0|d532.595.20|crit=1,def=6,hit=2,sta=13
13986|Crown of Caer Darrow|132767|3|58|4|1|0|73|0|0|q610.580.0.57|heal=15,int=15,r_frost=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=20,sta=8
14539|Bone Ring Helm|133116|3|57|4|2|0|141|0|0|d580.615.14|agi=5,def=4,int=6,sta=30,str=6
15999|Spellpower Goggles Xtreme Plus|133149|2|49|4|1|0|57|0|0|c153.270|sp=27
16008|Master Engineer's Goggles|133149|2|53|4|1|0|61|0|0|c153.290|spi=17,sta=16
16416|Lieutenant Commander's Crown|133126|3|58|4|1|128|73|0|0|p14|crit=1,int=16,spi=16,sta=16
16418|Lieutenant Commander's Leather Veil|133144|3|58|4|2|8|143|0|0|p14|ap=12,dodge=1,hit=1,sta=26
16424|Lieutenant Commander's Dragonhide Shroud|133143|3|58|4|2|1024|143|0|0|p14|agi=11,ap=16,int=11,sp=13,spi=9,sta=16,str=11
16428|Lieutenant Commander's Chain Helmet|133123|3|58|4|3|4|301|0|0|p14|agi=15,ap=12,int=10,sta=24
16429|Lieutenant Commander's Plate Helm|133073|3|58|4|4|1|534|0|0|p14|agi=8,sta=31,str=9
16434|Lieutenant Commander's Lamellar Headguard|133073|3|58|4|4|2|534|0|0|p14|agi=8,sta=31,str=9
16503|Champion's Dragonhide Helm|133077|3|58|4|2|1024|143|0|0|p14|agi=11,ap=16,int=11,sp=13,spi=9,sta=16,str=11
16514|Champion's Plate Headguard|133077|3|58|4|4|1|534|0|0|p14|agi=8,sta=31,str=9
16521|Champion's Mail Helm|133077|3|58|4|3|64|301|0|0|p14|crit=1,int=9,sta=25,str=8
16667|Coif of Elements|133072|3|57|4|3|0|297|0|0|d580.593.11|int=23,sp=12,spi=12,sta=13,str=7
16677|Beaststalker's Cap|133126|3|57|4|3|0|297|0|0|d580.593.11|agi=20,int=13,spi=6,sta=20
16686|Magister's Crown|132768|3|57|4|1|0|71|0|0|d580.593.11|int=30,sp=11,sta=10
16693|Devout Crown|132767|3|57|4|1|0|71|0|0|d580.593.11|heal=20,int=24,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=15,sta=13
16698|Dreadmist Mask|133131|3|57|4|1|0|71|0|0|d580.593.11|int=23,sp=14,spi=12,sta=15
16707|Shadowcraft Cap|133143|3|57|4|2|0|141|0|0|d580.593.11|agi=20,spi=13,sta=20,str=6
16720|Wildheart Cowl|133129|3|57|4|2|0|141|0|0|d580.593.11|heal=15,int=20,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=20,sta=10,str=6
16727|Lightforge Helm|133076|3|57|4|4|0|526|0|0|d580.593.11|agi=7,int=13,mp5=4,sta=20,str=14
16731|Helm of Valor|133070|3|57|4|4|0|526|0|0|d580.593.11|agi=9,hp5=8,sta=27,str=15
17566|Lieutenant Commander's Headguard|133126|3|58|4|1|256|73|0|0|p14|int=20,sp=16,sta=20
17570|Champion's Dreadweave Hood|133076|3|58|4|1|256|73|0|0|p14|int=20,sp=16,sta=20
17598|Lieutenant Commander's Diadem|133126|3|58|4|1|16|73|0|0|p14|int=20,sp=16,sta=20
17715|Eye of Theradras|132767|3|49|4|1|0|63|0|0|d710.711.27|crit=1,int=19,spi=10,sta=10
17734|Helm of the Mountain|133122|3|48|4|4|0|453|0|0|d710.714.25|barmor=230,def=7,r_nature=10,sta=3
17740|Soothsayer's Headdress|133101|3|47|4|2|0|122|0|0|d710.715.33|int=15,sp=23,spi=8,sta=7
17767|Bloomsprout Headpiece|133119|3|46|4|3|0|249|0|0|d710.716.33|ap=36,r_nature=10,sta=15
17776|Sprightring Helm|133137|2|44|4|2|0|106|0|0|q724.710.0.41|agi=11,sta=16
18308|Clever Hat|133153|3|53|4|2|0|134|0|0|d737.741.20|int=15,mp5=2,sta=6
18313|Helm of Awareness|133121|3|53|4|4|0|493|0|0|d737.741.20|dodge=2,sta=17
18319|Fervent Helm|133140|3|53|4|3|0|279|0|0|d737.741.20|hp5=12,parry=1,sta=14
18325|Felhide Cap|133133|3|53|4|2|0|134|0|0|d737.738.25|agi=21,r_arcane=8,r_fire=10,r_shadow=9,sta=14
18421|Backwood Helm|133121|3|58|4|3|0|301|0|0|q759.737.1.56;q759.737.2.56|agi=19,crit=1,int=10,spi=10,sta=13
18479|Carrion Scorpid Helm|133090|2|55|4|3|0|262|0|0|d737.772.0|hit=1,sp=18,sta=14
18480|Scarab Plate Helm|133125|2|55|4|4|0|463|0|0|d737.772.0|heal=22,int=17,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=10
18490|Insightful Hood|133143|3|56|4|2|0|139|0|0|d737.772.25|crit=1,heal=24,int=15,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=9,sta=12
18526|Crown of the Ogre King|132767|3|58|4|1|0|73|0|0|d737.775.23|crit=1,int=16,spi=11,sta=12
18718|Grand Crusader's Helm|133078|3|58|4|4|0|534|0|0|d532.533.19|r_shadow=10,sp_holy=17,spi=10,sta=16,str=16
18727|Crimson Felt Hat|133153|3|54|4|1|0|68|0|0|d532.586.17|int=10,sp=30,spi=10,sta=8
18807|Helm of Latent Power|133126|3|58|4|3|0|297|0|0|q783.0.2.58|crit=1,int=14,sp=14,spi=12,sta=12
19039|Zorbin's Water Resistant Hat|133153|2|45|4|2|0|104|0|0|q788.397.0.45|int=14,spi=8,sta=9
19972|Lucky Fishing Hat|133152|2|35|4|1|0|43|0|0|q822.0.0.1|sta=15
19984|Ebon Mask|133132|3|50|4|2|0|122|0|0|q823.0.0.50|ap=36,crit=1,sta=14
20134|Skyfury Helm|133159|4|60|4|3|0|324|0|0|q783.0.2.60|crit=1.5,int=12,spi=12,sta=18,str=18
20521|Fury Visor|133069|3|50|4|4|0|445|0|0|q832.0.0.50|crit=1,hit=1,spi=9,str=18
20640|Southsea Head Bucket|133122|2|40|4|4|0|355|0|0|q838.400.0.40|def=4,sta=15,str=6
20643|Undercity Reservist's Cap|133117|2|42|4|2|0|103|0|0|q839.404.2.42|agi=11,sta=10,str=10
21317|Helm of the Pathfinder|133078|2|50|4|2|0|117|0|0|q848.658.0.45|crit=1,sta=17
22223|Foreman's Head Protector|133122|3|50|4|4|0|469|0|0|d471.495.25|int=11,sp=14,sta=14,str=15
22225|Dragonskin Cowl|133129|3|58|4|1|0|69|0|0|d538.562.20|int=15,sp=18,sta=12
22267|Spellweaver's Turban|133164|3|60|4|1|0|73|0|0|d538.548.25|hit=1,sp=33,spi=13
22302|Ironweave Cowl|133132|3|59|4|1|400|73|0|0|d538.856.25|barmor=130,int=15,sp=11,sta=24
22407|Helm of the New Moon|133143|3|56|4|2|0|139|0|0|d532.588.10|int=14,sp=23,spi=12,sta=14
22411|Helm of the Executioner|133069|3|58|4|4|0|534|0|0|d532.583.20|hit=1.5,sta=23,str=15
226773|Feralheart Cowl|133129|4|55|4|2|1024|150|0|0|v865.287.2;v866.161.1|crit=1,int=18,sp=26,spi=12,sta=15
226786|Feralheart Headdress|133129|4|55|4|2|1024|150|0|0|v865.287.2;v866.161.1|crit=1,heal=33,int=17,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=16,sta=16
226792|Feralheart Cap|133129|4|55|4|2|1024|150|0|0|v865.287.2;v866.161.1|agi=16,crit=1,int=14,sta=17,str=17
226801|Feralheart Faceguard|133129|4|55|4|2|1024|150|0|0|v865.287.2;v866.161.1|agi=11,barmor=70,def=4,sta=30,str=18
226829|Darkmantle Cap|133143|4|55|4|2|8|150|0|0|v865.287.2;v866.161.1|agi=25,crit=1,spi=10,sta=21
226860|Crown of Heroism|133070|4|55|4|4|1|556|0|0|v865.287.2;v866.161.1|crit=1,sta=30,str=19
226869|Faceguard of Heroism|133070|4|55|4|4|1|556|0|0|v865.287.2;v866.161.1|def=9,sta=33,str=18
226887|Beastmaster's Cap|133126|4|55|4|3|4|314|0|0|v865.287.2;v866.161.1|agi=23,hit=1,int=14,sta=23
226909|Deathmist Mask|133131|4|55|4|1|256|75|0|0|v865.287.2;v866.161.1|hit=1,int=24,sp=18,sta=24
226935|Sorcerer's Crown|132768|4|55|4|1|128|75|0|0|v865.287.2;v866.161.1|crit=1,int=25,sp=21,sta=12
226947|Virtuous Crown|132767|4|55|4|1|16|75|0|0|v865.287.2;v866.161.1|crit=1,heal=33,int=17,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=16,sta=16
226957|Virtuous Cowl|132767|4|55|4|1|16|75|0|0|v865.287.2;v866.161.1|crit=1,int=18,sp=26,spi=12,sta=15
226976|Soulforge Greathelm|133076|4|55|4|4|2|556|0|0|v865.287.2;v866.161.1|crit=1,int=17,mp5=2,sp=14,sta=17,str=16
226981|Soulforge Crown|133076|4|55|4|4|2|556|0|0|v865.287.2;v866.161.1|crit=1,heal=33,int=17,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=16,sta=16
226989|Soulforge Faceguard|133076|4|55|4|4|2|556|0|0|v865.287.2;v866.161.1|def=4,int=18,sp=13,sta=33
227002|Coif of The Five Thunders|133072|4|55|4|3|64|314|0|0|v865.287.2;v866.161.1|crit=1,int=25,sp=21,sta=12
227013|Crown of The Five Thunders|133072|4|55|4|3|64|314|0|0|v865.287.2;v866.161.1|crit=1,heal=33,int=17,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=16,sta=16
227021|Face of The Five Thunders|133072|4|55|4|3|64|314|0|0|v865.287.2;v866.161.1|crit=1,int=17,mp5=2,sp=14,sta=17,str=16
250498|Veteran's Chain Helm|133141|3|25|4|3|0|177|0|0|c420.0|sta=11,str=12
250499|Guard's Chain Helm|133140|3|25|4|3|0|177|0|0|c420.0|agi=12,sta=11
250500|Protector's Chain Helm|133141|3|25|4|3|0|177|0|0|c420.0|def=7,sta=11
250501|Acolyte's Chain Helm|133138|3|25|4|3|0|177|0|0|c420.0|heal=25,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=11
250502|Crusader's Chain Helm|133139|3|25|4|3|0|177|0|0|c420.0|sp=14,str=11
250528|Veteran's Silvered Chain Helm|133141|3|20|4|3|0|163|0|0|c420.0|sta=9,str=10
250529|Guard's Silvered Chain Helm|133140|3|20|4|3|0|163|0|0|c420.0|agi=10,sta=9
250530|Protector's Silvered Chain Helm|133141|3|20|4|3|0|163|0|0|c420.0|def=7,sta=9
250531|Acolyte's Silvered Chain Helm|133138|3|20|4|3|0|163|0|0|c420.0|heal=21,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=9
250532|Crusader's Silvered Chain Helm|133139|3|20|4|3|0|163|0|0|c420.0|sp=11,sta=9
250597|Enriched Thorium Helm|133078|3|58|4|4|0|534|0|0|c420.0|def=8,sp=23,sta=21
252447|Defender's Leather Hood|133150|3|20|4|2|0|76|0|0|c874.0|sta=10,str=8
252448|Totemic Leather Hood|133117|3|20|4|2|0|76|0|0|c874.0|sp=9,sta=10
252455|Defender's Leather Helm|133135|3|25|4|2|0|84|0|0|c874.0;w|sta=13,str=12
252456|Totemic Leather Helm|133126|3|25|4|2|0|84|0|0|c874.0;w|sp=12,sta=13
252504|Brawler's Leather Hood|133133|3|20|4|2|0|76|0|0|c874.0|agi=8,sta=10
252505|Trapper's Leather Hood|133135|3|20|4|2|0|76|0|0|c874.0|int=8,sta=10
252506|Stormrider's Leather Hood|133131|3|20|4|2|0|76|0|0|c874.0|spi=9,sta=10
252507|Wisdom's Leather Hood|133135|3|20|4|2|0|76|0|0|c874.0|heal=17,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=10
252512|Brawler's Leather Helm|133117|3|25|4|2|0|84|0|0|d5.309.0;c874.0|agi=10,sta=13
252513|Trapper's Leather Helm|133134|3|25|4|2|0|84|0|0|c874.0|int=10,sta=13
252514|Stormrider's Leather Helm|133132|3|25|4|2|0|84|0|0|d9.875.0;c874.0|spi=10,sta=13
252515|Wisdom's Leather Helm|133128|3|25|4|2|0|84|0|0|d5.13.0;c874.0|heal=21,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=13
253949|Pristine Circlet|132767|3|20|4|1|0|35|0|0|c323.0|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=10
253951|Silky Circlet|132767|3|20|4|1|0|35|0|0|c323.0|sp_frost=11,sta=10
253953|Flame Circlet|132767|3|20|4|1|0|35|0|0|c323.0|sp_fire=11,sta=10
253955|Shadow Circlet|132767|3|20|4|1|0|35|0|0|c323.0|sp_shadow=11,sta=10
253957|Pearly Circlet|132767|3|20|4|1|0|35|0|0|c323.0|sp_arcane=11,sta=10
253959|Shining Circlet|132767|3|20|4|1|0|35|0|0|c323.0|sp_holy=11,sta=10
253975|Filigreed Pristine Circlet|132767|3|25|4|1|0|38|0|0|c323.0|heal=22,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=12
253977|Filigreed Silky Circlet|132767|3|25|4|1|0|38|0|0|c323.0|sp_frost=14,sta=12
253979|Filigreed Flame Circlet|132767|3|25|4|1|0|38|0|0|c323.0|sp_fire=14,sta=12
253981|Filigreed Shadow Circlet|132767|3|25|4|1|0|38|0|0|c323.0|sp_shadow=14,sta=12
253983|Filigreed Pearly Circlet|132767|3|25|4|1|0|38|0|0|c323.0|sp_arcane=14,sta=12
253985|Filigreed Shining Circlet|132767|3|25|4|1|0|38|0|0|c323.0|sp_holy=14,sta=12
260195|Headdress of the Damned|133072|2|50|4|1|0|58|0|0|q883.431.2.0|sp_shadow=23,sta=16
260212|Bad Hat|133152|3|51|4|1|0|65|0|0|q886.753.1.0;q886.753.2.0|heal=37,int=17,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=17
270093|Blackwater Cap|133693|2|40|4|1|0|48|0|0|q150.121.0.37|int=17,sp=6
270099|Magister Cowl|133111|3|44|4|1|0|57|0|0|q384.360.0.40|mp5=8,sp=18
270117|Shapeshifter's Helm|133111|3|49|4|2|0|126|0|0|q446.40.0.40|agi=18,def=7,int=12,sta=12
270123|Ragnar's Favorite Hat|133148|2|50|4|2|0|117|0|0|q523.471.1.50;q524.471.2.50|hit=0.5,sp=20,sta=11
271812|Discarded Circlet|132767|3|38|4|1|0|51|0|0|q920.921.0.0|int=11,spi=10,sta=16
272457|Premier Magus Hood|133074|3|55|4|1|128|69|0|0|p0|crit=0.5,int=12,sp=11,sta=25
272471|Premier Dragonhide Helm|133077|3|55|4|2|1024|137|0|0|p0|agi=7,barmor=30,sta=26,str=14
272474|Premier Shadowhide Headguard|133077|3|55|4|2|8|137|0|0|p0|ap=14,crit=1,dodge=0.5,sta=25
272480|Premier Mortarplate Headguard|133077|3|55|4|4|1|509|0|0|p0|crit=0.5,sta=25,str=16
272486|Premier Mail Helm|133077|3|55|4|3|64|288|0|0|p0|crit=0.5,int=10,sp=14,sta=25
272491|Premier Chain Headguard|133071|3|55|4|3|4|288|0|0|p0|agi=10,ap=12,int=7,sta=19
272498|Premier Warlord's Magus Cowl|133076|4|60|4|1|128|85|0|0|p0|crit=1,int=15,sp=14,sta=38
272507|Premier Warlord's Mortarplate Headpiece|133077|4|60|4|4|1|626|0|0|p0|barmor=71,crit=1,sta=35,str=18
272515|Premier Warlord's Dragonhide Helmet|133077|4|60|4|2|1024|167|0|0|p0|agi=9,barmor=51,sta=38,str=19
272526|Premier Warlord's Shadowhide Helm|133077|4|60|4|2|8|167|0|0|p0|ap=16,crit=1,dodge=1,sta=38
272531|Premier Warlord's Chain Helmet|133077|4|60|4|3|4|353|0|0|p0|agi=18,ap=25,int=12,sta=35
272543|Premier Warlord's Linked Helm|133077|4|60|4|3|64|353|0|0|p0|crit=1,int=11,sta=35,str=16
272559|Premier Warlord's Felweave Hood|133076|4|60|4|1|256|85|0|0|p0|barmor=41,int=20,sp=16,sta=35
272562|Premier Satin Cowl|133119|3|55|4|1|16|69|0|0|p0|int=15,sp=11,sta=25
272575|Premier Warlord's Satin Cowl|133076|4|60|4|1|16|85|0|0|p0|crit=0.5,int=17,sp=19,sta=35
272641|Premier Kodohide Headguard|133077|3|55|4|2|1024|137|0|0|p0|heal=24,int=9,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=6,sta=26
272643|Premier Felweave Cowl|133076|3|55|4|1|256|69|0|0|p0|int=13,sp=11,sta=26
272647|Premier Linked Headguard|133077|3|55|4|3|64|288|0|0|p0|crit=0.5,int=10,sta=25,str=12
272649|Premier Silken Hood|133119|3|55|4|1|16|69|0|0|p0|heal=20,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10,sta=25
272669|Premier Lunarhide Headguard|133077|3|55|4|2|1024|137|0|0|p0|int=14,sp=9,sta=26
272671|Premier Dreadweave Cowl|133076|3|55|4|1|256|69|0|0|p0|int=13,sp=11,sta=26
272677|Premier Mooncloth Hood|133119|3|55|4|1|16|69|0|0|p0|heal=20,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10,sta=25
272725|Premier Silk Crown|133126|3|55|4|1|128|69|0|0|p0|crit=0.5,int=12,sp=11,sta=25
272727|Premier Leather Veil|133144|3|55|4|2|8|137|0|0|p0|ap=14,crit=1,dodge=0.5,sta=25
272733|Premier Beasthide Shroud|133143|3|55|4|2|1024|137|0|0|p0|agi=7,barmor=30,sta=26,str=14
272737|Premier Chainmail Helmet|133123|3|55|4|3|4|288|0|0|p0|agi=10,ap=12,int=7,sta=19
272738|Premier Plate Helm|133073|3|55|4|4|1|509|0|0|p0|crit=0.5,sta=25,str=16
272743|Premier Chevalier Headguard|133073|3|55|4|4|2|509|0|0|p0|crit=0.5,int=7,sp=7,sta=25,str=11
272750|Premier Field Marshal's Silk Coronet|133126|4|60|4|1|128|85|0|0|p0|crit=1,int=15,sp=14,sta=38
272760|Premier Field Marshal's Beasthide Helmet|133143|4|60|4|2|1024|167|0|0|p0|agi=9,barmor=51,sta=38,str=18
272764|Premier Field Marshal's Leather Mask|133143|4|60|4|2|8|167|0|0|p0|ap=16,crit=1,dodge=1,sta=38
272774|Premier Field Marshal's Chainmail Helm|133073|4|60|4|3|4|353|0|0|p0|agi=18,ap=25,int=12,sta=35
272783|Premier Field Marshal's Chevalier Faceguard|133073|4|60|4|4|2|626|0|0|p0|crit=1,int=8,sp=14,sta=35,str=12
272787|Premier Field Marshal's Plate Helm|133073|4|60|4|4|1|626|0|0|p0|barmor=71,crit=1,sta=35,str=18
272802|Premier Field Marshal's Dreadweave Coronal|133126|4|60|4|1|256|85|0|0|p0|barmor=41,int=20,sp=16,sta=35
272814|Premier Voidcloth Diadem|133126|3|55|4|1|16|69|0|0|p0|int=15,sp=11,sta=25
272818|Premier Field Marshal's Voidcloth Headdress|133126|4|60|4|1|16|85|0|0|p0|crit=0.5,int=17,sp=19,sta=35
272854|Premier Luminous Headguard|133073|3|55|4|4|2|509|0|0|p0|heal=24,int=9,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=25
273332|Premier Field Marshal's Luminous Faceguard|133073|4|60|4|4|2|626|0|0|p0|heal=30,int=15,mp5=5,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=35
273341|Premier Warlord's Mail Helm|133077|4|60|4|3|64|353|0|0|p0|crit=1,int=14,sp=16,sta=35
273349|Premier Warlord's Ringmail Helm|133077|4|60|4|3|64|353|0|0|p0|heal=34,int=11,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=10,sta=38
273356|Premier Ringmail Helm|133077|3|55|4|3|64|288|0|0|p0|heal=22,int=8,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=26
273374|Premier Dreamhide Headguard|133077|3|55|4|2|1024|137|0|0|p0|heal=24,int=9,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=6,sta=26
273386|Premier Wyrmhide Headguard|133077|3|55|4|2|1024|137|0|0|p0|int=14,sp=9,sta=26
273394|Premier Field Marshal's Lunarhide Helmet|133143|4|60|4|2|1024|167|0|0|p0|int=18,sp=13,sta=38
273402|Premier Field Marshal's Dreamhide Helmet|133143|4|60|4|2|1024|167|0|0|p0|heal=34,int=14,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=13,sta=35
273406|Premier Warlord's Wyrmhide Helmet|133077|4|60|4|2|1024|167|0|0|p0|int=18,sp=13,sta=38
273414|Premier Warlord's Kodohide Helmet|133077|4|60|4|2|1024|167|0|0|p0|heal=34,int=14,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=13,sta=35
273421|Premier Field Marshal's Mooncloth Headdress|133126|4|60|4|1|16|85|0|0|p0|heal=34,int=14,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=13,sta=35
273434|Premier Warlord's Silken Cowl|133076|4|60|4|1|16|85|0|0|p0|heal=34,int=14,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=13,sta=35
274155|Geomancer Headdress|133116|3|25|4|2|0|84|0|0|d62.876.0|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=14
274178|Premier Scalemail Helm|133077|3|55|4|3|64|288|0|0|p0|crit=0.5,int=10,sp=14,sta=25
274188|Premier Field Marshal's Flatmail Helm|133077|4|60|4|3|64|353|0|0|p0|crit=1,int=11,sta=35,str=16
274196|Premier Flatmail Headguard|133077|3|55|4|3|64|288|0|0|p0|crit=0.5,int=10,sta=25,str=12
274203|Premier Field Marshal's Scalemail Helm|133077|4|60|4|3|64|353|0|0|p0|crit=1,int=14,sp=16,sta=35
274211|Premier Field Marshal's Linkmail Helm|133077|4|60|4|3|64|353|0|0|p0|heal=34,int=11,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=10,sta=38
274218|Premier Linkmail Helm|133077|3|55|4|3|64|288|0|0|p0|heal=22,int=8,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=26
274231|Premier Scaled Headguard|133073|3|55|4|4|2|509|0|0|p0|crit=0.5,int=7,sp=7,sta=25,str=11
274239|Premier Warlord's Scaled Faceguard|133073|4|60|4|4|2|626|0|0|p0|crit=1,int=8,sp=14,sta=35,str=12
274246|Premier Lamellar Headguard|133073|3|55|4|4|2|509|0|0|p0|heal=24,int=9,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=25
274253|Premier Warlord's Lamellar Faceguard|133073|4|60|4|4|2|626|0|0|p0|heal=30,int=15,mp5=5,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=35
274291|Polished Skullcap|133118|3|31|4|3|0|193|0|0|d93.347.0|r_shadow=14,sta=8,str=7
274609|Serpentbane Crown|133121|3|37|4|3|0|213|0|0|d915.962.0|r_nature=8,sta=16
274644|Undying Headdress|133119|3|43|4|3|0|235|0|0|d360.965.0|ap=26,hp5=8,int=8,sta=17
274756|Impractical Headwarmer|133693|2|50|4|2|0|117|0|0|v980.555.0;r979.5.0|agi=13,r_frost=13,sta=13
275002|War Handler's Gaze|133098|3|40|4|2|0|109|0|0|d896.990.0|agi=11,int=10,sta=17
275006|Krol'dok Warplate Helmet|133122|3|41|4|4|0|398|0|0|d896.991.0|spi=10,sta=10,str=19
275010|Strongly Scented Hood|133164|3|42|4|1|0|55|0|0|d896.992.0|sp=15,spi=21
275028|Twilight Mine Light|133161|2|40|4|1|0|48|0|0|q995.982.1.0|sp=13,sta=12
276071|The Black Helm|133127|3|54|4|4|0|501|0|0|d580.617.0|def=8,sta=25,str=13
276105|Scoutmaster's Eyepatch|133148|2|38|4|2|0|95|0|0|q1024.982.2.0|hit=0.5,spi=10,sta=12
276434|Black Guard Skullcap|133120|3|57|4|3|0|288|0|0|d532.1036.0|heal=31,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=19
276877|Brewmancer Nightcap|133152|3|51|4|1|0|64|0|0|d471.1044.0|int=8,sp_shadow=29,sta=12
277211|Dudd's Thinkin' Cap|133129|2|41|4|1|0|49|0|0|q1054.121.0.0|int=14,sta=10
277235|Soldier's Visor|133070|2|40|4|4|0|355|0|0|q1052.98.0.0|sta=10,str=14
278206|Dreamcaller's Visage|132101|4|60|4|3|0|338|0|0|R732.733.0|heal=40,int=13,mp5=8,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,sta=27
278237|Mask of Festering Madness|133693|4|60|4|2|0|160|0|0|R732.928.0|agi=27,ap=22,hit=1.2,r_shadow=5,sta=17
278247|Hood of Twisted Renewal|133074|4|60|4|1|0|81|0|0|R732.928.0|crit=2,heal=29,int=22,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=16
278258|Greathelm of the Colossus|133069|4|60|4|4|0|626|0|0|R732.1070.0|hit=1,sta=23,str=33
278273|Roostkeeper's Visage|133119|4|60|4|2|0|171|0|0|R732.734.0|def=11,exp=9,r_nature=10,sta=32,str=22
278280|Tempestwing Circlet|133134|4|60|4|1|0|87|0|0|R732.734.0|crit=1.5,int=28,sp=20,spi=9,sta=15
278302|Crown of the Crescent Hunt|133072|4|60|4|3|0|338|0|0|R732.1071.0|agi=32,hit=1.3,int=14,sta=20
278313|Cowl of Winter's Grace|133123|4|60|4|2|0|167|0|0|R732.1072.0|crit=1,heal=35,int=21,r_frost=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=23
278315|Helm of the Unbreakable|133127|4|60|4|4|0|626|0|0|R732.1072.0|def=8,exp=15,r_frost=10,sta=29,str=18
278318|Headdress of Enduring Faith|133125|4|60|4|1|0|85|0|0|R732.1072.0|heal=31,int=22,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=30,sta=15
278417|Helm of the Murkwatch|132266|4|60|4|3|0|338|0|0|R732.1074.0|hit=1.2,int=17,sp=23,spi=10,sta=23
278432|Helm of the Empty Vessel|133111|4|60|4|4|0|626|0|0|R732.1075.0|exp=12,int=18,sp=14,sta=22,str=20
278450|Phantomspeaker Mask|133158|4|60|4|3|0|362|0|0|R732.1076.0|crit=1,int=24,spi=15,sta=19,heal=35,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12
278451|Crown of Vigilance|133121|4|60|4|4|0|643|0|0|R732.1073.0|crit=1,heal=40,int=30,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,sta=20
278457|Starsong Circlet|133157|4|60|4|2|0|171|0|0|R732.1077.0|hit=1.8,int=13,sp=29,sta=21
278488|Thaloruun, Crown of the Wild King|7813852|4|60|4|2|0|180|0|0|R732.1078.0|agi=20,crit=1.5,exp=10,sta=15,str=28
278524|Moon Guard Warhelm|133145|4|60|4|3|0|338|0|0|R732.1071.0|ap=58,crit=0.5,sta=20
278615|Crown of the Hollow Queen|133129|4|60|4|1|0|81|0|0|R735.736.0|hit=1,int=18,sp=29,sta=19
278914|Crystalheart Skullcap|133116|4|60|4|3|0|338|0|0|R735.1082.0|heal=55,int=24,sp_arcane=18,sp_fire=18,sp_frost=18,sp_holy=18,sp_nature=18,sp_shadow=18,spi=23
278929|Moonmist Mask|7731376|4|60|4|2|0|167|0|0|R735.1084.0|heal=29,int=28,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=19,sta=14
278936|Mask of the Dreadmother|133694|4|60|4|2|0|167|0|0|R735.1083.0|agi=14,def=10,sta=28,str=19
278940|Circlet of Preserved Moments|133076|4|60|4|1|0|87|0|0|R735.1087.0|heal=86,int=26,sp_arcane=29,sp_fire=29,sp_frost=29,sp_holy=29,sp_nature=29,sp_shadow=29
278960|Crown of the Blackmaw|133122|4|60|4|4|0|599|0|0|R735.1086.0|crit=1,sta=23,str=21
279448|Bloodsplattered Bandana|133694|2|50|4|2|0|117|0|0|q1088.1037.2.48|crit=1,sta=17
279484|Shawl of the Seventh Vision|133140|4|60|4|1|0|81|0|0|R732.928.0|hit=1,sp_shadow=37,spi=15,sta=26
279490|Vanguard Greathelm|133071|4|60|4|4|0|643|0|0|R732.1077.0|def=7,int=10,sp=30,sta=33
279515|Howling Peak Helm|7737717|4|60|4|3|0|338|0|0|R732.10.0|agi=27,int=21,r_frost=10,sta=19
279930|Saltseer's Helm|133117|2|37|4|2|0|93|0|0|q1111.915.0.34|int=12,sp=8,spi=5
279931|Lost Researcher's Hood|133131|3|57|4|1|0|71|0|0|q1121.1122.1.55|heal=29,int=19,r_nature=11,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=16
279932|Slime-Resistant Shroud|133131|3|57|4|1|0|71|0|0|q1123.1122.2.55|heal=29,int=19,r_nature=11,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=16
280019|Dinofrill Casque|133158|3|58|4|3|0|301|0|0|d1122.1130.0|agi=17,crit=1,sta=24
280058|Impish Chain Hood|133119|3|54|4|3|0|284|0|0|d658.1136.0|ap=34,spi=16,sta=19
280072|Cowl of Dark Ambition|133154|3|56|4|1|0|70|0|0|d658.1141.0|int=16,sp_arcane=21,sp_fire=21,sp_frost=21,sp_holy=21,sp_nature=21,sp_shadow=21,sta=18
280076|Horns of Varrox|133157|3|57|4|2|0|141|0|0|d658.1142.0|ap=48,r_shadow=12,sta=18
280455|Manaflare Crown|7672597|4|60|4|1|128|87|0|0|R701.702.0|crit=1.07,int=22,r_nature=10,sp=28,sta=19
280877|Grimstitch Mask|7583591|4|60|4|2|8|171|0|0|R701.702.0|agi=21,hit=1.7,r_nature=10,sta=22,str=18
280887|Demonheart Skullcap|7583601|4|60|4|1|256|87|0|0|R701.702.0|hit=1.1,int=18,r_nature=10,sp=22,sta=21
280898|Wildstalker's Helm|7699438|4|60|4|3|4|362|0|0|R701.702.0|agi=22,crit=1.07,int=20,r_nature=10,sta=21
280904|Helm of Glory|7699250|4|60|4|4|1|643|0|0|R701.702.0|crit=1.07,haste=10,r_nature=10,sta=21,str=30
280910|Greathelm of Glory|7699250|4|60|4|4|1|643|0|0|R701.702.0|def=11,exp=13,r_nature=10,sta=32,str=17
280918|Halo of Conviction|7699045|4|60|4|1|16|87|0|0|R701.702.0|heal=41,int=21,r_nature=10,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=15,sta=22
280924|Crown of Conviction|7699045|4|60|4|1|16|87|0|0|R701.702.0|hit=1.3,int=18,r_nature=10,sp=28,sta=21
280930|Justice Crown|7699056|4|60|4|4|2|643|0|0|R701.702.0|int=21,r_nature=10,sp=20,sta=18,str=22
280936|Justice Headpiece|7699056|4|60|4|4|2|643|0|0|R701.702.0|heal=41,int=21,r_nature=10,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=15,sta=22
280937|Justice Greathelm|7699056|4|60|4|4|2|643|0|0|R701.702.0|block=2,def=7,int=21,r_nature=10,sp=21,sta=28
280951|Spiritcaller Helmet|7672672|4|60|4|3|64|362|0|0|R701.702.0|heal=34,int=18,mp5=5,r_nature=10,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=17,sta=21
280957|Spiritcaller Crown|7672672|4|60|4|3|64|362|0|0|R701.702.0|exp=8,int=13,r_nature=10,sp=21,sta=22,str=21
280963|Spiritcaller Headdress|7672672|4|60|4|3|64|362|0|0|R701.702.0|hit=1,int=13,r_nature=10,sp=24,sta=22
280977|Grovekeeper Cover|7699561|4|60|4|2|1024|171|0|0|R701.702.0|heal=34,int=18,mp5=5,r_nature=10,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=17,sta=21
280986|Grovekeeper Headdress|7699561|4|60|4|2|1024|171|0|0|R701.702.0|def=11,dodge=1.08,r_nature=10,sta=25,str=19
280992|Grovekeeper Antlers|7699561|4|60|4|2|1024|171|0|0|R701.702.0|agi=15,int=20,r_nature=10,sta=21,str=22
280998|Grovekeeper Cowl|7699561|4|60|4|2|1024|171|0|0|R701.702.0|hit=1,int=21,r_nature=10,sp=19,spi=14,sta=24
281539|Bear Fur Cowl|133118|2|54|4|1|0|62|0|0|q1163.555.2.0|int=17,sta=17
282049|Deathmaw's Guise|133119|2|50|4|2|0|117|0|0|o504.1193.0|agi=16,crit=1,sta=6
282558|Firebird's Cowl|133130|3|53|4|1|0|67|0|0|o68.1205.0|int=7,mp5=6,sta=24
283545|Moonchaser's Headdress|133119|2|41|4|2|0|101|0|0|o404.1220.0|int=13,sp=15
284065|Crown of Maldazzar|133101|2|53|4|1|0|61|0|0|o559.1230.0|sp_shadow=24,sta=17
284086|Scarlet Executioner's Guise|133143|3|57|4|2|0|141|0|0|o559.1235.0|hit=1.5,spi=17,str=24
284199|Death Howl's Guise|133119|2|46|4|2|0|109|0|0|o509.1249.0|agi=16
284400|Foreman's Helm|133120|3|21|4|3|0|166|0|0|o30.1267.0|sta=9,str=8
284401|Sorrow's Shroud|133132|3|24|4|1|0|38|0|0|o30.1268.0|heal=16,mp5=3,sp=5,sta=11
287011|Guise of Battle|133121|3|40|4|3|0|222|0|0|w|agi=17,int=10,sta=12
287017|Chaplain's Mitre|133101|3|48|4|1|0|62|0|0|d1037.584.0|heal=26,spi=10,sta=22
287019|Defias Enforcer's Mask|133694|3|48|4|2|0|124|0|0|d1037.584.0|ap=30,exp=10,sta=20
]==]
ns.LOOT[2] = [==[
4112|Choker of the High Shaman|133291|2|39|4|0|0|0|0|0|q127.121.2.33|int=5,spi=8
4430|Ethereal Talisman|133290|2|38|4|0|0|0|0|0|q154.55.2.34|agi=4,sta=6,str=5
4614|Pendant of Myzrael|133294|2|30|4|0|0|0|0|0|o121.165.6;w|spi=6,sta=4
4743|Pulsating Crystalline Shard|134132|2|45|4|0|0|0|0|0|q169.33.0.30|spi=8,sta=8
6695|Stygian Bone Amulet|133291|3|29|4|0|0|0|0|0|d62.275.33|sp=5,sta=4
6723|Medal of Courage|133278|2|42|4|0|0|0|0|0|q147.121.2.30;q279.173.1.35|sta=9
7673|Talvash's Enhancing Necklace|133289|3|41|4|0|0|0|0|0|q345.173.1.37|int=1,sp=12,sta=10
7722|Triune Amulet|133276|3|39|4|0|0|0|0|0|d93.353.33|sp=8,spi=7,sta=7
7731|Ghostshard Talisman|133293|3|30|4|0|0|0|0|0|d93.350.33|ap=14,sta=9
7746|Explorers' League Commendation|133434|3|35|4|0|0|0|0|0|q356.93.1.28|spi=9,sta=9
7888|Jarkal's Enhancing Necklace|133289|3|41|4|0|0|0|0|0|q358.173.2.40|int=1,sp=12,sta=10
9243|Shriveled Heart|134338|2|41|4|0|0|0|0|0|d360.10.0|spi=-5,sta=13,str=-5
9641|Lifeblood Amulet|133289|3|45|4|0|0|0|0|0|d360.361.25|hp5=8,sta=14
10711|Dragon's Blood Necklace|133289|3|39|4|0|0|0|0|0|q298.93.2.33|bv=8,sta=12
10769|Glowing Eye of Mordresh|134335|3|36|4|0|0|0|0|0|d440.450.33|heal=20,int=8,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
10778|Necklace of Sanctuary|133280|2|55|4|0|0|0|0|0|q453.431.0.45|r_fire=10,r_shadow=10
10824|Amberglow Talisman|133294|3|39|4|0|0|0|0|0|q461.440.2.37;q462.440.1.39|agi=1,spi=10,sta=7
10829|Dragon's Eye|133279|3|51|4|0|0|0|0|0|d40.464.31|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=15
11196|Mindburst Medallion|133294|2|52|4|0|0|0|0|0|q468.68.1.40;q469.68.2.40|int=6,sp=6,spi=5
11755|Verek's Collar|133684|3|51|4|0|0|0|0|0|d471.487.12|def=3,dodge=1,sta=7,str=6
11933|Imperial Jewel|134131|3|55|4|0|0|0|0|0|d471.480.20|ap=32,sta=8
12059|Conqueror's Medallion|133278|3|53|4|0|0|0|0|0|q528.471.2.52|agi=5,spi=6,sta=11,str=10
12103|Star of Mystaria|133441|3|58|4|0|0|0|0|0|d532.533.19|hit=1.3,int=7,spi=7,sta=7
12929|Emberfury Talisman|133292|3|56|4|0|0|0|0|0|d538.561.20|crit=1,r_fire=7,sp=6,sta=8
13141|Tooth of Gnarr|133296|3|58|4|0|0|0|0|0|d538.548.25|heal=15,int=11,mp5=3,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=7
13177|Talisman of Evasion|133279|3|55|4|0|0|0|0|0|d538.545.17|agi=8,def=6,dodge=1
13212|Halycon's Spiked Collar|132503|3|55|4|0|0|0|0|0|d538.573.25|ap=20,sta=7
13473|Felstone Good Luck Charm|133444|2|50|4|0|0|0|0|0|q596.559.0.50|r_shadow=13
13811|Necklace of the Dawn|133438|2|55|4|0|0|0|0|0|q604.576.0.55|sta=15
13960|Heart of the Fiend|134335|3|56|4|0|0|0|0|0|d580.603.11|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10,sta=10
15200|Senior Sergeant's Insignia|134317|3|30|4|0|0|0|0|0|p8|spi=4,sta=9
15411|Mark of Fordring|133440|3|58|4|0|0|0|0|0|q628.559.0.52|ap=26,crit=1
15690|Kodobone Necklace|133296|2|36|4|0|0|0|0|0|q641.98.0.33|spi=4,sta=7
15704|Hunter's Insignia Medal|133278|2|55|4|0|0|0|0|0|q645.555.2.53|sta=15
15799|Heroic Commendation Medal|133278|2|53|4|0|0|0|0|0|q653.559.1.50;q653.559.2.50|spi=5,sta=12
15856|Archlight Talisman|133298|3|55|4|0|0|0|0|0|q662.576.0.50|int=10,sp=12,sta=8
16309|Drakefire Amulet|133444|3|55|4|0|0|0|0|0|q670.538.1.50;q671.538.2.55|r_fire=15,sta=10
16335|Senior Sergeant's Insignia|134317|3|58|4|0|0|0|0|0|p8|spi=7,sta=17
16623|Opaline Medallion|133295|2|52|4|0|0|0|0|0|q677.555.1.52|int=13,sta=3
17044|Will of the Martyr|133440|3|56|4|0|0|0|0|0|q700.532.0.55|ap=30,sta=10
17707|Gemshard Heart|135227|3|49|4|0|0|0|0|0|d710.711.27|heal=15,int=9,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=10
17772|Zealous Shadowshard Pendant|133293|2|39|4|0|0|0|0|0|q722.710.2.38;q722.710.1.38|ap=14,r_shadow=6
17773|Prodigious Shadowshard Pendant|133293|2|39|4|0|0|0|0|0|q722.710.2.38;q722.710.1.38|r_shadow=6,sp=9
18205|Eskhandar's Collar|132501|4|60|4|0|0|0|0|0|R701.702.25|ap=22,crit=1,sta=12
18317|Tempest Talisman|133290|3|53|4|0|0|0|0|0|d737.740.20|crit=1,heal=7,int=6,sp_arcane=2,sp_fire=2,sp_frost=2,sp_holy=2,sp_nature=2,sp_shadow=2,spi=6
18381|Evil Eye Pendant|133884|3|57|4|0|0|0|0|0|d737.750.19|agi=15,def=7
18397|Elder Magus Pendant|133294|3|56|4|0|0|0|0|0|d737.746.20|int=10,r_arcane=10,sp=7,spi=7
18404|Onyxia Tooth Pendant|133296|4|60|4|0|0|0|0|0|q756.287.2.60;q757.74.1.60|agi=7,crit=1,hit=1,r_fire=10,sta=8
18428|Senior Sergeant's Insignia|134317|3|45|4|0|0|0|0|0|p8|spi=6,sta=14
18442|Master Sergeant's Insignia|134311|3|30|4|0|0|0|0|0|p8|spi=4,sta=9
18443|Master Sergeant's Insignia|134311|3|58|4|0|0|0|0|0|p8|spi=7,sta=17
18444|Master Sergeant's Insignia|134311|3|45|4|0|0|0|0|0|p8|spi=6,sta=14
18691|Dark Advisor's Pendant|133293|3|56|4|0|0|0|0|0|d580.618.7|int=8,sp_shadow=20,sta=9
18723|Animated Chain Necklace|133288|3|57|4|0|0|0|0|0|d532.585.14|heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=7,sta=8
18728|Anastari Heirloom|133298|3|55|4|0|0|0|0|0|d532.602.20|sp_shadow=11,sta=15
19095|Frostwolf Legionnaire's Pendant|133303|3|55|4|0|0|0|0|0|v791.706.2;v792.117.2;p0|ap=18,sta=15
19096|Frostwolf Advisor's Pendant|133294|3|55|4|0|0|0|0|0|v791.706.2;v792.117.2;p0|int=10,mp5=4,sta=10
19097|Stormpike Soldier's Pendant|133302|3|55|4|0|0|0|0|0|v793.706.1;v794.117.1;p0|ap=18,sta=15
19098|Stormpike Sage's Pendant|133295|3|55|4|0|0|0|0|0|v793.706.1;v794.117.1;p0|int=10,mp5=4,sta=10
19159|Woven Ivy Necklace|134196|3|46|4|0|0|0|0|0|q804.404.2.46|agi=9,sta=10,str=6
19303|Darkmoon Necklace|133298|3|50|4|0|0|0|0|0|v814.79.0|int=6,mp5=6
19426|Orb of the Darkmoon|133303|4|60|4|0|0|0|0|0|q815.0.0.55|sp=22,spi=8,sta=11
19491|Amulet of the Darkmoon|133301|4|60|4|0|0|0|0|0|q816.0.0.55|agi=19,sta=10,str=10
19534|Scout's Medallion|133301|3|58|4|0|0|0|0|0|v818.60.2;p0|agi=15,sta=10
19535|Scout's Medallion|133301|3|48|4|0|0|0|0|0|v818.60.2;p0|agi=12,sta=8
19536|Scout's Medallion|133301|3|38|4|0|0|0|0|0|v818.60.2;p0|agi=11,sta=7
19537|Scout's Medallion|133301|3|28|4|0|0|0|0|0|v818.60.2;p0|agi=8,sta=5
19538|Sentinel's Medallion|133300|3|58|4|0|0|0|0|0|v819.12.1;p0|agi=15,sta=10
19539|Sentinel's Medallion|133300|3|48|4|0|0|0|0|0|v819.12.1;p0|agi=12,sta=8
19540|Sentinel's Medallion|133300|3|38|4|0|0|0|0|0|v819.12.1;p0|agi=11,sta=7
19541|Sentinel's Medallion|133300|3|28|4|0|0|0|0|0|v819.12.1;p0|agi=8,sta=5
20037|Arcane Crystal Pendant|134135|3|50|4|0|0|0|0|0|q826.0.0.50|int=6,sp=16
20442|Scout's Medallion|133301|3|18|4|0|0|0|0|0|v818.60.2;p0|agi=6,sta=2
20444|Sentinel's Medallion|133300|3|18|4|0|0|0|0|0|v819.12.1;p0|agi=6,sta=2
20645|Nature's Whisper|133288|2|55|4|0|0|0|0|0|q840.841.0.0|int=5,r_nature=8,sta=10
20649|Sunprism Pendant|133302|2|60|4|0|0|0|0|0|q843.841.0.60|agi=12,sta=7
22149|Beads of Ogre Mojo|133280|3|58|4|0|0|0|0|0|q852.737.0.58|int=12,sp=13,sta=7
22150|Beads of Ogre Might|133280|3|58|4|0|0|0|0|0|q852.737.0.58|ap=24,hit=1,sta=7
22327|Amulet of the Redeemed|133295|3|58|4|0|0|0|0|0|d532.855.0|heal=15,int=10,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=8,sta=9
22340|Pendant of Celerity|133291|3|59|4|0|0|0|0|0|d538.856.25|agi=10,hit=1,r_frost=10
22403|Nacreous Shell Necklace|133297|3|56|4|0|0|0|0|0|d532.588.10|hit=1,int=8,sp=9,sta=7
259892|Feardred's Cleansed Amulet|133282|2|47|4|0|0|0|0|0|q878.753.0.0|sp=9,spi=8
260171|Timbermaw Prayer Beads|133280|2|47|4|0|0|0|0|0|q879.753.0.0|agi=10,spi=5
267090|Semblance of Twilight|133854|2|39|4|0|0|0|0|0|q895.896.2.38|bv=8,sta=8
270095|Medal of Valor|133290|2|42|4|0|0|0|0|0|q279.173.1.35|ap=12,mp5=2
270126|Conqueror's Pendant|133290|3|53|4|0|0|0|0|0|q528.471.2.52|int=7,sp=13,spi=5,sta=7
270227|Ephemeral Choker|466975|3|13|4|0|0|0|0|0|d901.902.0|spi=5
271917|Seal of the Expedition|133295|3|58|4|0|0|0|0|0|r922.6.1|int=10,sta=15
271918|Seal of the Expedition|133295|3|48|4|0|0|0|0|0|r922.6.1|int=9,sta=13
271919|Seal of the Expedition|133295|3|38|4|0|0|0|0|0|r922.6.1|int=7,sta=11
271920|Seal of the Expedition|133295|3|28|4|0|0|0|0|0|r922.6.1|int=5,sta=8
272072|Darkspear Warding Pendant|133295|3|58|4|0|0|0|0|0|v924.60.2;r923.6.2|int=10,sta=15
272073|Darkspear Warding Pendant|133295|3|48|4|0|0|0|0|0|v924.60.2;r923.6.2|int=9,sta=13
272074|Darkspear Warding Pendant|133295|3|38|4|0|0|0|0|0|v924.60.2;r923.6.2|int=7,sta=11
272075|Darkspear Warding Pendant|133295|3|28|4|0|0|0|0|0|v924.60.2;r923.6.2|int=5,sta=8
272184|Amulet of Vengeance|133292|2|38|4|0|0|0|0|0|q926.921.0.0|sta=7,str=6
272185|Amulet of Forgiveness|133293|2|38|4|0|0|0|0|0|q926.921.0.0|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=7
273049|Archmagister's Faceted Pendant|466975|3|30|4|0|0|0|0|0|d934.941.0|ap=12,int=6
273088|Snake Eye Kaleidoscope|133884|3|17|4|0|0|0|0|0|d196.222.0|agi=1,int=1,r_arcane=1,r_fire=1,r_frost=1,r_nature=1,r_shadow=1,spi=1,sta=1,str=1
273457|Sorcerer Collar|133294|3|17|4|0|0|0|0|0|d25.199.0|int=2,spi=2
274068|Thermaplugg Medal of Honor|133278|3|29|4|0|0|0|0|0|d370.373.0|ap=10,spi=6,sta=6
274384|Illegible Dogtags|133308|2|53|4|0|0|0|0|0|q951.890.0.0|int=4,sp=13,sta=5
274385|Abomination Chain|132507|3|37|4|0|0|0|0|0|d440.451.0|ap=6,def=3,sta=10
274749|Souvenir Sea Shell|133297|3|30|4|0|0|0|0|0|v976.121.0;r975.6.0|hp5=5,sta=10
274955|Clobrok's Block Rock|454063|2|37|4|0|0|0|0|0|q985.982.2.0|bv=10,str=7
274968|Premier Senior Sergeant's Insignia|134317|3|55|4|0|0|0|0|0|p0|spi=7,sta=16
274969|Premier Master Sergeant's Insignia|134311|3|55|4|0|0|0|0|0|p0|spi=7,sta=16
275004|Chain of the Corruptor|133306|3|41|4|0|0|0|0|0|d896.991.0|agi=4,sp=5,sta=12
275736|Horn of Ve'han|134229|3|56|4|0|0|0|0|0|q1013.890.0.0|def=5,hit=1.3,sta=10
275838|Dirtwalker Pendant|133296|2|53|4|0|0|0|0|0|q1021.890.0.0|spi=6,str=11
276740|Sentimental Locket|133300|3|49|4|0|0|0|0|0|d1037.1040.0|hit=1,r_shadow=9,str=7
276900|Denric's Dog Tags|133309|2|49|4|0|0|0|0|0|q1046.934.1.0|int=10,sta=6
277202|Artifact Seeker's Pendant|458247|3|53|4|0|0|0|0|0|q1048.0.0.0|agi=8,sta=14,str=9
277981|Souvenir Ogre Tooth|4632778|2|39|4|0|0|0|0|0|q1068.121.2.0;q1069.121.1.0|agi=5,sta=8
278271|Seed of Unreason|133288|4|60|4|0|0|0|0|0|R732.928.0|ap=36,crit=1,int=9
278298|Skywarden Pendant|133309|4|60|4|0|0|0|0|0|R732.734.0|agi=13,crit=0.5,hit=1,sta=6
278323|Great Bear's Mark|133291|4|60|4|0|0|0|0|0|R732.1072.0|def=5,exp=10,sta=16,str=12
278453|Whisperchain Amulet|133291|4|60|4|0|0|0|0|0|R732.1076.0|crit=1,heal=24,r_shadow=10,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=13
278475|Gorget of Remorse|133299|4|60|4|0|0|0|0|0|R732.894.0|exp=11,hit=0.5,spi=-5,sta=14,str=17
278495|King's Covenant|133277|4|60|4|0|0|0|0|0|R732.1078.0|hit=1.1,int=6,sp=27
278538|Oath of Elune|133298|4|60|4|0|0|0|0|0|R732.1071.0|def=5,dodge=1,sta=18,str=8
278546|Shockseed Amulet|133303|4|60|4|0|0|0|0|0|R732.734.0|crit=1,sp=15,sta=13
278913|Umbrinoth's Heart|134338|4|60|4|0|0|0|0|0|R735.1081.0|heal=40,int=10,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=11,sta=12
278933|Riptide Pendant|133318|4|60|4|0|0|0|0|0|R735.1084.0|crit=1,r_frost=7,sta=10,str=17
278980|Hunter's Trophy|133293|4|60|4|0|0|0|0|0|R735.899.0|agi=12,hit=1.6,sta=11
279498|Locket of Forbidden Love|133292|4|60|4|0|0|0|0|0|R735.1079.0|agi=10,crit=1.5,exp=10,sta=10
279833|Courier's Clasp|133302|3|50|4|0|0|0|0|0|q1089.74.1.0;q1090.1037.2.48|int=10,sp=8,spi=7
279837|Fallen Guard's Pendant|133335|2|31|4|0|0|0|0|0|q1095.66.1.30|r_arcane=7,str=3
279850|Curio-Adorned Necklace|133291|3|39|4|0|0|0|0|0|q1099.896.1.38|int=9,sp=5,spi=7
279859|Indoctrinated Choker|133298|2|41|4|0|0|0|0|0|q1100.896.2.39|ap=8,spi=6,sta=5
279863|Black Horn Necklace|133296|3|38|4|0|0|0|0|0|d896.1101.0|sta=8,str=5,heal=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
279870|Tarnished Locket|133295|2|19|4|0|0|0|0|0|q1105.0.1.15|sta=6,str=-3
279893|Nama's Cherished Necklace|1535080|2|52|4|0|0|0|0|0|q1116.658.0.47|ap=12,sta=9
280009|Titanosaur Scale Pendant|133309|3|58|4|0|0|0|0|0|d1122.1127.0|r_arcane=4,r_fire=4,r_frost=4,r_nature=4,r_shadow=4,spi=8,sta=10
281281|Frost's Whisper Pendant|133303|2|55|4|0|0|0|0|0|q1154.890.0.0|r_frost=10,sp=12
281286|High Order Pendant|133323|2|52|4|0|0|0|0|0|q1155.576.1.0|int=11,sp=7
281287|Windshaper Pendant|133322|2|52|4|0|0|0|0|0|q1156.576.2.0|sta=6,str=11
281302|Whelpscale Necklace|133280|2|39|4|0|0|0|0|0|q1159.189.0.0|spi=7,str=7
281321|Giantstone Medallion|133302|3|27|4|0|0|0|0|0|q1162.20.1.0|spi=10
281598|Rusthowl's Worn Collar|132501|2|52|4|0|0|0|0|0|o890.1165.0|sta=12
281636|Museum Keeper's Chain|454054|3|53|4|0|0|0|0|0|q1048.0.0.0|int=10,sp=11,sta=10
281657|Corrupted Riverglades Pendant|133298|3|36|4|0|0|0|0|0|o982.1170.0|agi=9,spi=6,str=6
282019|Braided Seer Stones|133306|2|51|4|0|0|0|0|0|o431.1186.0|sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=10
284067|Rusted Family Memento|133290|2|49|4|0|0|0|0|0|o559.1232.0|crit=0.5,spi=10
284097|Everstaring Abomination Eye|133884|3|55|4|0|0|0|0|0|o559.1237.0|hit=1,spi=6,sta=13
284708|Demonstrike Emblem|133292|2|37|4|0|0|0|0|0|o98.1272.0|agi=6,ap=8
285095|Twitching Eye|133884|2|35|4|0|0|0|0|0|o189.1284.0|sta=6
285331|Mark of the Pack Leader|133291|3|20|4|0|0|0|0|0|o60.1294.0|int=5,str=5
286614|Gruff's Tough Tongue|4639595|3|54|4|0|0|0|0|0|o512.1319.0|int=7,sp_nature=12,spi=13
286984|Mark of the Marsh|133296|3|28|4|0|0|0|0|0|w|agi=8,str=5
286995|Guardian's Emblem|135733|3|28|4|0|0|0|0|0|d934.584.0|sp=6,sta=8
287024|Mark of Captivity|133438|3|47|4|0|0|0|0|0|d1037.584.0|ap=15,def=5,sta=11
287035|Demon Worshipper's Necklace|133294|3|54|4|0|0|0|0|0|w|int=13,sp=11
]==]
ns.LOOT[3] = [==[
2913|Silk Mantle of Gamn|135036|2|25|4|1|0|31|0|0|q71.20.1.25|int=6,spi=4
3324|Ghostly Mantle|135040|2|22|4|1|0|30|0|0|q87.25.2.18|heal=6,sp_arcane=2,sp_fire=2,sp_frost=2,sp_holy=2,sp_nature=2,sp_shadow=2,spi=6
3560|Mantle of Honor|135036|2|30|4|1|0|35|0|0|q103.24.1.20|int=7,spi=7
3748|Feline Mantle|135036|3|23|4|1|0|34|0|0|d25.112.50|agi=2,int=8,sp=4
3765|Brigand's Pauldrons|135034|2|35|4|3|0|173|0|0|q120.55.2.29|sta=8,str=8
4123|Frost Metal Pauldrons|135038|2|32|4|3|0|164|0|0|q137.121.1.30|sta=11
4140|Palm Frond Mantle|135037|2|30|4|1|0|34|0|0|q140.121.1.30|int=7,spi=6
4197|Berylline Pads|135036|3|31|4|1|0|39|0|0|q151.62.1.29;q152.62.2.29|int=10,sp=7,sta=5
4443|Grim Pauldrons|135038|2|31|4|3|0|162|0|0|q47.48.2.27|spi=7,str=7
5254|Rugged Spaulders|135039|3|17|4|2|0|67|0|0|d25.199.100|barmor=20,r_arcane=2,r_fire=2,r_frost=2,r_nature=2,r_shadow=2
5274|Rose Mantle|135040|2|22|4|1|0|30|0|0|q200.18.1.20|int=5,sp=5
5404|Serpent's Shoulders|135039|3|18|4|2|0|68|0|0|d196.222.33|agi=5,spi=7
5820|Faerie Mantle|135036|2|27|4|1|0|33|0|0|q239.12.1.26|int=6,spi=6
6189|Durable Chain Shoulders|135036|2|19|4|3|0|135|0|0|q37.36.1.17|sta=6
6461|Slime-encrusted Pads|135036|3|20|4|1|0|32|0|0|d196.253.33|hp5=10,mp5=3
6664|Voodoo Mantle|135036|2|21|4|1|0|30|0|0|q262.30.2.20|spi=5,sta=4
6685|Death Speaker Mantle|135040|3|27|4|1|0|37|0|0|d62.63.33|int=11,sp=6
6697|Batwing Mantle|135036|3|29|4|1|0|38|0|0|d62.275.33|agi=3,int=11,sp=6
6747|Enforcer Pauldrons|135034|2|35|4|3|0|173|0|0|q288.98.2.25|sta=8,str=8
6792|Sanguine Pauldrons|135060|2|35|4|3|0|173|0|0|q294.98.1.30|spi=8,str=8
7684|Bloodmage Mantle|135036|3|30|4|1|0|38|0|0|d93.347.50|hp5=9,int=9,sp=9
7712|Mantle of Doan|135036|2|34|4|1|0|39|0|0|d93.351.25|int=6,sp=7,spi=8
7718|Herod's Shoulder|135032|3|37|4|3|0|196|0|0|d93.352.25|ap=12,sta=15
7750|Mantle of Woe|135054|2|30|4|1|0|35|0|0|q166.93.2.25|barmor=33,int=8,sp=3
9411|Rockshard Pauldrons|135033|3|41|4|3|0|209|0|0|d173.366.50|int=13,sp=12,spi=6,str=3
9476|Big Bad Pauldrons|135032|3|45|4|4|0|396|0|0|d360.379.20|hp5=12,sta=12,str=12
9531|Gemshale Pauldrons|135054|2|43|4|4|0|347|0|0|q383.360.0.40|int=8,sta=10,str=5
9536|Fairywing Mantle|135033|2|27|4|1|0|33|0|0|q385.370.0.24|int=6,sp=4,sta=1
9647|Failed Flying Experiment|135056|2|43|4|2|0|96|0|0|q405.397.0.40|agi=10,str=10
10657|Talbar Mantle|135040|2|21|4|1|0|30|0|0|q429.60.2.15;q429.60.1.15|int=4,mp5=1,sta=2
10745|Kaylari Shoulders|135049|2|45|4|2|0|99|0|0|q444.442.1.40|sta=10,str=11
10774|Fleshhide Shoulders|135059|3|37|4|2|0|95|0|0|d440.451.50|agi=6,sta=15,str=5
10783|Atal'ai Spaulders|135049|3|47|4|2|0|113|0|0|d40.454.7|barmor=80
11310|Flameseer Mantle|135036|3|42|4|1|0|51|0|0|d173.367.25|sp_fire=14,spi=10
11502|Loreskin Shoulders|135055|2|41|4|2|0|93|0|0|q398.48.2.38|spi=9,str=10
11624|Kentic Amice|135056|3|48|4|1|0|56|0|0|d471.473.25|int=13,sp=14,spi=6,sta=6
11632|Earthslag Shoulders|135057|3|47|4|4|0|410|0|0|d471.474.25|int=8,sp=11,sta=8,str=13
11685|Splinthide Shoulders|135044|3|50|4|2|0|118|0|0|d471.479.25|int=10,sp=9,sta=10,str=11
11722|Dregmetal Spaulders|135061|3|50|4|3|0|246|0|0|d471.481.25|int=17,spi=9,sta=6,str=8
11782|Boreal Mantle|135033|3|52|4|1|0|61|0|0|d471.489.25|int=8,sp_frost=27,sta=5
11842|Lead Surveyor's Mantle|135046|3|50|4|3|0|246|0|0|d471.495.25|int=14,sp=15,spi=9
11871|Snarkshaw Spaulders|135046|2|50|4|2|0|106|0|0|q506.507.1.50;q506.287.2.50|sta=11,str=12
11874|Clouddrift Mantle|135061|2|51|4|2|0|109|0|0|q508.509.1.49|agi=12,str=12
11884|Moonlit Amice|135033|2|30|4|1|0|34|0|0|q417.98.1.30|sp=7,sta=7
11889|Bark Iron Pauldrons|135059|2|47|4|4|0|360|0|0|q513.514.1.47|agi=5,spi=8,str=11
11916|Shizzle's Muzzle|135056|2|50|4|2|0|108|0|0|q519.512.0.49|spi=12,sta=6,str=6
11963|Penance Spaulders|135056|2|48|4|2|0|104|0|0|q501.471.0.48|agi=8,spi=9,sta=8
12082|Wyrmhide Spaulders|135047|2|53|4|2|0|113|0|0|q530.471.0.52|ap=12,hit=1.5
12109|Azure Moon Amice|135033|2|53|4|1|0|56|0|0|q534.471.2.52|int=15,sp=9
12557|Ebonsteel Spaulders|135056|3|54|4|4|0|463|0|0|d471.544.25|agi=9,barmor=90,sta=16,str=8
12927|Truestrike Shoulders|135041|3|56|4|2|0|129|0|0|d538.561.20|ap=24,hit=1.5,sta=10
13166|Slamshot Shoulders|135054|3|55|4|4|0|470|0|0|d538.564.17|ap=20,hit=0.5,sta=21
13185|Sunderseer Mantle|135033|3|56|4|1|0|65|0|0|d538.569.33|int=17,sp=8,spi=11,sta=4
13257|Demonic Runed Spaulders|135038|3|54|4|2|0|126|0|0|d538.552.17|int=14,sta=12,str=12
13358|Wyrmtongue Shoulders|135055|3|58|4|2|0|132|0|0|d532.533.19|agi=23,sta=10
13374|Soulstealer Mantle|135033|3|57|4|1|0|64|0|0|d532.585.14|hit=1,int=22
13405|Wailing Nightbane Pauldrons|135056|3|53|4|4|0|448|0|0|d532.595.20|def=3,r_shadow=6,sta=14,str=14
13533|Acid-etched Pauldrons|135049|3|56|4|4|0|478|0|0|d532.601.20|def=5,r_nature=20,sta=10
13538|Windshrieker Pauldrons|135044|3|55|4|3|0|266|0|0|d532.602.20|ap=22,int=7,r_arcane=20
13955|Stoneform Shoulders|135056|3|56|4|4|0|478|0|0|d580.603.11|barmor=180,def=7
13961|Halycon's Muzzle|135055|3|55|4|2|0|127|0|0|q606.538.2.55;q607.538.1.55|int=19,r_arcane=5,sp=15
14503|Death's Clutch|135056|3|58|4|2|0|131|0|0|d580.581.16|agi=10,hit=0.6,int=10,sta=10,str=10
14538|Deadwalker Mantle|135033|3|57|4|1|0|66|0|0|d580.615.14|int=11,sp_shadow=17,sta=19
14548|Royal Cap Spaulders|135042|3|57|4|3|0|274|0|0|d580.616.14|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=13,sta=15
14633|Necropile Mantle|135033|3|56|4|1|0|65|0|0|d580.619.4|int=11,sp=9,spi=9,sta=17
15457|Desert Shoulders|135036|2|24|4|1|0|31|0|0|q633.281.2.24|int=5,spi=5
15698|Wrangling Spaulders|135045|2|33|4|3|0|167|0|0|q643.98.0.30|agi=2,sta=6,str=8
15784|Crystal Breeze Mantle|135033|2|54|4|1|0|57|0|0|q649.555.0.52|spi=13,sta=12
15792|Plow Wood Spaulders|135049|2|53|4|2|0|113|0|0|q651.555.1.53|int=15,spi=6,sta=6
15812|Orchid Amice|135033|2|53|4|1|0|54|0|0|q655.559.0.53|int=15,spi=3,sta=4,str=4
15822|Shadowskin Spaulders|135055|2|50|4|2|0|108|0|0|q657.658.0.50|agi=18
16415|Lieutenant Commander's Silk Spaulders|135033|3|58|4|1|128|67|0|0|p14|int=15,sp=12,sta=16
16420|Lieutenant Commander's Leather Spaulders|135056|3|58|4|2|8|132|0|0|p14|agi=7,ap=12,sta=23
16423|Lieutenant Commander's Dragonhide Epaulets|135054|3|58|4|2|1024|132|0|0|p14|agi=10,int=6,sp=8,spi=10,sta=10,str=10
16427|Lieutenant Commander's Chain Pauldrons|135049|3|58|4|3|4|278|0|0|p14|agi=10,ap=12,sta=20
16432|Lieutenant Commander's Plate Pauldrons|135051|3|58|4|4|1|493|0|0|p14|agi=6,sta=23,str=7
16436|Lieutenant Commander's Lamellar Shoulders|135059|3|58|4|4|2|493|0|0|p14|agi=12,int=7,spi=5,sta=12,str=12
16501|Champion's Dragonhide Spaulders|135038|3|58|4|2|1024|132|0|0|p14|agi=10,int=6,sp=8,spi=10,sta=10,str=10
16516|Champion's Plate Pauldrons|135042|3|58|4|4|1|493|0|0|p14|agi=6,sta=23,str=7
16524|Champion's Mail Shoulders|135035|3|58|4|3|64|278|0|0|p14|agi=5,int=15,sp=6,sta=16,str=5
16528|Champion's Chain Pauldrons|135032|3|58|4|3|4|278|0|0|p14|agi=10,ap=12,sta=20
16669|Pauldrons of Elements|135060|3|58|4|3|0|266|0|0|d538.562.20|int=15,spi=6,sta=14,str=5
16679|Beaststalker's Mantle|135041|3|56|4|3|0|266|0|0|d538.563.14|agi=11,int=7,spi=7,sta=17
16689|Magister's Mantle|135054|3|58|4|1|0|64|0|0|d580.581.16|int=22,sp=8,sta=6
16695|Devout Mantle|135033|3|56|4|1|0|64|0|0|d538.547.20|heal=11,int=21,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=9,sta=4
16701|Dreadmist Mantle|133732|3|57|4|1|0|64|0|0|d580.616.14|int=15,sp=11,sta=14
16708|Shadowcraft Spaulders|135038|3|56|4|2|0|127|0|0|d532.588.10|agi=22,hit=0.2,sta=9
16718|Wildheart Spaulders|135032|3|56|4|2|0|127|0|0|d538.571.25|heal=20,int=18,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=9
16729|Lightforge Spaulders|135041|3|58|4|4|0|470|0|0|d538.553.19|agi=5,hit=0.9,int=10,sta=15,str=9
16733|Spaulders of Valor|135061|3|58|4|4|0|470|0|0|d538.546.21|agi=9,def=4,sta=17,str=11
16739|Rugwood Mantle|135038|2|44|4|2|0|96|0|0|q680.400.0.44|int=11,sp=7,spi=4
16793|Arcmetal Shoulders|135047|2|33|4|3|0|167|0|0|q684.98.0.30|agi=9,sta=5
16995|Duskwing Mantle|135050|2|56|4|2|0|115|0|0|q693.576.2.56|agi=17,sta=6
17047|Luminescent Amice|135040|2|25|4|1|0|32|0|0|q237.12.1.20|int=4,spi=2,sta=6
17569|Lieutenant Commander's Dreadweave Mantle|135054|3|58|4|1|256|67|0|0|p14|int=15,sp=12,sta=16
17573|Champion's Dreadweave Shoulders|135032|3|58|4|1|256|67|0|0|p14|int=15,sp=12,sta=16
17601|Lieutenant Commander's Satin Amice|135033|3|58|4|1|16|67|0|0|p14|int=15,sp=12,sta=16
17695|Chestnut Mantle|135040|2|23|4|1|0|31|0|0|q708.5.2.17|sp=5,sta=3
17732|Rotgrip Mantle|135036|3|48|4|1|0|57|0|0|d710.713.33|int=18,sp=13
17749|Phytoskin Spaulders|135037|3|46|4|2|0|111|0|0|d710.718.25|agi=15,r_nature=10,sta=9
17779|Hulkstone Pauldrons|135054|2|44|4|4|0|354|0|0|q724.710.0.41|block=1,sta=13
18320|Demondash Spaulders|135054|3|53|4|3|0|258|0|0|d737.739.0|agi=14,sta=14,str=9
18374|Flamescarred Shoulders|135055|3|57|4|2|0|131|0|0|d737.746.20|agi=12,r_fire=10,sta=10,str=11
18384|Bile-etched Spaulders|135048|3|57|4|4|0|485|0|0|d737.750.19|def=7,int=9,sta=10,str=17
18493|Bulky Iron Spaulders|135057|3|55|4|4|0|470|0|0|d737.761.8|def=7,spi=5,sta=12,str=15
18494|Denwatcher's Shoulders|135046|3|55|4|3|0|266|0|0|d737.761.8|int=10,sp=18,spi=10,sta=10
18528|Cyclone Spaulders|135057|3|56|4|2|0|129|0|0|d737.772.0|int=11,sp=14,spi=9,sta=11
18681|Burial Shawl|135036|3|56|4|1|0|65|0|0|d580.619.4|int=16,sp=20,sta=4
18686|Bone Golem Shoulders|135034|3|57|4|3|0|274|0|0|d580.615.14|agi=19,int=12,sta=9
18720|Shroud of the Nathrezim|135054|3|58|4|1|0|67|0|0|d532.533.19|crit=1,int=16,sp=7,spi=8
18757|Diabolic Mantle|135056|3|58|4|1|0|66|0|0|d737.780.25|mp5=5,sp_fire=17,sta=16
19037|Emerald Peak Spaulders|135057|2|43|4|4|0|347|0|0|q787.397.2.39|agi=6,sta=10,str=7
19507|Inquisitor's Shawl|135058|3|37|4|1|0|46|0|0|d93.817.33|heal=22,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
20055|Highlander's Chain Pauldrons|135032|4|60|4|3|0|312|0|0|v828.33.1;r827.8.1;p0|agi=20,int=17,sta=18
20056|Highlander's Mail Pauldrons|135050|4|60|4|3|0|312|0|0|v828.33.1;r827.8.1;p0|agi=10,int=17,mp5=4,sta=18,str=11
20057|Highlander's Plate Spaulders|135032|4|60|4|4|0|553|0|0|v828.33.1;r827.8.1;p0|agi=17,sta=20,str=18
20058|Highlander's Lamellar Spaulders|135032|4|60|4|4|0|553|0|0|v828.33.1;r827.8.1;p0|agi=17,int=10,sta=15,str=18
20059|Highlander's Leather Shoulders|135055|4|60|4|2|0|148|0|0|v828.33.1;r827.8.1;p0|agi=18,ap=30,barmor=110,sta=17
20060|Highlander's Lizardhide Shoulders|135055|4|60|4|2|0|148|0|0|v828.33.1;r827.8.1;p0|agi=12,ap=30,barmor=110,int=12,sta=17
20061|Highlander's Epaulets|135055|4|60|4|1|0|75|0|0|v828.33.1;r827.8.1;p0|barmor=110,int=17,mp5=4,sp=12,sta=18
20158|Defiler's Chain Pauldrons|135032|4|60|4|3|0|312|0|0|v830.33.2;r829.8.2;p0|agi=20,int=17,sta=18
20175|Defiler's Lizardhide Shoulders|135055|4|60|4|2|0|148|0|0|v830.33.2;r829.8.2;p0|agi=12,ap=30,barmor=110,int=12,sta=17
20176|Defiler's Epaulets|135055|4|60|4|1|0|75|0|0|v830.33.2;r829.8.2;p0|barmor=110,int=17,mp5=4,sp=12,sta=18
20184|Defiler's Lamellar Spaulders|135032|4|60|4|4|0|553|0|0|r829.8.2;p0|agi=17,int=10,sta=15,str=18
20194|Defiler's Leather Shoulders|135055|4|60|4|2|0|148|0|0|v830.33.2;r829.8.2;p0|agi=18,ap=30,barmor=110,sta=17
20203|Defiler's Mail Pauldrons|135050|4|60|4|3|0|312|0|0|v830.33.2;r829.8.2;p0|agi=10,int=17,mp5=4,sta=18,str=11
20212|Defiler's Plate Spaulders|135032|4|60|4|4|0|553|0|0|v830.33.2;r829.8.2;p0|agi=17,sta=20,str=18
20517|Razorsteel Shoulders|135047|3|50|4|4|0|410|0|0|q832.0.0.50|hit=1,sta=10,str=10
22212|Golem Fitted Pauldrons|135047|3|51|4|3|0|250|0|0|d471.484.33|agi=13,int=6,sta=17
22234|Mantle of Lost Hope|135040|3|48|4|1|0|57|0|0|d471.474.25|heal=26,int=11,mp5=4,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=5
22241|Dark Warder's Pauldrons|135038|3|52|4|2|0|122|0|0|d471.489.25|agi=17,sta=7,str=11
22305|Ironweave Mantle|135036|3|56|4|1|400|65|0|0|d471.859.0|barmor=90,int=11,sp=9,sta=17
22405|Mantle of the Scarlet Crusade|135033|3|56|4|1|0|65|0|0|d532.588.10|heal=20,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=11
22412|Thuzadin Mantle|135033|3|58|4|1|0|67|0|0|d532.583.20|int=18,sp=15,sta=11
226778|Feralheart Spaulders|135032|3|60|4|2|1024|136|0|0|v865.287.2;v866.161.1|hit=1,int=12,sp=19,sta=11
226785|Feralheart Mantle|135032|3|60|4|2|1024|136|0|0|v865.287.2;v866.161.1|heal=22,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=12
226790|Feralheart Epaulets|135032|3|60|4|2|1024|136|0|0|v865.287.2;v866.161.1|agi=10,crit=0.5,int=11,sta=11,str=10
226798|Feralheart Pauldrons|135032|3|60|4|2|1024|136|0|0|v865.287.2;v866.161.1|agi=8,barmor=50,def=5,sta=18,str=12
226826|Darkmantle Spaulders|135038|3|60|4|2|8|136|0|0|v865.287.2;v866.161.1|agi=23,hit=0.6,sta=10
226858|Spaulders of Heroism|135061|3|60|4|4|1|507|0|0|v865.287.2;v866.161.1|agi=12,sta=19,str=12
226867|Pauldrons of Heroism|135061|3|60|4|4|1|507|0|0|v865.287.2;v866.161.1|agi=10,def=5,sta=18,str=12
226884|Beastmaster's Mantle|135041|3|60|4|3|4|286|0|0|v865.287.2;v866.161.1|agi=13,int=12,sta=18
226912|Deathmist Mantle|133732|3|60|4|1|256|69|0|0|v865.287.2;v866.161.1|int=16,sp=12,sta=13
226936|Sorcerer's Mantle|135054|3|60|4|1|128|69|0|0|v865.287.2;v866.161.1|crit=1,int=16,sp=7,sta=11
226951|Virtuous Mantle|135033|3|60|4|1|16|69|0|0|v865.287.2;v866.161.1|heal=22,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=12
226955|Virtuous Epaulets|135033|3|60|4|1|16|69|0|0|v865.287.2;v866.161.1|hit=1,int=12,sp=19,sta=11
226969|Soulforge Spaulders|135041|3|60|4|4|2|507|0|0|v865.287.2;v866.161.1|exp=10,int=11,sp=8,sta=11,str=10
226979|Soulforge Epaulets|135041|3|60|4|4|2|507|0|0|v865.287.2;v866.161.1|heal=22,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=12
226987|Soulforge Pauldrons|135041|3|60|4|4|2|507|0|0|v865.287.2;v866.161.1|block=1,def=5,int=12,sp=9,sta=18
227003|Pauldrons of The Five Thunders|135060|3|60|4|3|64|286|0|0|v865.287.2;v866.161.1|hit=1,int=12,sp=19,sta=11
227011|Mantle of The Five Thunders|135060|3|60|4|3|64|286|0|0|v865.287.2;v866.161.1|heal=22,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=12
227019|Spaulders of The Five Thunders|135060|3|60|4|3|64|286|0|0|v865.287.2;v866.161.1|exp=10,int=11,sp=8,sta=11,str=10
250576|Officer's Pauldrons|135044|3|42|4|4|0|375|0|0|c420.0|agi=8,sta=10,str=13
250577|Sentinel's Pauldrons|135043|3|42|4|4|0|375|0|0|c420.0|def=10,sta=13,str=8
250578|Warder's Pauldrons|135034|3|42|4|4|0|375|0|0|c420.0|def=10,sp=9,sta=13
250579|Prefect's Pauldrons|135051|3|42|4|4|0|375|0|0|c420.0|heal=29,int=10,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=8
250580|Justicar's Pauldrons|135053|3|42|4|4|0|375|0|0|c420.0|sp=16,sta=10,str=8
252534|Prowler's Leather Shoulders|135048|3|42|4|2|0|104|0|0|c874.0|agi=9,int=6,sta=7,str=11
252535|Skulker's Leather Shoulder|2357691|3|42|4|2|0|104|0|0|c874.0|agi=11,spi=6,sta=7,str=9
252536|Warden's Leather Shoulders|135037|3|42|4|2|0|104|0|0|c874.0|agi=7,barmor=65,sta=11,str=9
252537|Skycaller's Leather Shoulders|135056|3|42|4|2|0|104|0|0|c874.0|int=9,sp=13,spi=6,sta=7
252538|Mender's Leather Shoulders|135048|3|42|4|2|0|104|0|0|c874.0|heal=24,int=9,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=7,sta=6
252566|Stalker's Mail Shoulders|135049|3|42|4|3|0|213|0|0|c874.0|agi=11,int=7,spi=6,sta=9
252567|Skycaller's Mail Shoulders|135043|3|42|4|3|0|213|0|0|c874.0|int=9,sp=13,spi=6,sta=7
252568|Skirmisher's Mail Shoulders|135054|3|42|4|3|0|213|0|0|c874.0|int=6,sp=10,sta=7,str=11
252569|Mender's Mail Shoulders|135039|3|42|4|3|0|213|0|0|c874.0|heal=24,int=9,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=7,sta=6
254049|Nethergeld Shoulders|135053|3|42|4|1|0|51|0|0|c323.0|heal=26,int=8,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=6,sta=8
254051|Netherfroth Shoulders|135033|3|42|4|1|0|51|0|0|c323.0|int=8,sp_frost=17,spi=6,sta=8
254053|Netherflame Shoulders|135054|3|42|4|1|0|51|0|0|c323.0|int=8,sp_fire=17,spi=6,sta=8
254055|Netherpearl Shoulders|135056|3|42|4|1|0|51|0|0|c323.0|int=8,sp_shadow=17,spi=6,sta=8
254057|Nethershine Shoulders|135040|3|42|4|1|0|51|0|0|c323.0|int=8,sp_arcane=17,spi=6,sta=8
254059|Netherlight Shoulders|135036|3|42|4|1|0|51|0|0|c323.0|int=8,sp_holy=17,spi=6,sta=8
260169|Amice of Sorrow|135040|2|47|4|1|0|51|0|0|q879.753.0.0|int=14,sp=9
270023|Tanned Shoulderpads|135058|2|22|4|2|0|67|0|0|q87.25.2.18|int=6,str=3
270024|Bronzed Shoulderguards|135058|2|22|4|3|0|142|0|0|q87.25.2.18|spi=5,sta=4
270098|Dank Shoulderpads|135032|2|43|4|2|0|96|0|0|q383.360.0.40|agi=4,sta=13
271811|Clacking Carapace Spaulders|135060|3|38|4|3|0|199|0|0|q920.921.0.0|agi=7,ap=8,sta=14
271953|Theramore Shoulderpads|135033|4|60|4|1|0|75|0|0|r922.8.1|int=27,sp=12,sta=15
271954|Theramore Shoulders|135055|4|60|4|2|0|148|0|0|r922.8.1|int=27,sp=12,sta=15
271955|Theramore Pauldrons|135037|4|60|4|2|0|148|0|0|r922.8.1|agi=27,crit=1,sta=12
271956|Theramore Epaulets|135043|4|60|4|3|0|312|0|0|r922.8.1|agi=27,crit=1,sta=12
271957|Theramore Mantle|135056|4|60|4|4|0|553|0|0|r922.8.1|crit=1,heal=37,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=24
271959|Theramore Spaulders|135053|4|60|4|4|0|553|0|0|r922.8.1|crit=1,sta=27,str=12
272103|Darkspear Shoulderpads|135033|4|60|4|1|0|75|0|0|v924.60.2;r923.8.2|int=27,sp=12,sta=15
272104|Darkspear Shoulders|135055|4|60|4|2|0|148|0|0|v924.60.2;r923.8.2|int=27,sp=12,sta=15
272105|Darkspear Pauldrons|135037|4|60|4|2|0|148|0|0|v924.60.2;r923.8.2|agi=27,crit=1,sta=12
272106|Darkspear Epaulets|135043|4|60|4|3|0|312|0|0|v924.60.2;r923.8.2|agi=27,crit=1,sta=12
272107|Darkspear Mantle|135056|4|60|4|4|0|553|0|0|v924.60.2;r923.8.2|crit=1,heal=37,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=24
272108|Darkspear Spaulders|135053|4|60|4|4|0|553|0|0|v924.60.2;r923.8.2|crit=1,sta=27,str=12
272469|Premier Dragonhide Spaulders|135038|3|55|4|2|1024|127|0|0|p0|agi=5,int=4,sta=20,str=10
272475|Premier Shadowhide Mantle|135045|3|55|4|2|8|127|0|0|p0|ap=24,crit=0.5,sta=19
272489|Premier Linked Shoulders|135035|3|55|4|3|64|266|0|0|p0|int=6,sp=7,sta=19,str=10
272501|Premier General's Magus Amice|135050|4|60|4|1|128|78|0|0|p0|int=17,sp=12,sta=27
272509|Premier General's Mortarplate Shoulders|135042|4|60|4|4|1|578|0|0|p0|crit=1,sta=27,str=14
272516|Premier General's Dragonhide Epaulets|135038|4|60|4|2|1024|154|0|0|p0|agi=8,barmor=41,int=6,sta=29,str=12
272527|Premier General's Shadowhide Spaulders|135038|4|60|4|2|8|154|0|0|p0|ap=29,crit=1,sta=27
272533|Premier General's Chain Shoulders|135060|4|60|4|3|4|326|0|0|p0|agi=17,ap=19,sta=27
272545|Premier General's Linked Spaulders|135060|4|60|4|3|64|326|0|0|p0|int=8,sp=14,sta=27,str=12
272549|Premier Felweave Shoulders|135032|3|55|4|1|256|64|0|0|p0|int=12,sp=9,sta=19
272558|Premier General's Felweave Mantle|135050|4|60|4|1|256|78|0|0|p0|crit=0.5,int=12,sp=14,sta=27
272565|Premier Satin Shoulderpads|135032|3|55|4|1|16|64|0|0|p0|int=12,sp=11,sta=19
272574|Premier General's Satin Mantle|135050|4|60|4|1|16|78|0|0|p0|int=14,sp=16,sta=27
272637|Premier Mortarplate Shoulders|135042|3|55|4|4|1|470|0|0|p0|crit=0.5,sta=19,str=12
272640|Premier Chain Shoulders|135032|3|55|4|3|4|266|0|0|p0|agi=13,ap=12,sta=19
272642|Premier Kodohide Shoulders|135038|3|55|4|2|1024|127|0|0|p0|heal=15,int=8,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=4,sta=20
272648|Premier Mail Pauldrons|135035|3|55|4|3|64|266|0|0|p0|int=9,sp=9,sta=20
272650|Premier Silken Mantle|135032|3|55|4|1|16|64|0|0|p0|heal=15,int=8,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=8,sta=19
272670|Premier Lunarhide Shoulders|135038|3|55|4|2|1024|127|0|0|p0|barmor=50,int=8,sp=7,sta=20
272678|Premier Mooncloth Mantle|135032|3|55|4|1|16|64|0|0|p0|heal=15,int=8,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=8,sta=19
272680|Premier Magus Mantle|135033|3|55|4|1|128|64|0|0|p0|int=10,sp=7,sta=20
272724|Premier Silk Spaulders|135033|3|55|4|1|128|64|0|0|p0|int=10,sp=7,sta=20
272729|Premier Leather Spaulders|135056|3|55|4|2|8|127|0|0|p0|ap=24,crit=0.5,sta=19
272732|Premier Beasthide Epaulets|135054|3|55|4|2|1024|127|0|0|p0|agi=5,int=4,sta=20,str=10
272736|Premier Chainmail Pauldrons|135049|3|55|4|3|4|266|0|0|p0|agi=13,ap=12,sta=19
272741|Premier Plate Pauldrons|135051|3|55|4|4|1|470|0|0|p0|crit=0.5,sta=19,str=12
272745|Premier Chevalier Shoulders|135059|3|55|4|4|2|470|0|0|p0|int=5,sp=7,sta=19,str=11
272753|Premier Marshal's Silk Spaulders|135054|4|60|4|1|128|78|0|0|p0|int=17,sp=12,sta=27
272758|Premier Marshal's Beasthide Spaulders|135054|4|60|4|2|1024|154|0|0|p0|agi=8,barmor=41,int=6,sta=29,str=12
272766|Premier Marshal's Leather Epaulets|135054|4|60|4|2|8|154|0|0|p0|ap=29,crit=1,sta=27
272777|Premier Marshal's Chainmail Spaulders|135041|4|60|4|3|4|326|0|0|p0|agi=17,ap=19,sta=27
272785|Premier Marshal's Chevalier Pauldrons|135051|4|60|4|4|2|578|0|0|p0|int=8,sp=14,sta=27,str=12
272789|Premier Marshal's Plate Shoulderguards|135051|4|60|4|4|1|578|0|0|p0|crit=1,sta=27,str=14
272801|Premier Dreadweave Mantle|135054|3|55|4|1|256|64|0|0|p0|int=12,sp=9,sta=19
272804|Premier Marshal's Dreadweave Shoulders|135033|4|60|4|1|256|78|0|0|p0|crit=0.5,int=12,sp=14,sta=27
272817|Premier Voidcloth Amice|135033|3|55|4|1|16|64|0|0|p0|int=12,sp=11,sta=19
272820|Premier Marshal's Voidcloth Mantle|135033|4|60|4|1|16|78|0|0|p0|int=14,sp=16,sta=27
272855|Premier Luminous Shoulders|135059|3|55|4|4|2|470|0|0|p0|heal=18,int=4,mp5=4,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=19
272957|Theramore Shoulderguards|135045|4|60|4|3|0|312|0|0|r922.8.1|int=27,sp=16,sta=12
272958|Darkspear Shoulderguards|135045|4|60|4|3|0|312|0|0|v924.60.2;r923.8.2|int=27,sp=16,sta=12
273028|Reliquary Mantle|135058|3|28|4|3|0|171|0|0|d914.933.0|hit=0.4,sta=12
273047|Unstable Crystalline Shoulderpads|135038|3|28|4|2|0|81|0|0|d934.940.0|agi=9,mp5=2,sta=6
273051|Violet Sorcerer's Mantle|135033|3|30|4|1|0|38|0|0|d934.941.0|int=9
273334|Premier Marshal's Luminous Pauldrons|135051|4|60|4|4|2|578|0|0|p0|heal=25,int=12,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=27
273343|Premier General's Mail Spaulders|135060|4|60|4|3|64|326|0|0|p0|int=12,sp=14,sta=29
273351|Premier General's Ringmail Spaulders|135060|4|60|4|3|64|326|0|0|p0|heal=23,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=9,sta=27
273360|Premier Ringmail Pauldrons|135035|3|55|4|3|64|266|0|0|p0|heal=15,int=9,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=6,sta=19
273375|Premier Dreamhide Shoulders|135038|3|55|4|2|1024|127|0|0|p0|heal=15,int=8,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=4,sta=20
273387|Premier Wyrmhide Shoulders|135038|3|55|4|2|1024|127|0|0|p0|barmor=50,int=8,sp=7,sta=20
273392|Premier Marshal's Lunarhide Spaulders|135054|4|60|4|2|1024|154|0|0|p0|barmor=72,int=11,sp=11,sta=29
273400|Premier Marshal's Dreamhide Spaulders|135054|4|60|4|2|1024|154|0|0|p0|heal=23,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=7,sta=29
273407|Premier General's Wyrmhide Epaulets|135038|4|60|4|2|1024|154|0|0|p0|barmor=72,int=11,sp=11,sta=29
273415|Premier General's Kodohide Epaulets|135038|4|60|4|2|1024|154|0|0|p0|heal=23,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=7,sta=29
273423|Premier Marshal's Mooncloth Mantle|135033|4|60|4|1|16|78|0|0|p0|heal=27,int=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=10,sta=27
273433|Premier General's Silken Mantle|135050|4|60|4|1|16|78|0|0|p0|heal=27,int=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=10,sta=27
273804|Executioner Mantle|135039|3|21|4|2|0|72|0|0|d9.944.0|ap=10,spi=9
274181|Premier Flatmail Shoulders|135035|3|55|4|3|64|266|0|0|p0|int=6,sp=7,sta=19,str=10
274190|Premier Marshal's Flatmail Spaulders|135060|4|60|4|3|64|326|0|0|p0|int=8,sp=14,sta=27,str=12
274197|Premier Scalemail Pauldrons|135035|3|55|4|3|64|266|0|0|p0|int=9,sp=9,sta=20
274205|Premier Marshal's Scalemail Spaulders|135060|4|60|4|3|64|326|0|0|p0|int=12,sp=14,sta=29
274213|Premier Marshal's Linkmail Spaulders|135060|4|60|4|3|64|326|0|0|p0|heal=23,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=9,sta=27
274222|Premier Linkmail Pauldrons|135035|3|55|4|3|64|266|0|0|p0|heal=15,int=9,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=6,sta=19
274233|Premier Scaled Shoulders|135059|3|55|4|4|2|470|0|0|p0|int=5,sp=7,sta=19,str=11
274241|Premier General's Scaled Pauldrons|135051|4|60|4|4|2|578|0|0|p0|int=8,sp=14,sta=27,str=12
274247|Premier Lamellar Shoulders|135059|3|55|4|4|2|470|0|0|p0|heal=18,int=4,mp5=4,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=19
274255|Premier General's Lamellar Pauldrons|135051|4|60|4|4|2|578|0|0|p0|heal=25,int=12,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=27
274607|Viscera Spaulders|135047|3|36|4|3|0|193|0|0|d915.961.0|barmor=70,sta=10,str=9
274638|Sandfury Pauldrons|135050|3|42|4|3|0|213|0|0|d360.964.0|int=7,sp=15,spi=11
274660|Sandarr's Shoulders|135038|3|42|4|3|0|213|0|0|d360.969.0|spi=12,sta=12,str=6
274751|Sunburn Spaulders|135039|2|40|4|2|0|91|0|0|v978.400.0;r977.5.0|agi=11,ap=12
274996|Resistance Breaker Spaulder|135038|3|39|4|3|0|202|0|0|d896.988.0|agi=10,sta=15
275036|Pauldron of Order|135047|2|40|4|4|0|327|0|0|q996.982.1.0|spi=7,str=11
275666|Whitemane's Plateau|135032|2|54|4|2|0|114|0|0|q1008.890.0.0|sp=16,spi=11
275737|Hermit's Pauldron|135042|3|56|4|3|0|270|0|0|q1013.890.0.0|ap=26,hit=1.3,spi=13
276741|Defias Enforcer's Shoulderpads|135039|3|48|4|2|0|115|0|0|d1037.1041.0|ap=28,crit=0.5,sta=13
277117|Savage Gladiator Shoulders|135033|3|52|4|3|0|254|0|0|d471.481.0|hit=1,sta=16,str=11
277220|Shabby Spaulders|135039|2|40|4|2|0|91|0|0|q1057.397.2.0|int=8,sta=10
277236|Pauldrons of Vindication|135040|3|40|4|4|0|360|0|0|q1058.0.1.35|crit=0.71,sta=10,str=10
278212|Mantle of the Greatstag|135050|4|60|4|2|0|148|0|0|R732.733.0|agi=11,def=11,sta=24,str=11
278263|Spritewing Mantle|135036|4|60|4|1|0|78|0|0|R732.1070.0|crit=1,heal=31,int=26,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=11
278297|Thundercrest Pauldrons|135057|4|60|4|4|0|594|0|0|R732.734.0|agi=11,def=8,exp=11,sta=17,str=25
278312|Frozen Shoulderpads|135056|4|60|4|1|0|78|0|0|R732.1072.0|int=22,r_frost=10,sp_frost=27,sta=17
278394|Drake Root Pauldrons|135046|4|60|4|4|0|610|0|0|R732.894.0|agi=16,sta=16,str=19
278410|Spaulders of the King's Hunt|135041|4|60|4|3|0|335|0|0|R732.1073.0|agi=19,hit=1.1,int=15,sta=15
278421|Spaulders of Lost Paths|135043|4|60|4|2|0|148|0|0|R732.1074.0|agi=18,hit=1,r_nature=8,sta=16
278425|Patient Terror Pauldrons|135053|4|60|4|4|0|553|0|0|R732.1074.0|crit=1,heal=24,int=16,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=19
278431|Pauldrons of the Hollow God|135045|4|60|4|3|0|326|0|0|R732.1075.0|hit=1.5,int=22,sp=18,sta=10
278441|Dreamless Sky Epaulets|135049|4|60|4|1|0|83|0|0|R732.894.0|hit=1.4,int=19,sp=21,sta=11
278442|Sunken Spaulders|135032|4|60|4|2|0|154|0|0|R732.1075.0|crit=1,heal=24,int=22,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=15
278481|Final Bloom Spaulders|133827|4|60|4|3|0|344|0|0|R732.1078.0|heal=55,int=20,mp5=4,sp_arcane=18,sp_fire=18,sp_frost=18,sp_holy=18,sp_nature=18,sp_shadow=18
278526|Pauldrons of Zin-Azshari|135052|4|60|4|4|0|578|0|0|R732.1070.0|exp=10,int=13,sp=18,sta=13,str=17
278607|Auroral Epaulets|135036|4|60|4|2|0|148|0|0|R735.736.0|hit=2.1,int=10,sp=26
278613|Pit Lord Pauldrons|135051|4|60|4|4|0|610|0|0|R735.1081.0|def=8,exp=16,sta=16,str=22
278660|Twin Fang Mantle|135038|4|60|4|2|0|154|0|0|R735.1083.0|agi=14,hit=0.5,int=11,sta=16,str=19
278915|Pauldrons of Shattered Summits|135058|4|60|4|4|0|610|0|0|R735.1081.0|crit=1.5,hit=1.1,str=23
278922|Legion Commander Mantle|135040|4|60|4|1|0|83|0|0|R735.1081.0|heal=48,int=19,sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16,sta=15
278925|Skullforged Pauldrons|135096|4|60|4|3|0|344|0|0|R735.1081.0|agi=22,int=20,sta=11
278942|Gravesilk Mantle|133732|4|60|4|3|0|326|0|0|R735.1083.0|heal=33,int=15,mp5=4,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=21
278946|Deepburn Mantle|135034|4|60|4|1|0|83|0|0|R735.1081.0|crit=1,hit=1.5,sp=26,sta=11
278959|Skyhowl Spaulder|135042|4|60|4|3|0|312|0|0|R735.1086.0|hit=1,int=11,sp=28
278968|Mantle of Desire|135062|4|60|4|4|0|594|0|0|R735.1079.0|haste=10,int=12,sp=14,str=29
279482|Mantle of Malignant Ascension|135035|4|60|4|2|0|161|0|0|R732.1078.0|crit=1,int=16,sp=27,sta=12
279487|Shoulders of the First Priestess|135033|4|60|4|1|0|75|0|0|R732.1071.0|heal=35,int=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=24,sta=11
279829|Naga Scale Spaulders|135038|2|50|4|3|0|223|0|0|q1092.1037.2.48;q1093.1037.1.48|hit=0.8,spi=3,sta=14
279839|Spellguard Pauldrons|135043|3|31|4|3|0|178|0|0|q1096.934.1.30|int=7,sta=11,str=4
279842|Battle Spaulders|135054|3|31|4|3|0|178|0|0|q1096.934.2.30|spi=7,sta=11,str=4
279879|Rune-Etched Epaulets|135056|3|36|4|2|0|93|0|0|q1108.1109.1.30|agi=11,def=4,sta=12
279889|Naga Priestess's Mantle|135049|2|35|4|1|0|40|0|0|q1114.915.2.30|heal=10,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=6,sta=8
279903|Diemetradon Scale Spaulders|135059|3|57|4|3|0|274|0|0|q1124.1122.1.55|crit=0.5,sp=15,sta=19
279904|Crystalline Pauldrons|135057|3|57|4|3|0|274|0|0|q1125.1122.2.55|crit=0.5,sp=15,sta=19
280075|Bleak Eye Shoulderplates|135049|3|57|4|4|0|485|0|0|d658.1142.0|agi=14,int=12,sta=14
280454|Manaflare Mantle|7672599|4|60|4|1|128|80|0|0|R732.1076.0|hit=1,int=14,r_nature=8,sp=16,sta=16
280876|Grimstitch Spaulders|7583594|4|60|4|2|8|157|0|0|R732.1076.0|agi=19,crit=1,r_nature=8,sta=18,str=13
280882|Demonheart Spaulders|7583603|4|60|4|1|256|80|0|0|R732.1076.0|crit=1,hit=1,int=14,r_nature=8,sp=16,sta=15
280897|Wildstalker's Spaulders|7699440|4|60|4|3|4|335|0|0|R732.1076.0|agi=25,crit=1,int=11,r_nature=8,sta=12
280903|Shoulders of Glory|7699252|4|60|4|4|1|594|0|0|R732.1076.0|agi=13,exp=10,r_nature=8,sta=19,str=19
280909|Pauldrons of Glory|7699252|4|60|4|4|1|594|0|0|R732.1076.0|def=8,exp=12,r_nature=8,sta=24,str=15
280917|Pauldrons of Conviction|7699049|4|60|4|1|16|80|0|0|R732.1076.0|heal=37,int=13,r_nature=8,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15,sta=17
280923|Mantle of Conviction|7699049|4|60|4|1|16|80|0|0|R732.1076.0|hit=1.1,int=19,r_nature=8,sp=15,sta=16
280929|Justice Spaulders|7699058|4|60|4|4|2|594|0|0|R732.1076.0|hit=1.1,int=13,r_nature=8,sp=12,sta=13,str=17
280935|Justice Epaulets|7699058|4|60|4|4|2|594|0|0|R732.1076.0|crit=1,heal=29,int=12,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=11,sta=17
280942|Justice Pauldrons|7699058|4|60|4|4|2|594|0|0|R732.1076.0|bv=12,def=6,int=15,r_nature=8,sp=12,sta=22
280944|Spiritcaller Epaulets|7672674|4|60|4|3|64|335|0|0|R732.1076.0|heal=29,int=16,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=14,sta=17
280956|Spiritcaller Spaulders|7672674|4|60|4|3|64|335|0|0|R732.1076.0|exp=11,int=12,r_nature=8,sp=14,sta=17,str=16
280962|Spiritcaller Mantle|7672674|4|60|4|3|64|335|0|0|R732.1076.0|crit=1,int=16,r_nature=8,sp=16,sta=17
280976|Grovekeeper Pauldrons|7699585|4|60|4|2|1024|157|0|0|R732.1076.0|heal=29,int=14,mp5=4,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=13,sta=16
280987|Grovekeeper Spaulders|7699585|4|60|4|2|1024|157|0|0|R732.1076.0|agi=11,def=8,r_nature=8,sta=25,str=15
280993|Grovekeeper Mantle|7699585|4|60|4|2|1024|157|0|0|R732.1076.0|agi=10,int=14,r_nature=8,sta=21,str=17
280999|Grovekeeper Shoulderpads|7699585|4|60|4|2|1024|157|0|0|R732.1076.0|int=18,r_nature=8,sp=16,sta=16
281275|Mantle of Scaleslaying|135036|2|45|4|1|0|49|0|0|q1153.397.2.0|spi=11,sta=11
281276|Pauldrons of Scaleslaying|135037|2|45|4|2|0|99|0|0|q1153.397.2.0|agi=11,sta=11
281277|Shoulders of Scaleslaying|135058|2|45|4|3|0|205|0|0|q1153.397.2.0|int=11,sta=11
281278|Shoulderplates of Scaleslaying|135033|2|45|4|4|0|360|0|0|q1153.397.2.0|sta=11,str=11
281538|Matriarch's Mantle|135058|2|54|4|2|0|114|0|0|q1163.555.2.0|spi=14,str=10
281676|Rog'mar Trainee Shoulderpads|135037|2|36|4|2|0|84|0|0|o982.1173.0|agi=10,sta=5
282004|Flesheater's Scales|135046|2|40|4|3|0|186|0|0|o301.1178.0|agi=11,sta=7
282021|Dreadscorn's Spaulders|135054|2|54|4|4|0|421|0|0|o431.1188.0|r_fire=10,sta=13,str=7
282560|Earth-Infused Rockguards|135034|3|42|4|3|0|213|0|0|o68.1206.0|int=10,sp=8,sta=13
282704|Shadow Council Apprentice's Mantle|135036|3|36|4|1|0|44|0|0|o33.1215.0|hit=1,int=12
284064|Cliffbreaker's Pauldrons|135055|3|47|4|4|0|410|0|0|o404.1229.0|sp=13,sta=12,str=12
284105|Wildhammer Soldier's Spaulders|135039|2|52|4|2|0|111|0|0|o576.1242.0|agi=11,str=13
284399|Seared Grove Shoulderpads|135040|3|25|4|1|0|35|0|0|o30.1266.0|crit=0.5,int=3,sta=8
286552|Sandcaster's Mantle|135044|3|43|4|1|0|52|0|0|o400.1307.0|sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=14
287001|Waterlogged Shoulderpads|135039|3|36|4|2|0|93|0|0|d915.584.0|hit=0.5,int=8,sta=12
287008|Ogre Magi's Mantle|135036|3|40|4|1|0|49|0|0|d896.584.0|hit=1,int=6,sta=13
287014|Krol'dok Warplate Pauldrons|135053|3|41|4|4|0|368|0|0|d896.584.0|barmor=50,hit=1,sta=14
287022|Spaulders of Containment|135053|3|47|4|3|0|233|0|0|d1037.584.0|exp=10,sta=15,str=10
287042|Pauldrons of the Stone Guardian|135060|3|56|4|4|0|478|0|0|d1122.584.0|ap=24,def=6,spi=11,sta=12
]==]
ns.LOOT[5] = [==[
1273|Forest Chain|132742|2|20|4|3|0|183|0|0|q19.20.1.20|spi=8,sta=2
1275|Deputy Chain Coat|132624|2|20|4|3|0|183|0|0|q21.18.1.19|spi=7,sta=4
1561|Harvester's Robe|132654|2|10|4|1|0|28|0|0|q43.2.1.8|sp=2,spi=2
2041|Tunic of Westfall|132722|3|19|4|2|0|92|0|0|q51.3.1.14|agi=11,sta=5
2231|Inferno Robe|132666|2|35|4|1|0|53|0|0|q56.55.2.35|sp_fire=23
2817|Soft Leather Tunic|135014|2|7|4|2|0|62|0|0|q64.8.1.6|sta=2
3161|Robe of the Keeper|132662|2|10|4|1|0|28|0|0|q81.36.1.9|sta=4
3166|Ironheart Chain|132624|2|10|4|3|0|144|0|0|q81.36.1.9|sta=4
3431|Bone-studded Leather|132717|2|20|4|2|0|86|0|0|q21.18.1.19|agi=1,sta=5,str=6
3461|High Robe of the Adjudicator|132659|2|19|4|1|0|38|0|0|q96.66.2.10|int=2,sp=8
3555|Robe of Solomon|132681|2|20|4|1|0|39|0|0|q21.18.1.19|spi=3,sta=7
3558|Fen Keeper Robe|132655|2|20|4|1|0|39|0|0|q19.20.1.20|spi=9
3566|Raptorbane Armor|132716|2|24|4|2|0|92|0|0|q99.20.1.22|ap=16,sta=3
3585|Camouflaged Tunic|132723|2|17|4|2|0|81|0|0|q92.66.2.10|agi=2,sta=6
3733|Orcish War Chain|132624|2|18|4|3|0|177|0|0|q108.55.2.17|sta=3,str=6
3750|Ribbed Breastplate|132724|2|26|4|2|0|94|0|0|q113.55.2.26|spi=5,sta=5,str=5
3752|Grunt Vest|135011|2|17|4|1|0|36|0|0|q108.55.2.17|spi=4,str=5
4119|Raptor Hunter Tunic|132722|2|38|4|2|0|117|0|0|q133.121.0.28|agi=3,sta=16,str=4
4120|Robe of Crystal Waters|132660|2|35|4|1|0|53|0|0|q134.121.1.32|int=10,spi=9,sta=8
4138|Blackwater Tunic|132638|2|40|4|3|0|248|0|0|q150.121.0.37|spi=15,str=7
4508|Blood-tinged Armor|132743|2|37|4|3|0|238|0|0|q156.33.2.32|sta=15,str=5
4746|Doomsayer's Robe|132660|2|37|4|1|0|55|0|0|q172.173.0.30|heal=16,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=18,sta=-11
5202|Corsair's Overshirt|135012|3|17|4|1|0|40|0|0|d3.191.30|heal=11,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=8,sta=5
5316|Barkshell Tunic|135009|2|20|4|2|0|86|0|0|q210.60.2.17|sp=8,sta=4
5317|Dry Moss Tunic|135010|2|20|4|2|0|86|0|0|q210.60.2.17|agi=2,sta=8
5341|Spore-covered Tunic|135011|2|10|4|2|0|70|0|0|q217.0.0.9|spi=3,sta=1
5420|Banshee Armor|135011|2|9|4|1|0|26|0|0|q223.178.2.9|sta=3
5812|Robes of Antiquity|132679|2|20|4|1|0|39|0|0|q235.12.1.20|int=2,spi=8
5814|Snapbrook Armor|132725|2|25|4|2|0|94|0|0|q237.12.1.20|spi=9,str=4
6085|Footman Tunic|132724|2|8|4|2|0|65|0|0|q242.243.1.5|agi=1,sta=2
6226|Bloody Apron|132665|3|19|4|1|0|42|0|0|d25.26.33|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=10
6324|Robes of Arugal|132672|3|23|4|1|0|46|0|0|d25.245.33|heal=18,r_shadow=8,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=6,sta=5
6465|Robe of the Moccasin|132677|3|17|4|1|0|40|0|0|d196.252.33|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=10,str=3
6473|Armor of the Fang|135020|3|18|4|2|0|91|0|0|d196.254.50|int=3,spi=10,str=3
6502|Violet Scale Armor|132626|2|17|4|3|0|174|0|0|q257.60.2.17|spi=1,sta=6
6503|Harlequin Robes|132642|2|17|4|1|0|36|0|0|q257.60.2.17|int=2,spi=6
6627|Mutant Scale Breastplate|132743|3|18|4|3|0|194|0|0|d196.253.33|sta=4,str=10
6642|Phantom Armor|132627|3|22|4|3|0|208|0|0|d25.260.50|spi=5,sta=12,str=3
6670|Panther Armor|132716|2|22|4|2|0|89|0|0|q265.30.2.20|agi=9,str=2
6682|Death Speaker Robes|132661|3|26|4|1|0|48|0|0|d62.63.33|heal=20,int=11,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=4
6721|Chestplate of Kor|132720|2|19|4|3|0|180|0|0|q213.12.1.19|spi=4,sta=4,str=4
6773|Kolkar Marauder Chain|132629|2|35|4|3|0|238|0|0|q292.98.0.30|agi=7,str=14
6801|Baroque Apron|132680|2|35|4|1|0|53|0|0|q297.189.1.33|spi=7,sta=6,str=6
6900|Enchanted Gold Bloodrobe|132666|3|33|4|1|256|55|0|0|q305.0.0.31|int=17,sta=10
6907|Tortoise Armor|135010|3|22|4|3|0|208|0|0|d5.308.50|barmor=40
6972|Fire Hardened Hauberk|132629|3|25|4|3|1|218|0|0|q314.0.1.20|sta=14,str=5
7054|Robe of Power|132643|3|33|4|1|0|55|0|0|c323.190|int=12,sp=14,spi=8
7133|Brutal Hauberk|132629|3|25|4|3|1|218|0|0|q330.0.2.20|sta=14,str=5
7229|Explorer's Vest|132634|2|8|4|3|0|129|0|0|q227.209.1.7|int=1,sta=2
7334|Efflorescent Robe|132651|2|23|4|1|0|41|0|0|q268.30.1.17|int=2,sta=9
7335|Grizzly Tunic|132721|2|23|4|2|0|90|0|0|q268.30.1.17|sta=10
7336|Wildwood Chain|132624|2|19|4|3|0|180|0|0|q268.30.1.17|agi=1,str=8
7509|Manaweave Robe|132677|2|15|4|1|128|34|0|0|q338.0.1.15|int=6
7510|Lesser Spellfire Robes|132659|2|15|4|1|128|34|0|0|q339.0.2.15|int=6
7511|Astral Knot Robe|132645|2|26|4|1|128|44|0|0|q340.0.1.26|int=6,spi=6,sta=6
7512|Nether-lace Robe|132661|2|26|4|1|128|44|0|0|q341.0.2.26|int=6,spi=6,sta=6
7688|Ironspine's Ribcage|132750|3|30|4|3|0|235|0|0|d93.348.33|agi=3,sta=17,str=6
7711|Robe of Doan|132666|2|34|4|1|0|52|0|0|d93.351.25|sp_fire=16,spi=8,sta=4
9415|Grimlok's Tribal Vestments|135009|3|42|4|1|0|68|0|0|d173.369.33|heal=29,int=5,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=14,sta=10
9469|Gahz'rilla Scale Armor|132628|3|43|4|3|0|290|0|0|d360.377.50|heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=16,sta=10
9473|Jinxed Hoodoo Skin|132720|3|44|4|2|0|144|0|0|d360.378.25|spi=8,sta=20,str=10
9515|Nether-lace Tunic|135011|2|26|4|1|128|44|0|0|q341.0.2.26|int=9,sta=6
9516|Astral Knot Blouse|135015|2|26|4|1|128|44|0|0|q340.0.1.26|int=9,sta=6
9598|Sleeping Robes|132677|2|5|4|1|0|19|0|0|q388.226.1.3|sta=1
9623|Civinad Robes|132659|3|32|4|1|0|54|0|0|q393.370.2.25;q394.370.1.25|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=12,sta=7
9649|Royal Highmark Vestments|132658|2|50|4|1|0|71|0|0|q406.404.2.40|int=3,spi=16,sta=3
9650|Honorguard Chestpiece|132751|2|50|4|3|0|298|0|0|q406.404.2.40|int=3,sta=3,str=22
9663|Dawnrider's Chestpiece|132638|2|40|4|3|0|248|0|0|q412.397.1.40|agi=16,spi=5
10399|Blackened Defias Armor|132723|3|17|4|2|0|89|0|0|d3.191.20|agi=3,sta=10,str=4
10762|Robes of the Lich|132658|3|38|4|1|0|62|0|0|d440.449.20|sp_frost=14,sp_shadow=14,sta=20
10764|Deathchill Armor|132747|3|39|4|3|0|266|0|0|d440.449.20|heal=20,int=9,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=15,sta=3
10775|Carapace of Tuten'kash|132743|3|40|4|4|0|373|0|0|d440.452.33|agi=8,sta=15,str=10
10781|Hakkari Breastplate|132717|2|46|4|2|0|135|0|0|d40.10.0|agi=4,def=7,sta=17
10784|Atal'ai Breastplate|132627|3|47|4|3|0|311|0|0|d40.454.7|ap=22
10806|Vestments of the Atal'ai Prophet|132679|3|50|4|1|0|78|0|0|d40.459.33|sp=13,spi=22
10827|Surveyor's Tunic|132720|2|43|4|2|0|129|0|0|q463.400.0.43|spi=15,str=11
10845|Warrior's Embrace|132743|3|49|4|4|0|567|0|0|d40.465.31|agi=6,def=8,dodge=1.5,sta=14
11193|Blazewind Breastplate|132717|2|52|4|2|0|148|0|0|q468.68.1.40;q469.68.2.40|agi=23,sta=5,str=3
11194|Prismscale Hauberk|132629|2|52|4|3|0|307|0|0|q468.68.1.40;q469.68.2.40|int=4,spi=23,sta=3
11195|Warforged Chestplate|132638|2|52|4|4|0|543|0|0|q468.68.1.40;q469.68.2.40|sta=2,str=24
11604|Dark Iron Plate|132743|3|54|4|4|0|617|0|0|c420.285|barmor=200,r_fire=19,sta=12
11633|Spiderfang Carapace|132737|3|49|4|4|0|567|0|0|d471.475.25|int=13,sp=13,sta=14,str=14
11678|Carapace of Anub'shiah|132743|3|50|4|4|0|577|0|0|d471.478.15|agi=11,r_shadow=5,sta=22,str=11
11726|Savage Gladiator Chain|132637|4|52|4|3|0|369|0|0|d471.482.15|agi=14,crit=1.5,sta=18,str=16
11747|Flamestrider Robes|132648|3|48|4|2|0|153|0|0|d471.486.25|int=4,r_fire=10,sp=20,spi=16,sta=5
11820|Royal Decorated Armor|132739|3|53|4|3|0|344|0|0|d471.493.20|agi=12,sta=26,str=9
11876|Plainstalker Tunic|132722|2|51|4|2|0|146|0|0|q511.512.0.48|agi=4,sta=23
11924|Robes of the Royal Crown|132657|3|55|4|1|0|85|0|0|d471.480.20|int=12,sp=18,spi=10,sta=19
11926|Deathdealer Breastplate|132629|3|52|4|3|0|338|0|0|d471.521.0|crit=1.5,sta=11,str=8
12049|Splintsteel Armor|132638|2|48|4|3|0|288|0|0|q501.471.0.48|spi=12,sta=14,str=9
12108|Basaltscale Armor|132638|2|53|4|3|0|313|0|0|q534.471.2.52|sp=14,spi=12,sta=10,str=8
12462|Embrace of the Wind Serpent|132683|4|50|4|1|0|86|0|0|d40.465.2|heal=33,int=10,r_nature=10,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=30
12603|Nightbrace Tunic|132741|3|56|4|2|0|172|0|0|d538.547.20|agi=6,ap=50,r_fire=10,r_shadow=10,sta=10
12609|Polychromatic Visionwrap|132658|3|56|4|1|0|87|0|0|d538.547.20|r_arcane=20,r_fire=20,r_frost=20,r_nature=20,r_shadow=20,sta=14
12757|Breastplate of Bloodthirst|132635|4|57|4|2|0|190|0|0|q557.555.0.57|agi=29,hit=1,sta=20,str=17
12793|Mixologist's Tunic|132716|3|51|4|2|0|158|0|0|d471.483.0|agi=10,sta=18,str=18
12895|Breastplate of the Chromatic Flight|132744|4|57|4|4|0|706|0|0|q558.559.0.57|agi=15,def=6,r_fire=10,sta=27,str=20
13168|Plate of the Shaman King|132748|3|55|4|4|0|627|0|0|d538.564.17|int=14,sp=18,sta=15,str=12
13314|Alanna's Embrace|132653|4|58|4|1|0|96|0|0|d580.581.2|int=20,sp=23,sta=20
13346|Robes of the Exalted|132649|3|58|4|1|0|89|0|0|d532.583.14|heal=40,int=8,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=25
13378|Songbird Blouse|132679|3|53|4|2|0|165|0|0|d532.587.20|agi=10,def=7,sta=22,str=14
13388|The Postmaster's Tunic|132725|3|56|4|1|0|87|0|0|d532.590.17|int=20,sp=18,spi=10,sta=13
13394|Skul's Cold Embrace|132637|3|55|4|4|0|627|0|0|d532.591.33|def=6,r_frost=10,sta=20,str=19
13535|Coldtouch Phantom Wraps|132688|3|55|4|1|0|85|0|0|d532.602.20|hit=1,r_arcane=13,r_frost=20,sp_frost=20
13944|Tombstone Breastplate|132639|3|57|4|2|0|174|0|0|d580.593.14|crit=2,sta=12,str=12
14150|Robe of Evocation|132665|3|13|4|1|0|35|0|0|d612.614.33|int=4,spi=4,sta=6
14152|Robe of the Archmage|132679|4|57|4|1|31360|96|0|0|c323.300|crit=1,int=12,sp=40
14153|Robe of the Void|132692|4|57|4|1|31488|96|0|0|c323.300|int=9,sp=46,sta=10
14154|Truefaith Vestments|132672|4|57|4|1|31248|96|0|0|c323.300|heal=73,sp_arcane=25,sp_fire=25,sp_frost=25,sp_holy=25,sp_nature=25,sp_shadow=25,spi=16,sta=14
14340|Freezing Lich Robes|132687|3|58|4|1|0|88|0|0|d580.581.16|r_frost=15,sp_frost=30,sta=19
14611|Bloodmail Hauberk|132720|3|56|4|3|0|360|0|0|d580.619.4|dodge=1,int=15,mp5=4,sta=15,str=11
14624|Deathbone Chestplate|132637|3|56|4|4|0|637|0|0|d580.619.4|def=17,int=11,sta=16
14626|Necropile Robe|132684|3|56|4|1|0|87|0|0|d580.619.4|int=12,sp=15,spi=12,sta=22
14637|Cadaverous Armor|132718|3|56|4|2|0|172|0|0|d580.619.4|ap=60,dodge=0.5,sta=10
15413|Ornate Adamantium Breastplate|132744|3|58|4|4|0|657|0|0|q628.559.0.52|barmor=150,def=10,sta=22,str=9
15455|Dustfall Robes|132673|2|32|4|1|0|49|0|0|q632.55.1.30|sp=13,sta=8
15471|Brawnhide Armor|132716|2|25|4|2|0|92|0|0|q638.281.2.25|agi=4,spi=3,sta=9
15786|Fernpulse Jerkin|132721|2|54|4|2|0|152|0|0|q649.555.0.52|int=8,sp=26,sta=5
15787|Willow Band Hauberk|132638|2|54|4|3|0|317|0|0|q649.555.0.52|agi=20,int=6,sta=10
15824|Astoria Robes|132648|2|55|4|1|0|76|0|0|q659.538.1.55;q660.538.2.55|int=20,sp=10,spi=10
15825|Traphook Jerkin|132741|2|55|4|2|0|152|0|0|q659.538.1.55;q660.538.2.55|agi=18,spi=15,str=4
15827|Jadescale Breastplate|132626|2|55|4|3|0|317|0|0|q659.538.1.55;q660.538.2.55|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=23
16413|Knight-Captain's Silk Raiment|132670|3|58|4|1|128|89|0|0|p12|crit=1,int=20,sta=20
16417|Knight-Captain's Leather Armor|132722|3|58|4|2|8|176|0|0|p12|agi=13,crit=1,sta=25
16421|Knight-Captain's Dragonhide Tunic|132725|3|58|4|2|1024|176|0|0|p12|agi=9,crit=1,int=8,sp=16,sta=14,str=13
16425|Knight-Captain's Chain Hauberk|132628|3|58|4|3|4|370|0|0|p12|agi=16,ap=26,crit=1,sta=18
16430|Knight-Captain's Plate Chestguard|132751|3|58|4|4|1|657|0|0|p12|agi=6,crit=1,sta=25,str=9
16433|Knight-Captain's Lamellar Breastplate|132738|3|58|4|4|2|657|0|0|p12|agi=8,crit=1,sta=25,str=9
16504|Legionnaire's Dragonhide Breastplate|132722|3|58|4|2|1024|176|0|0|p12|agi=9,crit=1,int=8,sp=16,sta=14,str=13
16513|Legionnaire's Plate Armor|132751|3|58|4|4|1|657|0|0|p12|agi=6,crit=1,sta=25,str=9
16522|Legionnaire's Mail Chestpiece|132638|3|58|4|3|64|370|0|0|p12|crit=1,int=20,sta=20
16525|Legionnaire's Chain Breastplate|132626|3|58|4|3|4|370|0|0|p12|agi=16,ap=26,crit=1,sta=18
16604|Moon Robes of Elune|132677|2|5|4|1|16|19|0|0|q672.0.1.5|spi=1
16605|Friar's Robes of the Light|132645|2|5|4|1|16|10|0|0|q673.0.1.5|spi=1
16606|Juju Hex Robes|132645|2|5|4|1|16|10|0|0|q674.0.2.5|spi=1
16607|Acolyte's Sacrificial Robes|132660|2|5|4|1|16|10|0|0|q675.0.2.5|spi=1
16666|Vest of Elements|132633|3|58|4|3|0|370|0|0|d538.548.11|int=20,sp=23,sta=13
16674|Beaststalker's Tunic|132625|3|58|4|3|0|370|0|0|d538.548.11|agi=21,int=13,spi=6,sta=16,str=8
16688|Magister's Robes|132666|3|58|4|1|0|89|0|0|d538.548.11|int=28,sp=12,spi=8,sta=9
16690|Devout Robe|132652|3|58|4|1|0|89|0|0|d538.548.11|heal=20,int=24,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=15,sta=13
16700|Dreadmist Robe|132690|3|58|4|1|0|89|0|0|d538.548.11|int=21,spi=10,sta=20
16706|Wildheart Vest|132741|3|58|4|2|0|176|0|0|d538.548.11|heal=11,int=20,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=20,sta=13
16721|Shadowcraft Tunic|132722|3|58|4|2|0|176|0|0|d538.548.11|agi=26,hit=0.8,spi=12,sta=13
16726|Lightforge Breastplate|132738|3|58|4|4|0|657|0|0|d538.548.11|crit=0.5,int=16,spi=8,sta=21,str=13
16730|Breastplate of Valor|132738|3|58|4|4|0|657|0|0|d538.548.11|agi=10,spi=12,sta=24,str=15
17005|Boorguard Tunic|135017|2|22|4|2|0|89|0|0|q698.12.2.21|agi=7,sta=6
17043|Zealot's Robe|132647|2|33|4|1|0|50|0|0|q699.440.2.28|int=7,sp=11,spi=7
17568|Knight-Captain's Dreadweave Robe|132666|3|58|4|1|256|89|0|0|p12|int=20,sp=16,sta=20
17572|Legionnaire's Dreadweave Robe|132716|3|58|4|1|256|89|0|0|p12|int=20,sp=16,sta=20
17600|Knight-Captain's Satin Robes|132652|3|58|4|1|16|89|0|0|p12|int=20,sp=16,sta=20
17741|Nature's Embrace|132656|3|46|4|1|0|73|0|0|d710.716.33|mp5=8,sp_holy=29,sp_nature=29
17742|Fungus Shroud Armor|132723|3|46|4|2|0|148|0|0|d710.716.33|agi=25,sta=10
17775|Acumen Robes|132690|2|44|4|1|0|64|0|0|q724.710.0.41|int=15,sp=14
17777|Relentless Chain|132629|2|44|4|3|0|268|0|0|q724.710.0.41|ap=20,int=11,sta=11
18304|Greenroot Mail|132742|2|53|4|3|0|313|0|0|d737.739.0|heal=26,int=17,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=9
18312|Energized Chestplate|132746|3|54|4|4|0|617|0|0|d737.742.19|int=12,sp=15,sta=20,str=13
18373|Chestplate of Tranquility|132723|3|57|4|2|0|174|0|0|d737.751.19|int=20,sp=23,spi=6,sta=10
18385|Robe of Everlasting Night|132692|3|57|4|1|0|88|0|0|d737.750.19|int=13,r_shadow=7,sp=27,spi=5,sta=11
18450|Robe of Combustion|132665|2|55|4|1|0|77|0|0|d737.762.12|int=17,sp_fire=26
18478|Hyena Hide Jerkin|132721|2|55|4|2|0|154|0|0|d737.772.0|agi=15,def=7,sta=13
18503|Kromcrush's Chestplate|132636|3|57|4|4|0|647|0|0|d737.774.25|barmor=130,def=10,sta=16,str=16
18530|Ogre Forged Hauberk|132634|3|57|4|3|0|365|0|0|d737.772.0|agi=20,crit=1,int=8,sta=13,str=8
18532|Mindsurge Robe|132670|3|57|4|1|0|88|0|0|d737.772.0|heal=20,int=13,mp5=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=12
19041|Pratt's Handcrafted Tunic|132722|2|43|4|2|0|129|0|0|q790.397.1.40|agi=7,sta=15,str=6
19042|Jangdor's Handcrafted Tunic|132723|2|43|4|2|0|129|0|0|q790.397.2.40|agi=7,sta=15,str=6
19127|Charred Leather Tunic|132718|2|45|4|2|0|132|0|0|q808.442.0.45|agi=18,sta=8
19128|Seared Mail Vest|132635|2|45|4|3|0|273|0|0|q808.442.0.45|agi=11,int=11,sta=11
20530|Robes of Servitude|132651|3|50|4|1|0|75|0|0|q837.0.0.50|int=10,sp_fire=23,sp_shadow=23,sta=15
20642|Antiquated Nobleman's Tunic|132688|2|42|4|1|0|61|0|0|q839.404.2.42|int=10,sp=13,sta=10
21311|Earth Warder's Vest|132646|2|45|4|1|0|63|0|0|q847.509.0.45|int=13,mp5=6
21320|Vest of the Den Watcher|132638|2|53|4|3|0|313|0|0|q849.658.0.45|agi=20,sta=12
21322|Ursa's Embrace|132751|2|53|4|4|0|552|0|0|q849.658.0.45|agi=17,def=10
22272|Forest's Embrace|132723|3|50|4|2|0|151|0|0|q854.0.0.50|heal=44,int=9,mp5=6,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=8
22274|Grizzled Pelt|132723|3|50|4|2|0|151|0|0|q854.0.0.50|agi=16,sta=13,str=17
22301|Ironweave Robe|132689|3|58|4|1|400|89|0|0|d532.855.0|barmor=130,int=15,sta=24
22409|Tunic of the Crescent Moon|132723|3|58|4|2|0|176|0|0|d532.583.20|crit=1,int=12,sp=15,spi=11,sta=14
226776|Feralheart Vest|132741|4|55|4|2|1024|185|0|0|v865.287.2;v866.161.1|int=18,sp=26,sta=17
226783|Feralheart Embrace|132741|4|55|4|2|1024|185|0|0|v865.287.2;v866.161.1|barmor=140,heal=37,int=16,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15,sta=16
226795|Feralheart Tunic|132741|4|55|4|2|1024|185|0|0|v865.287.2;v866.161.1|agi=15,crit=1,int=12,spi=11,sta=17,str=16
226804|Feralheart Armor|132741|4|55|4|2|1024|185|0|0|v865.287.2;v866.161.1|agi=12,barmor=120,def=5,sta=29,str=18
226825|Darkmantle Tunic|132722|4|55|4|2|8|185|0|0|v865.287.2;v866.161.1|agi=31,hit=1.5,spi=10,sta=15
226862|Breastplate of Heroism|132738|4|55|4|4|1|684|0|0|v865.287.2;v866.161.1|agi=13,hit=1,sta=26,str=21
226872|Chestguard of Heroism|132738|4|55|4|4|1|684|0|0|v865.287.2;v866.161.1|agi=12,def=9,sta=29,str=18
226886|Beastmaster's Tunic|132625|4|55|4|3|4|387|0|0|v865.287.2;v866.161.1|agi=25,crit=1,int=13,sta=16
226906|Deathmist Robe|132690|4|55|4|1|256|93|0|0|v865.287.2;v866.161.1|int=22,sp=11,spi=14,sta=23
226932|Sorcerer's Robes|132666|4|55|4|1|128|93|0|0|v865.287.2;v866.161.1|int=25,sp=16,spi=11,sta=14
226945|Virtuous Robe|132652|4|55|4|1|16|93|0|0|v865.287.2;v866.161.1|crit=1,heal=37,int=16,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15,sta=16
226960|Virtuous Gown|132652|4|55|4|1|16|93|0|0|v865.287.2;v866.161.1|int=18,sp=26,spi=18,sta=17
226973|Soulforge Breastplate|132738|4|55|4|4|2|684|0|0|v865.287.2;v866.161.1|crit=1,int=17,sp=18,sta=17,str=16
226984|Soulforge Embrace|132738|4|55|4|4|2|684|0|0|v865.287.2;v866.161.1|heal=37,int=16,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15,sta=23
226992|Soulforge Chestguards|132738|4|55|4|4|2|684|0|0|v865.287.2;v866.161.1|def=5,exp=12,int=18,sp=14,sta=29
227004|Vest of The Five Thunders|132633|4|55|4|3|64|387|0|0|v865.287.2;v866.161.1|int=25,sp=16,spi=11,sta=14
227016|Tunic of The Five Thunders|132633|4|55|4|3|64|387|0|0|v865.287.2;v866.161.1|crit=1,heal=37,int=16,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15,sta=16
227024|Chain of The Five Thunders|132633|4|55|4|3|64|387|0|0|v865.287.2;v866.161.1|crit=1,int=17,sp=18,sta=17,str=16
250488|Veteran's Chain Shirt|132629|3|15|4|3|0|184|0|0|c420.0|agi=4,sta=5,str=7
250489|Guard's Chain Shirt|132631|3|15|4|3|0|184|0|0|c420.0|def=5,sta=7,str=4
250490|Protector's Chain Shirt|132629|3|15|4|3|0|184|0|0|c420.0|def=3,sp=5,sta=7
250491|Acolyte's Chain Shirt|132630|3|15|4|3|0|184|0|0|c420.0|heal=16,int=5,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=4
250492|Crusader's Chain Shirt|132631|3|15|4|3|0|184|0|0|c420.0|sp=9,sta=5,str=4
250518|Veteran's Silvered Chain Shirt|132629|3|22|4|3|0|208|0|0|c420.0|agi=6,sta=7,str=10
250519|Guard's Silvered Chain Shirt|132631|3|22|4|3|0|208|0|0|c420.0|def=7,sta=10,str=6
250520|Protector's Silvered Chain Shirt|132629|3|22|4|3|0|208|0|0|c420.0|def=7,sp=7,sta=10
250521|Acolyte's Silvered Chain Shirt|132630|3|22|4|3|0|208|0|0|c420.0|heal=22,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=6
250522|Crusader's Silvered Chain Shirt|132631|3|22|4|3|0|208|0|0|c420.0|sp=12,sta=7,str=6
250595|Enriched Thorium Breastplate|132746|3|57|4|4|0|647|0|0|c420.0|def=9,sp=14,sta=25
252434|Defender's Leather Armor|132725|3|15|4|2|0|85|0|0|c874.0|agi=3,barmor=33,sta=5,str=7
252435|Totemic Leather Armor|132716|3|15|4|2|0|85|0|0|c874.0|int=3,sp=6,sta=3,str=7
252450|Defender's Leather Tunic|132722|3|22|4|2|0|98|0|0|c874.0|agi=6,barmor=51,sta=8,str=6
252451|Totemic Leather Tunic|132717|3|22|4|2|0|98|0|0|c874.0|int=5,sp=7,sta=6,str=8
252490|Brawler's Leather Armor|132722|3|15|4|2|0|85|0|0|c874.0|agi=7,spi=3,sta=3,str=5
252491|Trapper's Leather Armor|132723|3|15|4|2|0|85|0|0|c874.0|agi=7,int=3,spi=3,sta=5
252492|Stormrider's Leather Armor|132718|3|15|4|2|0|85|0|0|c874.0|int=5,sp=8,spi=3,sta=3
252493|Wisdom's Leather Armor|132715|3|15|4|2|0|85|0|0|c874.0|heal=15,int=5,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=3,sta=3
252508|Brawler's Leather Tunic|132717|3|22|4|2|0|98|0|0|c874.0|agi=8,spi=5,sta=6,str=6
252509|Trapper's Leather Tunic|132716|3|22|4|2|0|98|0|0|c874.0|agi=8,int=6,spi=5,sta=6
252510|Stormrider's Leather Tunic|132717|3|22|4|2|0|98|0|0|c874.0|int=6,sp=10,spi=5,sta=6
252511|Wisdom's Leather Tunic|132716|3|22|4|2|0|98|0|0|c874.0|heal=18,int=6,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=6,sta=5
253901|Filigreed Pristine Gown|132673|3|15|4|1|0|37|0|0|c323.0|heal=13,int=5,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=3,sta=4
253903|Filigreed Silky Gown|132644|3|15|4|1|0|37|0|0|c323.0|int=5,sp_frost=9,spi=3,sta=4
253905|Filigreed Flame Gown|132643|3|15|4|1|0|37|0|0|c323.0|int=5,sp_fire=9,spi=3,sta=4
253907|Filigreed Shadow Gown|132689|3|15|4|1|0|37|0|0|c323.0|int=5,sp_shadow=9,spi=3,sta=4
253909|Filigreed Pearly Gown|132692|3|15|4|1|0|37|0|0|c323.0|int=5,sp_arcane=9,spi=3,sta=4
253911|Filigreed Shining Gown|132667|3|15|4|1|0|37|0|0|c323.0|int=5,sp_holy=9,spi=3,sta=4
253961|Pristine Gown|132673|3|22|4|1|0|45|0|0|c323.0|heal=20,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=4,sta=6
253963|Silky Gown|132644|3|22|4|1|0|45|0|0|c323.0|int=7,sp_frost=13,spi=4,sta=6
253965|Flame Gown|132643|3|22|4|1|0|45|0|0|c323.0|int=7,sp_fire=13,spi=4,sta=6
253967|Shadow Gown|132689|3|22|4|1|0|45|0|0|c323.0|int=7,sp_shadow=13,spi=4,sta=6
253969|Pearly Gown|132692|3|22|4|1|0|45|0|0|c323.0|int=7,sp_arcane=13,spi=4,sta=6
253971|Shining Gown|132667|3|22|4|1|0|45|0|0|c323.0|int=7,sp_holy=13,spi=4,sta=6
260178|Honor Guard's Plate|132631|2|47|4|4|0|497|0|0|q880.753.2.0|sta=9,str=18
260181|Sentinel's Plate|132737|2|47|4|4|0|497|0|0|q881.753.1.0|sta=9,str=18
270043|Dreamer's Chestguard|132716|3|27|4|2|0|106|0|0|q686.5.2.21|spi=11,sta=5,str=10
270054|Cultist's Chestguard|132723|2|33|4|2|0|106|0|0|q699.440.2.28|spi=6,sta=8,str=8
270079|Witchdoctor's Dress|135017|2|36|4|1|0|54|0|0|q181.33.2.30|int=17
270082|Ceremonial Gown|135017|2|37|4|1|0|55|0|0|q156.33.2.32|int=11,sp=13
270096|Rebel Breastplate|132722|2|41|4|4|0|446|0|0|q139.121.1.30|sta=10,str=14
270113|Singed Cloth Robe|135007|2|45|4|1|0|65|0|0|q808.442.0.45|int=14,sp=16
270118|Cindercloth Gown|135021|3|49|4|1|0|77|0|0|q525.471.1.48|int=24,sta=16
270261|Robes of the Disgraced Thane|132650|3|13|4|1|0|35|0|0|d901.905.0|sp=8,spi=4
271098|Golemguard Chest|132624|3|13|4|3|0|178|0|0|d901.903.0|barmor=60,sta=6
271205|Abomination Bones|132637|3|15|4|3|0|184|0|0|d871.907.0|r_shadow=5,str=8
271206|Leftover Abomination Skin|132687|3|15|4|1|0|37|0|0|d871.907.0|sp_shadow=7,spi=9
271212|Bloodied Chestwraps|133684|3|17|4|2|0|89|0|0|d871.910.0|agi=7,spi=9
272459|Premier Magus Robes|132669|3|55|4|1|128|85|0|0|p0|crit=0.5,int=10,sp=14,sta=25
272472|Premier Dragonhide Breastplate|132722|3|55|4|2|1024|169|0|0|p0|crit=0.5,int=7,sta=26,str=11
272473|Premier Shadowhide Hauberk|132720|3|55|4|2|8|169|0|0|p0|ap=16,crit=1,sta=26
272479|Premier Mortarplate Armor|132751|3|55|4|4|1|627|0|0|p0|crit=1,sta=25,str=11
272487|Premier Mail Chestpiece|132638|3|55|4|3|64|354|0|0|p0|crit=0.5,int=11,sp=12,sta=25
272490|Premier Chain Breastplate|132626|3|55|4|3|4|354|0|0|p0|agi=14,ap=14,int=8,sta=19
272500|Premier Warlord's Magus Raiment|132716|4|60|4|1|128|107|0|0|p0|crit=1.07,int=13,sp=19,sta=35
272506|Premier Warlord's Mortarplate Armor|132751|4|60|4|4|1|792|0|0|p0|crit=1.07,sta=35,str=22
272514|Premier Warlord's Dragonhide Hauberk|132638|4|60|4|2|1024|210|0|0|p0|crit=1.07,int=8,sta=39,str=13
272528|Premier Warlord's Shadowhide Breastplate|132638|4|60|4|2|8|210|0|0|p0|ap=33,crit=1.07,sta=39
272530|Premier Warlord's Chain Chestpiece|132633|4|60|4|3|4|446|0|0|p0|agi=19,ap=25,int=13,sta=35
272542|Premier Warlord's Linked Armor|132633|4|60|4|3|64|446|0|0|p0|crit=1.07,int=11,sta=35,str=17
272548|Premier Felweave Robe|132716|3|55|4|1|256|85|0|0|p0|int=9,sp=18,sta=25
272560|Premier Warlord's Felweave Robe|132716|4|60|4|1|256|107|0|0|p0|crit=0.5,int=13,sp=24,sta=35
272564|Premier Satin Vestments|132716|3|55|4|1|16|85|0|0|p0|int=11,sp=14,sta=26
272576|Premier Warlord's Satin Robes|132716|4|60|4|1|16|107|0|0|p0|barmor=42,int=17,sp=22,sta=35
272625|Premier Linked Hauberk|132638|3|55|4|3|64|354|0|0|p0|crit=0.5,int=10,sta=25,str=11
272626|Premier Kodohide Chestpiece|132722|3|55|4|2|1024|169|0|0|p0|heal=33,int=9,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=7,sta=26
272634|Premier Silken Tunic|132716|3|55|4|1|16|85|0|0|p0|heal=26,int=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=6,sta=25
272722|Premier Silk Raiment|132670|3|55|4|1|128|85|0|0|p0|crit=0.5,int=10,sp=14,sta=25
272726|Premier Leather Armor|132722|3|55|4|2|8|169|0|0|p0|ap=16,crit=1,sta=26
272730|Premier Beasthide Tunic|132725|3|55|4|2|1024|169|0|0|p0|crit=0.5,int=7,sta=26,str=11
272734|Premier Chainmail Hauberk|132628|3|55|4|3|4|354|0|0|p0|agi=14,ap=14,int=8,sta=19
272739|Premier Plate Chestguard|132751|3|55|4|4|1|627|0|0|p0|crit=1,sta=25,str=11
272742|Premier Chevalier Breastplate|132738|3|55|4|4|2|627|0|0|p0|crit=0.5,int=11,sta=25,str=11
272752|Premier Field Marshal's Silk Vestments|132653|4|60|4|1|128|107|0|0|p0|crit=1.07,int=13,sp=19,sta=35
272761|Premier Field Marshal's Beasthide Breastplate|132648|4|60|4|2|1024|210|0|0|p0|crit=1.07,int=8,sta=39,str=13
272762|Premier Field Marshal's Leather Chestpiece|132648|4|60|4|2|8|210|0|0|p0|ap=33,crit=1.07,sta=39
272775|Premier Field Marshal's Chainmail Breastplate|132625|4|60|4|3|4|446|0|0|p0|agi=19,ap=25,int=13,sta=35
272782|Premier Field Marshal's Chevalier Chestplate|132738|4|60|4|4|2|792|0|0|p0|crit=1.07,int=13,sta=35,str=16
272786|Premier Field Marshal's Plate Armor|132738|4|60|4|4|1|792|0|0|p0|crit=1.07,sta=35,str=22
272800|Premier Dreadweave Robe|132666|3|55|4|1|256|85|0|0|p0|int=9,sp=18,sta=25
272805|Premier Field Marshal's Dreadweave Robe|132650|4|60|4|1|256|107|0|0|p0|crit=0.5,int=13,sp=24,sta=35
272816|Premier Voidcloth Robes|132652|3|55|4|1|16|85|0|0|p0|int=11,sp=14,sta=26
272821|Premier Field Marshal's Voidcloth Vestments|132643|4|60|4|1|16|107|0|0|p0|barmor=42,int=17,sp=22,sta=35
272852|Premier Luminous Breastplate|132738|3|55|4|4|2|627|0|0|p0|heal=22,int=7,mp5=4,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=26
273026|Garb of Florid Feathers|133684|3|26|4|2|0|105|0|0|d914.932.0|agi=9,int=15
273035|Mana-Warped Chain Shirt|132626|3|27|4|3|0|225|0|0|d934.935.0|mp5=3,sta=8,str=12
273038|Garb of Fallen Felbark|135013|3|29|4|2|0|110|0|0|d934.937.0|agi=9,int=13,sta=7
273044|Violet Sorcerer's Robes|132658|3|27|4|1|0|49|0|0|d934.939.0|int=15,sp=9
273331|Premier Field Marshal's Luminous Chestplate|132738|4|60|4|4|2|792|0|0|p0|crit=0.5,heal=34,int=14,mp5=5,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=34
273340|Premier Warlord's Mail Armor|132633|4|60|4|3|64|446|0|0|p0|crit=1.07,int=15,sp=17,sta=35
273348|Premier Warlord's Ringmail Armor|132633|4|60|4|3|64|446|0|0|p0|crit=1.07,heal=32,int=15,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=35
273357|Premier Ringmail Chestpiece|132638|3|55|4|3|64|354|0|0|p0|crit=0.5,heal=22,int=11,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=25
273371|Premier Lunarhide Tunic|132725|3|55|4|2|1024|169|0|0|p0|crit=0.5,int=11,sp=9,sta=26
273380|Premier Dreamhide Tunic|132725|3|55|4|2|1024|169|0|0|p0|heal=33,int=9,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=7,sta=26
273384|Premier Wyrmhide Chestpiece|132722|3|55|4|2|1024|169|0|0|p0|crit=0.5,int=11,sp=9,sta=26
273395|Premier Field Marshal's Lunarhide Breastplate|132648|4|60|4|2|1024|210|0|0|p0|crit=1.07,int=16,sp=15,sta=35
273403|Premier Field Marshal's Dreamhide Breastplate|132648|4|60|4|2|1024|210|0|0|p0|heal=46,int=13,sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16,spi=8,sta=35
273405|Premier Warlord's Wyrmhide Hauberk|132638|4|60|4|2|1024|210|0|0|p0|crit=1.07,int=16,sp=15,sta=35
273413|Premier Warlord's Kodohide Hauberk|132638|4|60|4|2|1024|210|0|0|p0|heal=46,int=13,sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16,spi=8,sta=35
273424|Premier Field Marshal's Mooncloth Vestments|132643|4|60|4|1|16|107|0|0|p0|heal=42,int=15,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=9,sta=35
273435|Premier Warlord's Silken Robes|132716|4|60|4|1|16|107|0|0|p0|heal=42,int=15,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=9,sta=35
273448|Premier Mooncloth Robes|132652|3|55|4|1|16|85|0|0|p0|heal=26,int=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=6,sta=25
273805|Blackrock Harness|132719|3|21|4|2|0|96|0|0|d9.944.0|ap=14,def=4,sta=8
274179|Premier Scalemail Chestpiece|132638|3|55|4|3|64|354|0|0|p0|crit=0.5,int=11,sp=12,sta=25
274187|Premier Field Marshal's Flatmail Armor|132633|4|60|4|3|64|446|0|0|p0|crit=1.07,int=11,sta=35,str=17
274194|Premier Flatmail Hauberk|132638|3|55|4|3|64|354|0|0|p0|crit=0.5,int=10,sta=25,str=11
274202|Premier Field Marshal's Scalemail Armor|132633|4|60|4|3|64|446|0|0|p0|crit=1.07,int=15,sp=17,sta=35
274210|Premier Field Marshal's Linkmail Armor|132633|4|60|4|3|64|446|0|0|p0|crit=1.07,heal=32,int=15,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=35
274219|Premier Linkmail Chestpiece|132638|3|55|4|3|64|354|0|0|p0|crit=0.5,heal=22,int=11,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=25
274230|Premier Scaled Breastplate|132738|3|55|4|4|2|627|0|0|p0|crit=0.5,int=11,sta=25,str=11
274238|Premier Warlord's Scaled Chestplate|132738|4|60|4|4|2|792|0|0|p0|crit=1.07,int=13,sta=35,str=16
274244|Premier Lamellar Breastplate|132738|3|55|4|4|2|627|0|0|p0|heal=22,int=7,mp5=4,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=26
274252|Premier Warlord's Lamellar Chestplate|132738|4|60|4|4|2|792|0|0|p0|crit=0.5,heal=34,int=14,mp5=5,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=34
274428|Dark Golem Breastplate|132745|3|39|4|4|0|471|0|0|d173.952.0|parry=1,sta=10,str=5
274611|Robe of the Drowned|132651|3|35|4|1|0|58|0|0|d915.963.0|int=11,mp5=4,sta=15
274639|Sacrificial Chain Vest|132747|3|42|4|3|0|284|0|0|d360.964.0|ap=34,int=6,spi=16
274651|Zealot Plate|132746|3|43|4|4|0|509|0|0|d360.967.0|str=13
274758|Coldmetal Guard|132750|2|50|4|4|0|524|0|0|v980.555.0;r979.5.0|sta=11,str=19
274938|Gnollhide Tunic|132717|2|35|4|2|0|110|0|0|q983.982.1.0|agi=11,spi=11
274941|Bristle Hills Mystic Robe|132665|2|35|4|1|0|53|0|0|q983.982.1.0|int=11,sp=12
274942|Bristlepelt Vest|132717|2|35|4|2|0|110|0|0|q983.982.2.0|agi=8,sta=12
274946|Gnollblood Robe|132665|2|35|4|1|0|53|0|0|q983.982.2.0|sp=11,spi=11
275005|Krol'dok Warplate Chest|132736|3|41|4|4|0|490|0|0|d896.991.0|def=13,sta=10,str=10
275708|Ghansurok Hide Tunic|132725|3|56|4|2|0|172|0|0|q1011.890.0.0|agi=26,r_nature=15,sta=11
275832|Crowfeather Tunic|132721|2|52|4|2|0|148|0|0|q1019.890.0.0|agi=11,int=10,sp=20
276394|Luxurious Smoking Jacket|132688|3|57|4|1|0|84|0|0|d532.1033.0|int=18,r_fire=20,sp=17
276399|Plate of the Scarlet Bastion|132744|3|56|4|4|0|627|0|0|d532.1034.0|heal=35,mp5=7,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=18
276739|Cutthroat Chestguard|132747|3|49|4|3|0|322|0|0|d1037.1040.0|ap=32,hit=1,sta=20
276745|Beastbond Robe|132661|3|50|4|1|0|78|0|0|d1037.1042.0|int=16,spi=16
277213|Dro'zem's Tunic|133765|3|20|4|1|0|43|0|0|o18.1055.0|int=9,sp=11
277221|Grimtotem Naturalist's Tunic|132721|2|40|4|2|0|121|0|0|q1057.397.2.0|agi=10,str=14
278207|Ironoak Breastplate|132746|4|60|4|4|0|738|0|0|R732.733.0|def=11,sta=37,str=10
278236|Robe of Withered Boughs|132683|4|60|4|1|0|100|0|0|R732.928.0|hit=2,int=12,sp=30,sta=11
278251|Blightbark Hauberk|132626|4|60|4|3|0|416|0|0|R732.928.0|hit=1.6,int=14,sp=27,spi=14,sta=16
278255|Echoesworn Brigandine|132741|4|60|4|2|0|205|0|0|R732.1070.0|heal=37,int=27,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=20,sta=18
278275|Cuirass of the Broken Oath|132627|4|60|4|3|0|446|0|0|R732.734.0|agi=27,crit=1.5,int=18,sta=21
278296|Aerieguard Breastplate|132749|4|60|4|4|0|792|0|0|R732.734.0|heal=51,int=32,sp_arcane=17,sp_fire=17,sp_frost=17,sp_holy=17,sp_nature=17,sp_shadow=17,spi=10,sta=18
278299|Robe of Veiled Stars|135021|4|60|4|1|0|100|0|0|R732.1071.0|heal=37,int=13,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=21
278307|Starshaper Vestments|132655|4|60|4|2|0|197|0|0|R732.1071.0|crit=1,int=21,sp=36,sta=15
278314|Chain of the Dark Elder|132629|4|60|4|3|0|434|0|0|R732.1072.0|agi=19,int=17,sp=19,str=28
278420|Robe of Unseen Whispers|132680|4|55|4|1|0|100|0|0|R732.1074.0|heal=51,int=18,sp_arcane=17,sp_fire=17,sp_frost=17,sp_holy=17,sp_nature=17,sp_shadow=17,spi=19,sta=18
278422|Gloomhide Chestguard|132742|4|60|4|3|0|416|0|0|R732.1074.0|crit=1,heal=68,int=21,sp_arcane=23,sp_fire=23,sp_frost=23,sp_holy=23,sp_nature=23,sp_shadow=23,spi=15
278429|Dreambound Husk|132721|4|60|4|2|0|215|0|0|R732.894.0|agi=13,def=12,sta=21,str=33
278449|Tunic of the Restless|132718|4|60|4|2|0|210|0|0|R732.1076.0|agi=31,hit=1.3,r_shadow=10,sta=20
278452|Warplate of Burden|132747|4|60|4|4|0|814|0|0|R732.894.0|agi=22,crit=1,str=39
278500|Convergence Plate|132745|4|60|4|4|0|846|0|0|R732.1071.0|exp=12,int=16,sp_holy=24,sta=23,str=26
278509|Vest of the Lightless Sky|132717|4|60|4|2|0|197|0|0|R732.733.0|agi=18,crit=1.5,hit=1,sta=15,str=23
278541|Vest of Unshackled Beasts|132642|4|60|4|1|0|105|0|0|R732.1072.0|int=23,sp=30,sta=13
278544|Wildfang Chainmail|132627|4|60|4|3|0|434|0|0|R732.1072.0|agi=23,hit=1,int=22,sta=16
278608|Demonhide Harness|132720|4|60|4|2|0|215|0|0|R735.1081.0|crit=1,heal=44,int=13,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=20,sta=23
278662|Garb of Endless Gleam|132653|4|60|4|1|0|100|0|0|R735.1082.0|crit=1,heal=29,int=12,r_arcane=18,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=26
278931|Breastplate of the Drowned Moon|132633|4|60|4|3|0|434|0|0|R735.1084.0|crit=1.5,int=23,sp=27,sta=12
278935|Scarletfang Vest|132715|4|60|4|2|0|205|0|0|R735.1083.0|agi=38,exp=11,hit=2
278964|Darlissa's Embrace|132658|4|60|4|1|0|107|0|0|R735.1079.0|sp=30,sta=19
278973|Warhide Vest|132639|4|60|4|3|0|458|0|0|R735.1081.0|agi=29,int=22,sta=20
278979|Warden's Resolve|132751|4|60|4|4|0|814|0|0|R735.899.0|bv=30,def=10,sta=29,str=20
279486|Dynastic Breastplate|132748|4|60|4|4|0|738|0|0|R732.928.0|crit=1.5,hit=1.3,sta=21,str=24
279869|Remembrance Armor|132624|2|19|4|3|0|180|0|0|q1104.0.1.16|int=3,sta=5,str=3
279881|Intrepid Explorer's Chainmail|132624|3|37|4|3|0|262|0|0|q1110.161.1.30|agi=12,spi=16,sta=8
280013|Frostfang Mail Vest|132629|3|58|4|3|0|370|0|0|d1122.1128.0|heal=40,mp5=8,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,sta=17
280016|Spiderchitin Wrap|132742|3|58|4|2|0|176|0|0|d1122.1129.0|sta=24,str=18
280027|Crownroar Chestplate|132744|3|58|4|4|0|657|0|0|d1122.1133.0|crit=1,heal=40,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=21
280057|Robes of Dark Summons|132666|3|54|4|1|0|84|0|0|d658.1136.0|hit=1.8,sp=21,sta=14
280073|Burnished Pridescales|132742|3|56|4|4|0|637|0|0|d658.1141.0|hit=1,spi=19,sta=16,str=16
280079|Lunarlight Robe|132718|3|52|4|2|0|163|0|0|d658.1144.0|spi=14,sta=17
280084|Furbolg Rib Protector|132721|3|52|4|3|0|338|0|0|d658.1146.0|agi=20,hit=1.5,sta=15
280210|Ritualforged Breastplate|132723|4|60|4|3|0|458|0|0|R732.1078.0|hit=1,int=15,sp=23,sta=21,str=21
280450|Manaflare Robes|7672595|4|60|4|1|128|110|0|0|R732.1078.0|crit=1.07,hit=1.2,int=16,r_nature=10,sp=21,sta=23
280879|Grimstitch Chestpiece|7583593|4|60|4|2|8|215|0|0|R732.1078.0|agi=29,crit=1,hit=1.6,r_nature=10,sta=22
280883|Demonheart Robes|7583599|4|60|4|1|256|110|0|0|R732.1078.0|hit=2.1,int=17,r_nature=10,sp=21,sta=23
280896|Wildstalker's Breastplate|7699436|4|60|4|3|4|458|0|0|R732.1078.0|agi=29,crit=1,int=17,r_nature=10,sta=21
280902|Breastplate of Glory|7699248|4|60|4|4|1|814|0|0|R732.1078.0|exp=17,hit=1.9,r_nature=10,sta=23,str=22
280908|Chestguard of Glory|7699248|4|60|4|4|1|814|0|0|R732.1078.0|agi=7,def=10,hit=1.1,r_nature=10,sta=31,str=20
280912|Robes of Conviction|7699047|4|60|4|1|16|110|0|0|R732.1078.0|crit=1.07,heal=39,int=16,r_nature=10,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=16,sta=22
280919|Garb of Conviction|7699047|4|60|4|1|16|110|0|0|R732.1078.0|hit=1.9,int=17,r_nature=10,sp=24,sta=23
280928|Justice Breastplate|7699054|4|60|4|4|2|814|0|0|R732.1078.0|exp=16,int=17,r_nature=10,sp=15,sta=22,str=19
280934|Justice Tunic|7699054|4|60|4|4|2|814|0|0|R732.1078.0|crit=1.07,heal=37,int=22,r_nature=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=21
280941|Justice Chestguard|7699054|4|60|4|4|2|814|0|0|R732.1078.0|block=2.2,def=8,int=20,r_nature=10,sp=16,sta=29
280950|Spiritcaller Breastplate|7672670|4|60|4|3|64|458|0|0|R732.1078.0|heal=37,int=22,r_nature=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=19,sta=23
280955|Spiritcaller Armor|7672670|4|60|4|3|64|458|0|0|R732.1078.0|crit=1,int=20,r_nature=10,sp=13,sta=21,str=22
280961|Spiritcaller Embrace|7672670|4|60|4|3|64|458|0|0|R732.1078.0|crit=1,int=19,r_nature=10,sp=23,spi=10,sta=22
280974|Grovekeeper Chestguard|7699563|4|60|4|2|1024|215|0|0|R732.1078.0|heal=37,int=22,r_nature=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=19,sta=23
280988|Grovekeeper Armor|7699563|4|60|4|2|1024|215|0|0|R732.1078.0|agi=13,def=8,r_nature=10,sta=29,str=18
280994|Grovekeeper Leathers|7699563|4|60|4|2|1024|215|0|0|R732.1078.0|agi=22,int=15,r_nature=10,sta=23,str=20
281000|Grovekeeper Vest|7699563|4|60|4|2|1024|215|0|0|R732.1078.0|hit=1.3,int=19,r_nature=10,sp=19,spi=17,sta=22
281299|Profane Ritual Robes|132646|2|44|4|2|0|131|0|0|q1158.404.2.0|agi=17,sta=9
281303|Bleached Scale Vest|132634|2|39|4|3|0|245|0|0|q1159.189.0.0|int=15,str=6
281666|Robes of the Blind Cultist|132658|2|41|4|1|0|60|0|0|o982.1172.0|sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16,spi=11
281891|Fishscale Hauberk|132624|2|41|4|3|0|254|0|0|o121.1175.0|agi=11,spi=5,sta=13
282008|Wyrmak's Cuirass|132746|3|42|4|4|0|499|0|0|o301.1181.0|sp=11,sta=21,str=9
282094|Blackheart's Vest|132718|2|47|4|2|0|137|0|0|o442.1200.0|agi=15,spi=-5,str=16
282633|Mastrogonde's Sinister Gown|132658|3|48|4|1|0|76|0|0|o442.1211.0|int=12,sp_shadow=11,spi=17,sta=12
284061|Berserker's Wraps|132719|2|45|4|2|0|132|0|0|o404.1227.0|agi=5,sta=8,str=16
284162|Mossflayer Witchdoctor's Robe|132642|2|56|4|1|0|79|0|0|o576.1247.0|hp5=29,int=8,mp5=5
284215|Ancient Lichen Vestments|132720|3|53|4|2|0|165|0|0|o509.1250.0|int=16,sp=20,spi=18
285088|Ooze Dripping Robes|132642|2|39|4|1|0|58|0|0|o189.1283.0|int=12,r_nature=7,sta=9
286571|Silithid Hauberk|132631|2|47|4|3|0|283|0|0|o400.1312.0|agi=16,int=12
286590|Silithid Queen's Husk|132743|3|56|4|4|0|637|0|0|o841.1314.0|ap=24,crit=1,sta=23
286639|Ambassador's Bloodrobes|132659|3|33|4|1|0|55|0|0|o60.1323.0|spi=6,sta=12
286978|Rotmender's Garb|135008|3|18|4|1|0|41|0|0|d871.584.0|heal=11,int=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
286999|Deathcrawler's Chest|132722|3|35|4|2|0|121|0|0|d915.584.0|agi=11,def=5,sta=12,str=7
287020|Defias Enforcer's Chest|132723|3|49|4|2|0|156|0|0|d1037.584.0|agi=22,sta=11,str=14
287037|Shaper's Robe|132692|3|55|4|1|0|85|0|0|d1122.584.0|int=15,sp=18,spi=15
]==]
ns.LOOT[6] = [==[
3217|Foreman Belt|132512|2|10|4|1|0|16|0|0|q84.36.1.10|spi=2,sta=2
3344|Captain Sander's Sash|133694|2|10|4|1|0|16|0|0|q88.2.0.10|spi=2,sta=2
3562|Belt of Vindication|132494|3|24|4|2|0|57|0|0|q16.9.1.22|agi=7,sta=3
3747|Meditative Sash|132499|2|25|4|2|0|53|0|0|q111.55.2.24|spi=5,sta=6
3753|Shepherd's Girdle|132506|2|30|4|2|0|56|0|0|q114.55.1.30|sp=7,sta=7
3758|Crusader Belt|132495|2|28|4|3|0|117|0|0|q116.117.1.26|sta=6,str=7
3985|Monogrammed Sash|133694|2|46|4|1|0|30|0|0|o121.122.86|int=10,sta=5
4117|Scorching Sash|133694|2|39|4|1|0|33|0|0|q131.121.0.38|sp_fire=13,spi=9
4131|Belt of Corruption|132506|2|39|4|2|0|67|0|0|q145.121.0.35|int=9,sta=9
5275|Binding Girdle|132490|2|10|4|2|0|39|0|0|q201.60.2.9|int=3
5328|Cinched Belt|132492|2|10|4|3|0|81|0|0|q201.60.2.9|sta=2,str=2
5355|Beastmaster's Girdle|132493|2|23|4|2|0|51|0|0|q221.60.2.10|agi=5,sta=5
5609|Steadfast Cinch|132492|2|17|4|2|0|45|0|0|q228.209.1.10|sta=3,str=4
6319|Girdle of the Blindwatcher|132492|3|21|4|2|0|54|0|0|d25.246.50|sp=7,sta=5
6392|Belt of Arugal|132499|3|23|4|1|0|26|0|0|d25.245.33|agi=2,int=3,sp=9,spi=5
6460|Cobrahn's Grasp|132492|3|17|4|3|0|107|0|0|d196.252.33|agi=3,str=7
6477|Grassland Sash|132491|2|15|4|1|0|19|0|0|q207.60.2.14|int=3,sta=3
6719|Windborne Belt|132504|2|25|4|2|0|53|0|0|q276.189.1.25|agi=6,sta=5
6726|Razzeric's Customized Seatbelt|132504|2|36|4|1|0|30|0|0|q280.281.0.29|int=12,sta=1
6740|Azure Sash|132499|2|24|4|2|0|52|0|0|q284.278.2.20|int=7,sta=3
6742|Stonefist Girdle|132524|3|31|4|3|0|134|0|0|q151.62.1.29;q152.62.2.29|barmor=100,sta=5,str=6
6780|Lilac Sash|132513|2|31|4|1|0|27|0|0|q293.98.2.30|int=9,spi=3
6788|Kolkar Hunter's Belt|132500|2|35|4|2|0|65|0|0|q292.98.0.30|agi=8,sta=9
6908|Ghamoo-ra's Bind|132513|3|22|4|1|0|25|0|0|d5.308.50|sp=8,sta=7
6911|Moss Cinch|132514|3|25|4|2|0|58|0|0|d5.309.33|sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=5
7000|Heartwood Girdle|132493|2|22|4|2|0|50|0|0|q320.5.1.20|sp=6,sta=5
7107|Belt of the Stars|132495|2|28|4|3|0|117|0|0|q324.24.1.20|sta=6,str=6
9636|Swashbuckler Sash|133694|2|40|4|1|0|33|0|0|q399.400.0.40|sta=9,str=10
9657|Vinehedge Cinch|132506|2|44|4|2|0|74|0|0|q409.397.1.44|sta=3,str=14
9666|Stronghorn Girdle|132515|2|45|4|3|0|154|0|0|q413.397.2.45|int=10,sta=11
9682|Leather Chef's Belt|132494|2|39|4|2|0|67|0|0|q415.301.2.35|int=12,sta=3
9687|Grappler's Belt|132506|2|30|4|2|0|55|0|0|q417.98.1.30|sta=5,str=7
9705|Tharg's Shoelace|132491|2|38|4|2|0|66|0|0|q419.189.2.38|str=13
10403|Blackened Defias Belt|132515|3|17|4|2|0|50|0|0|d3.195.30|ap=18
10412|Belt of the Fang|132519|3|16|4|2|0|49|0|0|d196.222.33|agi=3,sta=5
10462|Shadowy Belt|132515|2|46|4|1|0|35|0|0|q426.0.0.46|int=11,spi=4,sta=7
10706|Nightscale Girdle|132522|2|42|4|3|0|145|0|0|q436.397.1.38|sta=2,str=14
10747|Teacher's Sash|132500|2|37|4|1|0|30|0|0|q445.74.1.37|int=12,sta=1
10768|Boar Champion's Belt|132500|3|37|4|3|0|147|0|0|d440.447.33|sta=6,str=15
10771|Deathmage Sash|132513|3|36|4|1|0|33|0|0|d440.450.33|int=15,sp=7
10798|Atal'alarion's Tusk Ring|132504|3|46|4|4|0|302|0|0|d40.456.33|hp5=8,sta=8,str=18
10820|Jackseed Belt|132498|2|10|4|1|0|16|0|0|q460.60.2.10|int=3
11229|Brightscale Girdle|132495|2|27|4|3|0|115|0|0|q239.12.1.26|sta=6,str=6
11662|Ban'thok Sash|132518|3|49|4|1|0|43|0|0|d471.476.25|hit=1,int=10,sp=12,sta=10
11686|Girdle of Beastial Fury|132501|3|50|4|2|0|89|0|0|d471.479.25|ap=30,def=6,sta=10,str=8
11703|Stonewall Girdle|132505|3|50|4|4|0|324|0|0|d471.481.25|barmor=160,def=4,sta=12,str=6
11783|Chillsteel Girdle|132522|3|52|4|3|0|190|0|0|d471.489.25|heal=18,int=16,r_frost=10,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=7
11807|Sash of the Burning Heart|132500|3|53|4|1|0|46|0|0|d471.491.25|int=10,sp_fire=14,spi=10,sta=10
11861|Girdle of Reprisal|132516|2|43|4|3|0|143|0|0|q499.442.0.43|str=12
11866|Nagmara's Whipping Belt|132500|3|50|4|2|0|89|0|0|q502.471.0.50|def=9,sta=14,str=8
11909|Excavator's Utility Belt|132498|2|50|4|2|0|81|0|0|q517.512.0.49|int=16,sta=4
11936|Relic Hunter Belt|132512|2|15|4|1|0|19|0|0|q233.209.1.15|int=4,spi=2,str=2
12083|Valconian Sash|132500|2|53|4|1|0|42|0|0|q530.471.0.52|r_fire=6,sp=17,sta=6
12115|Stalwart Clutch|132523|2|51|4|4|0|300|0|0|q535.471.2.48;q536.471.1.48|def=6,spi=9,sta=9
12466|Dawnspire Cord|132500|3|48|4|1|0|43|0|0|d40.455.5|heal=18,int=19,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
12589|Dustfeather Sash|132500|3|56|4|1|0|49|0|0|d538.547.20|int=17,sp=9,sta=10
12606|Crystallized Girdle|132499|3|56|4|2|0|97|0|0|d538.547.20|int=19,sp=13,spi=6,sta=6
12634|Chiselbrand Girdle|132502|3|55|4|3|0|199|0|0|d538.551.33|ap=44,spi=6,sta=6
13142|Brigam Girdle|132522|3|58|4|4|0|369|0|0|d538.548.25|hit=1,sta=18,str=14
13252|Cloudrunner Girdle|132499|3|55|4|2|0|95|0|0|d538.577.15|agi=14,barmor=120,str=13
13384|Rainbow Girdle|132519|3|53|4|4|0|341|0|0|d532.587.20|agi=8,sp=12,spi=8,sta=10,str=10
13387|Foresight Girdle|132510|3|56|4|3|0|202|0|0|d532.589.20|hp5=15
13403|Grimgore Noose|132491|3|55|4|1|0|48|0|0|d532.594.20|heal=11,int=18,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=10,sta=9
13502|Handcrafted Mastersmith Girdle|132512|3|58|4|4|0|369|0|0|d538.598.14|agi=10,barmor=150,sta=10,str=11
13526|Flamescarred Girdle|132498|3|57|4|2|0|98|0|0|d532.600.20|def=5,r_fire=20,sta=12
13956|Clutch of Andros|132501|3|56|4|1|0|49|0|0|d580.603.11|hit=1,int=19,sta=10
13959|Omokk's Girth Restrainer|132502|3|55|4|4|0|353|0|0|q606.538.2.55;q607.538.1.55|crit=1,sta=9,str=14
13962|Vosh'gajin's Strand|132504|3|55|4|2|0|95|0|0|q606.538.2.55;q607.538.1.55|crit=1,def=6,dodge=1,sta=6
14502|Frostbite Girdle|132499|3|58|4|2|0|98|0|0|d580.581.16|agi=15,r_frost=10,sta=15,str=3
14614|Bloodmail Belt|132512|3|56|4|3|0|202|0|0|d580.619.4|agi=12,int=9,sta=11,str=12
14620|Deathbone Girdle|132501|3|56|4|4|0|358|0|0|d580.619.4|def=9,int=11,sta=15
14636|Cadaverous Belt|132505|3|56|4|2|0|97|0|0|d580.619.4|ap=40,dodge=0.5,sta=12
15399|Dryweed Belt|132495|2|11|4|2|0|38|0|0|q625.209.1.11|int=2
15404|Breakwater Girdle|132499|2|15|4|3|0|91|0|0|q208.209.1.15|agi=2,sta=3
15469|Windsong Cinch|132499|2|25|4|2|0|52|0|0|q637.281.2.25|ap=12,sta=5
15587|Ringtail Girdle|132523|2|31|4|2|0|57|0|0|q639.98.2.31|ap=16,sta=5
15588|Bracesteel Belt|132510|2|31|4|3|0|120|0|0|q639.98.2.31|agi=4,sta=7,str=4
15707|Brantwood Sash|132497|2|53|4|1|0|42|0|0|q647.509.0.48|int=10,spi=10,sta=9
15709|Gearforge Girdle|132522|2|53|4|4|0|310|0|0|q647.509.0.48|agi=4,sta=5,str=16
15791|Turquoise Sash|132499|2|53|4|1|0|42|0|0|q651.555.1.53|agi=6,int=15,spi=6
15813|Gold Link Belt|132511|2|53|4|3|0|170|0|0|q655.559.0.53|int=12,sta=12
15859|Seapost Girdle|132512|2|55|4|3|0|179|0|0|q663.538.2.55|sp=9,spi=13,sta=8
16367|Knight-Captain's Silk Sash|132511|3|55|4|1|128|48|0|0|p12|int=17,spi=10,sta=10
16398|Knight-Captain's Leather Belt|132512|3|55|4|2|8|95|0|0|p12|agi=15,sta=14,str=9
16399|Knight-Captain's Dragonhide Girdle|132512|3|55|4|2|1024|95|0|0|p12|int=15,spi=8,sta=10,str=5
16400|Knight-Captain's Chain Girdle|132517|3|55|4|3|4|199|0|0|p12|agi=14,int=9,sta=15
16411|Knight-Captain's Lamellar Cinch|132516|3|55|4|4|2|353|0|0|p12|int=10,spi=9,sta=15,str=9
16439|Marshal's Silk Sash|132511|4|60|4|1|128|56|0|0|p16|int=23,spi=15,sta=15
16447|Marshal's Dragonhide Waistguard|132512|4|60|4|2|1024|111|0|0|p16|int=25,spi=10,sta=18
16458|Marshal's Leather Cinch|132512|4|60|4|2|8|111|0|0|p16|agi=15,sta=11,str=26
16464|Marshal's Chain Girdle|132517|4|60|4|3|4|234|0|0|p16|agi=18,int=18,sta=18,str=5
16470|Marshal's Lamellar Belt|132516|4|60|4|4|2|415|0|0|p16|agi=8,int=16,spi=16,sta=16,str=8
16482|Marshal's Plate Girdle|132516|4|60|4|4|1|415|0|0|p16|agi=12,sta=15,str=25
16488|Legionnaire's Silk Belt|132502|3|55|4|1|128|48|0|0|p12|int=17,spi=10,sta=10
16495|Legionnaire's Dragonhide Waistband|132495|3|55|4|2|1024|95|0|0|p12|int=15,spi=8,sta=10,str=5
16500|Legionnaire's Leather Girdle|132495|3|55|4|2|8|95|0|0|p12|agi=15,sta=14,str=9
16529|Legionnaire's Chain Girdle|132503|3|55|4|3|4|199|0|0|p12|agi=14,int=9,sta=15
16537|General's Silk Sash|132502|4|60|4|1|128|56|0|0|p16|int=23,spi=15,sta=15
16547|General's Plate Girdle|132498|4|60|4|4|1|415|0|0|p16|agi=12,sta=15,str=25
16556|General's Dragonhide Belt|132495|4|60|4|2|1024|111|0|0|p16|int=25,spi=10,sta=18
16557|General's Leather Girdle|132495|4|60|4|2|8|111|0|0|p16|agi=15,sta=11,str=26
16572|General's Chain Girdle|132503|4|60|4|3|4|234|0|0|p16|agi=18,int=18,sta=18,str=5
16575|General's Mail Waistband|132503|4|60|4|3|64|234|0|0|p16|int=25,spi=10,sta=15,str=5
16608|Aquarius Belt|132515|2|16|4|2|1024|40|0|0|q676.0.2.16;q676.0.1.16|int=2,sta=2
16659|Deftkin Belt|132498|2|23|4|2|0|50|0|0|q679.12.2.23|agi=4,ap=12,sta=3
16975|Warsong Sash|132491|3|22|4|1|0|25|0|0|q689.12.2.22|sp=11,sta=4
16987|Screecher Belt|132494|2|22|4|2|0|50|0|0|q691.30.2.18|ap=12,int=5,spi=2,sta=3
17565|Knight-Captain's Dreadweave Belt|132511|3|55|4|1|256|48|0|0|p12|int=17,spi=10,sta=10
17574|Legionnaire's Dreadweave Belt|132502|3|55|4|1|256|48|0|0|p12|int=17,spi=10,sta=10
17585|Marshal's Dreadweave Sash|132511|4|60|4|1|256|56|0|0|p16|int=23,spi=15,sta=15
17589|General's Dreadweave Belt|132502|4|60|4|1|256|56|0|0|p16|int=23,spi=15,sta=15
17597|Knight-Captain's Satin Cord|132511|3|55|4|1|16|48|0|0|p12|int=17,spi=10,sta=10
17609|Marshal's Satin Sash|132511|4|60|4|1|16|56|0|0|p16|int=23,spi=15,sta=15
17614|Legionnaire's Satin Sash|132502|3|55|4|1|16|48|0|0|p12|int=17,spi=10,sta=10
17621|General's Satin Cinch|132502|4|60|4|1|16|56|0|0|p16|int=23,spi=15,sta=15
17750|Chloromesh Girdle|132514|3|46|4|1|0|41|0|0|d710.718.25|r_nature=20,sta=6
17755|Satyrmane Sash|132513|3|45|4|1|0|40|0|0|d710.719.33|int=10,r_shadow=10,sp=14,sta=7
17778|Sagebrush Girdle|132514|2|44|4|2|0|74|0|0|q721.710.2.41;q721.710.1.41|agi=11,int=9
18104|Feralsurge Girdle|132492|3|58|4|3|0|208|0|0|d538.546.21|int=11,mp5=8,str=9
18327|Whipvine Cord|132506|3|54|4|1|0|47|0|0|d737.742.19|heal=29,int=9,mp5=6,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10
18391|Eyestalk Cord|132515|3|57|4|2|0|98|0|0|d737.750.19|heal=31,int=18,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=9
18393|Warpwood Binding|132523|3|56|4|3|0|202|0|0|d737.747.25|agi=13,crit=1,int=6,sta=9
18451|Hyena Hide Belt|132505|2|55|4|2|0|87|0|0|d737.762.12|ap=22,barmor=70,sta=13
18475|Oddly Magical Belt|132496|2|55|4|1|0|44|0|0|d737.772.0|sp=16,sta=13
18505|Mugger's Belt|132491|3|57|4|2|0|98|0|0|d737.774.25|crit=1,sta=15
18529|Elemental Plate Girdle|132507|3|56|4|4|0|358|0|0|d737.772.0|sta=10,str=17
18721|Barrage Girdle|132507|3|56|4|3|0|202|0|0|d532.588.10|int=8,sp=23,spi=6,sta=8
18740|Thuzadin Sash|132502|3|56|4|1|0|49|0|0|d532.601.20|int=12,sp=12,spi=11,sta=11
19087|Frostwolf Plate Belt|132524|3|55|4|4|0|353|0|0|v791.706.2;v792.117.2;p0|agi=7,r_frost=5,sta=8,str=18
19088|Frostwolf Mail Belt|132507|3|55|4|3|0|199|0|0|v791.706.2;v792.117.2;p0|agi=12,int=12,r_frost=5,sta=12
19089|Frostwolf Leather Belt|132515|3|55|4|2|0|95|0|0|v791.706.2;v792.117.2;p0|agi=10,r_frost=5,sta=15,str=11
19090|Frostwolf Cloth Belt|132493|3|55|4|1|0|48|0|0|v791.706.2;v792.117.2;p0|int=10,r_frost=5,sp=18,sta=11
19091|Stormpike Plate Girdle|132524|3|55|4|4|0|353|0|0|v793.706.1;v794.117.1;p0|agi=7,r_frost=5,sta=8,str=18
19092|Stormpike Mail Girdle|132507|3|55|4|3|0|199|0|0|v793.706.1;v794.117.1;p0|agi=12,int=12,r_frost=5,sta=12
19093|Stormpike Leather Girdle|132515|3|55|4|2|0|95|0|0|v793.706.1;v794.117.1;p0|agi=10,r_frost=5,sta=15,str=11
19094|Stormpike Cloth Girdle|132493|3|55|4|1|0|48|0|0|v793.706.1;v794.117.1;p0|int=10,r_frost=5,sp=18,sta=11
19125|Seared Mail Girdle|132505|2|45|4|3|0|151|0|0|q806.442.0.45|agi=12,sta=7
20041|Highlander's Plate Girdle|132503|3|58|4|4|0|369|0|0|v828.33.1;r827.6.1;p0|crit=1,sta=10,str=17
20042|Highlander's Lamellar Girdle|132503|3|58|4|4|0|369|0|0|v828.33.1;r827.6.1;p0|crit=1,int=10,sta=6,str=15
20043|Highlander's Chain Girdle|132509|3|58|4|3|0|208|0|0|v828.33.1;r827.6.1;p0|ap=34,crit=1,sta=10
20044|Highlander's Mail Girdle|132509|3|58|4|3|0|208|0|0|v828.33.1;r827.6.1;p0|crit=1,int=17,sta=10
20045|Highlander's Leather Girdle|132506|3|58|4|2|0|99|0|0|v828.33.1;r827.6.1;p0|ap=34,barmor=60,crit=1,sta=7
20046|Highlander's Lizardhide Girdle|132506|3|58|4|2|0|99|0|0|v828.33.1;r827.6.1;p0|barmor=60,crit=1,int=17,sta=7
20047|Highlander's Cloth Girdle|132506|3|58|4|1|0|50|0|0|v828.33.1;r827.6.1;p0|barmor=100,crit=1,int=6,sp=14,sta=7
20088|Highlander's Chain Girdle|132509|3|48|4|3|0|178|0|0|v828.33.1;r827.6.1;p0|ap=20,crit=1,sta=8
20089|Highlander's Chain Girdle|132509|3|40|4|3|0|149|0|0|v828.33.1;r827.6.1;p0|ap=8,crit=1,sta=6
20090|Highlander's Chain Girdle|132509|3|28|4|2|0|61|0|0|v828.33.1;r827.6.1;p0|ap=24,sta=5
20097|Highlander's Cloth Girdle|132506|3|48|4|1|0|43|0|0|v828.33.1;r827.6.1;p0|barmor=70,crit=1,int=5,sp=9,sta=6
20098|Highlander's Cloth Girdle|132506|3|38|4|1|0|35|0|0|v828.33.1;r827.6.1;p0|barmor=70,int=4,sp=14,sta=4
20099|Highlander's Cloth Girdle|132506|3|28|4|1|0|28|0|0|v828.33.1;r827.6.1;p0|barmor=60,int=3,sp=11,sta=4
20103|Highlander's Lizardhide Girdle|132506|3|48|4|2|0|86|0|0|v828.33.1;r827.6.1;p0|barmor=50,crit=1,int=10,sta=6
20104|Highlander's Lizardhide Girdle|132506|3|38|4|2|0|73|0|0|v828.33.1;r827.6.1;p0|barmor=40,int=15,sta=4
20105|Highlander's Lizardhide Girdle|132506|3|28|4|2|0|61|0|0|v828.33.1;r827.6.1;p0|barmor=30,int=12,sta=4
20106|Highlander's Lamellar Girdle|132503|3|48|4|4|0|313|0|0|v828.33.1;r827.6.1;p0|crit=1,int=8,sta=4,str=11
20107|Highlander's Lamellar Girdle|132503|3|40|4|4|0|236|0|0|v828.33.1;r827.6.1;p0|int=6,sta=6,str=12
20108|Highlander's Lamellar Girdle|132503|3|28|4|3|0|128|0|0|v828.33.1;r827.6.1;p0|int=5,sta=4,str=11
20115|Highlander's Leather Girdle|132506|3|48|4|2|0|86|0|0|v828.33.1;r827.6.1;p0|ap=20,barmor=50,crit=1,sta=6
20116|Highlander's Leather Girdle|132506|3|38|4|2|0|73|0|0|v828.33.1;r827.6.1;p0|ap=30,barmor=40,sta=4
20117|Highlander's Leather Girdle|132506|3|28|4|2|0|61|0|0|v828.33.1;r827.6.1;p0|ap=24,barmor=30,sta=4
20118|Highlander's Mail Girdle|132509|3|48|4|3|0|178|0|0|v828.33.1;r827.6.1;p0|crit=1,int=10,sta=8
20119|Highlander's Mail Girdle|132509|3|40|4|3|0|149|0|0|v828.33.1;r827.6.1;p0|int=15,sta=6
20120|Highlander's Mail Girdle|132509|3|28|4|2|0|61|0|0|v828.33.1;r827.6.1;p0|int=12,sta=5
20124|Highlander's Plate Girdle|132503|3|48|4|4|0|313|0|0|v828.33.1;r827.6.1;p0|crit=1,sta=8,str=10
20125|Highlander's Plate Girdle|132503|3|40|4|4|0|236|0|0|v828.33.1;r827.6.1;p0|sta=6,str=15
20126|Highlander's Plate Girdle|132503|3|28|4|3|0|128|0|0|v828.33.1;r827.6.1;p0|sta=5,str=12
20150|Defiler's Chain Girdle|132509|3|58|4|3|0|208|0|0|v830.33.2;r829.6.2;p0|ap=34,crit=1,sta=10
20151|Defiler's Chain Girdle|132509|3|48|4|3|0|178|0|0|v830.33.2;r829.6.2;p0|ap=20,crit=1,sta=8
20152|Defiler's Chain Girdle|132509|3|28|4|2|0|61|0|0|v830.33.2;r829.6.2;p0|ap=24,sta=5
20153|Defiler's Chain Girdle|132509|3|40|4|3|0|149|0|0|v830.33.2;r829.6.2;p0|ap=8,crit=1,sta=6
20163|Defiler's Cloth Girdle|132506|3|58|4|1|0|50|0|0|v830.33.2;r829.6.2;p0|barmor=100,crit=1,int=6,sp=14,sta=7
20164|Defiler's Cloth Girdle|132506|3|28|4|1|0|28|0|0|v830.33.2;r829.6.2;p0|barmor=60,int=3,sp=11,sta=4
20165|Defiler's Cloth Girdle|132506|3|48|4|1|0|43|0|0|v830.33.2;r829.6.2;p0|barmor=70,crit=1,int=5,sp=9,sta=6
20166|Defiler's Cloth Girdle|132506|3|38|4|1|0|35|0|0|v830.33.2;r829.6.2;p0|barmor=70,int=4,sp=14,sta=4
20171|Defiler's Lizardhide Girdle|132506|3|58|4|2|0|99|0|0|v830.33.2;r829.6.2;p0|barmor=60,crit=1,int=17,sta=7
20172|Defiler's Lizardhide Girdle|132506|3|28|4|2|0|61|0|0|v830.33.2;r829.6.2;p0|barmor=30,int=12,sta=4
20173|Defiler's Lizardhide Girdle|132506|3|38|4|2|0|73|0|0|v830.33.2;r829.6.2;p0|barmor=40,int=15,sta=4
20174|Defiler's Lizardhide Girdle|132506|3|48|4|2|0|86|0|0|v830.33.2;r829.6.2;p0|barmor=50,crit=1,int=10,sta=6
20177|Defiler's Lamellar Girdle|132503|3|58|4|4|0|369|0|0|r829.6.2;p0|crit=1,int=10,sta=6,str=15
20178|Defiler's Lamellar Girdle|132503|3|28|4|3|0|128|0|0|r829.6.2;p0|int=5,sta=4,str=11
20179|Defiler's Lamellar Girdle|132503|3|48|4|4|0|313|0|0|r829.6.2;p0|crit=1,int=8,sta=4,str=11
20180|Defiler's Lamellar Girdle|132503|3|40|4|4|0|236|0|0|r829.6.2;p0|int=6,sta=6,str=12
20190|Defiler's Leather Girdle|132506|3|58|4|2|0|99|0|0|v830.33.2;r829.6.2;p0|ap=34,barmor=60,crit=1,sta=7
20191|Defiler's Leather Girdle|132506|3|28|4|2|0|61|0|0|v830.33.2;r829.6.2;p0|ap=24,barmor=30,sta=4
20192|Defiler's Leather Girdle|132506|3|38|4|2|0|73|0|0|v830.33.2;r829.6.2;p0|ap=30,barmor=40,sta=4
20193|Defiler's Leather Girdle|132506|3|48|4|2|0|86|0|0|v830.33.2;r829.6.2;p0|ap=20,barmor=50,crit=1,sta=6
20195|Defiler's Mail Girdle|132509|3|58|4|3|0|208|0|0|v830.33.2;r829.6.2;p0|crit=1,int=17,sta=10
20196|Defiler's Mail Girdle|132509|3|48|4|3|0|178|0|0|v830.33.2;r829.6.2;p0|crit=1,int=10,sta=8
20197|Defiler's Mail Girdle|132509|3|28|4|2|0|61|0|0|v830.33.2;r829.6.2;p0|int=12,sta=5
20198|Defiler's Mail Girdle|132509|3|40|4|3|0|149|0|0|v830.33.2;r829.6.2;p0|int=15,sta=6
20204|Defiler's Plate Girdle|132503|3|58|4|4|0|369|0|0|v830.33.2;r829.6.2;p0|crit=1,sta=10,str=17
20205|Defiler's Plate Girdle|132503|3|48|4|4|0|313|0|0|v830.33.2;r829.6.2;p0|crit=1,sta=8,str=10
20206|Defiler's Plate Girdle|132503|3|40|4|4|0|236|0|0|v830.33.2;r829.6.2;p0|sta=6,str=15
20207|Defiler's Plate Girdle|132503|3|28|4|3|0|128|0|0|v830.33.2;r829.6.2;p0|sta=5,str=12
21312|Belt of the Den Watcher|132498|2|45|4|3|0|148|0|0|q847.509.0.45|ap=24,sta=6
22207|Sash of the Grand Hunt|132517|3|55|4|3|0|199|0|0|d471.480.20|agi=15,hit=1,int=6,sta=14
22232|Marksman's Girdle|132507|3|56|4|3|0|202|0|0|d538.566.25|agi=21,hit=1,mp5=2
22242|Verek's Leash|132507|3|51|4|3|0|187|0|0|d471.487.12|agi=7,int=8,sp=11,sta=8,str=8
22306|Ironweave Belt|132492|3|56|4|1|400|49|0|0|d538.860.20|barmor=90,int=11,sta=17
22325|Belt of the Trickster|132515|3|56|4|2|0|97|0|0|d538.860.20|agi=22,sta=9
226772|Feralheart Sash|132504|3|60|4|2|1024|102|0|0|v865.287.2;v866.161.1|crit=1,int=14,sp=11,sta=10
226780|Feralheart Cord|132504|3|60|4|2|1024|102|0|0|v865.287.2;v866.161.1|heal=20,int=13,mp5=2,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=12
226789|Feralheart Girdle|132504|3|60|4|2|1024|102|0|0|v865.287.2;v866.161.1|agi=10,hit=0.7,int=11,sta=11,str=10
226797|Feralheart Waistguard|132504|3|60|4|2|1024|102|0|0|v865.287.2;v866.161.1|agi=9,def=7,sta=18,str=11
226832|Darkmantle Belt|132492|3|60|4|2|8|102|0|0|v865.287.2;v866.161.1|agi=17,spi=7,sta=13,str=10
226864|Belt of Heroism|132523|3|60|4|4|1|380|0|0|v865.287.2;v866.161.1|agi=10,hp5=14,sta=14,str=15
226866|Waistguard of Heroism|132523|3|60|4|4|1|380|0|0|v865.287.2;v866.161.1|agi=5,def=7,sta=18,str=13
226888|Beastmaster's Belt|132517|3|60|4|3|4|214|0|0|v865.287.2;v866.161.1|agi=16,int=10,sta=16
226905|Deathmist Belt|132501|3|60|4|1|256|52|0|0|v865.287.2;v866.161.1|int=13,sp=12,spi=8,sta=13
226934|Sorcerer's Belt|132497|3|60|4|1|128|52|0|0|v865.287.2;v866.161.1|int=14,sp=11,sta=14
226948|Virtuous Belt|132499|3|60|4|1|16|52|0|0|v865.287.2;v866.161.1|heal=20,int=13,mp5=2,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=12
226954|Virtuous Cord|132499|3|60|4|1|16|52|0|0|v865.287.2;v866.161.1|int=14,sp=11,spi=14,sta=10
226971|Soulforge Belt|132500|3|60|4|4|2|380|0|0|v865.287.2;v866.161.1|hit=1,int=11,sp=8,sta=11,str=10
226978|Soulforge Cord|132500|3|60|4|4|2|380|0|0|v865.287.2;v866.161.1|crit=0.5,heal=18,int=13,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,sta=12
226986|Soulforge Waistguard|132500|3|60|4|4|2|380|0|0|v865.287.2;v866.161.1|def=3,int=13,sp=12,sta=18
227008|Cord of The Five Thunders|132505|3|60|4|3|64|214|0|0|v865.287.2;v866.161.1|crit=1,int=14,sp=11,sta=10
227010|Sash of The Five Thunders|132505|3|60|4|3|64|214|0|0|v865.287.2;v866.161.1|crit=0.5,heal=18,int=13,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,sta=12
227018|Girdle of The Five Thunders|132505|3|60|4|3|64|214|0|0|v865.287.2;v866.161.1|hit=1,int=11,sp=8,sta=11,str=10
250513|Veteran's Chain Belt|132506|3|12|4|3|0|98|0|0|c420.0|agi=3,sta=4,str=4
250514|Guard's Chain Belt|132504|3|12|4|3|0|98|0|0|c420.0|def=3,sta=4,str=4
250515|Protector's Chain Belt|132506|3|12|4|3|0|98|0|0|c420.0|def=2,sp=5,sta=4
250516|Acolyte's Chain Belt|132512|3|12|4|3|0|98|0|0|c420.0|heal=9,int=4,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=3
250517|Crusader's Chain Belt|132511|3|12|4|3|0|98|0|0|c420.0|sp=5,sta=4,str=3
250556|Officer's Belt|132509|3|30|4|3|0|132|0|0|c420.0|agi=6,sta=7,str=10
250557|Sentinel's Belt|236895|3|30|4|3|0|132|0|0|c420.0|def=7,sta=10,str=6
250558|Warder's Belt|132518|3|30|4|3|0|132|0|0|c420.0|def=7,sp=7,sta=10
250559|Prefect's Belt|132497|3|30|4|3|0|132|0|0|c420.0|heal=22,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=6
250560|Justicar's Belt|132502|3|30|4|3|0|132|0|0|c420.0|sp=12,sta=7,str=6
250571|Officer's Waistguard|132509|3|50|4|4|0|324|0|0|c420.0|agi=10,sta=13,str=14
250572|Sentinel's Waistguard|236895|3|50|4|4|0|324|0|0|c420.0|def=10,sta=14,str=13
250573|Warder's Waistguard|132518|3|50|4|4|0|324|0|0|c420.0|def=10,sp=15,sta=14
250574|Prefect's Waistguard|132497|3|50|4|4|0|324|0|0|c420.0|heal=30,int=10,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=13
250575|Justicar's Waistguard|132502|3|50|4|4|0|324|0|0|c420.0|sp=16,sta=13,str=10
251962|Violet Sash|132493|2|31|4|1|0|27|0|0|q872.74.1.24|int=9,sp=6
252428|Brawler's Leather Belt|132493|3|12|4|2|0|45|0|0|c874.0|agi=4,sta=3,str=4
252429|Trapper's Leather Belt|132494|3|12|4|2|0|45|0|0|c874.0|agi=4,int=3,sta=4
252430|Defender's Leather Belt|132513|3|12|4|2|0|45|0|0|c874.0|barmor=29,sta=4,str=4
252431|Totemic Leather Belt|132495|3|12|4|2|0|45|0|0|c874.0|sp=4,sta=3,str=4
252432|Stormrider's Leather Belt|132505|3|12|4|2|0|45|0|0|c874.0|int=4,sp=4,sta=3
252433|Wisdom's Leather Belt|132495|3|12|4|2|0|45|0|0|c874.0|heal=8,int=4,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=3
252459|Prowler's Leather Belt|236918|3|30|4|2|0|63|0|0|c874.0|agi=6,int=4,sta=6,str=9
252460|Warden's Leather Belt|132495|3|30|4|2|0|63|0|0|c874.0|agi=6,barmor=38,sta=9,str=6
252461|Skirmisher's Leather Belt|236895|3|30|4|2|0|63|0|0|c874.0|int=4,sp=7,sta=6,str=9
252473|Prowler's Leather Waistguard|236896|3|50|4|2|0|89|0|0|c874.0|agi=12,sta=10,str=14
252474|Skulker's Leather Waistguard|236918|3|50|4|2|0|89|0|0|c874.0|agi=14,sta=10,str=12
252475|Warden's Leather Waistguard|132493|3|50|4|2|0|89|0|0|c874.0|barmor=102,sta=14,str=12
252476|Skycaller's Leather Waistguard|236919|3|50|4|2|0|89|0|0|c874.0|int=12,sp=16,sta=10
252477|Mender's Leather Waistguard|132505|3|50|4|2|0|89|0|0|c874.0|heal=30,int=12,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=10
252520|Skulker's Leather Belt|236896|3|30|4|2|0|63|0|0|c874.0|agi=9,spi=4,sta=6,str=6
252521|Stalker's Leather Belt|132514|3|30|4|2|0|63|0|0|c874.0|agi=9,int=6,spi=4,sta=6
252522|Skycaller's Leather Belt|236903|3|30|4|2|0|63|0|0|c874.0|int=6,sp=10,spi=4,sta=6
252523|Mender's Leather Belt|132515|3|30|4|2|0|63|0|0|c874.0|heal=19,int=6,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=6,sta=4
252588|Stalker's Mail Belt|132506|3|50|4|3|0|184|0|0|c874.0|agi=14,int=10,sta=12
252589|Skycaller's Mail Belt|132511|3|50|4|3|0|184|0|0|c874.0|int=12,sp=16,sta=10
252590|Skirmisher's Mail Belt|236905|3|50|4|3|0|184|0|0|c874.0|sp=15,sta=10,str=14
252591|Mender's Mail Belt|236897|3|50|4|3|0|184|0|0|c874.0|heal=30,int=12,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=10
253885|Novice Arcanist's Sash|236919|3|10|4|1|0|17|0|0|c323.0|int=3,sp=4,sta=3
253887|Novice Ardent's Sash|236918|3|10|4|1|0|17|0|0|c323.0|heal=6,int=3,sp_arcane=2,sp_fire=2,sp_frost=2,sp_holy=2,sp_nature=2,sp_shadow=2,spi=3
253925|Pristine Sash|236918|3|17|4|1|0|22|0|0|c323.0|heal=11,int=4,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=5
253927|Silky Sash|236919|3|17|4|1|0|22|0|0|c323.0|int=4,sp_frost=7,sta=5
253929|Flame Sash|236921|3|17|4|1|0|22|0|0|c323.0|int=4,sp_fire=7,sta=5
253931|Shadow Sash|236918|3|17|4|1|0|22|0|0|c323.0|int=4,sp_shadow=7,sta=5
253933|Pearly Sash|236919|3|17|4|1|0|22|0|0|c323.0|int=4,sp_arcane=7,sta=5
253935|Shining Sash|236920|3|17|4|1|0|22|0|0|c323.0|int=4,sp_holy=7,sta=5
254037|Gilded Cord|132497|3|40|4|1|0|37|0|0|c323.0|heal=22,int=8,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=6,sta=8
254039|Frothing Cord|132492|3|40|4|1|0|37|0|0|c323.0|int=8,sp_frost=14,spi=6,sta=8
254041|Fiery Cord|236905|3|40|4|1|0|37|0|0|c323.0|int=8,sp_fire=14,spi=6,sta=8
254043|Black Cord|132498|3|40|4|1|0|37|0|0|c323.0|int=8,sp_shadow=14,spi=6,sta=8
254045|Golden Cord|132523|3|40|4|1|0|37|0|0|c323.0|int=8,sp_arcane=14,spi=6,sta=8
254047|Radiant Cord|236896|3|40|4|1|0|37|0|0|c323.0|int=8,sp_holy=14,spi=6,sta=8
254081|Gilded Waistcord|132496|3|47|4|1|0|42|0|0|c323.0|heal=29,int=9,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=12
254083|Frothing Waistcord|236903|3|47|4|1|0|42|0|0|c323.0|int=9,sp_frost=19,sta=12
254085|Fiery Waistcord|236895|3|47|4|1|0|42|0|0|c323.0|int=9,sp_fire=19,sta=12
254087|Black Waistcord|132493|3|47|4|1|0|42|0|0|c323.0|int=9,sp_shadow=19,sta=12
254089|Golden Waistcord|132521|3|47|4|1|0|42|0|0|c323.0|int=9,sp_arcane=19,sta=12
254091|Radiant Waistcord|236918|3|47|4|1|0|42|0|0|c323.0|int=9,sp_holy=19,sta=12
260179|Barkwoven Belt|132513|2|47|4|2|0|77|0|0|q880.753.2.0|sp=13,spi=11
260182|Elunar Belt|132504|2|47|4|2|0|77|0|0|q881.753.1.0|sp=13,spi=11
260184|Cliff Walker's Cinch|236944|3|50|4|4|0|324|0|0|q882.753.0.0|agi=8,sta=9,str=17
260196|Belt of Shadows|236896|2|50|4|2|0|81|0|0|q883.431.2.0|agi=14,str=12
270007|Worn Miner's Waistcord|132511|2|14|4|1|0|18|0|0|q50.3.1.14|int=3,sta=2
270087|Thick Ogre's Belt|132500|2|38|4|3|0|136|0|0|q434.189.2.38|agi=7,str=10
270230|Kindlegem Girdle|132509|3|13|4|3|0|100|0|0|d901.904.0|sta=7
271201|Atrophic Girdle|132510|3|15|4|3|0|104|0|0|d871.906.0|sta=7,str=3
271210|Tuskwrap Belt|132515|3|16|4|1|0|22|0|0|d871.909.0|sp=6,spi=5
271768|Songblade Stabilizer|132524|2|28|4|3|0|117|0|0|q918.0.1.24|dodge=0.42,sta=6
271769|Daewyn's Girdle|132505|2|28|4|1|0|25|0|0|q918.0.1.24|sp=7,spi=6
272187|Thornplated Cord|132512|3|38|4|4|0|236|0|0|q927.710.0.35|int=9,spi=9,sta=9
272393|Magician's Cord|236919|4|60|4|1|400|52|0|0|v868.121.0|int=24,sp=19,sta=12
272394|Penitent's Cinch|236896|4|60|4|1|16|52|0|0|v868.121.0|heal=23,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=24,sta=14
272395|Assassin's Waistguard|132515|4|60|4|2|8|104|0|0|v868.121.0|agi=21,hit=2,sta=11
272396|Shifter's Belt|132505|4|60|4|2|1024|104|0|0|v868.121.0|agi=24,sta=11,str=14
272397|Ranger's Belt|132514|4|60|4|3|4|217|0|0|v868.121.0|agi=24,int=14,sta=11
272398|Caretaker's Cord|132494|4|60|4|2|1024|104|0|0|v868.121.0|heal=23,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=24,sta=14
272399|Stormseeker's Girdle|132522|4|60|4|3|64|217|0|0|v868.121.0|int=24,sp=16,sta=11
272401|Elunite Cord|132504|4|60|4|2|1024|104|0|0|v868.121.0|int=24,sp=16,sta=11
272402|Prophet's Waistcord|236918|4|60|4|3|64|217|0|0|v868.121.0|heal=23,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=24,sta=14
272403|Valiant's Waistguard|132522|4|60|4|4|1|385|0|0|v868.121.0;R732.928.0|agi=24,sta=11,str=14
272404|Vindicator's Belt|132496|4|60|4|4|2|385|0|0|v868.121.0|sp=16,sta=11,str=24
272405|Redeemer's Waistcord|132500|4|60|4|4|2|385|0|0|v868.121.0|crit=1,heal=23,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=24
272410|Windseeker's Belt|132505|4|60|4|3|64|217|0|0|v868.121.0|sp=16,sta=11,str=24
272456|Premier Magus Belt|132502|3|55|4|1|128|48|0|0|p0|int=10,sp=8,sta=20
272463|Premier Dragonhide Waistband|132495|3|55|4|2|1024|95|0|0|p0|agi=6,int=5,sta=19,str=11
272468|Premier Shadowhide Girdle|132495|3|55|4|2|8|95|0|0|p0|agi=12,sta=19,str=7
272494|Premier Chain Girdle|132503|3|55|4|3|4|199|0|0|p0|agi=12,int=7,sta=19
272502|Premier Legionnaire's Magus Sash|132502|4|60|4|1|128|59|0|0|p0|int=15,sp=14,sta=27
272512|Premier Legionnaire's Mortarplate Girdle|132498|4|60|4|4|1|433|0|0|p0|agi=10,sta=27,str=17
272521|Premier Legionnaire's Dragonhide Belt|132495|4|60|4|2|1024|115|0|0|p0|agi=10,int=8,sta=27,str=14
272522|Premier Legionnaire's Shadowhide Girdle|132495|4|60|4|2|8|115|0|0|p0|agi=17,sta=27,str=10
272537|Premier Legionnaire's Chain Girdle|132503|4|60|4|3|4|244|0|0|p0|agi=17,int=10,sta=27
272540|Premier Legionnaire's Linked Waistband|132503|4|60|4|3|64|244|0|0|p0|int=12,sta=27,str=15
272550|Premier Felweave Belt|132502|3|55|4|1|256|48|0|0|p0|int=13,sp=7,sta=19
272557|Premier Legionnaire's Felweave Belt|132502|4|60|4|1|256|59|0|0|p0|int=17,sp=12,sta=27
272566|Premier Satin Sash|132502|3|55|4|1|16|48|0|0|p0|int=13,sp=7,sta=19
272573|Premier Legionnaire's Satin Cinch|132502|4|60|4|1|16|59|0|0|p0|int=17,sp=11,sta=27
272700|Premier Silk Sash|132511|3|55|4|1|128|48|0|0|p0|int=10,sp=8,sta=20
272710|Premier Leather Belt|132512|3|55|4|2|8|95|0|0|p0|agi=12,sta=19,str=7
272711|Premier Beasthide Girdle|132512|3|55|4|2|1024|95|0|0|p0|agi=6,int=5,sta=19,str=11
272712|Premier Chainmail Girdle|132517|3|55|4|3|4|199|0|0|p0|agi=12,int=7,sta=19
272720|Premier Chevalier Cinch|132516|3|55|4|4|2|353|0|0|p0|int=7,sta=19,str=12
272748|Premier Knight-Captain's Silk Sash|132511|4|60|4|1|128|59|0|0|p0|int=15,sp=14,sta=27
272756|Premier Knight-Captain's Beasthide Waistguard|132512|4|60|4|2|1024|115|0|0|p0|agi=10,int=8,sta=27,str=14
272767|Premier Knight-Captain's Leather Cinch|132512|4|60|4|2|8|115|0|0|p0|agi=17,sta=27,str=10
272773|Premier Knight-Captain's Chainmail Girdle|132517|4|60|4|3|4|244|0|0|p0|agi=17,int=10,sta=27
272779|Premier Knight-Captain's Chevalier Belt|132516|4|60|4|4|2|433|0|0|p0|int=10,sta=27,str=17
272791|Premier Knight-Captain's Plate Girdle|132516|4|60|4|4|1|433|0|0|p0|agi=10,sta=27,str=17
272797|Premier Dreadweave Belt|132511|3|55|4|1|256|48|0|0|p0|int=13,sp=7,sta=19
272809|Premier Knight-Captain's Dreadweave Sash|132511|4|60|4|1|256|59|0|0|p0|int=17,sp=12,sta=27
272813|Premier Voidcloth Cord|132511|3|55|4|1|16|48|0|0|p0|int=13,sp=7,sta=19
272825|Premier Knight-Captain's Voidcloth Sash|132511|4|60|4|1|16|59|0|0|p0|int=17,sp=11,sta=27
273023|Saltscale Girdle|132510|3|26|4|3|0|124|0|0|d914.931.0|int=9,str=9
273039|Blightleaf Rope|132499|3|29|4|1|0|28|0|0|d934.937.0|hp5=5,int=10,sp=7
273041|Slitherwrap Girdle|132504|3|28|4|2|0|61|0|0|d934.938.0|agi=9,sta=6
273089|Slither Cord|132510|3|17|4|1|0|22|0|0|d196.254.0|mp5=3
273324|Premier Mortarplate Girdle|132498|3|55|4|4|1|353|0|0|p0|agi=7,sta=19,str=12
273325|Premier Plate Girdle|132516|3|55|4|4|1|353|0|0|p0|agi=7,sta=19,str=12
273328|Premier Knight-Captain's Luminous Belt|132516|4|60|4|4|2|433|0|0|p0|heal=25,int=11,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=27
273338|Premier Legionnaire's Mail Waistband|132503|4|60|4|3|64|244|0|0|p0|int=19,sp=14,sta=29
273346|Premier Legionnaire's Ringmail Waistband|132503|4|60|4|3|64|244|0|0|p0|heal=23,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=11,sta=27
273352|Premier Linked Girdle|132503|3|55|4|3|64|199|0|0|p0|int=8,sta=19,str=12
273362|Premier Ringmail Girdle|132503|3|55|4|3|64|199|0|0|p0|heal=15,int=8,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=8,sta=19
273366|Premier Luminous Cinch|132516|3|55|4|4|2|353|0|0|p0|heal=13,int=7,mp5=4,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=19
273367|Premier Kodohide Waistband|132495|3|55|4|2|1024|95|0|0|p0|heal=11,int=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=8,sta=19
273369|Premier Lunarhide Girdle|132512|3|55|4|2|1024|95|0|0|p0|int=10,sp=7,sta=20
273372|Premier Mail Girdle|132503|3|55|4|3|64|199|0|0|p0|int=9,sp=9,sta=20
273378|Premier Dreamhide Girdle|132512|3|55|4|2|1024|95|0|0|p0|heal=11,int=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=8,sta=19
273388|Premier Wyrmhide Waistband|132495|3|55|4|2|1024|95|0|0|p0|int=10,sp=7,sta=20
273390|Premier Knight-Captain's Lunarhide Waistguard|132512|4|60|4|2|1024|115|0|0|p0|int=14,sp=11,sta=29
273398|Premier Knight-Captain's Dreamhide Waistguard|132512|4|60|4|2|1024|115|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,sta=27
273412|Premier Legionnaire's Wyrmhide Belt|132495|4|60|4|2|1024|115|0|0|p0|int=14,sp=11,sta=29
273420|Premier Legionnaire's Kodohide Belt|132495|4|60|4|2|1024|115|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,sta=27
273428|Premier Knight-Captain's Mooncloth Sash|132511|4|60|4|1|16|59|0|0|p0|heal=23,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=11,sta=27
273432|Premier Legionnaire's Silken Cinch|132502|4|60|4|1|16|59|0|0|p0|heal=23,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=11,sta=27
273449|Premier Mooncloth Cord|132511|3|55|4|1|16|48|0|0|p0|heal=18,int=8,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8,sta=19
273807|Demolition Girdle|132513|3|24|4|2|0|57|0|0|d9.57.0|sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,str=8
273846|Twilight Lord Girdle|132516|3|25|4|3|0|123|0|0|d5.13.0|bv=6,r_shadow=5,str=8
274042|Skullduggery Belt|132501|3|29|4|2|0|62|0|0|d370.371.0|ap=16,spi=7
274185|Premier Knight-Captain's Flatmail Waistband|132503|4|60|4|3|64|244|0|0|p0|int=12,sta=27,str=15
274200|Premier Knight-Captain's Scalemail Waistband|132503|4|60|4|3|64|244|0|0|p0|int=19,sp=14,sta=29
274208|Premier Knight-Captain's Linkmail Waistband|132503|4|60|4|3|64|244|0|0|p0|heal=23,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=11,sta=27
274214|Premier Flatmail Girdle|132503|3|55|4|3|64|199|0|0|p0|int=8,sta=19,str=12
274224|Premier Linkmail Girdle|132503|3|55|4|3|64|199|0|0|p0|heal=15,int=8,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=8,sta=19
274225|Premier Scalemail Girdle|132503|3|55|4|3|64|199|0|0|p0|int=9,sp=9,sta=20
274228|Premier Scaled Cinch|132516|3|55|4|4|2|353|0|0|p0|int=7,sta=19,str=12
274235|Premier Legionnaire's Scaled Belt|132516|4|60|4|4|2|433|0|0|p0|int=10,sta=27,str=17
274249|Premier Legionnaire's Lamellar Belt|132516|4|60|4|4|2|433|0|0|p0|heal=25,int=11,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=27
274259|Premier Lamellar Cinch|132516|3|55|4|4|2|353|0|0|p0|heal=13,int=7,mp5=4,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=19
274605|Briny Sash|132496|3|35|4|1|0|33|0|0|d915.960.0|barmor=30,heal=26,int=9,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9
274653|Deep Ritual Girdle|132504|3|43|4|3|0|163|0|0|d360.967.0|heal=16,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,str=11
274659|Bloodsand Belt|132516|3|42|4|4|0|281|0|0|d360.969.0|heal=18,mp5=6,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=7
274757|Substandard Belt Chain|132507|2|50|4|3|0|167|0|0|v980.555.0;r979.5.0|agi=15,ap=13
274997|Chain of Binding|132514|3|39|4|3|0|152|0|0|d896.988.0|sp=12,sta=15
275041|Bloodied Sash|132493|2|40|4|1|0|33|0|0|q997.982.2.0|heal=13,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=11
275434|Murkborn Girdle|132509|2|54|4|3|0|179|0|0|q1002.890.0.0|ap=18,int=10,sta=10
275437|Premier Silken Sash|132511|3|55|4|1|16|48|0|0|p0|heal=18,int=8,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8,sta=19
275741|Ketharas' Linked Belt|132506|3|56|4|3|0|202|0|0|q1013.890.0.0|int=13,sp=20,sta=10
275827|Wool-Stitched Waistband|132499|2|51|4|1|0|41|0|0|q1016.1017.1.0|heal=22,r_frost=8,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=9
276742|Girdle of Extracted Answers|132501|3|48|4|4|0|313|0|0|d1037.1041.0|sta=15,str=12
277216|Cross-Stitched Cord|132515|2|40|4|1|0|33|0|0|q1057.397.2.0|mp5=3,sta=11
278204|Wildkeeper's Cord|132511|4|60|4|2|0|111|0|0|R732.733.0|hit=1.5,int=11,mp5=5,sp=16,sta=13
278240|Rootbound Girdle|132524|4|60|4|4|0|415|0|0|R732.928.0|def=6,hit=1,sp=21,sta=21
278256|Belt of Endless Marches|7699432|4|60|4|3|0|244|0|0|R732.1070.0|agi=27,int=15,spi=8,sta=8
278268|Girdle of Living Granite|7699050|4|60|4|4|0|433|0|0|R732.1070.0|haste=20,int=15,heal=40,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13
278272|Belt of Restorative Gales|7699040|4|60|4|1|0|60|0|0|R732.734.0|heal=59,int=15,sp_arcane=20,sp_fire=20,sp_frost=20,sp_holy=20,sp_nature=20,sp_shadow=20,spi=15
278295|Girdle of Soothing Winds|132506|4|60|4|3|0|251|0|0|R732.734.0|crit=1,heal=37,int=21,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=16
278303|Shattering Star Girdle|7699244|4|60|4|4|0|415|0|0|R732.1071.0|crit=1,hit=0.5,sta=24,str=16
278308|Moonsplitter Cord|7583586|4|60|4|2|0|111|0|0|R732.1071.0|agi=24,crit=1,hit=1,int=13
278320|Waistband of Ala'ro|132520|4|60|4|3|0|244|0|0|R732.1072.0|hit=1,int=14,sp=20,sta=19
278392|Grovemender's Cinch|132512|4|60|4|3|0|251|0|0|R732.1077.0|crit=1,heal=44,int=19,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,sta=11
278393|Primeval Beast Girdle|132501|4|60|4|4|0|445|0|0|R732.1073.0|def=8,int=11,sp_holy=36,sta=18
278416|Belt of Faded Steps|7672666|4|60|4|3|0|234|0|0|R732.1074.0|crit=1,int=14,sta=14,str=18
278424|Girdle of the Drowned|132516|4|60|4|4|0|415|0|0|R732.1074.0|hit=1,int=13,sp=14,sta=14,str=16
278428|Cincture of Possession|7672591|4|60|4|1|0|59|0|0|R732.1075.0|int=16,sp=15,sta=6
278497|Cord of Ancient Burden|7699527|4|60|4|2|0|125|0|0|R732.928.0|agi=26,def=12,sta=15,str=7
278513|Belt of Fallen Kingdoms|132522|4|60|4|4|0|415|0|0|R732.733.0|def=7,parry=1,sta=21,str=14
278548|Sash of the Broodmother|132519|4|60|4|1|0|59|0|0|R701.702.0|heal=44,int=10,r_fire=10,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=10,sta=16
278616|Winterhide Cinch|132492|4|60|4|2|0|111|0|0|R735.736.0|crit=1,exp=9,int=13,sta=14,str=13
278659|Webwoven Sash|132496|4|60|4|1|0|59|0|0|R735.1083.0|hit=1,int=16,sp=13,sta=16
278916|Waistguard of Hidden Splendor|132517|4|60|4|4|0|445|0|0|R735.1079.0|crit=2,heal=29,int=9,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=7
278926|Fallen World Girdle|132490|4|60|4|4|0|458|0|0|R735.1081.0|bv=23,def=9,sp=9,sta=22
278944|Waistguard of the Inexorable|132523|4|60|4|4|0|458|0|0|R735.899.0|sta=17,str=19
278951|Darklash Girdle|132505|4|60|4|3|0|258|0|0|R735.1081.0|agi=22,crit=1,int=15,sta=15
278965|Lover's Guile|132514|4|60|4|2|0|118|0|0|R735.1079.0|agi=21,hit=1.2,sta=16,str=12
278986|Defiance Waistcord|132518|4|60|4|1|0|62|0|0|R735.1081.0|crit=1,heal=33,int=12,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=19,sta=11
278989|Worldbreaker Belt|236902|4|60|4|4|0|458|0|0|R735.1081.0|crit=0.5,int=8,sp=13,sta=8,str=27
279473|Makeshift Belt|237277|2|50|4|1|0|40|0|0|q1088.1037.2.48|int=12,sp=6,spi=10
279489|Starcaller Cord|132504|4|60|4|3|0|244|0|0|R732.1070.0|int=15,sp=25,sta=17
279491|Stagspeaker Sash|132499|4|60|4|1|0|59|0|0|R732.1075.0|heal=29,int=12,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=22,sta=15
279497|Warbelt of the Wildlord|132513|4|60|4|3|0|268|0|0|R735.1086.0|hit=0.8,int=12,sp=9,sta=18,str=26
279514|Springtide Sash|132510|4|60|4|2|0|111|0|0|R732.10.0|heal=24,int=24,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=16
279517|Frost Giant Belt|132503|4|60|4|4|0|415|0|0|R732.10.0|crit=1,r_frost=10,sta=11,str=24
279836|Thorn Protecting Girdle|132501|2|31|4|3|0|122|0|0|q1094.74.1.24|ap=12,sta=8
279846|Larcenist's Belt|132493|2|31|4|2|0|58|0|0|q1097.0.2.24|agi=6,sta=8
279854|Twilight Initiate's Belt|132515|2|41|4|2|0|70|0|0|q1100.896.1.39|agi=11,spi=7
279882|Rusted Troll War Belt|132498|2|37|4|3|0|134|0|0|q1111.915.0.34|ap=12,int=9,sta=4
279897|Dusty Belt|132492|2|12|4|2|0|41|0|0|q1118.161.1.10|agi=2,spi=2
280011|Deeproar Cord|132513|3|58|4|1|0|50|0|0|d1122.1127.0|crit=1,int=12,spi=14
280067|Blackmaw Chain Belt|132501|3|56|4|3|0|202|0|0|d658.1139.0|agi=17,dodge=1,sta=12
280070|Veilpiercer Girdle|132515|3|56|4|2|0|97|0|0|d658.1140.0|agi=8,def=9,spi=8,sta=13
281260|Ancestral Waistcord|132513|2|45|4|1|0|37|0|0|q1151.431.2.0|int=12,spi=8
281261|Crystal-flecked Cord|132515|2|50|4|2|0|81|0|0|q1152.512.0.0|int=14,sta=9
281262|Crystal-flecked Waistguard|132512|2|50|4|3|0|167|0|0|q1152.512.0.0|int=15,str=6
282074|Ogre Sorcerer Belt|132499|2|51|4|1|0|41|0|0|o504.1196.0|int=13,sp=9,str=5
284158|Mossflayer Warlord's Girdle|132500|2|55|4|3|0|181|0|0|o576.1245.0|agi=9,sp=6,str=14
284268|Furbolg Shaman's Girdle|132511|2|56|4|2|0|88|0|0|o555.1260.0|mp5=5,str=14
284848|Diamond Studded Belt|132520|2|42|4|4|0|255|0|0|o397.1275.0|def=4,sta=11,str=5
285103|Marsh Serpent's Scales|132520|2|38|4|3|0|136|0|0|o189.1288.0|agi=10,int=7
285339|Centaur War Chain|132511|3|14|4|3|0|102|0|0|o60.1297.0|sta=6,str=3
286429|Big-Belly Belt|132494|3|40|4|1|0|37|0|0|d896.1305.0|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=9,str=8
286612|Sand-Covered Silk Sash|132504|2|54|4|1|0|43|0|0|o841.1317.0|sta=16
286619|Big Basher's Belt|132515|2|49|4|2|0|80|0|0|o512.1322.0|str=9
286658|Umbral Scaled Belt|132519|3|35|4|3|0|143|0|0|d915.1328.0|ap=14,int=12
286980|Rotmender's Sash|132500|3|17|4|1|0|22|0|0|d871.584.0|int=6,sta=6
286993|Suffused Bindings|132504|3|27|4|3|0|126|0|0|d934.584.0|int=4,sp=6,sta=9
287032|Den Champion's Binding|132515|3|52|4|4|0|336|0|0|w|sp=14,spi=8,str=16
287040|Dinosaur Hide Belt|132498|3|56|4|2|0|97|0|0|d1122.584.0|agi=12,barmor=100,sta=18
]==]
ns.LOOT[7] = [==[
1310|Smith's Trousers|134582|2|15|4|2|0|68|0|0|q28.18.1.15|agi=4,str=4
1436|Frontier Britches|134585|2|12|4|2|0|64|0|0|q35.36.1.10|agi=3,str=3
1832|Lucky Trousers|134586|2|12|4|1|0|27|0|0|q35.36.1.10|agi=2,spi=3,sta=2
2545|Malleable Chain Leggings|134583|2|21|4|3|0|163|0|0|q58.20.1.18|agi=3,sta=3,str=7
2694|Settler's Leggings|134583|2|12|4|3|0|139|0|0|q59.60.2.9|agi=3,spi=3
2818|Stretched Leather Trousers|134582|2|12|4|2|0|61|0|0|q65.66.2.12|agi=2,str=2
2906|Darkshire Mail Leggings|134583|2|23|4|3|0|168|0|0|q49.9.1.22|spi=7,str=7
2954|Night Watch Pantaloons|134588|2|28|4|1|0|39|0|0|q23.24.1.20|int=8,sta=9
3457|Stamped Trousers|134594|2|13|4|1|0|28|0|0|q95.66.2.12|int=3,spi=3
3578|Harvester's Pants|134585|2|10|4|2|0|61|0|0|q43.2.1.8|agi=2,spi=3
3751|Mercenary Leggings|134583|2|26|4|3|0|173|0|0|q113.55.2.26|agi=7,str=7
4108|Panther Hunter Leggings|134582|2|35|4|2|0|96|0|0|q125.121.0.28|agi=10,sta=11
4505|Swampland Trousers|134590|2|28|4|1|0|38|0|0|q155.20.1.28|int=4,sta=11
4741|Stromgarde Cavalry Leggings|134583|2|32|4|3|0|192|0|0|q168.33.1.30|agi=2,sta=6,str=8
4909|Kodo Hunter's Leggings|134582|2|10|4|2|0|61|0|0|q176.79.2.3|agi=4
4976|Mistspray Kilt|134593|2|36|4|2|0|99|0|0|q181.33.2.30|spi=17
5016|Artisan's Trousers|134590|2|30|4|1|0|41|0|0|q188.189.0.30|agi=9,spi=9
5199|Smelting Pants|134582|3|16|4|2|0|76|0|0|d3.14.55|spi=5,sta=7
5310|Sea Dog Britches|134582|2|15|4|1|0|29|0|0|q204.60.2.13|spi=4,str=4
5327|Greasy Tinker's Pants|134582|2|13|4|2|0|65|0|0|q215.60.0.13|agi=3,str=3
5617|Vagabond Leggings|134582|2|8|4|2|0|57|0|0|q227.209.1.7|agi=1,str=2
6084|Stormwind Guard Leggings|134583|2|8|4|3|0|113|0|0|q242.243.1.5|str=3
6087|Chausses of Westfall|134583|3|19|4|3|0|173|0|0|q51.3.1.14|sta=5,str=11
6282|Sacred Burial Trousers|134581|2|27|4|1|0|39|0|0|q118.55.2.19|int=5,spi=9,str=3
6480|Slick Deviate Leggings|134582|2|15|4|2|0|68|0|0|q255.196.0.13|agi=4,sta=4
6659|Scarab Trousers|134586|2|15|4|1|0|29|0|0|q261.209.1.10|spi=4,sta=4
6671|Juggernaut Leggings|134583|2|22|4|3|0|165|0|0|q265.30.2.20|str=10
6690|Ferine Leggings|134594|3|29|4|2|0|96|0|0|d62.273.50|ap=26,int=12
6737|Dryleaf Pants|134586|2|30|4|1|0|41|0|0|q283.281.2.28|spi=9,sta=9
6903|Gaze Dreamer Pants|134582|3|23|4|1|0|40|0|0|d5.13.50|sp=12,spi=9
6910|Leech Pants|134594|3|24|4|1|0|41|0|0|d5.309.33|hp5=5,mp5=5,sp=5,sta=5
6973|Fire Hardened Leggings|134583|2|24|4|3|1|171|0|0|q315.0.1.20|sta=7,str=7
7132|Brutal Legguards|134583|2|24|4|3|1|171|0|0|q329.0.2.20|sta=7,str=7
7709|Blighted Leggings|134587|3|30|4|1|0|45|0|0|d93.350.33|sp_shadow=19,spi=14
9407|Stoneweaver Leggings|134581|3|37|4|1|0|53|0|0|d173.365.33|heal=20,int=8,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=9
9414|Oilskin Leggings|134586|3|42|4|2|0|122|0|0|d173.369.33|agi=18,spi=11
9474|Jinxed Hoodoo Kilt|134585|3|44|4|2|0|126|0|0|d360.378.25|heal=24,int=10,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=19
9599|Barkmail Leggings|134583|2|5|4|3|0|94|0|0|q389.226.1.4|sta=1
9624|Triprunner Dungarees|134588|3|32|4|2|0|101|0|0|q393.370.2.25;q394.370.1.25|agi=18,sta=6,str=3
9625|Dual Reinforced Leggings|134583|3|32|4|3|0|211|0|0|q393.370.2.25;q394.370.1.25|barmor=120,def=5,str=12
9652|Gryphon Rider's Leggings|134593|2|48|4|2|0|122|0|0|q407.404.1.40|agi=15,str=15
10043|Pious Legwraps|134591|2|26|4|1|0|38|0|0|q231.209.1.13|spi=7,sta=8
10330|Scarlet Leggings|134583|3|39|4|3|0|236|0|0|d93.352.25|sta=10,str=21
10400|Blackened Defias Leggings|134592|3|14|4|2|0|73|0|0|d3.421.2|agi=6,str=6
10410|Leggings of the Fang|134591|3|17|4|2|0|78|0|0|d196.252.33|agi=9,sta=4,str=5
10549|Rancher's Trousers|134593|2|7|4|1|0|20|0|0|q64.8.1.6|sp=1,spi=1
10740|Centurion Legplates|134584|2|48|4|4|0|443|0|0|q441.442.1.45|agi=15,str=15
10742|Dragonflight Leggings|134585|2|46|4|1|0|58|0|0|q443.442.0.40|agi=13,spi=14,str=6
10807|Kilt of the Atal'ai Prophet|134591|3|50|4|1|0|69|0|0|d40.459.33|heal=9,int=18,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=18,sta=9
10842|Windscale Sarong|134594|3|49|4|2|0|136|0|0|d40.465.31|hit=1,sp=8,spi=20,sta=10
11123|Rainstrider Leggings|134588|3|50|4|1|0|69|0|0|q459.40.0.38|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=26,sta=7
11728|Savage Gladiator Leggings|134583|3|52|4|3|0|296|0|0|d471.476.25|agi=18,hp5=6,sta=19,str=12
11749|Searingscale Leggings|134583|3|48|4|3|0|277|0|0|d471.486.25|agi=13,int=13,r_fire=10,spi=6,sta=13
11802|Lavacrest Leggings|134584|3|53|4|4|0|531|0|0|d471.491.25|spi=5,sta=12,str=27
11821|Warstrife Leggings|134589|3|53|4|2|0|144|0|0|d471.493.20|agi=7,def=7,dodge=1,sta=22,str=8
11823|Luminary Kilt|134593|3|54|4|2|0|147|0|0|d471.477.25|int=20,sp=22,spi=8,sta=8
11841|Senior Designer's Pantaloons|134589|3|50|4|1|0|69|0|0|d471.495.25|heal=37,int=7,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=18,sta=8
11882|Outrider Leggings|134583|2|51|4|3|0|265|0|0|q511.512.0.48|sta=16,str=16
11910|Bejeweled Legguards|134584|2|50|4|4|0|459|0|0|q518.512.0.50|dodge=1,spi=8,sta=15
11911|Treetop Leggings|134588|2|50|4|1|0|62|0|0|q518.512.0.50|int=8,spi=18,sta=8
11927|Legplates of the Eternal Guardian|134584|3|52|4|4|0|522|0|0|d471.521.0|barmor=160,block=2,def=15
11929|Haunting Specter Leggings|134591|3|52|4|1|0|71|0|0|d471.521.0|int=12,sp_shadow=11,spi=26
12041|Windshear Leggings|134593|3|49|4|2|0|136|0|0|q525.471.1.48|agi=19,spi=22,sta=5
12295|Leggings of the People's Militia|134586|2|10|4|1|0|24|0|0|q100.2.1.10|sp=2,str=2
12756|Leggings of Arcana|134585|4|57|4|2|0|166|0|0|q556.555.0.57|int=20,sp=27,spi=26
12903|Legguards of the Chromatic Defier|134583|4|57|4|3|0|349|0|0|q560.559.0.57|agi=31,int=7,r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5,sta=15,str=9
12935|Warmaster Legguards|134584|3|58|4|4|0|575|0|0|d538.546.23|dodge=2,parry=0.4,sta=16,str=13
12945|Legplates of the Chromatic Defier|134583|4|57|4|3|0|349|0|0|q560.559.0.57|heal=44,int=16,r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=19,sta=14
12963|Blademaster Leggings|134586|3|58|4|2|0|154|0|0|d538.553.19|ap=24,crit=1,dodge=2,hit=1
12964|Tristam Legguards|134584|3|58|4|3|0|324|0|0|d538.553.19|ap=38,dodge=1.5,sta=18
12965|Spiritshroud Leggings|134586|3|58|4|1|0|78|0|0|d538.553.19|int=16,sp=19,spi=16,sta=13
13169|Tressermane Leggings|134589|3|55|4|2|0|148|0|0|d538.564.17|int=14,sp=19,spi=15,sta=13
13170|Skyshroud Leggings|134593|3|55|4|1|0|75|0|0|d538.564.17|int=12,sp=30,sta=11
13206|Wolfshear Leggings|134586|3|56|4|1|0|76|0|0|d538.571.25|heal=26,r_nature=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=25,sta=10
13383|Woollies of the Prancing Minstrel|134594|3|53|4|3|0|301|0|0|d532.587.20|heal=15,int=10,mp5=10,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=12
13389|The Postmaster's Trousers|134586|3|56|4|1|0|76|0|0|d532.590.17|int=20,sp=13,spi=15,sta=12
13498|Handcrafted Mastersmith Leggings|134584|3|57|4|4|0|548|0|0|d538.598.14|exp=10,sta=12,str=25
13531|Crypt Stalker Leggings|134589|3|56|4|2|0|150|0|0|d532.601.20|def=6,r_nature=18,r_shadow=18,sta=14
14522|Maelstrom Leggings|134584|3|58|4|3|0|320|0|0|d580.581.16|heal=22,int=20,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=10,sta=20
14545|Ghostloom Leggings|134591|3|57|4|2|0|152|0|0|d580.616.14|int=18,mp5=8,sp=15,sta=10
14577|Skullsmoke Pants|134588|3|56|4|1|0|76|0|0|d580.618.7|crit=1,int=15,r_fire=10,r_shadow=5,sta=20
14612|Bloodmail Legguards|134586|3|56|4|3|0|315|0|0|d580.619.4|agi=12,int=15,sta=16,str=15
14623|Deathbone Legguards|134584|3|56|4|4|0|557|0|0|d580.619.4|def=13,int=14,sta=20
14632|Necropile Leggings|134588|3|56|4|1|0|76|0|0|d580.619.4|int=18,sp=8,spi=12,sta=21
14638|Cadaverous Leggings|134587|3|56|4|2|0|150|0|0|d580.619.4|ap=52,dodge=0.5,sta=18
15202|Wildkeeper Leggings|134582|2|15|4|2|0|65|0|0|q622.209.1.15|agi=4,spi=2,sta=1
15203|Guststorm Legguards|134588|2|15|4|3|0|141|0|0|q622.209.1.15|spi=1,sta=3,str=3
15449|Ghastly Trousers|134594|2|13|4|1|0|28|0|0|q630.612.2.9|int=3,sta=3
15450|Dredgemire Leggings|134587|2|13|4|2|0|65|0|0|q630.612.2.9|spi=3,sta=3
15451|Gargoyle Leggings|134583|2|13|4|3|0|141|0|0|q630.612.2.9|spi=3,str=3
15456|Lightstep Leggings|134593|2|32|4|2|0|92|0|0|q632.55.1.30|agi=13,sta=5
15470|Plainsguard Leggings|134583|2|25|4|3|0|171|0|0|q638.281.2.25|sta=8,str=7
16414|Knight-Captain's Silk Leggings|134588|3|58|4|1|128|78|0|0|p12|int=13,sp=19,spi=16,sta=16
16419|Knight-Captain's Leather Legguards|134591|3|58|4|2|8|154|0|0|p12|crit=2,sta=13,str=7
16422|Knight-Captain's Dragonhide Leggings|134586|3|58|4|2|1024|154|0|0|p12|agi=12,ap=18,dodge=1,int=9,spi=12,sta=12,str=12
16426|Knight-Captain's Chain Leggings|134590|3|58|4|3|4|324|0|0|p12|agi=18,crit=1,dodge=1,sta=17
16431|Knight-Captain's Plate Leggings|134584|3|58|4|4|1|575|0|0|p12|crit=2,sta=13,str=7
16435|Knight-Captain's Lamellar Leggings|134586|3|58|4|4|2|575|0|0|p12|crit=2,sta=13,str=7
16502|Legionnaire's Dragonhide Trousers|134586|3|58|4|2|1024|154|0|0|p12|agi=12,ap=18,dodge=1,int=9,spi=12,sta=12,str=12
16515|Legionnaire's Plate Legguards|134586|3|58|4|4|1|575|0|0|p12|crit=2,sta=13,str=7
16523|Legionnaire's Mail Leggings|134589|3|58|4|3|64|324|0|0|p12|agi=5,int=11,sp=25,sta=20
16527|Legionnaire's Chain Leggings|134583|3|58|4|3|4|324|0|0|p12|agi=18,crit=1,dodge=1,sta=17
16668|Kilt of Elements|134583|3|58|4|3|0|315|0|0|d532.583.11|int=15,sp=14,spi=20,sta=7
16678|Beaststalker's Pants|134583|3|58|4|3|0|315|0|0|d532.583.11|agi=26,int=10,spi=12,sta=6,str=6
16687|Magister's Leggings|134586|3|58|4|1|0|76|0|0|d532.583.11|hit=0.9,int=15,sp=7,spi=21,sta=12
16694|Devout Skirt|134588|3|58|4|1|0|76|0|0|d532.583.11|heal=24,int=15,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=23,sta=12
16699|Dreadmist Leggings|134588|3|58|4|1|0|76|0|0|d532.583.11|int=14,sp=12,spi=21,sta=15
16709|Shadowcraft Pants|134582|3|58|4|2|0|150|0|0|d532.583.11|agi=25,spi=14,sta=14
16719|Wildheart Kilt|134588|3|58|4|2|0|150|0|0|d532.583.11|heal=24,int=14,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=14,sta=14,str=12
16728|Lightforge Legplates|134584|3|58|4|4|0|557|0|0|d532.583.11|agi=9,int=12,mp5=3,sta=14,str=20
16732|Legplates of Valor|134584|3|58|4|4|0|557|0|0|d532.583.11|agi=11,bv=17,spi=4,sta=15,str=23
17006|Cobalt Legguards|134583|2|22|4|3|0|165|0|0|q698.12.2.21|agi=3,sta=7,str=5
17567|Knight-Captain's Dreadweave Leggings|134586|3|58|4|1|256|78|0|0|p12|int=20,sp=16,sta=21
17571|Legionnaire's Dreadweave Leggings|134586|3|58|4|1|256|78|0|0|p12|int=13,sp=28,sta=15
17599|Knight-Captain's Satin Leggings|134586|3|58|4|1|16|78|0|0|p12|int=13,sp=19,spi=16,sta=16
17711|Elemental Rockridge Leggings|134584|3|49|4|4|0|496|0|0|d710.711.27|r_nature=10,sta=16,str=20
17751|Brusslehide Leggings|134585|3|46|4|2|0|130|0|0|d710.718.25|int=7,r_nature=10,sp=23,sta=12
17754|Infernal Trickster Leggings|134706|3|45|4|3|0|263|0|0|d710.719.33|agi=20,hit=1,int=8,spi=10
18305|Breakwater Legguards|134584|3|53|4|4|0|531|0|0|d737.740.20|parry=1,r_frost=10,str=22
18346|Threadbare Trousers|134589|3|55|4|1|0|75|0|0|d737.743.33|sp=23,sta=18
18378|Silvermoon Leggings|134583|3|57|4|3|0|320|0|0|d737.751.19|agi=6,int=16,sp=18,spi=10,sta=16
18380|Eldritch Reinforced Legplates|134584|3|57|4|4|0|566|0|0|d737.751.19|crit=1,int=9,r_arcane=8,sta=20,str=15
18386|Padre's Trousers|134586|3|56|4|1|0|76|0|0|d737.744.25|heal=37,int=20,mp5=7,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12
18390|Tanglemoss Leggings|134594|3|57|4|2|0|150|0|0|d737.747.25|crit=1,heal=29,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=19,sta=12
18477|Shaggy Leggings|134594|2|55|4|2|0|135|0|0|d737.772.0|int=19,mp5=4,sp=13
18524|Leggings of Destruction|134583|3|58|4|3|0|324|0|0|d737.775.23|agi=14,crit=1,int=13,sta=21
18682|Ghoul Skin Leggings|134582|3|56|4|2|0|150|0|0|d580.619.4|heal=44,int=8,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=9,sta=20
18690|Wraithplate Leggings|134584|3|57|4|4|0|566|0|0|d580.616.14|barmor=180,parry=1.2,sta=20
18739|Chitinous Plate Legguards|134584|3|56|4|4|0|557|0|0|d532.601.20|int=20,mp5=5,sp_holy=7,sta=20
19117|Laquered Wooden Plate Legplates|134585|2|46|4|4|0|420|0|0|q800.404.2.46|sta=10,str=17
19124|Slagplate Leggings|134584|2|45|4|4|0|405|0|0|q805.442.0.45|def=3,sta=12,str=12
20699|Cenarion Reservist's Legplates|134694|3|58|4|4|0|575|0|0|q844.841.0.58|def=9,r_nature=25,sta=13
20700|Cenarion Reservist's Legplates|134694|3|58|4|4|0|575|0|0|q844.841.1.58|int=13,r_nature=25,sta=13
20701|Cenarion Reservist's Legguards|134660|3|58|4|3|0|324|0|0|q844.841.2.58|int=13,r_nature=25,sta=13
20702|Cenarion Reservist's Legguards|134660|3|58|4|3|0|324|0|0|q844.841.0.58|agi=13,r_nature=25,sta=13
20703|Cenarion Reservist's Leggings|134626|3|58|4|2|0|154|0|0|q844.841.0.58|ap=26,r_nature=25,sta=13
20704|Cenarion Reservist's Leggings|134626|3|58|4|2|0|154|0|0|q844.841.0.58|heal=29,r_nature=25,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=13
20705|Cenarion Reservist's Pants|134600|3|58|4|1|0|78|0|0|q844.841.0.58|r_nature=25,sp=15,sta=13
20707|Cenarion Reservist's Pants|134600|3|58|4|1|0|78|0|0|q844.841.0.58|heal=29,r_nature=25,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=13
21316|Leggings of the Ursa|134662|2|50|4|4|0|459|0|0|q848.658.0.45|crit=1,str=17
22271|Leggings of Frenzied Magic|134646|3|52|4|2|0|142|0|0|d471.482.30|int=15,mp5=4,sp=16,sta=15
22303|Ironweave Pants|134588|3|57|4|1|400|77|0|0|d580.857.20|barmor=70,hit=1,int=15,sta=24
22328|Legplates of Vigilance|134584|3|58|4|4|0|575|0|0|d532.855.0|def=15,hit=1,sta=22
22342|Leggings of Torment|134589|3|59|4|1|0|78|0|0|d538.856.25|int=16,sp_shadow=34,sta=16
22651|Outrider's Plate Legguards|134696|4|60|4|4|0|646|0|0|v818.60.2;p0|crit=1,hit=1,sta=27,str=28
22672|Sentinel's Plate Legguards|134696|4|60|4|4|0|646|0|0|v819.12.1;p0|crit=1,hit=1,sta=27,str=28
22673|Outrider's Chain Leggings|134583|4|60|4|3|0|364|0|0|v818.60.2;p0|agi=35,crit=1,hit=1,sta=15
22676|Outrider's Mail Leggings|134583|4|60|4|3|0|364|0|0|v818.60.2;p0|crit=1,int=22,mp5=6,sta=22,str=14
22740|Outrider's Leather Pants|134637|4|60|4|2|0|173|0|0|v818.60.2;p0|agi=28,barmor=60,crit=1,sta=27
22741|Outrider's Lizardhide Pants|134586|4|60|4|2|0|173|0|0|v818.60.2;p0|agi=10,barmor=90,int=22,sp=11,spi=9,sta=22,str=22
22747|Outrider's Silk Leggings|134599|4|60|4|1|0|88|0|0|v818.60.2;p0|barmor=100,int=19,sp=28,spi=10,sta=23
22748|Sentinel's Chain Leggings|134583|4|60|4|3|0|364|0|0|v819.12.1;p0|agi=35,crit=1,hit=1,sta=15
22749|Sentinel's Leather Pants|134637|4|60|4|2|0|173|0|0|v819.12.1;p0|agi=28,barmor=60,crit=1,sta=27
22750|Sentinel's Lizardhide Pants|134586|4|60|4|2|0|173|0|0|v819.12.1;p0|agi=10,barmor=90,int=22,sp=11,spi=9,sta=22,str=22
22752|Sentinel's Silk Leggings|134599|4|60|4|1|0|88|0|0|v819.12.1;p0|barmor=100,int=19,sp=28,spi=10,sta=23
22753|Sentinel's Lamellar Legguards|134691|4|60|4|4|0|646|0|0|v819.12.1;p0|crit=1,hit=1,sp=25,sta=21,str=21
226779|Feralheart Kilt|134588|3|60|4|2|1024|160|0|0|v865.287.2;v866.161.1|int=16,sp=25,spi=11,sta=13
226787|Feralheart Pants|134588|3|60|4|2|1024|160|0|0|v865.287.2;v866.161.1|heal=31,int=16,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=15
226791|Feralheart Trousers|134588|3|60|4|2|1024|160|0|0|v865.287.2;v866.161.1|agi=10,int=12,spi=9,sta=17,str=16
226799|Feralheart Legguards|134588|3|60|4|2|1024|160|0|0|v865.287.2;v866.161.1|agi=9,def=9,sta=31,str=16
226827|Darkmantle Pants|134582|3|60|4|2|8|160|0|0|v865.287.2;v866.161.1|agi=26,hit=0.5,spi=15,sta=14
226859|Legplates of Heroism|134584|3|60|4|4|1|601|0|0|v865.287.2;v866.161.1|agi=12,sta=15,str=27
226868|Legguards of Heroism|134584|3|60|4|4|1|601|0|0|v865.287.2;v866.161.1|bv=21,def=7,spi=10,sta=24,str=16
226882|Beastmaster's Pants|134583|3|60|4|3|4|339|0|0|v865.287.2;v866.161.1|agi=28,int=11,sta=14
226910|Deathmist Leggings|134588|3|60|4|1|256|81|0|0|v865.287.2;v866.161.1|hit=1,int=18,sp=15,sta=21
226933|Sorcerer's Leggings|134586|3|60|4|1|128|81|0|0|v865.287.2;v866.161.1|hit=1,int=16,sp=19,spi=11,sta=13
226946|Virtuous Skirt|134588|3|60|4|1|16|81|0|0|v865.287.2;v866.161.1|heal=31,int=16,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=15
226956|Virtuous Leggings|134588|3|60|4|1|16|81|0|0|v865.287.2;v866.161.1|int=16,sp=25,spi=11,sta=13
226972|Soulforge Legplates|134584|3|60|4|4|2|601|0|0|v865.287.2;v866.161.1|int=19,sp=11,sta=17,str=17
226980|Soulforge Leggings|134584|3|60|4|4|2|601|0|0|v865.287.2;v866.161.1|heal=31,int=16,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=15
226988|Soulforge Legguards|134584|3|60|4|4|2|601|0|0|v865.287.2;v866.161.1|bv=14,def=9,int=16,sp=16,sta=24
227005|Kilt of The Five Thunders|134583|3|60|4|3|64|339|0|0|v865.287.2;v866.161.1|hit=1,int=16,sp=19,spi=11,sta=13
227012|Leggings of The Five Thunders|134583|3|60|4|3|64|339|0|0|v865.287.2;v866.161.1|heal=31,int=16,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=15
227020|Legplates of The Five Thunders|134583|3|60|4|3|64|339|0|0|v865.287.2;v866.161.1|int=19,sp=11,sta=17,str=17
250493|Veteran's Chain Leggings|134657|3|20|4|3|0|176|0|0|c420.0|agi=5,sta=7,str=9
250494|Guard's Chain Leggings|134668|3|20|4|3|0|176|0|0|c420.0|def=7,sta=9,str=5
250495|Protector's Chain Leggings|134657|3|20|4|3|0|176|0|0|c420.0|def=5,sp=6,sta=9
250496|Acolyte's Chain Leggings|134669|3|20|4|3|0|176|0|0|c420.0|heal=21,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=5
250497|Crusader's Chain Leggings|134665|3|20|4|3|0|176|0|0|c420.0|sp=11,sta=7,str=3
250523|Veteran's Silvered Chain Leggings|134657|3|25|4|3|0|191|0|0|c420.0|agi=7,sta=8,str=11
250524|Guard's Silvered Chain Leggings|134668|3|25|4|3|0|191|0|0|c420.0|def=8,sta=11,str=7
250525|Protector's Silvered Chain Leggings|134657|3|25|4|3|0|191|0|0|c420.0|def=8,sp=8,sta=11
250526|Acolyte's Silvered Chain Leggings|134662|3|25|4|3|0|191|0|0|c420.0|heal=25,int=8,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=7
250527|Crusader's Silvered Chain Leggings|134665|3|25|4|3|0|191|0|0|c420.0|sp=13,sta=8,str=7
250596|Enriched Thorium Leggings|134686|3|58|4|4|0|575|0|0|c420.0|def=9,sp=14,sta=26
252445|Defender's Leather Pants|134626|3|20|4|2|0|82|0|0|c874.0|agi=4,barmor=42,sta=6,str=9
252446|Totemic Leather Pants|134581|3|20|4|2|0|82|0|0|c874.0|int=4,sp=7,sta=4,str=9
252457|Defender's Leather Kilt|443367|3|25|4|2|0|90|0|0|c874.0|agi=7,barmor=58,sta=9,str=7
252458|Totemic Leather Leggings|134581|3|25|4|2|0|90|0|0|c874.0|int=6,sp=8,sta=7,str=9
252500|Brawler's Leather Pants|134586|3|20|4|2|0|82|0|0|c874.0|agi=9,spi=4,sta=4,str=6
252501|Trapper's Leather Pants|134594|3|20|4|2|0|82|0|0|c874.0|agi=9,int=4,spi=4,str=6
252502|Stormrider's Leather Pants|134590|3|20|4|2|0|82|0|0|c874.0|int=6,sp=10,spi=4,sta=4
252503|Wisdom's Leather Pants|134586|3|20|4|2|0|82|0|0|c874.0|heal=20,int=6,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=4,sta=4
252516|Brawler's Leather Legguards|134644|3|25|4|2|0|90|0|0|c874.0|agi=9,spi=6,sta=7,str=7
252517|Trapper's Leather Legguards|134585|3|25|4|2|0|90|0|0|c874.0|agi=9,int=7,spi=6,sta=7
252518|Stormrider's Leather Kilt|323424|3|25|4|2|0|90|0|0|c874.0|int=7,spi=11,sta=6,str=7
252519|Wisdom's Leather Leggings|134582|3|25|4|2|0|90|0|0|c874.0|heal=21,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=7,sta=6
253937|Filigreed Pristine Leggings|134581|3|20|4|1|0|37|0|0|c323.0|heal=18,int=6,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=4,sta=5
253939|Filigreed Silky Leggings|134588|3|20|4|1|0|37|0|0|c323.0|int=6,sp_frost=11,spi=4,sta=5
253941|Filigreed Flame Leggings|134586|3|20|4|1|0|37|0|0|c323.0|int=6,sp_fire=11,spi=4,sta=5
253943|Filigreed Shadow Leggings|134591|3|20|4|1|0|37|0|0|c323.0|int=6,sp_shadow=11,spi=4,sta=5
253945|Filigreed Pearly Leggings|134590|3|20|4|1|0|37|0|0|c323.0|int=6,sp_arcane=11,spi=4,sta=5
253947|Filigreed Shining Leggings|134595|3|20|4|1|0|37|0|0|c323.0|int=6,sp_holy=11,spi=4,sta=5
253987|Pristine Leggings|134581|3|25|4|1|0|41|0|0|c323.0|heal=22,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=5,sta=7
253989|Silky Leggings|134588|3|25|4|1|0|41|0|0|c323.0|int=7,sp_frost=14,spi=5,sta=7
253991|Flame Leggings|134586|3|25|4|1|0|41|0|0|c323.0|int=7,sp_fire=14,spi=5,sta=7
253993|Shadow Leggings|134591|3|25|4|1|0|41|0|0|c323.0|int=7,sp_shadow=14,spi=5,sta=7
253995|Pearly Leggings|134590|3|25|4|1|0|41|0|0|c323.0|int=7,sp_arcane=14,spi=5,sta=7
253997|Shining Leggings|134595|3|25|4|1|0|41|0|0|c323.0|int=7,sp_holy=14,spi=5,sta=7
270016|Dreamer's Leggings|134586|2|17|4|2|0|71|0|0|q344.3.1.15|int=6,sp=2
270031|Dark Ritual Leggings|134582|3|24|4|2|0|88|0|0|q321.5.1.18;q321.5.2.18|sp=14,sta=9
270036|Magistrate's Pantaloons|134594|3|24|4|1|0|41|0|0|q16.9.1.22|int=13,sp=7
270074|Doomcaller's Pants|134594|2|37|4|2|0|101|0|0|q172.173.0.30|int=9,str=13
270077|Undertow Legguards|134590|2|35|4|3|0|202|0|0|q134.121.1.32|agi=6,sta=8,str=9
270083|Blooded Pants|134594|2|37|4|2|0|101|0|0|q156.33.2.32|agi=13,sta=9
270090|Beggar's Leggings|134593|2|39|4|1|0|51|0|0|q143.121.0.30|sp=14,spi=12
270097|Archer's Leggings|134583|2|41|4|3|0|222|0|0|q139.121.1.30|agi=17,sta=6
270111|Forest Troll Leggings|134706|2|46|4|2|0|118|0|0|q799.404.2.46|agi=11,str=17
270114|Dragonscale Pants|134592|2|46|4|2|0|118|0|0|q443.442.0.40|agi=13,spi=8,str=11
270115|Leggings of Freedom and Sorrow|134591|3|50|4|2|0|138|0|0|q459.40.0.38|agi=16,def=8,sta=18
270122|Yesterday's Pants|134586|2|50|4|2|0|126|0|0|q518.512.0.50|spi=9,sta=12,str=14
270127|Incanter's Pantaloons|134590|2|54|4|1|0|65|0|0|q758.737.0.54|int=13,mp5=5,sp=14
270260|Direhammer Leggings|134586|3|13|4|2|0|72|0|0|d901.905.0|agi=4,sta=7
271207|Rotmender's Leggings|134599|3|17|4|1|0|35|0|0|d871.908.0|mp5=4,sta=5
271209|Bonerust Leggings|134653|3|16|4|3|0|164|0|0|d871.909.0|agi=9,str=4
272458|Premier Magus Pants|134591|3|55|4|1|128|75|0|0|p0|int=11,sp=14,sta=26
272470|Premier Dragonhide Trousers|134586|3|55|4|2|1024|148|0|0|p0|agi=5,dodge=0.5,sta=26,str=12
272476|Premier Shadowhide Leggings|134588|3|55|4|2|8|148|0|0|p0|agi=15,dodge=0.5,sta=26
272481|Premier Mortarplate Legguards|134586|3|55|4|4|1|548|0|0|p0|agi=9,sta=25,str=15
272488|Premier Linked Leggings|134589|3|55|4|3|64|310|0|0|p0|dodge=0.5,int=8,sta=25,str=14
272492|Premier Chain Leggings|134583|3|55|4|3|4|310|0|0|p0|agi=13,dodge=0.5,int=9,sta=19
272499|Premier General's Magus Trousers|134587|4|60|4|1|128|94|0|0|p0|crit=0.5,int=18,sp=19,sta=35
272508|Premier General's Mortarplate Leggings|134584|4|60|4|4|1|693|0|0|p0|agi=14,sta=35,str=22
272517|Premier General's Dragonhide Leggings|134586|4|60|4|2|1024|184|0|0|p0|agi=11,dodge=1.08,sta=35,str=18
272529|Premier General's Shadowhide Legguards|134586|4|60|4|2|8|184|0|0|p0|agi=18,dodge=1.08,sta=39
272532|Premier General's Chain Legguards|134668|4|60|4|3|4|390|0|0|p0|agi=18,dodge=1.08,int=13,sta=35
272544|Premier General's Linked Leggings|134667|4|60|4|3|64|390|0|0|p0|dodge=1.08,int=10,sta=35,str=19
272561|Premier General's Felweave Pants|134587|4|60|4|1|256|94|0|0|p0|int=21,sp=19,sta=35
272563|Premier Satin Trousers|134591|3|55|4|1|16|75|0|0|p0|int=13,sp=14,sta=25
272577|Premier General's Satin Leggings|134587|4|60|4|1|16|94|0|0|p0|crit=0.5,int=19,sp=19,sta=35
272627|Premier Kodohide Leggings|134586|3|55|4|2|1024|148|0|0|p0|heal=20,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=4,sta=26
272630|Premier Felweave Legguards|134586|3|55|4|1|256|75|0|0|p0|int=14,sp=12,sta=25
272636|Premier Mail Legguards|134589|3|55|4|3|64|310|0|0|p0|crit=0.5,int=8,sp=14,sta=26
272656|Premier Lunarhide Leggings|134586|3|55|4|2|1024|148|0|0|p0|crit=0.5,int=11,sp=9,sta=26
272657|Premier Dreadweave Legguards|134586|3|55|4|1|256|75|0|0|p0|int=14,sp=12,sta=25
272663|Premier Silken Legguards|134591|3|55|4|1|16|75|0|0|p0|heal=24,int=14,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=25
272723|Premier Silk Leggings|134588|3|55|4|1|128|75|0|0|p0|int=11,sp=14,sta=26
272728|Premier Leather Legguards|134591|3|55|4|2|8|148|0|0|p0|agi=15,dodge=0.5,sta=26
272731|Premier Beasthide Leggings|134586|3|55|4|2|1024|148|0|0|p0|agi=5,dodge=0.5,sta=26,str=12
272735|Premier Chainmail Leggings|134590|3|55|4|3|4|310|0|0|p0|agi=13,dodge=0.5,int=9,sta=19
272740|Premier Plate Leggings|134584|3|55|4|4|1|548|0|0|p0|agi=9,sta=25,str=15
272744|Premier Chevalier Leggings|134586|3|55|4|4|2|548|0|0|p0|crit=0.5,sp=7,sta=25,str=13
272751|Premier Marshal's Silk Leggings|134588|4|60|4|1|128|94|0|0|p0|crit=0.5,int=18,sp=19,sta=35
272759|Premier Marshal's Beasthide Legguards|134586|4|60|4|2|1024|184|0|0|p0|agi=11,dodge=1.08,sta=35,str=18
272765|Premier Marshal's Leather Leggings|134586|4|60|4|2|8|184|0|0|p0|agi=18,dodge=1.08,sta=39
272776|Premier Marshal's Chainmail Legguards|134669|4|60|4|3|4|390|0|0|p0|agi=18,dodge=1.08,int=13,sta=35
272784|Premier Marshal's Chevalier Legplates|134584|4|60|4|4|2|693|0|0|p0|crit=1.07,sp=15,sta=35,str=16
272788|Premier Marshal's Plate Legguards|134584|4|60|4|4|1|693|0|0|p0|agi=14,sta=35,str=22
272803|Premier Marshal's Dreadweave Leggings|134603|4|60|4|1|256|94|0|0|p0|int=21,sp=19,sta=35
272815|Premier Voidcloth Leggings|134586|3|55|4|1|16|75|0|0|p0|int=13,sp=14,sta=25
272819|Premier Marshal's Voidcloth Pants|134586|4|60|4|1|16|94|0|0|p0|crit=0.5,int=19,sp=19,sta=35
272853|Premier Luminous Leggings|134586|3|55|4|4|2|548|0|0|p0|heal=22,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=25
273022|Supple Bellyskin Leggings|134591|3|26|4|2|0|92|0|0|d914.931.0|sta=14,str=6
273048|Refractory Scaleguards|134664|3|28|4|3|0|199|0|0|d934.940.0|barmor=100,r_arcane=5,str=12
273289|Ogre Loincloth|134589|3|17|4|1|0|35|0|0|d3.4.0|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=6,str=4
273333|Premier Marshal's Luminous Legplates|134584|4|60|4|4|2|693|0|0|p0|crit=0.5,heal=34,int=19,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=35
273342|Premier General's Mail Leggings|134667|4|60|4|3|64|390|0|0|p0|crit=1.07,int=15,sp=17,sta=35
273350|Premier General's Ringmail Leggings|134667|4|60|4|3|64|390|0|0|p0|crit=1.07,heal=32,int=15,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=35
273359|Premier Ringmail Legguards|134589|3|55|4|3|64|310|0|0|p0|crit=0.5,heal=22,int=11,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=25
273373|Premier Dreamhide Leggings|134586|3|55|4|2|1024|148|0|0|p0|heal=20,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=4,sta=26
273385|Premier Wyrmhide Leggings|134586|3|55|4|2|1024|148|0|0|p0|crit=0.5,int=11,sp=9,sta=26
273393|Premier Marshal's Lunarhide Legguards|134586|4|60|4|2|1024|184|0|0|p0|crit=1.07,int=16,sp=15,sta=35
273401|Premier Marshal's Dreamhide Legguards|134586|4|60|4|2|1024|184|0|0|p0|heal=34,int=15,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=5,sta=39
273408|Premier General's Wyrmhide Leggings|134586|4|60|4|2|1024|184|0|0|p0|crit=1.07,int=16,sp=15,sta=35
273416|Premier General's Kodohide Leggings|134586|4|60|4|2|1024|184|0|0|p0|heal=34,int=15,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=5,sta=39
273422|Premier Marshal's Mooncloth Pants|134586|4|60|4|1|16|94|0|0|p0|heal=34,int=18,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=8,sta=35
273436|Premier General's Silken Leggings|134587|4|60|4|1|16|94|0|0|p0|heal=34,int=18,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=8,sta=35
273447|Premier Mooncloth Leggings|134586|3|55|4|1|16|75|0|0|p0|heal=24,int=14,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=25
273647|Worgpelt Leggings|134592|3|21|4|2|0|84|0|0|d25.112.0|agi=10,r_fire=7,str=5
274161|Quillord Mail Leggings|134590|3|29|4|3|0|202|0|0|d62.271.0|block=2,spi=8,sta=11
274180|Premier Flatmail Leggings|134589|3|55|4|3|64|310|0|0|p0|dodge=0.5,int=8,sta=25,str=14
274189|Premier Marshal's Flatmail Leggings|134667|4|60|4|3|64|390|0|0|p0|dodge=1.08,int=10,sta=35,str=19
274195|Premier Scalemail Legguards|134589|3|55|4|3|64|310|0|0|p0|crit=0.5,int=8,sp=14,sta=26
274204|Premier Marshal's Scalemail Leggings|134667|4|60|4|3|64|390|0|0|p0|crit=1.07,int=15,sp=17,sta=35
274212|Premier Marshal's Linkmail Leggings|134667|4|60|4|3|64|390|0|0|p0|crit=1.07,heal=32,int=15,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=35
274221|Premier Linkmail Legguards|134589|3|55|4|3|64|310|0|0|p0|crit=0.5,heal=22,int=11,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=25
274232|Premier Scaled Leggings|134586|3|55|4|4|2|548|0|0|p0|crit=0.5,sp=7,sta=25,str=13
274240|Premier General's Scaled Legplates|134584|4|60|4|4|2|693|0|0|p0|crit=1.07,sp=15,sta=35,str=16
274245|Premier Lamellar Leggings|134586|3|55|4|4|2|548|0|0|p0|heal=22,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=25
274254|Premier General's Lamellar Legplates|134584|4|60|4|4|2|693|0|0|p0|crit=0.5,heal=34,int=19,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=35
274602|Brinebelly Leggings|134636|3|35|4|2|0|106|0|0|d915.959.0|agi=15,spi=9,sta=11
274657|Hydra Leather Legs|134593|3|43|4|2|0|124|0|0|d360.377.0|sp=22,spi=12,sta=11
274741|Rumpled Kilt|134588|2|20|4|1|0|34|0|0|r973.4.0|sp=5,sta=7
274939|Southern Watch Leggings|134583|2|35|4|3|0|202|0|0|q983.982.1.0|sta=8,str=13
274943|Gnoll Crusher Leggings|134583|2|35|4|3|0|202|0|0|q983.982.2.0|int=11,str=11
274962|Crocskin Waders|134593|2|37|4|2|0|101|0|0|q986.982.1.0;q986.982.2.0|barmor=47,spi=6,sta=11,str=8
274999|Shadecaster's Leggings|134590|3|40|4|1|0|57|0|0|d896.989.0|int=10,sp_shadow=13,sta=21
275023|Bolder'ok Loincloth|237277|3|39|4|1|0|56|0|0|q994.982.1.0|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=13
275721|Rocketeer Leggings|134592|2|52|4|2|0|129|0|0|q1012.890.1.0|r_fire=12,sp=23
276201|Misplaced Pantaloons|133826|2|40|4|3|0|217|0|0|v1026.982.0;r1025.5.0|int=13,spi=13
276339|Cured Staghide Leggings|134592|2|52|4|2|0|129|0|0|q1032.890.0.0|agi=14,def=9,sta=13
276746|Defias Enforcer's Legguards|134586|3|50|4|2|0|138|0|0|d1037.1042.0|agi=20,hit=1,r_fire=16
278203|Moonwoven Leggings|134596|4|60|4|1|0|88|0|0|R732.733.0|int=15,mp5=12,sta=22,heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
278248|Leggings of Forgotten Duty|134589|4|60|4|2|0|173|0|0|R732.928.0|def=14,exp=5,sta=24,str=24
278267|Legguards of the Last Stand|134691|4|60|4|4|0|674|0|0|R732.1070.0|block=1,def=10,int=12,sp=25,sta=32
278294|Dusksong Dungarees|134588|4|60|4|2|0|184|0|0|R732.734.0|agi=27,crit=1,exp=11,r_shadow=15,sta=21
278309|Starfall Leggings|134626|4|60|4|3|0|364|0|0|R732.1071.0|heal=40,int=12,r_arcane=18,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=22,sta=15
278319|Leggings of the White Summit|134590|4|60|4|2|0|179|0|0|R732.1072.0|crit=1,hit=1.3,r_frost=10,sta=28,str=22
278389|Wildweave Pants|134587|4|60|4|1|0|94|0|0|R732.1073.0|hit=1.6,int=21,r_fire=10,sp=27,sta=19
278408|Chaps of Faded Reverie|134600|4|60|4|2|0|188|0|0|R732.894.0|heal=66,int=27,mp5=8,sp_arcane=22,sp_fire=22,sp_frost=22,sp_holy=22,sp_nature=22,sp_shadow=22
278411|Legplates of Predatory Instinct|134673|4|60|4|4|0|693|0|0|R732.1077.0|hit=1.5,int=16,sp=13,sta=22,str=24
278414|Miststalker Leggings|134585|4|60|4|2|0|173|0|0|R732.1074.0|crit=2,int=12,sp=36
278436|Leggings of Borrowed Flesh|134583|4|60|4|3|0|380|0|0|R732.1075.0|agi=32,crit=1,int=21,rap=24
278443|Leggings of Ancient Council|134658|4|60|4|3|0|390|0|0|R732.1077.0|crit=1.5,int=15,sp=30,sta=19
278448|Lucid Slumber Leggings|134596|4|60|4|1|0|97|0|0|R732.894.0|heal=64,int=18,sp_arcane=21,sp_fire=21,sp_frost=21,sp_holy=21,sp_nature=21,sp_shadow=21,spi=19,sta=17
278474|Legplates of Mourning|134679|4|60|4|4|0|693|0|0|R732.1076.0|heal=40,int=26,mp5=8,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,sta=15
278486|Mortal King Legguards|134681|4|60|4|4|0|712|0|0|R732.1078.0|agi=16,crit=1,exp=13,sta=19,str=26
278511|Kaldorei Resistance Leggings|134586|4|60|4|3|0|364|0|0|R732.928.0|agi=10,int=16,sta=22,str=23
278520|Moonscribe Trousers|134606|4|60|4|1|0|92|0|0|R732.1070.0|hit=1,int=32,sp=26,sta=17
278553|Prestor's Stride|7672673|4|60|4|3|0|380|0|0|R701.702.0|agi=26,hit=1,int=15,r_fire=10,sta=20
278611|Legguards of Bitter Cold|134667|4|60|4|3|0|364|0|0|R735.736.0|int=17,sta=18,str=26
278663|Cabochon-Stitched Leggings|134646|4|60|4|2|0|173|0|0|R735.1082.0|crit=1,int=13,r_arcane=10,sp=28,sta=23
278920|Talusguard Legplates|134584|4|60|4|4|0|646|0|0|R735.1082.0|bv=30,def=9,sta=20,str=25,block=1
278932|Undertow Legplates|134686|4|60|4|4|0|674|0|0|R735.1084.0|crit=1.5,int=12,sp_holy=26,str=28
278934|Dreadspun Legwraps|134593|4|60|4|1|0|92|0|0|R735.1083.0|crit=1,hit=1.5,int=10,r_shadow=12,sp=21,sta=20
278958|Greatbear Legguards|134594|4|60|4|2|0|173|0|0|R735.1086.0|agi=14,def=10,exp=10,sta=27,str=19
278967|Kilt of Eternal Devotion|134660|4|60|4|3|0|390|0|0|R735.1079.0|crit=1,heal=44,int=27,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=12,sta=16
278970|Legwraps of Gathering Flame|134591|4|60|4|1|0|97|0|0|R735.1081.0|crit=1,int=17,sta=25,heal=44,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15
279488|Nightsaber Leggings|134602|4|60|4|2|0|184|0|0|R732.1077.0|agi=28,hit=1,sta=29
279495|Leggings of Overwhelming Power|134612|4|60|4|1|0|100|0|0|R735.1084.0|hit=1,int=18,sp_shadow=54,sta=10
279516|Overgrowth Leggings|134637|4|60|4|3|0|364|0|0|R732.10.0|hit=1,int=21,sp=27,sta=24
279826|Marshdweller's Pants|134590|2|50|4|1|0|62|0|0|q1092.1037.2.48;q1093.1037.1.48|int=8,sp=11,spi=10,sta=13
279868|Duty Bound Leggings|134586|2|19|4|2|0|73|0|0|q1104.0.1.16|agi=6,int=4
279878|Apprentice Sorcerer's Slacks|134590|3|36|4|1|0|52|0|0|q1108.1109.1.30|int=9,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=17
279888|Tidesoaked Leggings|134593|2|35|4|2|0|96|0|0|q1114.915.2.30|spi=7,sta=8,str=5
279900|Deepgrave Trousers|134581|2|12|4|2|0|64|0|0|q1120.0.0.10|agi=3,spi=3
279901|Expeditionary Legplates|134584|3|57|4|4|0|566|0|0|q1121.1122.1.55|def=8,sta=22,str=18
279902|Reinforced Muck Protectors|134584|3|57|4|4|0|566|0|0|q1123.1122.2.55|def=8,sta=22,str=18
280024|Legplates of Reinforced Crystal|134677|3|58|4|4|0|575|0|0|d1122.1132.0|crit=1,sta=22,str=18
280025|Leggings of Curation|134612|3|58|4|1|0|78|0|0|d1122.1132.0|mp5=7,sp=22,sta=19
280066|Trousers of the Ebon Giant|134586|3|56|4|1|0|76|0|0|d658.1139.0|sp=21,spi=16,sta=20
280453|Manaflare Pants|7672598|4|60|4|1|128|97|0|0|R735.899.0|int=22,r_nature=10,sp=23,spi=11,sta=18
280872|Grimstitch Pants|7583592|4|60|4|2|8|188|0|0|R735.899.0|agi=22,hit=1.7,r_nature=10,sta=23,str=19
280886|Demonheart Leggings|7583602|4|60|4|1|256|97|0|0|R735.899.0|hit=1.3,int=21,r_nature=10,sp=22,spi=12,sta=18
280895|Wildstalker's Legguards|7699439|4|60|4|3|4|401|0|0|R735.899.0|agi=23,crit=1,int=22,r_nature=10,sta=21
280901|Legplates of Glory|7699251|4|60|4|4|1|712|0|0|R735.899.0|agi=17,hit=1.1,r_nature=10,sta=27,str=26
280907|Legguards of Glory|7699251|4|60|4|4|1|712|0|0|R735.899.0|def=12,parry=1.07,r_nature=10,sta=24,str=23
280915|Leggings of Conviction|7699046|4|60|4|1|16|97|0|0|R735.899.0|heal=37,int=18,r_nature=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=22,sta=21
280922|Pants of Conviction|7699046|4|60|4|1|16|97|0|0|R735.899.0|crit=1,int=22,r_nature=10,sp=19,spi=12,sta=23
280927|Justice Leggings|7699057|4|60|4|4|2|712|0|0|R735.899.0|crit=1,int=20,r_nature=10,sp=13,sta=21,str=20
280933|Justice Legplates|7699057|4|60|4|4|2|712|0|0|R735.899.0|crit=1,heal=37,int=19,r_nature=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=16,sta=22
280940|Justice Legguards|7699057|4|60|4|4|2|712|0|0|R735.899.0|def=8,hit=1.4,int=23,r_nature=10,sp=13,sta=27
280947|Spiritcaller Pants|7672673|4|60|4|3|64|401|0|0|R735.899.0|crit=1,heal=29,int=22,r_nature=10,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=15,sta=23
280954|Spiritcaller Leggings|7672673|4|60|4|3|64|401|0|0|R735.899.0|crit=1,int=17,r_nature=10,sp=13,sta=21,str=20
280960|Spiritcaller Kilt|7672673|4|60|4|3|64|401|0|0|R735.899.0|int=22,r_nature=10,sp=32,sta=23
280971|Grovekeeper Legguards|7699562|4|60|4|2|1024|188|0|0|R735.899.0|heal=37,int=22,r_nature=10,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=19,sta=23
280989|Grovekeeper Leggings|7699562|4|60|4|2|1024|188|0|0|R735.899.0|agi=18,def=8,r_nature=10,sta=26,str=22
280995|Grovekeeper Kilt|7699562|4|60|4|2|1024|188|0|0|R735.899.0|agi=16,int=18,r_nature=10,sta=23,str=21
281001|Grovekeeper Trousers|7699562|4|60|4|2|1024|188|0|0|R735.899.0|int=22,r_nature=10,sp=23,spi=15,sta=23
281298|Ti'ik's Tattered Trousers|134706|2|44|4|1|0|56|0|0|q1158.404.2.0|int=16,spi=11
282009|Ravaged Leather Leggings|134587|2|48|4|2|0|122|0|0|o431.1182.0|agi=17,sta=12
284043|Dissolved Link Legguards|134583|2|46|4|3|0|243|0|0|o404.1224.0|int=11,str=17
284261|Magically Fortified Legguards|134588|3|56|4|4|0|557|0|0|o555.1257.0|def=6,sp=16,sta=27
284272|Chimaera Hide Legs|134586|2|45|4|2|0|116|0|0|o753.1261.0|r_fire=14,r_nature=14
284843|Sturdy Bearhide Legguards|134592|2|40|4|2|0|106|0|0|o397.1273.0|exp=5,sta=15
284847|Hippogryph Down Leggings|134593|2|45|4|1|0|57|0|0|o397.1274.0|heal=23,int=16,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
285177|Nature's Sting Legguards|134626|3|32|4|2|0|101|0|0|o281.1289.0|int=10,sp=8,sta=15
285338|Kodohide Legguards|134592|3|24|4|2|0|88|0|0|o60.1296.0|int=11,sp=10,str=4
286569|Firebird Leggings|134608|2|43|4|1|0|55|0|0|o400.1310.0|int=14,sp_fire=17
286640|High Priestess's Kilt|134600|3|54|4|1|0|73|0|0|o121.1324.0|int=17,sta=23
286986|Abandoned Leggings|134589|3|26|4|1|0|42|0|0|w|spi=6,sta=8
286988|Violet Sorcerer's Leggings|134612|3|29|4|1|0|44|0|0|d934.584.0|int=13,sp=12,spi=5
286990|Arcane Remnant Leggings|134630|3|28|4|2|0|95|0|0|d934.584.0|int=12,sp_arcane=17
286997|Depth-Risen Leggings|134593|3|35|4|1|0|51|0|0|d915.584.0|sp=10,spi=17
287002|Risen Sentry's Links|134583|3|35|4|3|0|222|0|0|d915.1332.0|def=8,sta=15,str=8
287009|Twilight Enforcer's Legs|134588|3|39|4|2|0|115|0|0|d896.584.0|ap=33,r_shadow=10,sta=12
287013|Krol'dok Warplate Legplates|134584|3|41|4|4|0|429|0|0|w|def=8,sta=19,str=8
287029|Nature Guardian's Legguards|134586|3|52|4|2|0|142|0|0|w|int=22,mp5=7,sp_nature=24
287031|Spearfisher's Waders|134586|3|53|4|3|0|301|0|0|w|agi=17,dodge=0.83,int=19
]==]
ns.LOOT[8] = [==[
2033|Ambassador's Boots|132542|2|23|4|2|0|62|0|0|q49.9.1.22|agi=3,spi=4,sta=5
2037|Tunneler's Boots|132535|2|14|4|3|0|111|0|0|q50.3.1.14|spi=2,sta=3
2910|Gold Militia Boots|132535|2|20|4|3|0|126|0|0|q32.18.1.15|sta=5,str=3
2949|Mariner Boots|132541|2|20|4|2|0|59|0|0|q77.20.1.20|agi=1,sta=6
3741|Stomping Boots|132542|2|21|4|2|0|58|0|0|q54.55.2.21|agi=4,str=4
3764|Mantis Boots|132539|2|35|4|1|0|36|0|0|q120.55.2.29|agi=2,spi=7,str=3
4109|Excelsior Boots|132541|2|36|4|2|0|77|0|0|q126.121.0.31|agi=9,str=7
4136|Darkspear Boots|132535|2|37|4|3|0|164|0|0|q149.121.2.30|spi=8,str=9
4137|Darkspear Shoes|132539|2|37|4|1|0|38|0|0|q149.121.2.30|int=3,spi=3,sta=7
4139|Junglewalker Sandals|132579|2|32|4|1|0|34|0|0|q137.121.1.30|int=5,spi=2,sta=8
4653|Ironheel Boots|132535|2|40|4|3|0|171|0|0|q167.68.1.35|sta=9,str=10
5311|Buckled Boots|132537|2|16|4|2|0|54|0|0|q205.60.2.13|int=2,sp=1,sta=4
5320|Padded Lamellar Boots|132535|2|11|4|3|0|104|0|0|q211.60.0.9|sta=2,str=2
5944|Greaves of the People's Militia|132535|2|10|4|3|0|99|0|0|q100.2.1.10|sta=3
6092|Black Whelp Boots|132539|2|14|4|2|0|51|0|0|q27.18.1.14|sta=4
6095|Wandering Boots|132539|2|20|4|1|0|26|0|0|q244.74.1.20|int=4,sta=4
6188|Mud Stompers|132535|2|10|4|3|0|99|0|0|q84.36.1.10|sta=3
6191|Kimbra Boots|132539|2|19|4|1|0|26|0|0|q37.36.1.17|int=4,spi=3
6335|Grizzled Boots|132537|2|23|4|2|0|62|0|0|q159.25.2.16|barmor=20,sta=7
6459|Savage Trodders|132535|3|18|4|3|0|134|0|0|d196.241.25|hp5=6,sta=7
6482|Firewalker Boots|132539|2|21|4|1|0|26|0|0|q54.55.2.21|int=1,sp=2,spi=5
6666|Dredge Boots|132535|2|17|4|3|0|119|0|0|q263.30.0.17|agi=3,sta=4
6668|Draftsman Boots|132537|2|22|4|2|0|61|0|0|q264.30.0.16|sta=5,str=5
6752|Lancer Boots|132537|2|27|4|2|0|67|0|0|q290.62.1.25|agi=5,spi=4,sta=6
6791|Hellion Boots|132536|2|35|4|1|0|36|0|0|q294.98.1.30|agi=3,int=5,spi=9
6998|Nimbus Boots|132539|2|22|4|1|0|28|0|0|q320.5.1.20|agi=5,heal=10,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
7751|Vorrel's Boots|132537|2|30|4|2|0|70|0|0|q166.93.2.25|agi=7,spi=7,sta=3
9398|Worn Running Boots|132536|3|37|4|2|0|87|0|0|d173.362.50|agi=13,sta=10
9450|Gnomebot Operating Boots|132537|3|29|4|2|0|76|0|0|d370.373.50|heal=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=12
9454|Acidic Walkers|132539|3|27|4|1|0|34|0|0|d370.374.33|int=8,r_nature=5,sp=5,spi=4
9519|Durtfeet Stompers|132540|2|32|4|1|0|33|0|0|q380.189.0.32|spi=9,str=4
9630|Pratt's Handcrafted Boots|132541|2|40|4|2|0|84|0|0|q396.397.1.40|agi=11,sta=6
9633|Jangdor's Handcrafted Boots|132539|2|40|4|2|0|84|0|0|q396.397.2.40|agi=11,sta=6
9637|Shinkicker Boots|132588|2|40|4|4|0|300|0|0|q399.400.0.40|agi=9,str=10
9645|Gnomish Inventor Boots|132535|2|44|4|1|0|44|0|0|q403.404.0.43|int=2,spi=11,sta=7
9646|Gnomish Water Sinking Device|132588|2|44|4|4|0|324|0|0|q403.404.0.43|agi=-5,sta=16
9658|Boots of the Maharishi|132536|2|38|4|1|0|39|0|0|q410.397.2.38|agi=4,int=9,spi=6
9662|Rushridge Boots|132582|2|39|4|4|0|262|0|0|q411.397.2.39|agi=7,sta=10
10359|Everlast Boots|132541|2|33|4|1|0|35|0|0|q382.173.0.30|heal=10,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=9
10402|Blackened Defias Boots|132539|3|15|4|2|0|59|0|0|d3.422.1|agi=6,sta=4
10411|Footpads of the Fang|132538|3|17|4|2|0|61|0|0|d196.241.25|agi=6,sta=6
10653|Trailblazer Boots|132537|2|25|4|2|0|64|0|0|q428.60.2.15|agi=7,sta=3
10658|Quagmire Galoshes|132541|2|20|4|3|0|126|0|0|q429.60.2.15;q429.60.1.15|int=4,sta=4
10700|Encarmine Boots|132536|2|40|4|1|0|41|0|0|q433.189.2.38|int=8,spi=4,sta=8
10701|Boots of Zua'tec|132588|2|40|4|3|0|171|0|0|q433.189.2.38|spi=2,sta=13
10702|Enormous Ogre Boots|132592|2|38|4|2|0|81|0|0|q434.189.2.38|sta=9,str=9
10707|Steelsmith Greaves|132582|2|47|4|4|0|342|0|0|q437.161.1.45|sta=11,str=11
10748|Wanderlust Boots|132541|2|37|4|2|0|77|0|0|q445.74.1.37|agi=10,str=5
10801|Slitherscale Boots|132541|3|47|4|2|0|104|0|0|d40.457.47|def=7,spi=10,sta=12,str=5
10846|Bloodshot Greaves|132535|3|49|4|3|0|221|0|0|d40.465.31|agi=6,int=13,sta=14,str=5
11627|Fleetfoot Greaves|132535|3|48|4|3|0|218|0|0|d471.472.25|agi=19,int=6,sta=6
11675|Shadefiend Boots|132535|3|50|4|2|0|109|0|0|d471.478.33|agi=11,r_shadow=7,sta=13,str=10
11731|Savage Gladiator Greaves|132535|3|52|4|3|0|233|0|0|d471.478.33|agi=15,sta=13,str=9
11787|Shalehusk Boots|132582|3|53|4|4|0|417|0|0|d471.490.25|barmor=100,dodge=1.5,sta=10
11822|Omnicast Boots|132539|3|54|4|1|0|58|0|0|d471.477.25|int=12,sp=20,sta=8
11853|Rambling Boots|132537|2|13|4|2|0|51|0|0|q59.60.2.9|agi=3,sta=1
11865|Rancor Boots|132536|2|48|4|1|0|47|0|0|q501.471.0.48|agi=9,int=8,sta=10
11872|Eschewal Greaves|132582|2|50|4|4|0|354|0|0|q506.507.1.50;q506.287.2.50|dodge=1,sta=11
11908|Archaeologist's Quarry Boots|132539|2|50|4|1|0|49|0|0|q517.512.0.49|agi=9,int=9,sta=10
11919|Cragplate Greaves|132589|2|50|4|4|0|361|0|0|q520.512.0.49|sta=12,str=12
12021|Shieldplate Sabatons|132582|3|49|4|4|0|390|0|0|q525.471.1.48|spi=9,sta=15,str=12
12050|Hazecover Boots|132539|2|49|4|1|0|48|0|0|q527.161.1.48|agi=4,spi=7,sta=8
12470|Sandstalker Ankleguards|132603|3|42|4|2|0|95|0|0|d360.540.19|agi=17,spi=3,str=6
12553|Swiftwalker Boots|132536|3|54|4|2|0|115|0|0|d471.544.25|agi=21,sta=8,str=5
12556|High Priestess Boots|132592|3|54|4|1|0|58|0|0|d471.544.25|spi=7,sta=10
13210|Pads of the Dread Wolf|132592|3|55|4|2|0|116|0|0|d538.573.25|ap=40,sta=14
13259|Ribsteel Footguards|132589|3|56|4|4|0|438|0|0|d538.566.25|agi=10,sta=19,str=10
13282|Ogreseer Tower Boots|132539|3|54|4|1|0|58|0|0|d538.578.33|heal=26,int=13,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=13
13284|Swiftdart Battleboots|132535|3|54|4|3|0|236|0|0|d538.579.40|agi=17,int=10,sta=11
13369|Fire Striders|132539|3|58|4|1|0|61|0|0|d532.533.19|r_fire=13,sp_fire=29,spi=5
13381|Master Cannoneer Boots|132590|3|56|4|4|0|438|0|0|d532.588.10|block=1,sta=21,str=10
13391|The Postmaster's Treads|132536|3|56|4|1|0|60|0|0|d532.590.17|int=15,sp=9,spi=6,sta=14
13398|Boots of the Shrieker|132542|3|57|4|2|0|120|0|0|d580.593.14|int=10,r_shadow=10,sp=12,sta=10
13402|Timmy's Galoshes|132535|3|55|4|3|0|244|0|0|d532.594.20|agi=18,int=10,sta=11
13527|Lavawalker Greaves|132590|3|57|4|4|0|445|0|0|d532.600.20|hit=0.5,r_fire=20,str=12
13530|Fangdrip Runners|132539|3|56|4|1|0|60|0|0|d532.601.20|r_nature=20,sp_nature=13
13954|Verdant Footpads|132542|3|57|4|2|0|120|0|0|d532.592.33|heal=38,mp5=5,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12
13967|Windreaver Greaves|132585|3|56|4|3|0|247|0|0|d580.603.11|agi=20,hit=1,int=4
14537|Corpselight Greaves|132590|3|57|4|4|0|445|0|0|d580.615.14|ap=14,r_shadow=10,sta=20
14616|Bloodmail Boots|132535|3|56|4|3|0|247|0|0|d580.619.4|agi=8,hit=1,int=10,sta=10,str=9
14621|Deathbone Sabatons|132535|3|56|4|4|0|438|0|0|d580.619.4|def=10,int=14,sta=11
14631|Necropile Boots|132539|3|56|4|1|0|60|0|0|d580.619.4|int=10,sp=13,spi=9,sta=15
14641|Cadaverous Walkers|132539|3|56|4|2|0|118|0|0|d580.619.4|ap=24,barmor=40,sta=20
15104|Wingborne Boots|132541|2|34|4|1|0|35|0|0|q180.33.1.30|sp=6,spi=10
15406|Crustacean Boots|132535|2|15|4|3|0|109|0|0|q627.209.1.15|sta=3
15458|Tundra Boots|132537|2|24|4|2|0|62|0|0|q633.281.2.24|int=6,spi=3,sta=2
15461|Lightheel Boots|132542|2|23|4|1|0|27|0|0|q634.281.2.23|int=4,spi=4
15697|Kodo Rustler Boots|132543|2|33|4|1|0|35|0|0|q643.98.0.30|int=8,spi=5,sta=3
15861|Swiftfoot Treads|132541|2|57|4|2|0|106|0|0|q664.538.1.57;q665.538.2.57|agi=14,sta=12,str=4
16369|Knight-Lieutenant's Silk Boots|132539|3|58|4|1|128|61|0|0|p11|int=15,sp=12,sta=16
16392|Knight-Lieutenant's Leather Boots|132539|3|58|4|2|8|121|0|0|p11|agi=11,sta=18
16393|Knight-Lieutenant's Dragonhide Footwraps|132541|3|58|4|2|1024|121|0|0|p11|agi=5,int=5,sp=14,spi=5,sta=12,str=12
16401|Knight-Lieutenant's Chain Boots|132541|3|58|4|3|4|255|0|0|p11|agi=10,dodge=1,sta=17
16405|Knight-Lieutenant's Plate Boots|132590|3|58|4|4|1|452|0|0|p11|agi=5,sta=23,str=8
16409|Knight-Lieutenant's Lamellar Sabatons|132584|3|58|4|4|2|452|0|0|p11|agi=6,int=7,sta=16,str=15
16494|Blood Guard's Dragonhide Boots|132542|3|58|4|2|1024|121|0|0|p11|agi=5,int=5,sp=14,spi=5,sta=12,str=12
16509|Blood Guard's Plate Boots|132590|3|58|4|4|1|452|0|0|p11|agi=5,sta=23,str=8
16518|Blood Guard's Mail Walkers|132541|3|58|4|3|64|255|0|0|p11|int=10,sp=14,sta=14
16531|Blood Guard's Chain Boots|132539|3|58|4|3|4|255|0|0|p11|agi=10,dodge=1,sta=17
16670|Boots of Elements|132592|3|55|4|3|0|240|0|0|d538.564.17|agi=9,sp=14,spi=17
16675|Beaststalker's Boots|132588|3|56|4|3|0|240|0|0|d532.601.20|agi=21,int=3,sta=9
16682|Magister's Boots|132536|3|54|4|1|0|58|0|0|d532.587.20|int=14,sp=9,spi=14,sta=7
16691|Devout Sandals|132539|3|57|4|1|0|58|0|0|d532.600.20|heal=11,int=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=17,sta=9
16704|Dreadmist Sandals|132539|3|55|4|1|0|58|0|0|d532.602.20|int=7,sp=9,spi=10,sta=17
16711|Shadowcraft Boots|132542|3|57|4|2|0|115|0|0|d580.615.14|agi=21,hit=0.3,sta=9
16715|Wildheart Boots|132542|3|55|4|2|0|115|0|0|d538.568.25|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=17,sta=10
16725|Lightforge Boots|132584|3|58|4|4|0|424|0|0|d532.533.19|spi=9,sta=18,str=11
16734|Boots of Valor|132584|3|56|4|4|0|424|0|0|d580.603.11|agi=5,def=2,sta=20,str=9
16977|Warsong Boots|132539|3|22|4|2|0|67|0|0|q689.12.2.22|agi=8,sta=6
16985|Windseeker Boots|132539|2|20|4|1|0|27|0|0|q690.30.2.17|spi=6
17562|Knight-Lieutenant's Dreadweave Boots|132536|3|58|4|1|256|61|0|0|p11|int=15,sp=19,sta=10
17576|Blood Guard's Dreadweave Boots|132539|3|58|4|1|256|61|0|0|p11|int=15,sp=12,sta=16
17594|Knight-Lieutenant's Satin Boots|132541|3|58|4|1|16|61|0|0|p11|int=15,sp=12,sta=16
17688|Jungle Boots|132582|2|35|4|4|0|182|0|0|q704.121.0.30|sta=4,str=7
17728|Albino Crocscale Boots|132539|3|48|4|2|0|105|0|0|d710.713.33|agi=20,r_nature=6,sta=5
17748|Vinerot Sandals|132539|3|46|4|1|0|50|0|0|d710.718.25|heal=18,int=9,r_nature=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=10
18043|Coal Miner Boots|132542|3|52|4|2|0|112|0|0|d471.483.25|def=5,r_fire=6,sta=17,str=9
18047|Flame Walkers|132536|3|57|4|3|0|251|0|0|d538.598.14|dodge=1,r_fire=18,sta=10
18102|Dragonrider Boots|132539|3|58|4|1|0|61|0|0|d538.546.23|int=16,r_fire=8,sp=18,sta=5
18307|Riptide Shoes|132539|3|53|4|1|0|57|0|0|d737.740.20|int=9,r_frost=10,sp_frost=24
18318|Merciful Greaves|132535|3|54|4|3|0|240|0|0|d737.742.19|heal=20,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=14
18322|Waterspout Boots|132542|3|53|4|2|0|114|0|0|d737.740.20|int=8,sp=22,spi=9
18379|Odious Greaves|132587|3|57|4|3|0|251|0|0|d737.750.19|ap=22,int=9,sta=18
18411|Spry Boots|132540|2|54|4|2|0|102|0|0|q758.737.0.54|agi=8,dodge=0.75
18424|Sedge Boots|132539|3|58|4|2|0|121|0|0|q759.737.1.56;q759.737.2.56|heal=20,int=11,r_nature=5,r_shadow=5,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=18
18476|Mud Stained Boots|132541|2|55|4|2|0|106|0|0|d737.772.0|def=4,sta=15,str=7
18507|Boots of the Full Moon|132539|3|57|4|1|0|60|0|0|d737.774.25|heal=26,int=12,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=11,sta=12
18521|Grimy Metal Boots|132582|3|58|4|4|0|452|0|0|d737.775.23|barmor=100,dodge=1,sta=7,str=17
18692|Death Knight Sabatons|132589|3|54|4|4|0|424|0|0|d580.617.6|int=11,sp=11,sta=11,str=11
18694|Shadowy Mail Greaves|132535|3|58|4|3|0|251|0|0|d580.581.16|ap=14,r_shadow=10,sta=20
18716|Ash Covered Boots|132542|3|56|4|2|0|118|0|0|d532.589.20|agi=13,def=3,dodge=1,sta=13
18735|Maleki's Footwraps|132537|3|57|4|1|0|60|0|0|d532.600.20|int=11,sp_shadow=17,sta=19
19509|Dusty Mail Boots|132545|3|37|4|3|0|180|0|0|d93.817.33|barmor=90,sta=14
19969|Nat Pagle's Extreme Anglin' Boots|132543|2|35|4|1|0|36|0|0|q820.0.0.1|sta=12
20048|Highlander's Plate Greaves|132585|3|58|4|4|0|452|0|0|v828.33.1;r827.7.1;p0|agi=12,sta=12,str=14
20049|Highlander's Lamellar Greaves|132585|3|58|4|4|0|452|0|0|v828.33.1;r827.7.1;p0|agi=12,int=8,sta=8,str=14
20050|Highlander's Chain Greaves|132545|3|58|4|3|0|255|0|0|v828.33.1;r827.7.1;p0|agi=15,int=8,sta=16
20051|Highlander's Mail Greaves|132545|3|58|4|3|0|255|0|0|v828.33.1;r827.7.1;p0|agi=15,int=8,sta=16
20052|Highlander's Leather Boots|132562|3|58|4|2|0|121|0|0|v828.33.1;r827.7.1;p0|agi=12,ap=16,barmor=60,sta=16
20053|Highlander's Lizardhide Boots|132561|3|58|4|2|0|121|0|0|v828.33.1;r827.7.1;p0|agi=8,ap=16,barmor=60,int=8,sta=16
20054|Highlander's Cloth Boots|132564|3|58|4|1|0|61|0|0|v828.33.1;r827.7.1;p0|barmor=100,int=8,sp=12,sta=16
20091|Highlander's Chain Greaves|132545|3|48|4|3|0|218|0|0|v828.33.1;r827.7.1;p0|agi=12,int=6,sta=13
20092|Highlander's Chain Greaves|132545|3|40|4|3|0|183|0|0|v828.33.1;r827.7.1;p0|agi=10,int=3,sta=10
20093|Highlander's Chain Greaves|132545|3|28|4|2|0|74|0|0|v828.33.1;r827.7.1;p0|agi=8,sta=8
20094|Highlander's Cloth Boots|132564|3|48|4|1|0|52|0|0|v828.33.1;r827.7.1;p0|barmor=80,int=6,sp=9,sta=13
20095|Highlander's Cloth Boots|132564|3|38|4|1|0|43|0|0|v828.33.1;r827.7.1;p0|barmor=60,int=3,sp=8,sta=10
20096|Highlander's Cloth Boots|132564|3|28|4|1|0|34|0|0|v828.33.1;r827.7.1;p0|barmor=50,sp=7,sta=8
20100|Highlander's Lizardhide Boots|132561|3|48|4|2|0|105|0|0|v828.33.1;r827.7.1;p0|agi=8,ap=12,barmor=40,int=7,sta=13
20101|Highlander's Lizardhide Boots|132561|3|38|4|2|0|89|0|0|v828.33.1;r827.7.1;p0|agi=6,ap=6,barmor=40,int=5,sta=10
20102|Highlander's Lizardhide Boots|132561|3|28|4|2|0|74|0|0|v828.33.1;r827.7.1;p0|agi=5,barmor=30,int=4,sta=8
20109|Highlander's Lamellar Greaves|132585|3|48|4|4|0|383|0|0|v828.33.1;r827.7.1;p0|agi=10,int=6,sta=7,str=11
20110|Highlander's Lamellar Greaves|132585|3|40|4|4|0|289|0|0|v828.33.1;r827.7.1;p0|agi=8,int=5,sta=6,str=8
20111|Highlander's Lamellar Greaves|132585|3|28|4|3|0|157|0|0|v828.33.1;r827.7.1;p0|agi=6,int=4,sta=4,str=6
20112|Highlander's Leather Boots|132562|3|48|4|2|0|105|0|0|v828.33.1;r827.7.1;p0|agi=11,ap=12,barmor=40,sta=13
20113|Highlander's Leather Boots|132562|3|38|4|2|0|89|0|0|v828.33.1;r827.7.1;p0|agi=8,ap=6,barmor=40,sta=10
20114|Highlander's Leather Boots|132562|3|28|4|2|0|74|0|0|v828.33.1;r827.7.1;p0|agi=7,barmor=30,sta=8
20121|Highlander's Mail Greaves|132545|3|48|4|3|0|218|0|0|v828.33.1;r827.7.1;p0|agi=12,int=6,sta=13
20122|Highlander's Mail Greaves|132545|3|40|4|3|0|183|0|0|v828.33.1;r827.7.1;p0|agi=10,int=3,sta=10
20123|Highlander's Mail Greaves|132545|3|28|4|2|0|74|0|0|v828.33.1;r827.7.1;p0|agi=8,sta=8
20127|Highlander's Plate Greaves|132585|3|48|4|4|0|383|0|0|v828.33.1;r827.7.1;p0|agi=10,sta=10,str=11
20128|Highlander's Plate Greaves|132585|3|40|4|4|0|289|0|0|v828.33.1;r827.7.1;p0|agi=8,sta=8,str=8
20129|Highlander's Plate Greaves|132585|3|28|4|3|0|157|0|0|v828.33.1;r827.7.1;p0|agi=6,sta=6,str=6
20154|Defiler's Chain Greaves|132545|3|58|4|3|0|255|0|0|v830.33.2;r829.7.2;p0|agi=15,int=8,sta=16
20155|Defiler's Chain Greaves|132545|3|48|4|3|0|218|0|0|v830.33.2;r829.7.2;p0|agi=12,int=6,sta=13
20156|Defiler's Chain Greaves|132545|3|40|4|3|0|183|0|0|v830.33.2;r829.7.2;p0|agi=10,int=3,sta=10
20157|Defiler's Chain Greaves|132545|3|28|4|2|0|74|0|0|v830.33.2;r829.7.2;p0|agi=8,sta=8
20159|Defiler's Cloth Boots|132564|3|58|4|1|0|61|0|0|v830.33.2;r829.7.2;p0|barmor=100,int=8,sp=12,sta=16
20160|Defiler's Cloth Boots|132564|3|48|4|1|0|52|0|0|v830.33.2;r829.7.2;p0|barmor=80,int=6,sp=9,sta=13
20161|Defiler's Cloth Boots|132564|3|38|4|1|0|43|0|0|v830.33.2;r829.7.2;p0|barmor=60,int=3,sp=8,sta=10
20162|Defiler's Cloth Boots|132564|3|28|4|1|0|34|0|0|v830.33.2;r829.7.2;p0|barmor=50,sp=7,sta=8
20167|Defiler's Lizardhide Boots|132561|3|58|4|2|0|121|0|0|v830.33.2;r829.7.2;p0|agi=8,ap=16,barmor=60,int=8,sta=16
20168|Defiler's Lizardhide Boots|132561|3|38|4|2|0|89|0|0|v830.33.2;r829.7.2;p0|agi=6,ap=6,barmor=40,int=5,sta=10
20169|Defiler's Lizardhide Boots|132561|3|28|4|2|0|74|0|0|v830.33.2;r829.7.2;p0|agi=5,barmor=30,int=4,sta=8
20170|Defiler's Lizardhide Boots|132561|3|48|4|2|0|105|0|0|v830.33.2;r829.7.2;p0|agi=8,ap=12,barmor=40,int=7,sta=13
20181|Defiler's Lamellar Greaves|132585|3|58|4|4|0|452|0|0|r829.7.2;p0|agi=12,int=8,sta=8,str=14
20182|Defiler's Lamellar Greaves|132585|3|28|4|3|0|157|0|0|r829.7.2;p0|agi=6,int=4,sta=4,str=6
20183|Defiler's Lamellar Greaves|132585|3|40|4|4|0|289|0|0|r829.7.2;p0|agi=8,int=5,sta=6,str=8
20185|Defiler's Lamellar Greaves|132585|3|48|4|4|0|383|0|0|r829.7.2;p0|agi=10,int=6,sta=7,str=11
20186|Defiler's Leather Boots|132562|3|58|4|2|0|121|0|0|v830.33.2;r829.7.2;p0|agi=12,ap=16,barmor=60,sta=16
20187|Defiler's Leather Boots|132562|3|38|4|2|0|89|0|0|v830.33.2;r829.7.2;p0|agi=8,ap=6,barmor=40,sta=10
20188|Defiler's Leather Boots|132562|3|28|4|2|0|74|0|0|v830.33.2;r829.7.2;p0|agi=7,barmor=30,sta=8
20189|Defiler's Leather Boots|132562|3|48|4|2|0|105|0|0|v830.33.2;r829.7.2;p0|agi=11,ap=12,barmor=40,sta=13
20199|Defiler's Mail Greaves|132545|3|58|4|3|0|255|0|0|v830.33.2;r829.7.2;p0|agi=15,int=8,sta=16
20200|Defiler's Mail Greaves|132545|3|40|4|3|0|183|0|0|v830.33.2;r829.7.2;p0|agi=10,int=3,sta=10
20201|Defiler's Mail Greaves|132545|3|28|4|2|0|74|0|0|v830.33.2;r829.7.2;p0|agi=8,sta=8
20202|Defiler's Mail Greaves|132545|3|48|4|3|0|218|0|0|v830.33.2;r829.7.2;p0|agi=12,int=6,sta=13
20208|Defiler's Plate Greaves|132585|3|58|4|4|0|452|0|0|v830.33.2;r829.7.2;p0|agi=12,sta=12,str=14
20209|Defiler's Plate Greaves|132585|3|40|4|4|0|289|0|0|v830.33.2;r829.7.2;p0|agi=8,sta=8,str=8
20210|Defiler's Plate Greaves|132585|3|28|4|3|0|157|0|0|v830.33.2;r829.7.2;p0|agi=6,sta=6,str=6
20211|Defiler's Plate Greaves|132585|3|48|4|4|0|383|0|0|v830.33.2;r829.7.2;p0|agi=10,sta=10,str=11
20255|Whisperwalk Boots|132562|3|50|4|2|0|104|0|0|q823.0.0.50|agi=17,sta=4
20641|Southsea Mojo Boots|132539|2|40|4|1|0|41|0|0|q838.400.0.40|int=11,sp=8
20710|Crystal Encrusted Greaves|132583|3|58|4|4|0|452|0|0|q844.841.0.58|barmor=60,def=5,sta=21
20711|Crystal Lined Greaves|132583|3|58|4|4|0|452|0|0|q844.841.1.58|heal=15,int=12,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=12,str=12
20714|Sandstorm Boots|132542|3|58|4|2|0|121|0|0|q844.841.0.58|int=12,mp5=4,sp=14,sta=12
20715|Dunestalker's Boots|132542|3|58|4|2|0|121|0|0|q844.841.0.58|agi=19,sta=10,str=9
22231|Kayser's Boots of Precision|132559|3|56|4|1|0|60|0|0|d538.545.17|hit=1,int=18,sp=4,sta=11
22240|Greaves of Withering Despair|132547|3|48|4|3|0|218|0|0|d471.473.25|hit=1,int=10,sp=11,sta=10
22245|Soot Encrusted Footwear|132562|3|53|4|1|0|55|0|0|d471.490.25|heal=20,int=9,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=14,sta=8
22247|Faith Healer's Boots|132560|3|58|4|1|0|61|0|0|d538.546.21|heal=24,int=12,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=12,sta=10
22270|Entrenching Boots|132583|3|50|4|4|0|397|0|0|d471.481.25|def=3,int=10,sp=7,sta=10,str=11
22275|Firemoss Boots|132542|3|52|4|2|0|112|0|0|d471.483.25|heal=20,int=18,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=8
22311|Ironweave Boots|132562|3|58|4|1|400|60|0|0|d538.553.19|barmor=90,hit=1,int=11,sta=17
22472|Boots of Ferocity|132542|3|56|4|2|0|118|0|0|d737.858.17|agi=9,def=6,sta=13,str=12
226774|Feralheart Galoshes|132542|4|55|4|2|1024|127|0|0|v865.287.2;v866.161.1|int=16,sp=22,spi=10,sta=11
226781|Feralheart Sandals|132542|4|55|4|2|1024|127|0|0|v865.287.2;v866.161.1|heal=20,int=13,mp5=2,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=20,sta=11
226794|Feralheart Walkers|132542|4|55|4|2|1024|127|0|0|v865.287.2;v866.161.1|agi=11,int=12,spi=10,sta=13,str=12
226803|Feralheart Treads|132542|4|55|4|2|1024|127|0|0|v865.287.2;v866.161.1|agi=7,def=3,sta=26,str=12
226831|Darkmantle Footpads|132542|4|55|4|2|8|127|0|0|v865.287.2;v866.161.1|agi=24,hit=0.7,sta=15
226857|Battleboots of Heroism|132584|4|55|4|4|1|470|0|0|v865.287.2;v866.161.1|hit=1,sta=20,str=20
226871|Sabatons of Heroism|132584|4|55|4|4|1|470|0|0|v865.287.2;v866.161.1|def=3,hit=0.7,sta=26,str=12
226881|Beastmaster's Treads|132588|4|55|4|3|4|266|0|0|v865.287.2;v866.161.1|agi=24,int=7,sta=13
226908|Deathmist Sandals|132539|4|55|4|1|256|64|0|0|v865.287.2;v866.161.1|int=14,sp=12,spi=10,sta=22
226931|Sorcerer's Sandals|132536|4|55|4|1|128|64|0|0|v865.287.2;v866.161.1|int=16,sp=21,spi=11,sta=12
226952|Virtuous Sandals|132539|4|55|4|1|16|64|0|0|v865.287.2;v866.161.1|heal=20,int=13,mp5=2,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=20,sta=11
226959|Virtuous Slippers|132539|4|55|4|1|16|64|0|0|v865.287.2;v866.161.1|int=16,sp=22,spi=10,sta=11
226974|Soulforge Warboots|132584|4|55|4|4|2|470|0|0|v865.287.2;v866.161.1|int=12,mp5=4,sp=13,sta=13,str=12
226983|Soulforge Treads|132584|4|55|4|4|2|470|0|0|v865.287.2;v866.161.1|heal=20,int=13,mp5=2,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=20,sta=11
226991|Soulforge Sabatons|132584|4|55|4|4|2|470|0|0|v865.287.2;v866.161.1|def=3,int=12,sp=8,sta=26
227007|Slippers of The Five Thunders|132592|4|55|4|3|64|266|0|0|v865.287.2;v866.161.1|int=16,sp=21,spi=11,sta=12
227015|Greaves of The Five Thunders|132592|4|55|4|3|64|266|0|0|v865.287.2;v866.161.1|heal=20,int=13,mp5=2,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=20,sta=11
227023|Treads of The Five Thunders|132592|4|55|4|3|64|266|0|0|v865.287.2;v866.161.1|int=12,mp5=4,sp=13,sta=13,str=12
250482|Glowing Copper Boots|132535|3|10|4|3|0|109|0|0|c420.0|heal=9,int=4,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
250503|Veteran's Boots|132546|3|17|4|3|0|131|0|0|c420.0|agi=4,sta=5,str=5
250504|Guard's Boots|132544|3|17|4|3|0|131|0|0|c420.0|def=4,sta=5,str=5
250505|Protector's Boots|132546|3|17|4|3|0|131|0|0|c420.0|def=4,sp=6,sta=5
250506|Acolyte's Boots|132545|3|17|4|3|0|131|0|0|c420.0|heal=11,int=5,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=4
250507|Crusader's Boots|132548|3|17|4|3|0|131|0|0|c420.0|sp=6,sta=5,str=4
250546|Officer's Boots|457761|3|40|4|4|0|330|0|0|c420.0|agi=7,sta=9,str=13
250547|Sentinel's Boots|457763|3|40|4|4|0|330|0|0|c420.0|def=9,sta=13,str=7
250548|Warder's Boots|457760|3|40|4|4|0|330|0|0|c420.0|def=9,sp=9,sta=13
250549|Prefect's Boots|457762|3|40|4|4|0|330|0|0|c420.0|heal=28,int=9,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=7
250550|Justicar's Boots|132586|3|40|4|4|0|330|0|0|c420.0|sp=15,sta=9,str=7
250561|Officer's Sabatons|457761|3|47|4|4|0|376|0|0|c420.0|agi=9,sta=12,str=13
250562|Sentinel's Sabatons|457763|3|47|4|4|0|376|0|0|c420.0|def=9,sta=13,str=12
250563|Warder's Sabatons|457760|3|47|4|4|0|376|0|0|c420.0|def=9,sp=14,sta=13
250564|Prefect's Sabatons|457762|3|47|4|4|0|376|0|0|c420.0|heal=27,int=9,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=12
250565|Justicar's Sabatons|132586|3|47|4|4|0|376|0|0|c420.0|sp=15,sta=12,str=9
250620|Gemmed Copper Boots|132554|3|10|4|3|0|109|0|0|c420.0|sta=4,str=4
250621|Strange Copper Boots|132582|3|10|4|3|0|109|0|0|c420.0|sp=5,sta=4
251963|Gravewalker Boots|132542|2|31|4|2|0|71|0|0|q873.55.2.24|agi=5,spi=5,sta=7
252424|Black Whelp Slippers|321409|3|10|4|2|0|53|0|0|c874.0|heal=9,int=4,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
252425|Dark Leather Boots|132539|3|10|4|2|0|53|0|0|c874.0|agi=4,sta=4
252426|Murloc Scale Shoes|132571|3|10|4|2|0|53|0|0|c874.0|sta=4,str=4
252427|Moonglow Boots|132560|3|10|4|2|0|53|0|0|c874.0|sp=5,sta=4
252439|Brawler's Leather Boots|132543|3|17|4|2|0|61|0|0|c874.0|agi=5,sta=4,str=5
252440|Trapper's Leather Boots|132561|3|17|4|2|0|61|0|0|c874.0|agi=5,int=4,sta=5
252441|Defender's Leather Boots|132564|3|17|4|2|0|61|0|0|c874.0|barmor=38,sta=5,str=5
252442|Totemic Leather Boots|132555|3|17|4|2|0|61|0|0|c874.0|sp=6,sta=4,str=5
252443|Stormrider's Leather Boots|132548|3|17|4|2|0|61|0|0|c874.0|int=5,sp=6,sta=4
252444|Wisdom's Leather Boots|132546|3|17|4|2|0|61|0|0|c874.0|heal=11,int=5,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=4
252465|Prowler's Leather Shoes|132576|3|40|4|2|0|92|0|0|c874.0|agi=7,int=5,sta=7,str=11
252466|Warden's Leather Shoes|132577|3|40|4|2|0|92|0|0|c874.0|agi=7,barmor=49,sta=11,str=7
252468|Prowler's Leather Boots|132549|3|47|4|2|0|104|0|0|c874.0|agi=11,sta=9,str=13
252469|Skulker's Leather Boots|340526|3|47|4|2|0|104|0|0|c874.0|agi=13,sta=9,str=11
252470|Warden's Leather Boots|132538|3|47|4|2|0|104|0|0|c874.0|barmor=93,sta=13,str=11
252471|Skycaller's Leather Boots|461795|3|47|4|2|0|104|0|0|c874.0|int=11,sp=15,sta=9
252472|Mender's Leather Boots|132560|3|47|4|2|0|104|0|0|c874.0|heal=28,int=11,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=9
252531|Skulker's Leather Shoes|132539|3|40|4|2|0|92|0|0|c874.0|agi=11,spi=5,sta=7,str=7
252532|Skycaller's Leather Shoes|132571|3|40|4|2|0|92|0|0|c874.0|int=7,sp=13,spi=5,sta=7
252533|Mender's Leather Shoes|132571|3|40|4|2|0|92|0|0|c874.0|heal=24,int=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=7,sta=5
252562|Stalker's Mail Boots|457758|3|40|4|3|0|188|0|0|c874.0|agi=11,int=7,spi=5,sta=7
252563|Skycaller's Mail Boots|457758|3|40|4|3|0|188|0|0|c874.0|int=7,sp=13,spi=5,sta=7
252564|Skirmisher's Mail Boots|132547|3|40|4|3|0|188|0|0|c874.0|int=5,sp=9,sta=7,str=11
252565|Mender's Mail Boots|132548|3|40|4|3|0|188|0|0|c874.0|heal=24,int=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=7,sta=5
252576|Stalker's Mail Sabatons|132555|3|47|4|3|0|214|0|0|c874.0|agi=13,int=9,sta=11
252577|Skycaller's Mail Sabatons|132555|3|47|4|3|0|214|0|0|c874.0|int=11,sp=15,sta=9
252578|Skirmisher's Mail Sabatons|132556|3|47|4|3|0|214|0|0|c874.0|sp=13,sta=9,str=13
252579|Mender's Mail Sabatons|132545|3|47|4|3|0|214|0|0|c874.0|heal=28,int=11,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=9
253889|Pristine Boots|132560|3|12|4|1|0|23|0|0|c323.0|heal=9,int=3,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=4
253891|Silky Boots|132558|3|12|4|1|0|23|0|0|c323.0|int=3,sp_frost=6,sta=4
253893|Flame Boots|132559|3|12|4|1|0|23|0|0|c323.0|int=3,sp_fire=6,sta=4
253895|Shadow Boots|132562|3|12|4|1|0|23|0|0|c323.0|int=3,sp_shadow=6,sta=4
253897|Pearly Boots|132539|3|12|4|1|0|23|0|0|c323.0|int=3,sp_arcane=6,sta=4
253899|Shining Boots|132565|3|12|4|1|0|23|0|0|c323.0|int=3,sp_holy=6,sta=4
254001|Gilded Slippers|132565|3|30|4|1|0|35|0|0|c323.0|heal=20,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=4,sta=6
254003|Frothing Slippers|132560|3|30|4|1|0|35|0|0|c323.0|int=7,sp_frost=13,spi=4,sta=6
254005|Fiery Slippers|132559|3|30|4|1|0|35|0|0|c323.0|int=7,sp_fire=13,spi=4,sta=6
254007|Black Slippers|132578|3|30|4|1|0|35|0|0|c323.0|int=7,sp_shadow=13,spi=4,sta=6
254009|Golden Slippers|132563|3|30|4|1|0|35|0|0|c323.0|int=7,sp_arcane=13,spi=4,sta=6
254011|Radiant Slippers|341559|3|30|4|1|0|35|0|0|c323.0|int=7,sp_holy=13,spi=4,sta=6
254107|Gilded Sandals|132563|3|50|4|1|0|54|0|0|c323.0|heal=31,int=9,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=13
254109|Frothing Sandals|132541|3|50|4|1|0|54|0|0|c323.0|int=9,sp_frost=20,sta=13
254111|Fiery Sandals|132539|3|50|4|1|0|54|0|0|c323.0|int=9,sp_fire=20,sta=13
254113|Black Sandals|132539|3|50|4|1|0|54|0|0|c323.0|int=9,sp_shadow=20,sta=13
254115|Golden Sandals|132568|3|50|4|1|0|54|0|0|c323.0|int=9,sp_arcane=20,sta=13
254117|Radiant Sandals|132560|3|50|4|1|0|54|0|0|c323.0|int=9,sp_holy=20,sta=13
259890|Deep-Sea Waders|132539|2|43|4|1|0|43|0|0|q877.753.2.0|spi=10,sta=10
260167|Adventurer's Lost Boots|132550|2|47|4|2|0|94|0|0|q878.753.0.0|agi=4,spi=8,sta=15
260185|Hippogryph Hide Boots|132547|3|50|4|3|0|225|0|0|q882.753.0.0|sp=9,sta=9,str=17
270009|Safety Boots|132535|2|15|4|3|0|115|0|0|q467.196.2.14|sta=2,str=4
270013|Miner's Workboots|132539|2|15|4|2|0|53|0|0|q44.3.1.15|spi=5
270047|Sentinel's Boots|132535|2|27|4|3|0|140|0|0|q290.62.1.25|spi=6,sta=4,str=4
270094|Black Whelp Boots|132542|2|40|4|2|0|84|0|0|q433.189.2.38|agi=9,spi=9
270101|Gnomish Floatation Device|132535|2|44|4|2|0|90|0|0|q403.404.0.43|sta=10,str=10
270104|Stonewalker's Slippers|132535|2|45|4|2|0|91|0|0|q413.397.2.45|int=8,sta=12
270120|Boots of Requite|132588|3|50|4|3|0|225|0|0|q502.471.0.50|agi=14,int=12,spi=11
270229|Treads of the Protector Golem|132535|3|13|4|3|0|122|0|0|d901.903.0|barmor=50,str=5
271211|Vilewalkers|132551|3|17|4|3|0|131|0|0|d871.910.0|sta=5,str=7
271214|Rotmender's Treads|132539|3|19|4|1|0|29|0|0|d871.911.0|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=7
271718|Linken's Boots of Iron|132554|3|33|4|3|0|169|0|0|d915.584.0|agi=8,sta=12
272453|Premier Magus Footwraps|132539|3|55|4|1|128|59|0|0|p0|int=12,sp=9,sta=19
272462|Premier Dragonhide Boots|132542|3|55|4|2|1024|116|0|0|p0|agi=6,int=4,sta=19,str=12
272477|Premier Mortarplate Boots|132590|3|55|4|4|1|431|0|0|p0|agi=8,sta=20,str=9
272484|Premier Mail Walkers|132541|3|55|4|3|64|244|0|0|p0|crit=0.5,int=7,sp=7,sta=16
272496|Premier Chain Boots|132539|3|55|4|3|4|244|0|0|p0|agi=11,ap=12,int=5,sta=19
272504|Premier Centurion's Magus Boots|132539|4|60|4|1|128|72|0|0|p0|int=15,sp=14,sta=27
272510|Premier Centurion's Mortarplate Boots|132585|4|60|4|4|1|530|0|0|p0|agi=12,sta=29,str=13
272519|Premier Centurion's Dragonhide Boots|132542|4|60|4|2|1024|141|0|0|p0|agi=10,int=8,sta=27,str=14
272523|Premier Centurion's Shadowhide Treads|132542|4|60|4|2|8|141|0|0|p0|agi=21,barmor=41,sta=27
272534|Premier Centurion's Chain Sabatons|132587|4|60|4|3|4|298|0|0|p0|agi=14,ap=19,int=7,sta=27
272538|Premier Centurion's Linked Boots|132587|4|60|4|3|64|298|0|0|p0|int=10,sp=12,sta=22,str=13
272552|Premier Felweave Boots|132539|3|55|4|1|256|59|0|0|p0|int=7,sp=14,sta=19
272554|Premier Centurion's Felweave Boots|132539|4|60|4|1|256|72|0|0|p0|int=13,sp=19,sta=27
272568|Premier Satin Boots|132539|3|55|4|1|16|59|0|0|p0|int=11,sp=14,sta=18
272570|Premier Centurion's Satin Boots|132539|4|60|4|1|16|72|0|0|p0|int=13,sp=20,sta=27
272606|Premier Kodohide Treads|132542|3|55|4|2|1024|116|0|0|p0|heal=11,int=12,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=4,sta=19
272608|Premier Shadowhide Walkers|132539|3|55|4|2|8|116|0|0|p0|agi=14,barmor=30,sta=19
272609|Premier Linked Greaves|132541|3|55|4|3|64|244|0|0|p0|int=5,sp=7,sta=17,str=8
272611|Premier Silken Walkers|132539|3|55|4|1|16|59|0|0|p0|heal=15,int=10,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=10,sta=19
272701|Premier Silk Boots|132539|3|55|4|1|128|59|0|0|p0|int=12,sp=9,sta=19
272704|Premier Leather Boots|132539|3|55|4|2|8|116|0|0|p0|agi=14,barmor=30,sta=19
272705|Premier Beasthide Footwraps|132541|3|55|4|2|1024|116|0|0|p0|agi=6,int=4,sta=19,str=12
272713|Premier Chainmail Boots|132541|3|55|4|3|4|244|0|0|p0|agi=11,ap=12,int=5,sta=19
272716|Premier Plate Boots|132590|3|55|4|4|1|431|0|0|p0|agi=8,sta=20,str=9
272718|Premier Chevalier Sabatons|132584|3|55|4|4|2|431|0|0|p0|int=7,sp=7,sta=19,str=10
272746|Premier Knight-Champion's Silk Footwraps|132560|4|60|4|1|128|72|0|0|p0|int=15,sp=14,sta=27
272755|Premier Knight-Champion's Leather Footguards|132542|4|60|4|2|8|141|0|0|p0|agi=21,barmor=41,sta=27
272768|Premier Knight-Champion's Beasthide Boots|132542|4|60|4|2|1024|141|0|0|p0|agi=10,int=8,sta=27,str=14
272771|Premier Knight-Champion's Chainmail Boots|132588|4|60|4|3|4|298|0|0|p0|agi=14,ap=19,int=7,sta=27
272781|Premier Knight-Champion's Chevalier Boots|132590|4|60|4|4|2|530|0|0|p0|int=8,sp=14,sta=27,str=12
272792|Premier Knight-Champion's Plate Boots|132590|4|60|4|4|1|530|0|0|p0|agi=12,sta=29,str=13
272794|Premier Dreadweave Boots|132536|3|55|4|1|256|59|0|0|p0|int=7,sp=14,sta=19
272807|Premier Knight-Champion's Dreadweave Boots|132541|4|60|4|1|256|72|0|0|p0|int=12,sp=19,sta=27
272810|Premier Voidcloth Boots|132541|3|55|4|1|16|59|0|0|p0|int=11,sp=14,sta=18
272823|Premier Knight-Champion's Voidcloth Sandals|132541|4|60|4|1|16|72|0|0|p0|int=13,sp=20,sta=27
273007|Chasm Walkers|132540|3|13|4|2|0|56|0|0|d612.930.0|ap=4,spi=5
273024|Glinteye Slippers|132539|3|26|4|1|0|33|0|0|d914.931.0|sp=7,spi=6,sta=9
273025|Raptorclaw Greaves|132551|3|26|4|3|0|152|0|0|d914.932.0|int=6,sta=7,str=7
273042|Manascale Treads|132551|3|28|4|3|0|157|0|0|d934.938.0|crit=0.5,int=7,str=7
273330|Premier Knight-Champion's Luminous Boots|132590|4|60|4|4|2|530|0|0|p0|heal=27,int=11,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=27
273336|Premier Centurion's Mail Boots|132587|4|60|4|3|64|298|0|0|p0|crit=1,int=10,sp=10,sta=22
273344|Premier Centurion's Ringmail Boots|132587|4|60|4|3|64|298|0|0|p0|heal=32,int=14,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=22
273355|Premier Ringmail Walkers|132541|3|55|4|3|64|244|0|0|p0|heal=15,int=10,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=17
273365|Premier Luminous Sabatons|132584|3|55|4|4|2|431|0|0|p0|heal=22,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=19
273370|Premier Lunarhide Footwraps|132541|3|55|4|2|1024|116|0|0|p0|int=10,sp=7,sta=20
273379|Premier Dreamhide Footwraps|132541|3|55|4|2|1024|116|0|0|p0|heal=11,int=12,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=4,sta=19
273383|Premier Wyrmhide Treads|132542|3|55|4|2|1024|116|0|0|p0|int=10,sp=7,sta=20
273396|Premier Knight-Champion's Lunarhide Boots|132542|4|60|4|2|1024|141|0|0|p0|int=14,sp=11,sta=29
273404|Premier Knight-Champion's Dreamhide Boots|132542|4|60|4|2|1024|141|0|0|p0|heal=23,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=27
273410|Premier Centurion's Wyrmhide Boots|132542|4|60|4|2|1024|141|0|0|p0|int=14,sp=11,sta=29
273418|Premier Centurion's Kodohide Boots|132542|4|60|4|2|1024|141|0|0|p0|heal=23,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=27
273426|Premier Knight-Champion's Mooncloth Sandals|132541|4|60|4|1|16|72|0|0|p0|heal=23,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=11,sta=27
273429|Premier Centurion's Silken Boots|132539|4|60|4|1|16|72|0|0|p0|heal=23,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=11,sta=27
273443|Premier Mooncloth Boots|132541|3|55|4|1|16|59|0|0|p0|heal=15,int=10,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=10,sta=19
273646|Half-Eaten Boots|132535|3|22|4|3|0|143|0|0|d25.85.0|barmor=-100,r_nature=10,str=8
273842|Treacherous Treads|132536|3|23|4|3|0|145|0|0|d5.947.0|sta=7,str=5
274176|Premier Scalemail Walkers|132541|3|55|4|3|64|244|0|0|p0|crit=0.5,int=7,sp=7,sta=16
274183|Premier Knight-Champion's Flatmail Boots|132587|4|60|4|3|64|298|0|0|p0|int=10,sp=12,sta=22,str=13
274192|Premier Flatmail Greaves|132541|3|55|4|3|64|244|0|0|p0|int=5,sp=7,sta=17,str=8
274198|Premier Knight-Champion's Scalemail Boots|132587|4|60|4|3|64|298|0|0|p0|crit=1,int=10,sp=10,sta=22
274206|Premier Knight-Champion's Linkmail Boots|132587|4|60|4|3|64|298|0|0|p0|heal=32,int=14,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=22
274217|Premier Linkmail Walkers|132541|3|55|4|3|64|244|0|0|p0|heal=15,int=10,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=17
274226|Premier Scaled Sabatons|132584|3|55|4|4|2|431|0|0|p0|int=7,sp=7,sta=19,str=10
274237|Premier Centurion's Scaled Boots|132590|4|60|4|4|2|530|0|0|p0|int=8,sp=14,sta=27,str=12
274251|Premier Centurion's Lamellar Boots|132590|4|60|4|4|2|530|0|0|p0|heal=27,int=11,mp5=4,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=27
274258|Premier Lamellar Sabatons|132584|3|55|4|4|2|431|0|0|p0|heal=22,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=19
274294|Library Walkers|132539|2|34|4|1|0|35|0|0|d93.351.0|heal=13,int=9,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5
274718|Lost Veteran's Sabatons|132588|2|52|4|4|0|373|0|0|q970.890.1.0|sta=13,str=10
274719|Forgotten Trompers|132540|2|52|4|2|0|102|0|0|q971.890.2.0|agi=14,int=9
274720|Abandoned Boots|132535|2|52|4|3|0|211|0|0|q971.890.2.0|sta=11,str=12
274721|Tattered Sandals|132579|2|52|4|1|0|51|0|0|q972.890.2.0|heal=21,int=13,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
274747|Soggy Boots|132539|2|30|4|1|0|32|0|0|r975.4.0|int=4,spi=8
275003|Worgbinder's Treads|132585|3|40|4|4|0|330|0|0|d896.990.0|int=15,str=10
275438|Greaves of Mourning|132589|2|53|4|4|0|379|0|0|q1003.890.1.0|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,str=13
276274|Surfer Shoes|132539|3|20|4|1|0|29|0|0|v1027.121.0|sta=10
276341|Plaguecrusher Greaves|132589|2|53|4|4|0|379|0|0|q1003.890.2.0|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,str=13
278211|Grovewalker Treads|132539|4|60|4|2|0|136|0|0|R732.733.0|agi=20,hit=1,str=10
278214|Rootbreaker Boots|132583|4|60|4|4|0|507|0|0|R732.733.0|agi=14,r_nature=10,sta=14,str=18
278238|Thornrot Treads|132538|4|60|4|3|0|286|0|0|R732.928.0|heal=18,int=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=8
278253|Fallen Grove Sabatons|132586|4|60|4|4|0|507|0|0|R732.928.0|heal=29,int=12,mp5=10,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=13,sta=16
278254|Footwraps of the Fallen Watch|132576|4|60|4|1|0|72|0|0|R732.1070.0|int=14,sp=19,spi=12,sta=14
278266|Legionstriders|132549|4|60|4|3|0|298|0|0|R732.1070.0|ap=50,int=12,sta=11
278274|Summitrider Footpads|132564|4|60|4|2|0|144|0|0|R732.734.0|hit=1.9,int=15,sp=14,spi=11,sta=18
278301|Phasewalkers|132571|4|60|4|3|0|286|0|0|R732.1071.0|int=17,sp=28
278306|Moonstep Slippers|132560|4|60|4|1|0|69|0|0|R732.1071.0|heal=31,int=14,mp5=7,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=17
278316|Froststride Sabatons|132588|4|60|4|4|0|530|0|0|R732.1072.0|heal=29,int=22,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=15
278409|Ashleaf Treads|132541|4|60|4|2|0|144|0|0|R732.1077.0|def=8,hit=1.2,sta=26,str=16
278439|Monolith Sabatons|132590|4|60|4|4|0|530|0|0|R732.1075.0|def=10,hit=1,r_shadow=10,sta=15,str=17
278444|Boots of Emerald Lightning|132546|4|60|4|3|0|315|0|0|R732.894.0|agi=22,hit=1.2,int=19,sta=11
278455|Footwraps of Serenity|132562|4|60|4|1|0|74|0|0|R732.1077.0|crit=1,heal=29,int=11,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=18
278456|Rootbinder's Boots|132561|4|60|4|2|0|144|0|0|R732.1077.0|heal=24,int=11,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=21
278459|Direclaw Greaves|132587|4|60|4|4|0|544|0|0|R732.1077.0|crit=1,int=8,sp_holy=23,str=25
278463|Shriekstep Slippers|132567|4|60|4|1|0|74|0|0|R732.1076.0|hit=1.3,int=19,sp_shadow=36
278480|Foreststalker Treads|132559|4|60|4|2|0|141|0|0|R732.1072.0|agi=21,crit=1,sta=19
278501|Blackthorne Boots|132568|4|60|4|1|0|79|0|0|R732.1072.0|heal=37,int=12,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=11,sta=12
278503|Boots of Hidden Tracks|132572|4|60|4|2|0|153|0|0|R732.1074.0|agi=30,sta=12
278522|Footpads of the Sisterhood|132542|4|60|4|2|0|144|0|0|R732.1077.0|heal=48,int=12,sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16,spi=16,sta=16
278556|Sayaadstep Sandals|132570|4|60|4|1|0|74|0|0|R735.1079.0|heal=37,int=25,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=11,sta=12
278656|Snowrunners|132573|4|60|4|3|0|286|0|0|R735.736.0|int=13,sta=16,sp=21
278919|Pulsewalker Boots|132548|4|60|4|3|0|286|0|0|R735.1082.0|agi=24,crit=1,sta=12
278930|Stillwater Striders|132569|4|60|4|2|0|141|0|0|R735.1084.0|agi=26,sta=16,crit=1
278937|Flickerstep Treads|132553|4|60|4|3|0|307|0|0|R735.1085.0|int=18,sta=14,str=22
278961|Earthshaker Sabatons|132585|4|60|4|4|0|507|0|0|R735.1086.0|exp=13,r_nature=10,sta=19,str=18
278966|Footpads of Secret Trysts|132537|4|60|4|2|0|144|0|0|R735.1079.0|crit=1,int=10,sp=19,spi=20,sta=11
278976|Footpads of Final Judgment|132558|4|60|4|1|0|76|0|0|R735.899.0|int=19,sp=21,sta=8
279492|Boots of Gentle Rain|132535|4|60|4|3|0|298|0|0|R732.1075.0|heal=33,int=16,mp5=6,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=15
279496|Broodweaver's Sabatons|132583|4|60|4|4|0|581|0|0|R735.1083.0|heal=66,int=14,sp_arcane=22,sp_fire=22,sp_frost=22,sp_holy=22,sp_nature=22,sp_shadow=22,sta=15
279840|Renewing Footpads|132537|3|31|4|2|0|78|0|0|q1096.934.1.30|heal=11,int=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=5
279843|Enchanted Sandals|132539|3|31|4|1|0|36|0|0|q1096.934.2.30|barmor=50,sp=9,sta=10
279905|Ravasaur Hide Footpads|132539|3|57|4|2|0|120|0|0|q1124.1122.1.55|def=7,int=11,sta=14,str=9
279906|Potent Treads|132539|3|57|4|2|0|120|0|0|q1125.1122.2.55|def=7,int=11,sta=14,str=9
280017|Octoclaw Chain Boots|132579|3|58|4|3|0|255|0|0|d1122.1129.0|agi=11,int=14,sta=16
280078|Apprentice's Protective Treads|132542|3|52|4|2|0|112|0|0|d658.1143.0|agi=11,crit=1,sta=12
280081|Sad-Sack Sandals|132536|3|52|4|1|0|56|0|0|d658.1145.0|crit=0.5,sta=13
280452|Manaflare Boots|7672592|4|60|4|1|128|74|0|0|R732.1073.0|int=13,r_nature=8,sp=28,sta=16
280878|Grimstitch Boots|7583587|4|60|4|2|8|144|0|0|R732.1073.0|agi=24,hit=1.3,r_nature=8,sta=16
280889|Demonheart Boots|7583596|4|60|4|1|256|74|0|0|R732.1073.0|int=17,r_nature=8,sp=19,sta=22
280894|Wildstalker's Greaves|7699433|4|60|4|3|4|307|0|0|R732.1073.0|agi=17,crit=1,hit=1.1,int=12,r_nature=8,sta=13
280900|Greaves of Glory|7699245|4|60|4|4|1|544|0|0|R732.1073.0|crit=1,r_nature=8,sta=17,str=24
280906|Sabatons of Glory|7699245|4|60|4|4|1|544|0|0|R732.1073.0|def=10,exp=8,r_nature=8,sta=23,str=15
280914|Boots of Conviction|7699041|4|60|4|1|16|74|0|0|R732.1073.0|heal=29,int=24,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=16
280921|Treads of Conviction|7699041|4|60|4|1|16|74|0|0|R732.1073.0|hit=1,int=14,r_nature=8,sp=15,spi=13,sta=16
280926|Justice Greaves|7699051|4|60|4|4|2|544|0|0|R732.1073.0|crit=1,int=11,r_nature=8,sp=16,sta=12,str=16
280932|Justice Treads|7699051|4|60|4|4|2|544|0|0|R732.1073.0|crit=1,heal=29,int=13,mp5=5,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=16
280939|Justice Sabatons|7699051|4|60|4|4|2|544|0|0|R732.1073.0|def=5,exp=8,int=15,r_nature=8,sp=12,sta=22
280945|Spiritcaller Greaves|7672667|4|60|4|3|64|307|0|0|R732.1073.0|heal=40,int=14,r_nature=8,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=13,sta=16
280953|Spiritcaller Treads|7672667|4|60|4|3|64|307|0|0|R732.1073.0|crit=1,int=10,r_nature=8,sp=15,sta=11,str=17
280959|Spiritcaller Boots|7672667|4|60|4|3|64|307|0|0|R732.1073.0|int=13,r_nature=8,sp=28,sta=16
280967|Grovekeeper Boots|7699542|4|60|4|2|1024|144|0|0|R732.1073.0|heal=29,int=24,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=16
280990|Grovekeeper Treads|7699542|4|60|4|2|1024|144|0|0|R732.1073.0|def=8,hit=0.8,r_nature=8,sta=21,str=17
280996|Grovekeeper Sandals|7699542|4|60|4|2|1024|144|0|0|R732.1073.0|agi=21,int=8,r_nature=8,sta=16,str=13
281002|Grovekeeper Stompers|7699542|4|60|4|2|1024|144|0|0|R732.1073.0|hit=1,int=14,r_nature=8,sp=15,spi=13,sta=16
281259|Stonard Stompers|132535|2|45|4|4|0|330|0|0|q1151.431.2.0|spi=7,sta=13
282071|Shin Slicers|132587|2|51|4|4|0|367|0|0|o504.1195.0|agi=7,crit=1,sta=5
282631|Xorothian Footwraps|132539|2|44|4|1|0|44|0|0|o442.1209.0|int=8,sta=5
284040|Cliff Jumpers|132539|2|39|4|2|0|82|0|0|o404.1221.0|agi=12
284154|Unmovable Sabatons|132586|2|53|4|4|0|379|0|0|o576.1243.0|barmor=106,sta=14
284161|Treads of Rotting Flesh|132541|2|54|4|1|0|52|0|0|o576.1246.0|int=14,r_nature=5,sta=7
284403|Shapeshifting Sentinel's Strides|132551|3|24|4|2|0|70|0|0|o30.1269.0|agi=8,ap=16
285047|Yeti Hide Stompers|132540|2|45|4|2|0|91|0|0|o397.1280.0|sta=4,str=15
285063|Black Brood Battleguards|132587|3|42|4|4|0|343|0|0|o189.1281.0|def=6,sta=13,str=9
285101|Rot-Fused Greaves|132535|2|40|4|3|0|171|0|0|o189.1286.0|agi=5,sta=10,str=6
285345|Feather Padded Treads|132539|3|16|4|1|0|26|0|0|o60.1299.0|sp=5,sta=6
286616|Matriarch's Prowlers|132538|2|47|4|2|0|94|0|0|o512.1320.0|agi=11
286987|Violet Sorcerer's Sandals|132539|3|28|4|1|0|34|0|0|d934.584.0|int=11,sta=7
286991|Roused Nature Footwraps|132543|3|27|4|2|0|73|0|0|d934.584.0|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=9,sta=6
287000|Skin-Flayed Footguards|132543|3|34|4|2|0|82|0|0|d915.584.0|agi=9,ap=13,sta=6
287007|Stretched Footpads|132539|3|39|4|1|0|44|0|0|d896.584.0|heal=14,mp5=4,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=13
287021|Defias Enforcer's Prowlers|132539|3|48|4|2|0|105|0|0|d1037.584.0|ap=28,sta=16
287033|Furbolg Berserker's Boots|132551|3|53|4|4|0|417|0|0|w|exp=10,spi=9,str=18
287038|Naturopathy Footpads|132539|3|54|4|1|0|58|0|0|d1122.584.0|heal=22,hp5=18,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=17
]==]
ns.LOOT[9] = [==[
1306|Wolfmane Wristguards|132603|2|15|4|2|0|34|0|0|q29.30.2.14|agi=2,sta=2
2032|Gallan Cuffs|132609|2|31|4|1|0|21|0|0|q47.48.2.27|int=7,sta=3
3228|Jimmied Handcuffs|132601|3|23|4|3|0|92|0|0|d9.75.33|sta=8,str=3
3230|Black Wolf Bracers|132606|3|22|4|2|0|43|0|0|d25.85.50|ap=4,barmor=20,sta=7
4118|Poobah's Nose Ring|133345|2|45|4|3|0|119|0|0|q132.121.0.45|sta=12
4132|Darkspear Armsplints|132608|2|32|4|3|0|96|0|0|q146.121.2.30|sta=2,str=7
4133|Darkspear Cuffs|132609|2|32|4|1|0|21|0|0|q146.121.2.30|int=7,sta=3
4534|Steel-clasped Bracers|132605|2|23|4|3|0|84|0|0|q159.25.2.16|spi=4,sta=4
4545|Radiant Silver Bracers|132606|2|35|4|1|0|23|0|0|q162.33.2.35|int=8,sp=4
4744|Arcane Runed Bracers|132617|2|34|4|1|0|23|0|0|q170.33.1.30|sp=9,sta=1
4745|War Rider Bracers|132608|2|35|4|3|0|101|0|0|q171.33.1.30|agi=3,sta=8
4979|Enchanted Stonecloth Bracers|132606|2|37|4|1|0|24|0|0|q183.68.0.35|int=8,sta=4
5315|Timberland Armguards|132610|2|15|4|1|0|14|0|0|q208.209.1.15|spi=2,sta=2
5943|Rift Bracers|132602|2|20|4|3|0|80|0|0|d25.240.3|sp=2,sta=4
6665|Hexed Bracers|132606|2|21|4|3|0|81|0|0|q262.30.2.20|agi=2,sta=4
6675|Tempered Bracers|132605|2|22|4|3|0|83|0|0|q266.30.1.20|spi=1,sta=5
6722|Beastial Manacles|132602|2|25|4|3|0|87|0|0|q237.12.1.20|sta=6,str=1
6793|Auric Bracers|132613|2|35|4|3|0|101|0|0|q295.98.1.30|int=3,sta=8
6902|Bands of Serra'kis|132607|3|22|4|2|0|43|0|0|d5.306.33|sta=3,str=6
7003|Beetle Clasps|132605|2|21|4|3|0|81|0|0|q322.5.1.18|ap=6,sta=3
9409|Ironaya's Bracers|132618|3|37|4|3|0|115|0|0|d173.365.33|barmor=50
9448|Spidertank Oilrag|133679|3|29|4|1|0|22|0|0|d370.372.33|mp5=3,sp=9
9455|Emissary Cuffs|132608|3|30|4|2|0|49|0|0|d370.375.33|r_arcane=6
9535|Fire-welded Bracers|132601|2|27|4|3|0|89|0|0|q385.370.0.24|agi=4,spi=4,sta=1
9638|Chelonian Cuffs|132605|2|45|4|3|0|119|0|0|q401.400.0.40|int=10,sta=4
10358|Duracin Bracers|132603|2|33|4|3|0|98|0|0|q382.173.0.30|agi=5,spi=3,sta=5
10461|Shadowy Bracers|132606|2|46|4|1|0|26|0|0|q425.0.0.46|int=8,sp_shadow=4,spi=4
10705|Firwillow Wristbands|132611|2|42|4|1|0|27|0|0|q436.397.1.38|agi=2,int=10
10746|Runesteel Vambraces|132616|2|45|4|4|0|210|0|0|q444.442.1.40|sta=11,str=2
10800|Darkwater Bracers|132607|3|47|4|2|0|66|0|0|d40.456.33|r_shadow=7
11469|Bloodband Bracers|132612|2|42|4|1|0|27|0|0|q470.121.1.35;q470.121.0.40|int=9,sp=5,spi=3
11679|Rubicund Armguards|132612|3|50|4|3|0|143|0|0|d471.479.25|agi=8,int=3,sta=14
11764|Cinderhide Armsplints|132601|3|52|4|2|0|71|0|0|d471.488.25|r_fire=10
11765|Pyremail Wristguards|132617|3|52|4|3|0|148|0|0|d471.488.25|r_fire=10
11766|Flameweave Cuffs|132604|3|52|4|1|0|35|0|0|d471.488.25|r_fire=10
11767|Emberplate Armguards|132617|3|52|4|4|0|261|0|0|d471.488.25|r_fire=10
11875|Breezecloud Bracers|132612|2|49|4|1|0|31|0|0|q510.509.1.49|int=12,sta=3
11917|Shizzle's Nozzle Wiper|132606|2|50|4|1|0|31|0|0|q519.512.0.49|int=12,spi=3,sta=3
11962|Manacle Cuffs|132612|3|50|4|1|0|34|0|0|q502.471.0.50|int=15,sp=7
12112|Crypt Demon Bracers|132616|2|51|4|3|0|132|0|0|q535.471.2.48;q536.471.1.48|agi=11,int=7
12626|Funeral Cuffs|132606|3|54|4|1|0|37|0|0|d538.552.17|heal=18,int=14,r_shadow=7,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
12936|Battleborn Armbraces|132616|3|58|4|4|0|287|0|0|d538.546.21|crit=1,hit=1,spi=7
12966|Blackmist Armguards|132606|3|58|4|2|0|77|0|0|d538.553.19|hit=1,r_shadow=7,sta=13,str=5
13179|Brazecore Armguards|132608|3|55|4|3|0|155|0|0|d538.545.17|int=8,mp5=4,sp=8,sta=10
13208|Bleak Howler Armguards|132606|3|56|4|2|0|75|0|0|d538.571.25|heal=15,int=9,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=14
13211|Slashclaw Bracers|132606|3|55|4|3|0|155|0|0|d538.573.25|agi=7,hit=1,spi=9,sta=7
13400|Vambraces of the Sadist|132616|3|55|4|4|0|274|0|0|d532.594.20|crit=1,sta=8,str=7
13409|Tearfall Bracers|132612|3|53|4|1|0|35|0|0|d532.595.20|r_shadow=11
13528|Twilight Void Bracers|132615|3|57|4|3|0|160|0|0|d532.600.20|int=7,r_shadow=15,sp_nature=11
13537|Chillhide Bracers|132606|3|55|4|2|0|74|0|0|d532.602.20|def=4,r_frost=15,sta=7
13951|Vigorsteel Vambraces|132617|3|57|4|4|0|283|0|0|d580.593.14|agi=7,hit=0.3,sta=17
13958|Wyrmthalak's Shackles|132603|3|55|4|1|0|37|0|0|q606.538.2.55;q607.538.1.55|heal=20,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=15
13969|Loomguard Armbraces|132615|3|56|4|3|0|157|0|0|d580.603.11|heal=29,int=7,mp5=3,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=6
14147|Cavedweller Bracers|132606|3|13|4|3|0|78|0|0|d612.614.33|spi=3,str=2
14148|Crystalline Cuffs|132612|3|13|4|1|0|15|0|0|d612.613.33|spi=3,sta=2
14629|Necropile Cuffs|132606|3|56|4|1|0|38|0|0|d580.619.4|int=11,sp=6,spi=4,sta=12
15403|Ridgeback Bracers|132609|2|15|4|2|0|33|0|0|q208.209.1.15|spi=2,sta=2
15452|Featherbead Bracers|132607|2|13|4|1|0|14|0|0|q631.612.2.9|int=3
15453|Savannah Bracers|132606|2|13|4|2|0|33|0|0|q631.612.2.9|sta=3
15459|Grimtoll Wristguards|132601|2|24|4|3|0|84|0|0|q633.281.2.24|agi=1,sta=2,str=5
15462|Loamflake Bracers|132606|2|23|4|2|0|37|0|0|q634.281.2.23|agi=5
15796|Seaspray Bracers|132616|2|54|4|3|0|139|0|0|q652.555.2.52|int=4,sta=12
15797|Shining Armplates|132617|2|54|4|4|0|245|0|0|q652.555.2.52|sta=13,str=2
15860|Blinkstrike Armguards|132616|2|57|4|4|0|249|0|0|q664.538.1.57;q665.538.2.57|crit=0.5,str=4
15864|Condor Bracers|132606|2|34|4|1|0|23|0|0|q667.98.0.34|sp=7,sta=6
16370|Knight-Captain's Silk Cuffs|132608|3|55|4|1|128|37|0|0|p12|int=7,spi=3,sta=15
16394|Knight-Captain's Leather Bracers|132601|3|55|4|2|8|74|0|0|p12|agi=15,sta=9
16395|Knight-Captain's Dragonhide Armsplints|132601|3|55|4|2|1024|74|0|0|p12|int=10,sta=14
16402|Knight-Captain's Chain Armguards|132616|3|55|4|3|4|155|0|0|p12|agi=17,str=5
16412|Knight-Captain's Lamellar Armsplints|132617|3|55|4|4|2|274|0|0|p12|int=7,sta=13,str=7
16438|Marshal's Silk Bracers|132608|4|60|4|1|128|44|0|0|p16|int=19,spi=10,sta=10
16445|Marshal's Dragonhide Bracers|132601|4|60|4|2|1024|86|0|0|p16|int=19,spi=10,sta=10
16460|Marshal's Leather Armsplints|132601|4|60|4|2|8|86|0|0|p16|agi=19,sta=10,str=10
16461|Marshal's Chain Bracers|132616|4|60|4|3|4|182|0|0|p16|agi=20,int=7,sta=10
16469|Marshal's Lamellar Armguards|132617|4|60|4|4|2|323|0|0|p16|int=4,sta=19,str=14
16481|Marshal's Plate Bracers|132617|4|60|4|4|1|323|0|0|p16|agi=7,sta=17,str=17
16486|First Sergeant's Silk Cuffs|132606|3|58|4|1|400|39|0|0|p9|int=7,sta=17
16493|Legionnaire's Dragonhide Armguards|132602|3|55|4|2|1024|74|0|0|p12|int=10,sta=14
16497|First Sergeant's Leather Armguards|132606|3|58|4|2|8|77|0|0|p9|agi=7,sta=17
16517|Legionnaire's Chain Bracers|132615|3|55|4|3|4|155|0|0|p12|agi=17,str=5
16532|First Sergeant's Mail Wristguards|132615|3|58|4|3|68|162|0|0|p9|int=7,sta=17
16538|General's Silk Cuffs|132606|4|60|4|1|128|44|0|0|p16|int=19,spi=10,sta=10
16546|General's Plate Armguards|132618|4|60|4|4|1|323|0|0|p16|agi=7,sta=17,str=17
16553|General's Dragonhide Bracers|132602|4|60|4|2|1024|86|0|0|p16|int=19,spi=10,sta=10
16559|General's Leather Armsplints|132602|4|60|4|2|8|86|0|0|p16|agi=19,sta=10,str=10
16570|General's Chain Wristguards|132615|4|60|4|3|4|182|0|0|p16|agi=20,int=7,sta=10
16576|General's Mail Bracers|132615|4|60|4|3|64|182|0|0|p16|int=10,spi=10,sta=19
16791|Silkstream Cuffs|132612|2|33|4|1|0|22|0|0|q684.98.0.30|int=5,spi=4,sta=4
16794|Gripsteel Wristguards|132606|2|33|4|3|0|98|0|0|q685.98.2.32|agi=3,sta=5,str=5
16981|Owlbeard Bracers|132609|2|15|4|1|0|15|0|0|q29.30.2.14|int=2,sp=1,sta=1
17563|Knight-Captain's Dreadweave Bracers|132608|3|55|4|1|256|37|0|0|p12|int=7,spi=3,sta=15
17575|Legionnaire's Dreadweave Bracers|132606|3|55|4|1|256|37|0|0|p12|int=7,spi=3,sta=15
17582|Marshal's Dreadweave Cuffs|132608|4|60|4|1|256|44|0|0|p16|int=19,spi=10,sta=10
17587|General's Dreadweave Bracers|132606|4|60|4|1|256|44|0|0|p16|int=19,spi=10,sta=10
17595|Knight-Captain's Satin Cuffs|132608|3|55|4|1|16|37|0|0|p12|int=7,spi=3,sta=15
17606|Marshal's Satin Bracers|132608|4|60|4|1|16|44|0|0|p16|int=19,spi=10,sta=10
17615|Legionnaire's Satin Cuffs|132606|3|55|4|1|16|37|0|0|p12|int=7,spi=3,sta=15
17619|General's Satin Bracers|132606|4|60|4|1|16|44|0|0|p16|int=19,spi=10,sta=10
17714|Bracers of the Stone Princess|132613|3|49|4|3|0|141|0|0|d710.711.27|ap=28,int=5,sta=6
17746|Noxxion's Shackles|132605|3|46|4|4|0|235|0|0|d710.717.33|r_nature=10,sta=9,str=5
18351|Magically Sealed Bracers|132617|3|56|4|4|0|279|0|0|d737.746.20|barmor=80,def=5
18375|Bracers of the Eclipse|132606|3|57|4|2|0|76|0|0|d737.751.19|agi=10,ap=24,sta=9
18394|Demon Howl Wristguards|132604|3|57|4|3|0|160|0|0|d737.750.19|ap=10,sta=17
18429|First Sergeant's Plate Bracers|132618|3|58|4|4|1|287|0|0|p9|sta=17,str=7
18430|First Sergeant's Plate Bracers|132618|3|45|4|4|1|231|0|0|p9|sta=14,str=6
18432|First Sergeant's Mail Wristguards|132615|3|45|4|3|68|131|0|0|p9|int=6,sta=14
18434|First Sergeant's Dragonhide Armguards|132602|3|58|4|2|1024|77|0|0|p9|int=7,sta=17
18435|First Sergeant's Leather Armguards|132606|3|45|4|2|8|64|0|0|p9|agi=6,sta=14
18436|First Sergeant's Dragonhide Armguards|132602|3|45|4|2|1024|64|0|0|p9|int=6,sta=14
18437|First Sergeant's Silk Cuffs|132606|3|45|4|1|400|31|0|0|p9|int=6,sta=14
18445|Sergeant Major's Plate Wristguards|132617|3|58|4|4|3|287|0|0|p9|sta=17,str=7
18447|Sergeant Major's Plate Wristguards|132617|3|45|4|4|3|231|0|0|p9|sta=14,str=6
18448|Sergeant Major's Chain Armguards|132605|3|58|4|3|4|162|0|0|p9|int=7,sta=17
18449|Sergeant Major's Chain Armguards|132605|3|45|4|3|4|131|0|0|p9|int=6,sta=14
18452|Sergeant Major's Leather Armsplints|132606|3|58|4|2|8|77|0|0|p9|agi=7,sta=17
18453|Sergeant Major's Leather Armsplints|132606|3|45|4|2|8|64|0|0|p9|agi=6,sta=14
18454|Sergeant Major's Dragonhide Armsplints|132602|3|58|4|2|1024|77|0|0|p9|int=7,sta=17
18455|Sergeant Major's Dragonhide Armsplints|132602|3|45|4|2|1024|64|0|0|p9|int=6,sta=14
18456|Sergeant Major's Silk Cuffs|132606|3|58|4|1|400|39|0|0|p9|int=7,sta=17
18457|Sergeant Major's Silk Cuffs|132606|3|45|4|1|400|31|0|0|p9|int=6,sta=14
18458|Modest Armguards|132602|2|55|4|3|0|141|0|0|d737.762.12|int=10,sp=12
18459|Gallant's Wristguards|132618|2|55|4|4|0|249|0|0|d737.762.12|heal=22,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
18497|Sublime Wristguards|132612|3|55|4|1|0|37|0|0|d737.761.8|int=10,sp=12,spi=6,sta=6
18525|Bracers of Prosperity|132611|3|58|4|2|0|77|0|0|d737.775.23|heal=22,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=5,sta=8
18533|Gordok Bracers of Power|132613|3|58|4|4|0|287|0|0|d737.772.0|sta=7,str=17
18709|Arena Wristguards|132609|3|45|4|1|0|31|0|0|o121.779.0|crit=1,spi=6
18710|Arena Bracers|132607|3|45|4|2|0|64|0|0|o121.779.0|agi=6,sta=14
18711|Arena Bands|132602|3|45|4|3|0|131|0|0|o121.779.0|ap=28,sta=6
18712|Arena Vambraces|132618|3|45|4|4|0|231|0|0|o121.779.0|barmor=140,sta=6
18726|Magistrate's Cuffs|132610|3|54|4|2|0|73|0|0|d532.586.17|def=7,sta=15
18754|Fel Hardened Bracers|132614|3|58|4|4|0|283|0|0|d737.780.25|def=3,sta=12,str=12
19508|Branded Leather Bracers|132610|3|37|4|2|0|55|0|0|d93.817.33|ap=20,sta=6
19578|Berserker Bracers|132605|4|60|4|4|0|323|0|0|v819.12.1;v818.60.2|agi=8,sta=11,str=19
19580|Berserker Bracers|132605|4|50|4|4|0|275|0|0|v819.12.1;v818.60.2|agi=7,sta=9,str=17
19581|Berserker Bracers|132605|4|40|4|4|0|229|0|0|v819.12.1;v818.60.2|agi=6,sta=8,str=14
19582|Windtalker's Wristguards|132602|4|60|4|3|0|182|0|0|v819.12.1;v818.60.2|ap=38,int=8,spi=7,sta=8
19583|Windtalker's Wristguards|132602|4|50|4|3|0|156|0|0|v819.12.1;v818.60.2|ap=34,int=6,spi=6,sta=7
19584|Windtalker's Wristguards|132602|4|40|4|3|0|130|0|0|v819.12.1;v818.60.2|ap=28,int=6,spi=5,sta=6
19587|Forest Stalker's Bracers|132611|4|60|4|2|0|86|0|0|v819.12.1;v818.60.2|agi=19,sta=8,str=11
19589|Forest Stalker's Bracers|132611|4|50|4|2|0|75|0|0|v819.12.1;v818.60.2|agi=17,sta=7,str=9
19590|Forest Stalker's Bracers|132611|4|40|4|2|0|64|0|0|v819.12.1;v818.60.2|agi=14,sta=6,str=8
19595|Dryad's Wrist Bindings|132612|4|60|4|1|0|44|0|0|v819.12.1;v818.60.2|int=8,sp=22,spi=7,sta=8
19596|Dryad's Wrist Bindings|132612|4|50|4|1|0|37|0|0|v819.12.1;v818.60.2|int=6,sp=20,spi=6,sta=7
19597|Dryad's Wrist Bindings|132612|4|40|4|1|0|31|0|0|v819.12.1;v818.60.2|int=6,sp=16,spi=5,sta=6
22204|Wristguards of Renown|132609|3|55|4|2|0|74|0|0|d471.480.20|agi=10,sta=10,str=9
22205|Black Steel Bindings|132613|3|52|4|4|0|261|0|0|d471.853.2|agi=7,sta=10,str=10
22313|Ironweave Bracers|132612|3|56|4|1|400|38|0|0|d538.573.25|barmor=70,hit=0.5,int=8,sta=14
226775|Feralheart Wraps|132608|3|60|4|2|1024|79|0|0|v865.287.2;v866.161.1|int=11,sp=8,spi=10,sta=8
226782|Feralheart Bindings|132608|3|60|4|2|1024|79|0|0|v865.287.2;v866.161.1|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11,sta=8
226788|Feralheart Bands|132608|3|60|4|2|1024|79|0|0|v865.287.2;v866.161.1|agi=8,int=9,sta=9,str=10
226796|Feralheart Wristguards|132608|3|60|4|2|1024|79|0|0|v865.287.2;v866.161.1|agi=5,def=3,sta=16,str=8
226830|Darkmantle Bracers|132606|3|60|4|2|8|79|0|0|v865.287.2;v866.161.1|agi=15,spi=4,sta=10
226863|Bracers of Heroism|132617|3|60|4|4|1|296|0|0|v865.287.2;v866.161.1|agi=5,hp5=6,sta=14,str=11
226865|Wristguards of Heroism|132617|3|60|4|4|1|296|0|0|v865.287.2;v866.161.1|agi=3,def=3,sta=16,str=8
226885|Beastmaster's Bindings|132616|3|60|4|3|4|167|0|0|v865.287.2;v866.161.1|agi=16,int=7,spi=5,sta=6
226907|Deathmist Bracers|132612|3|60|4|1|256|40|0|0|v865.287.2;v866.161.1|int=12,sp=7,sta=12
226929|Sorcerer's Bindings|133365|3|60|4|1|128|40|0|0|v865.287.2;v866.161.1|int=10,sp=7,sta=7
226949|Virtuous Bracers|132520|3|60|4|1|16|40|0|0|v865.287.2;v866.161.1|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11,sta=8
226953|Virtuous Wraps|132520|3|60|4|1|16|40|0|0|v865.287.2;v866.161.1|int=11,sp=8,spi=10,sta=8
226970|Soulforge Bracers|132613|3|60|4|4|2|296|0|0|v865.287.2;v866.161.1|int=9,sp=9,sta=10,str=9
226977|Soulforge Bindings|132613|3|60|4|4|2|296|0|0|v865.287.2;v866.161.1|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11,sta=8
226985|Soulforge Wristguards|132613|3|60|4|4|2|296|0|0|v865.287.2;v866.161.1|def=3,int=8,sp=6,sta=16
227001|Bindings of The Five Thunders|132601|3|60|4|3|64|167|0|0|v865.287.2;v866.161.1|int=11,sp=8,sta=8
227009|Bracers of The Five Thunders|132601|3|60|4|3|64|167|0|0|v865.287.2;v866.161.1|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11,sta=8
227017|Bands of The Five Thunders|132601|3|60|4|3|64|167|0|0|v865.287.2;v866.161.1|int=9,sp=9,sta=10,str=9
250581|Officer's Wristguards|236960|3|45|4|4|0|231|0|0|c420.0|agi=6,sta=8,str=11
250582|Sentinel's Wristguards|236962|3|45|4|4|0|231|0|0|c420.0|def=8,sta=11,str=6
250583|Warder's Wristguards|132613|3|45|4|4|0|231|0|0|c420.0|def=8,sp=7,sta=11
250584|Prefect's Wristguards|236955|3|45|4|4|0|231|0|0|c420.0|heal=23,int=8,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=6
250585|Justicar's Wristguards|236958|3|45|4|4|0|231|0|0|c420.0|sp=12,sta=8,str=6
251486|Tabitha's Cuffs|132609|2|19|4|1|0|17|0|0|q869.66.2.15|sp=3,sta=4
251965|Undead Knight's Bracers|132615|2|31|4|3|0|95|0|0|q873.55.2.24|int=3,sta=6,str=3
252539|Prowler's Leather Bracers|236956|3|45|4|2|0|64|0|0|c874.0|agi=7,int=5,sta=6,str=9
252540|Skulker's Leather Bracers|236956|3|45|4|2|0|64|0|0|c874.0|agi=9,spi=5,sta=6,str=7
252541|Warden's Leather Bracers|236957|3|45|4|2|0|64|0|0|c874.0|agi=6,barmor=52,sta=9,str=7
252542|Skycaller's Leather Bracers|236958|3|45|4|2|0|64|0|0|c874.0|int=7,sp=10,spi=5,sta=6
252543|Mender's Leather Bracers|132606|3|45|4|2|0|64|0|0|c874.0|heal=19,int=7,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=6,sta=5
252570|Stalker's Mail Bracers|236987|3|45|4|3|0|131|0|0|c874.0|agi=9,int=6,spi=5,sta=7
252571|Skycaller's Mail Bracers|236967|3|45|4|3|0|131|0|0|c874.0|int=7,sp=10,spi=5,sta=6
252572|Skirmisher's Mail Bracers|236986|3|45|4|3|0|131|0|0|c874.0|int=5,sp=8,sta=6,str=9
252573|Mender's Mail Bracers|132601|3|45|4|3|0|131|0|0|c874.0|heal=19,int=7,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=6,sta=5
254061|Nethergeld Cuffs|236963|3|45|4|1|0|31|0|0|c323.0|heal=20,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=5,sta=7
254063|Netherfroth Cuffs|236958|3|45|4|1|0|31|0|0|c323.0|int=7,sp_frost=13,spi=5,sta=7
254065|Netherflame Cuffs|236962|3|45|4|1|0|31|0|0|c323.0|int=7,sp_fire=13,spi=5,sta=7
254067|Netherpearl Cuffs|132612|3|45|4|1|0|31|0|0|c323.0|int=7,sp_shadow=13,spi=5,sta=7
254069|Nethershine Cuffs|236955|3|45|4|1|0|31|0|0|c323.0|int=7,sp_arcane=13,spi=5,sta=7
254071|Netherlight Cuffs|236952|3|45|4|1|0|31|0|0|c323.0|int=7,sp_holy=13,spi=5,sta=7
260183|Sacred Bangle|133355|3|50|4|2|0|69|0|0|q882.753.0.0|sp=8,spi=6,sta=12
270003|Garrison Cuffs|132612|2|13|4|3|0|71|0|0|q631.612.2.9|heal=2,sp_arcane=1,sp_fire=1,sp_frost=1,sp_holy=1,sp_nature=1,sp_shadow=1,spi=2
270015|Bravo's Armbands|132606|2|17|4|2|0|35|0|0|q344.3.1.15|agi=3,str=3
270021|Staghide Armguards|132606|2|21|4|2|0|38|0|0|q322.5.1.18|agi=3,sta=3
270032|Cultist's Armguards|132611|3|24|4|2|0|44|0|0|q321.5.1.18;q321.5.2.18|ap=10,sta=7
270042|Technician's Bracers|132601|2|27|4|2|0|42|0|0|q385.370.0.24|int=4,sta=4,str=4
270055|Charged Leather Bracers|132607|2|33|4|2|0|47|0|0|q382.173.0.30|agi=4,spi=4,sta=4
270073|Stromgarde Cuffs|132611|2|35|4|3|0|101|0|0|q162.33.2.35|sta=3,str=8
270076|Tidal Bracers|132608|2|35|4|2|0|48|0|0|q134.121.1.32|agi=5,sta=3,str=5
270080|Arathi Armbands|132608|2|35|4|2|0|48|0|0|q171.33.1.30|agi=5,str=7
270091|Seadog's Battered Cuffs|132608|2|39|4|2|0|52|0|0|q143.121.0.30|agi=8,sta=5
270100|Freebooter's Armband|132615|2|42|4|2|0|55|0|0|q470.121.1.35;q470.121.0.40|ap=6,sta=10
270102|Projectile Redirectors|132615|2|46|4|2|0|59|0|0|q402.400.0.43|agi=10,str=5
270103|Reloading Assist Armbands|132600|2|46|4|3|0|122|0|0|q402.400.0.43|agi=10,spi=5
270105|Protector's Armguards|132602|2|45|4|4|0|210|0|0|q413.397.2.45|agi=11,str=3
270110|First Mate's Armguards|132613|2|45|4|3|0|119|0|0|q144.121.0.40|agi=8,int=8
270121|Private Rocknot's Spare Bracers|132613|3|50|4|4|0|252|0|0|q502.471.0.50|spi=8,sta=9,str=10
270124|Warpwood Bracers|132615|3|54|4|2|0|71|0|0|q773.737.1.54;q773.737.2.54|agi=10,hp5=9,str=10
270125|Satyrhide Armbands|132617|3|54|4|3|0|148|0|0|q773.737.1.54;q773.737.2.54|agi=14,int=9
271096|Aetherwisp Bracers|132610|3|13|4|1|0|15|0|0|d901.902.0|barmor=30,sp=3
271202|Witherbite Bracers|132606|3|15|4|2|0|37|0|0|d871.906.0|agi=4,sp=5
271732|Dirt-Heavy Bracers|132603|2|28|4|2|0|43|0|0|q917.20.2.24|ap=10,spi=4
271740|Knife-Polishing Rag|132609|2|28|4|1|0|20|0|0|q917.20.2.24|sp=6,spi=4
272186|Overgrown Cuffs|132601|3|38|4|2|0|56|0|0|q927.710.0.35|agi=7,ap=14,sta=7
272454|Premier Magus Cuffs|132606|3|55|4|1|128|37|0|0|p0|int=6,sp=7,sta=15
272461|Premier Kodohide Armguards|132602|3|55|4|2|1024|74|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
272465|Premier Shadowhide Armguards|132606|3|55|4|2|8|74|0|0|p0|agi=9,sta=15
272483|Premier Chain Bracers|132615|3|55|4|3|4|155|0|0|p0|ap=8,int=7,sta=15
272497|Premier Linked Wristguards|132615|3|55|4|3|64|155|0|0|p0|int=5,sta=14,str=9
272503|Premier Legionnaire's Magus Cuffs|132606|4|60|4|1|128|46|0|0|p0|int=10,sp=12,sta=21
272511|Premier Legionnaire's Mortarplate Armguards|132618|4|60|4|4|1|337|0|0|p0|sta=22,str=13
272518|Premier Legionnaire's Dragonhide Bracers|132602|4|60|4|2|1024|90|0|0|p0|agi=7,sta=21,str=12
272524|Premier Legionnaire's Shadowhide Armsplints|132602|4|60|4|2|8|90|0|0|p0|agi=13,sta=22
272535|Premier Legionnaire's Chain Wristguards|132615|4|60|4|3|4|190|0|0|p0|ap=12,int=10,sta=22
272541|Premier Legionnaire's Linked Bracers|132615|4|60|4|3|64|190|0|0|p0|int=7,sta=21,str=12
272551|Premier Felweave Bracers|132606|3|55|4|1|256|37|0|0|p0|int=6,sp=7,sta=15
272555|Premier Legionnaire's Felweave Bracers|132606|4|60|4|1|256|46|0|0|p0|int=10,sp=12,sta=21
272567|Premier Satin Cuffs|132606|3|55|4|1|16|37|0|0|p0|int=6,sp=7,sta=15
272571|Premier Legionnaire's Satin Bracers|132606|4|60|4|1|16|46|0|0|p0|int=10,sp=12,sta=21
272579|Premier Mortarplate Bracers|132618|3|55|4|4|1|274|0|0|p0|sta=15,str=9
272580|First Sergeant's Plate Bracers|132618|3|45|4|4|1|231|0|0|p0|sta=14,str=6
272581|First Sergeant's Mail Wristguards|132615|3|45|4|3|68|131|0|0|p0|int=6,sta=14
272582|Premier Dragonhide Armguards|132602|3|55|4|2|1024|74|0|0|p0|agi=4,sta=15,str=7
272702|Premier Silk Cuffs|132608|3|55|4|1|128|37|0|0|p0|int=6,sp=7,sta=15
272706|Premier Leather Bracers|132601|3|55|4|2|8|74|0|0|p0|agi=9,sta=15
272707|Premier Beasthide Armsplints|132601|3|55|4|2|1024|74|0|0|p0|agi=4,sta=15,str=7
272721|Premier Chevalier Armsplints|132617|3|55|4|4|2|274|0|0|p0|int=5,sta=14,str=9
272747|Premier Knight-Captain's Silk Bracers|132608|4|60|4|1|128|46|0|0|p0|int=10,sp=12,sta=21
272754|Premier Knight-Captain's Beasthide Bracers|132601|4|60|4|2|1024|90|0|0|p0|agi=7,sta=21,str=12
272769|Premier Knight-Captain's Leather Armsplints|132601|4|60|4|2|8|90|0|0|p0|agi=13,sta=22
272770|Premier Knight-Captain's Chainmail Bracers|132616|4|60|4|3|4|190|0|0|p0|ap=12,int=10,sta=22
272778|Premier Knight-Captain's Chevalier Armguards|132617|4|60|4|4|2|337|0|0|p0|int=7,sta=21,str=12
272790|Premier Knight-Captain's Plate Bracers|132617|4|60|4|4|1|337|0|0|p0|sta=22,str=13
272795|Premier Dreadweave Bracers|132608|3|55|4|1|256|37|0|0|p0|int=6,sp=7,sta=15
272806|Premier Knight-Captain's Dreadweave Cuffs|132608|4|60|4|1|256|46|0|0|p0|int=10,sp=12,sta=21
272811|Premier Voidcloth Cuffs|132608|3|55|4|1|16|37|0|0|p0|int=6,sp=7,sta=15
272822|Premier Knight-Captain's Voidcloth Bracers|132608|4|60|4|1|16|46|0|0|p0|int=10,sp=12,sta=21
272828|Premier Plate Wristguards|132617|3|55|4|4|1|274|0|0|p0|sta=15,str=9
272830|Premier Chainmail Armguards|132605|3|55|4|3|4|155|0|0|p0|ap=8,int=7,sta=15
272834|Premier Dreamhide Armsplints|132602|3|55|4|2|1024|74|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
272835|Premier Lunarhide Armsplints|132602|3|55|4|2|1024|74|0|0|p0|int=7,sp=5,sta=15
273036|Graveweave Bindings|132609|3|26|4|1|0|21|0|0|d934.936.0|mp5=2,sp=5,str=6
273293|Bandsaw Wristbands|132602|3|16|4|3|0|82|0|0|d3.193.0|sta=5
273327|Premier Knight-Captain's Luminous Armguards|132617|4|60|4|4|2|337|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
273339|Premier Legionnaire's Mail Bracers|132615|4|60|4|3|64|190|0|0|p0|int=10,sp=12,sta=21
273347|Premier Legionnaire's Ringmail Bracers|132615|4|60|4|3|64|190|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
273353|Premier Mail Wristguards|132615|3|55|4|3|64|155|0|0|p0|int=6,sp=7,sta=15
273361|Premier Ringmail Wristguards|132615|3|55|4|3|64|155|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
273364|Premier Luminous Armsplints|132617|3|55|4|4|2|274|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
273381|Premier Wyrmhide Armguards|132602|3|55|4|2|1024|74|0|0|p0|int=7,sp=5,sta=15
273389|Premier Knight-Captain's Lunarhide Bracers|132601|4|60|4|2|1024|90|0|0|p0|int=10,sp=7,sta=22
273397|Premier Knight-Captain's Dreamhide Bracers|132601|4|60|4|2|1024|90|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
273409|Premier Legionnaire's Wyrmhide Bracers|132602|4|60|4|2|1024|90|0|0|p0|int=10,sp=7,sta=22
273417|Premier Legionnaire's Kodohide Bracers|132602|4|60|4|2|1024|90|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
273425|Premier Knight-Captain's Mooncloth Bracers|132608|4|60|4|1|16|46|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
273430|Premier Legionnaire's Silken Bracers|132606|4|60|4|1|16|46|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
273444|Premier Mooncloth Cuffs|132608|3|55|4|1|16|37|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
273450|Premier Silken Cuffs|132608|3|55|4|1|16|37|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
273808|Bridgebreaker Bindings|132606|3|24|4|1|0|20|0|0|d9.57.0|heal=9,r_fire=7,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
274182|Premier Flatmail Wristguards|132615|3|55|4|3|64|155|0|0|p0|int=5,sta=14,str=9
274186|Premier Knight-Captain's Flatmail Bracers|132615|4|60|4|3|64|190|0|0|p0|int=7,sta=21,str=12
274201|Premier Knight-Captain's Scalemail Bracers|132615|4|60|4|3|64|190|0|0|p0|int=10,sp=12,sta=21
274209|Premier Knight-Captain's Linkmail Bracers|132615|4|60|4|3|64|190|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
274215|Premier Scalemail Wristguards|132615|3|55|4|3|64|155|0|0|p0|int=6,sp=7,sta=15
274223|Premier Linkmail Wristguards|132615|3|55|4|3|64|155|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
274229|Premier Scaled Armsplints|132617|3|55|4|4|2|274|0|0|p0|int=5,sta=14,str=9
274234|Premier Legionnaire's Scaled Armguards|132617|4|60|4|4|2|337|0|0|p0|int=7,sta=21,str=12
274248|Premier Legionnaire's Lamellar Armguards|132617|4|60|4|4|2|337|0|0|p0|heal=19,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=21
274257|Premier Lamellar Armsplints|132617|3|55|4|4|2|274|0|0|p0|heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
274380|Decaying Flesh Bands|132611|3|37|4|1|0|27|0|0|d440.448.0|agi=9,r_nature=13,spi=-6,sta=-6
274599|Oathbound Bracers|132611|3|34|4|2|0|52|0|0|d915.958.0|agi=6,hit=0.9
274600|Berserker Shackles|132614|3|34|4|3|0|109|0|0|d915.958.0|def=6,str=7
274742|Ratchet Wristwraps|236958|2|20|4|2|0|37|0|0|r973.4.0|agi=3,int=4
274750|Reflective Wristguards|236991|2|40|4|4|0|191|0|0|v978.400.0;r977.5.0|heal=9,int=8,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
275390|Shallow Bindings|132606|2|54|4|1|0|33|0|0|q1002.890.0.0|sp=11,sta=9
275739|Wild Wristguards|132611|3|56|4|2|0|75|0|0|q1013.890.0.0|spi=7,sta=7,str=14
276736|Seascale Bracers|132606|3|47|4|3|0|136|0|0|d1037.1039.0|sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=8
276884|Verek's Loyal Wraps|132606|3|52|4|1|0|35|0|0|d471.487.0|heal=20,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=14
277222|War Painted Cuffs|132607|2|53|4|2|0|66|0|0|q1056.890.2.0|def=6,sta=9
278210|Moonwake Bands|132606|4|60|4|1|0|44|0|0|R732.733.0|hit=1,sp=15,spi=12,sta=10
278213|Stormroot Bindings|132601|4|60|4|3|0|182|0|0|R732.733.0|int=7,r_nature=7,sp=21,spi=6,sta=10
278250|Sporebloom Bracers|132611|4|60|4|2|0|86|0|0|R732.928.0|heal=26,hp5=30,int=7,r_nature=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=10
278257|Spiritbound Wristguards|132605|4|60|4|3|0|190|0|0|R732.1070.0|heal=29,int=9,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=15,sta=10
278300|Astral Bindings|132607|4|60|4|2|0|86|0|0|R732.1071.0|def=6,exp=9,sta=18,str=10
278321|Snowdrift Bindings|132617|4|60|4|3|0|190|0|0|R732.1072.0|crit=0.5,heal=18,int=19,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=12
278322|Bearclaw Bracers|7699246|4|60|4|4|0|337|0|0|R732.1072.0|crit=1,sta=15,str=14
278434|Specterskin Bracers|7699042|4|60|4|1|0|46|0|0|R732.1075.0|heal=26,int=10,r_shadow=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=6,sta=10
278435|Bands of the Abyss|7583588|4|60|4|2|0|90|0|0|R732.1075.0|agi=17,ap=16,sta=8
278445|Vambraces of Bound Spirit|132618|4|60|4|4|0|346|0|0|R732.1076.0|def=4,parry=0.8,sta=19,str=9
278458|Bracers of Natural Order|132615|4|60|4|3|0|195|0|0|R732.1077.0|int=11,sp=9,sta=12,str=16
278473|Sky-Shorn Bracers|7699434|4|60|4|3|0|201|0|0|R732.894.0|agi=15,int=13,sta=5
278499|Kindred Bands|7672668|4|60|4|3|0|208|0|0|R732.734.0|agi=19,hit=1,int=11,sta=12
278502|Stillwind's Bindings|132612|4|60|4|2|0|97|0|0|R732.1073.0|agi=15,hit=1,sta=11
278505|Shackles of Lost Sisters|132610|4|60|4|1|0|50|0|0|R732.1076.0|heal=42,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=13,sta=15
278507|Dream Prison Shackles|132614|4|60|4|4|0|370|0|0|R732.894.0|def=5,hit=0.9,sp=20,sta=17
278542|Dreamsap Wristguards|132608|4|60|4|2|0|90|0|0|R732.1072.0|hit=1,int=10,sp=12,spi=11,sta=7
278545|Dawnbloom Bracers|132602|4|60|4|4|0|337|0|0|R732.1075.0|int=17,sta=12,heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
278549|Bracers of Royal Authority|132613|4|60|4|4|0|337|0|0|R701.702.0|hit=0.5,sta=10,str=23
278570|Mardenholde Armbands|132608|3|58|4|1|0|39|0|0|o559.1080.0|int=10,sp_holy=15,sta=10
278657|Deepwell Armguards|133830|4|60|4|4|0|323|0|0|R735.736.0|haste=10,heal=26,int=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=13
278685|Armplates of Dominion|132616|4|60|4|4|0|370|0|0|R735.1081.0|exp=11,sta=10,str=23
278928|Manaflow Bracers|132611|4|60|4|1|0|46|0|0|R735.1084.0|int=9,mp5=4,sp_frost=21,sta=8
278943|Bracers of Elsewhere|132604|4|60|4|3|0|195|0|0|R735.1085.0|int=8,sp=15,sta=11
278948|Destructive Bindings|132600|4|60|4|2|0|94|0|0|R735.1081.0|agi=11,haste=11,hit=1.1,sta=11,str=12
278977|Nightwarden Bindings|7699543|4|60|4|2|0|94|0|0|R735.899.0|agi=19,hit=1.5,sta=10
278978|Bracers of Unending Watch|132609|4|60|4|3|0|201|0|0|R735.899.0|haste=13,heal=29,int=10,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=12
279047|Black Court Bindings|7583597|4|60|4|1|0|50|0|0|R701.702.0|hit=1,sp_fire=33,sta=10
279494|Vambraces of Echoing Stone|132603|4|60|4|3|0|208|0|0|R735.1082.0|crit=1,int=7,sp=23,sta=8
279511|Rootsilk Cuffs|132612|4|60|4|1|0|44|0|0|R735.10.0|barmor=110,heal=22,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=13
279860|Convert's Bindings|132606|2|41|4|1|0|26|0|0|q1100.896.2.39|sp=5,spi=7,sta=5
279875|Spare Part Bindings|132606|2|19|4|2|0|37|0|0|q1106.48.2.15|agi=3,sta=3
279883|Mutinous Cuffs|132606|2|37|4|1|0|24|0|0|q1112.915.0.34|sp=7,sta=7
280010|Gargantuan Wristguards|132613|3|58|4|4|0|287|0|0|d1122.1127.0|ap=20,hit=0.8,spi=5,sta=11
280061|Spike Crested Bracers|132607|3|55|4|4|0|274|0|0|d658.1137.0|ap=20,hit=0.9,sta=10
280069|Shamanic Wristguards|132607|3|56|4|3|0|157|0|0|d658.1140.0|int=10,mp5=3,sta=13
280095|Cryptwalker Bracers|132602|2|12|4|3|0|69|0|0|q1118.161.1.10|spi=2,str=2
280208|Bracers of the Unmade King|7672593|4|60|4|1|0|48|0|0|R732.1078.0|int=12,sp=18,sta=13
280211|Bracers of Borrowed Power|7699052|4|60|4|4|0|356|0|0|R732.1078.0|agi=9,int=9,sp_holy=13,sta=12,str=16
281301|Sacrificial Shackles|132601|2|44|4|4|0|206|0|0|q1158.404.2.0|int=9,sta=7
282048|Ragged Dark Iron Cuffs|132603|2|54|4|2|0|67|0|0|o504.1192.0|agi=9,r_fire=5,sta=7
282556|Groundshaker's Bindings|132612|2|42|4|4|0|199|0|0|o68.1204.0|sta=2,str=10
284091|Scarlet Forgemaster's Bindings|132616|3|59|4|4|0|292|0|0|o559.1236.0|agi=11,sta=11
284104|Cultist's Cuffs|132606|2|53|4|1|0|33|0|0|o576.1241.0|sp=12,spi=8
286570|Silithid Flesh Bindings|132603|2|47|4|2|0|60|0|0|o400.1311.0|sta=8,str=8
286981|Death Bindings|132605|3|16|4|3|0|82|0|0|d871.1330.0|spi=2,str=5
286985|Thicket Bindings|132611|3|26|4|2|0|46|0|0|w|hit=0.5,sta=8
286998|Deep Flora Bindings|132605|3|34|4|1|0|25|0|0|d915.584.0|heal=20,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=4
287023|Iron-Wrought Cuffs|132615|3|48|4|4|0|244|0|0|d1037.584.0|def=8,spi=7,sta=8
287028|Tormented Cuffs|132612|3|53|4|1|0|36|0|0|w|hp5=14,sp=9,sta=13
287030|Blackmaw Bindings|132609|3|54|4|3|0|153|0|0|w|agi=14,sp=10,spi=6
287039|Tattered Explorer's Cuffs|132615|3|55|4|2|0|74|0|0|d1122.584.0|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=13,str=8
287041|Time-Forgotten Bindings|132606|3|55|4|3|0|155|0|0|d1122.584.0|hit=1,spi=5,sta=13
]==]
ns.LOOT[10] = [==[
888|Naga Battle Gloves|132947|3|22|4|2|0|61|0|0|d5.6.33|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=4,str=4
1302|Black Whelp Gloves|132951|2|14|4|2|0|46|0|0|q27.18.1.14|agi=3,str=2
1303|Bridgeworker's Gloves|132938|2|15|4|3|0|105|0|0|q28.18.1.15|spi=2,str=4
1304|Riding Gloves|132939|2|15|4|1|0|21|0|0|q28.18.1.15|agi=3,int=3
2036|Dusty Mining Gloves|132939|2|14|4|2|0|46|0|0|q50.3.1.14|agi=2,str=3
2230|Gloves of Brawn|132939|2|21|4|3|0|112|0|0|q54.55.2.21|str=6
3458|Rugged Mail Gloves|132938|2|13|4|3|0|101|0|0|q95.66.2.12|sta=1,str=3
3559|Night Watch Gauntlets|132938|2|17|4|3|0|107|0|0|q102.24.1.17|agi=1,str=4
3565|Beerstained Gloves|132939|2|20|4|1|0|21|0|0|q104.8.1.20|sta=3,str=3
3754|Shepherd's Gloves|132955|2|30|4|2|0|61|0|0|q114.55.1.30|agi=6,str=7
3759|Insulated Sage Gloves|132940|2|28|4|1|0|28|0|0|q116.117.1.26|int=6,sta=7
4107|Tiger Hunter Gloves|132938|2|32|4|2|0|65|0|0|q124.121.0.28|agi=8,str=7
4121|Gemmed Gloves|132940|2|31|4|1|0|29|0|0|q135.121.0.31|agi=5,int=6,spi=5
4509|Seawolf Gloves|132957|2|35|4|2|0|69|0|0|q157.33.0.35|agi=3,str=11
4768|Adept's Gloves|132939|3|12|4|1|0|21|0|0|o60.174.50|int=5,sta=5
4980|Prospector Gloves|132938|2|35|4|2|0|69|0|0|q184.173.1.30|int=8,sp=9
5195|Gold-flecked Gloves|132957|3|17|4|1|0|25|0|0|d3.193.65|r_fire=5,str=7
5299|Gloves of the Moon|132952|2|15|4|2|0|48|0|0|q203.60.2.10|agi=3,sta=3
5312|Riveted Gauntlets|132938|2|16|4|3|0|107|0|0|q205.60.2.13|sta=1,str=4
5337|Wayfaring Gloves|132940|2|11|4|1|0|18|0|0|q211.60.0.9|spi=3
5629|Hammerfist Gloves|132939|2|15|4|2|0|48|0|0|q233.209.1.15|agi=3,str=3
5630|Windfelt Gloves|132939|2|15|4|2|0|48|0|0|q233.209.1.15|int=3,sp=4
5970|Serpent Gloves|132953|3|18|4|1|0|25|0|0|d196.241.25|agi=6,sp=7
6481|Dagmire Gauntlets|132939|2|18|4|3|0|110|0|0|q256.196.0.15|agi=2,str=5
6727|Razzeric's Racing Grips|132958|2|36|4|2|0|70|0|0|q280.281.0.29|agi=8,sta=9
6732|Gnomish Mechanic's Gloves|132949|2|33|4|2|0|66|0|0|q282.281.0.28|int=7,str=8
6744|Gloves of Kapelan|132937|2|30|4|1|0|28|0|0|q286.287.2.30|int=6,str=7
6784|Braced Handguards|132938|2|31|4|2|0|64|0|0|q293.98.2.30|agi=7,sta=7
6794|Stormfire Gauntlets|132960|2|35|4|2|0|69|0|0|q295.98.1.30|spi=4,str=10
6906|Algae Fists|132944|3|23|4|3|0|132|0|0|d5.307.50|r_nature=5,sta=5,str=8
6974|Fire Hardened Gauntlets|132938|2|26|4|3|1|126|0|0|q316.0.1.20|sta=6,str=6
7106|Zodiac Gloves|132954|2|28|4|1|0|28|0|0|q324.24.1.20|int=4,spi=7
7129|Brutal Gauntlets|132938|2|26|4|3|1|126|0|0|q327.0.2.20|sta=6,str=6
7606|Polar Gauntlets|132938|2|17|4|3|0|109|0|0|q344.3.1.15|spi=2,str=4
7690|Ebon Vise|132966|3|30|4|2|0|70|0|0|d93.349.33|agi=6,sta=8,str=4
7724|Gauntlets of Divinity|132953|3|39|4|3|0|168|0|0|d93.354.25|ap=32,sta=7
7738|Evergreen Gloves|132952|2|13|4|1|0|20|0|0|q355.209.1.10|int=3,spi=2
7756|Dog Training Gloves|132941|3|31|4|2|0|71|0|0|d93.94.33|ap=24
9410|Cragfists|132946|3|41|4|4|0|306|0|0|d173.366.50|def=5
9445|Grubbis Paws|132951|3|29|4|3|0|144|0|0|d370.371.10|agi=5,spi=9,str=6
9518|Mud's Crushers|132959|2|32|4|2|0|64|0|0|q380.189.0.32|str=11
9609|Shilly Mitts|132961|2|27|4|1|0|28|0|0|q392.370.1.20|barmor=40,sp=5,spi=6
9631|Pratt's Handcrafted Gloves|132957|2|40|4|2|0|76|0|0|q396.397.1.40|agi=9,str=10
9632|Jangdor's Handcrafted Gloves|132957|2|40|4|2|0|76|0|0|q396.397.2.40|agi=9,str=10
9634|Skilled Handling Gloves|132956|2|41|4|1|0|38|0|0|q398.48.2.38|agi=6,int=10,sta=6
9640|Vice Grips|132960|3|45|4|4|0|330|0|0|d360.361.25|ap=14
9656|Granite Grips|132963|2|44|4|4|0|295|0|0|q409.397.1.44|str=15
9665|Wingcrest Gloves|132952|2|45|4|1|0|41|0|0|q413.397.2.45|int=10,sta=11
9698|Gloves of Insight|132955|2|30|4|2|0|61|0|0|q417.98.1.30|sp=7,sta=7
9704|Rustler Gloves|132957|2|38|4|2|0|73|0|0|q418.189.2.38|int=9,str=9
10637|Brewer's Gloves|132940|2|10|4|1|0|17|0|0|q427.48.2.10|int=2,str=2
10654|Jutebraid Gloves|132955|2|25|4|1|0|27|0|0|q428.60.2.15|int=5,sp=6
10760|Swine Fists|132957|3|37|4|2|0|79|0|0|d440.448.50|agi=8,str=8
10765|Bonefingers|132943|3|38|4|2|0|81|0|0|d440.449.20|int=9,mp5=4,sta=9
10777|Arachnid Gloves|132966|3|37|4|2|0|79|0|0|d440.452.33|r_nature=10
10808|Gloves of the Atal'ai Prophet|132951|3|50|4|1|0|49|0|0|d40.459.33|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=20,sta=6
10919|Apothecary Gloves|132940|2|15|4|1|0|21|0|0|q466.0.2.15;q467.196.2.14|sp=4
11634|Silkweb Gloves|132946|3|49|4|1|0|48|0|0|d471.475.25|heal=11,int=13,mp5=3,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=14
11665|Ogreseer Fists|132949|3|49|4|2|0|97|0|0|d471.476.25|int=10,sp=13,spi=10,sta=9
11730|Savage Gladiator Grips|132938|3|52|4|3|0|211|0|0|d471.479.25|agi=9,int=12,sta=14,str=5
11745|Fists of Phalanx|132956|3|51|4|4|0|367|0|0|d471.484.33|ap=4,sta=9,str=20
11814|Molten Fists|132938|3|53|4|3|0|215|0|0|d471.492.25|agi=10,int=11,r_fire=10,sta=11
11867|Maddening Gauntlets|132960|2|48|4|3|0|180|0|0|q503.504.1.48|agi=5,str=15
11888|Quintis' Research Gloves|132959|2|47|4|1|0|41|0|0|q513.514.1.47|int=11,spi=10
11918|Grotslab Gloves|132951|2|50|4|3|0|186|0|0|q520.512.0.49|agi=12,int=12
12051|Brazen Gauntlets|132938|2|49|4|3|0|183|0|0|q527.161.1.48|agi=12,sta=2,str=12
12111|Lavaplate Gauntlets|132960|2|53|4|4|0|345|0|0|q534.471.2.52|r_fire=8,sta=8,str=13
12114|Nightfall Gloves|132951|2|51|4|2|0|91|0|0|q535.471.2.48;q536.471.1.48|agi=9,int=9,str=9
12464|Bloodfire Talons|132953|3|48|4|2|0|96|0|0|d40.455.5|int=5,r_fire=15,sp=12,spi=9
12522|Bingles' Flying Gloves|132939|2|12|4|2|0|43|0|0|q541.36.1.12|agi=2,int=2
12554|Hands of the Exalted Herald|132966|3|54|4|1|0|52|0|0|d471.544.25|heal=31,int=13,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=12
12637|Backusarian Gauntlets|132960|3|55|4|4|0|392|0|0|d538.551.33|def=7,int=9,sta=15,str=9
13162|Reiver Claws|132963|3|56|4|4|0|398|0|0|d538.563.14|crit=1,sta=15,str=11
13181|Demonskin Gloves|132949|3|52|4|1|0|51|0|0|d538.567.50|int=9,sp_shadow=13,spi=15,sta=8
13184|Fallbrush Handgrips|132947|3|56|4|2|0|107|0|0|d538.569.33|heal=20,int=12,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=11,sta=11
13244|Gilded Gauntlets|132963|3|55|4|3|0|221|0|0|d538.568.25|heal=22,int=10,mp5=4,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=14
13253|Hands of Power|132948|3|55|4|1|0|53|0|0|d538.577.15|int=9,sp=23,spi=8
13255|Trueaim Gauntlets|132964|3|54|4|3|0|218|0|0|d538.552.17|hit=3
13258|Slaghide Gauntlets|132956|3|56|4|2|0|107|0|0|d538.566.25|barmor=100
13344|Dracorian Gauntlets|132965|3|58|4|3|0|231|0|0|d532.583.14|int=11,sp=19,spi=9,sta=10
13395|Skul's Fingerbone Claws|132961|3|55|4|2|0|106|0|0|d532.591.33|ap=42,int=5,sta=10
13525|Darkbind Fingers|132949|3|57|4|1|0|55|0|0|d532.600.20|heal=18,int=12,r_shadow=20,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
13532|Darkspinner Claws|132965|3|56|4|3|0|225|0|0|d532.601.20|hit=0.9,r_nature=13,r_shadow=13,sta=10
13539|Banshee's Touch|132963|3|55|4|4|0|392|0|0|d532.602.20|r_arcane=13,r_frost=13,sta=9,str=10
13957|Gargoyle Slashers|132943|3|56|4|2|0|107|0|0|d580.603.11|crit=1,sta=12,str=10
13963|Voone's Vice Grips|132949|3|55|4|3|0|221|0|0|q606.538.2.55;q607.538.1.55|agi=9,hit=1.5,sta=15
14525|Boneclenched Gauntlets|132963|3|58|4|4|0|404|0|0|d580.581.16|def=7,sta=15,str=16
14615|Bloodmail Gauntlets|132960|3|56|4|3|0|225|0|0|d580.619.4|crit=1,int=10,sta=10,str=11
14622|Deathbone Gauntlets|132962|3|56|4|4|0|398|0|0|d580.619.4|def=10,int=11,sta=14
14640|Cadaverous Gloves|132949|3|56|4|2|0|107|0|0|d580.619.4|ap=44,barmor=30,sta=9
15401|Welldrip Gloves|132939|2|13|4|1|0|16|0|0|q626.209.1.13|int=2
15402|Noosegrip Gauntlets|132938|2|13|4|3|0|85|0|0|q626.209.1.13|str=2
15405|Shucking Gloves|132939|2|15|4|2|0|45|0|0|q627.209.1.15|int=2,sta=2
15463|Palestrider Gloves|132943|2|23|4|3|0|114|0|0|q634.281.2.23|sta=2,str=5
15585|Pardoc Grips|132949|2|31|4|1|0|29|0|0|q639.98.2.31|spi=8,sta=5
15708|Blight Leather Gloves|132959|2|53|4|2|0|94|0|0|q647.509.0.48|agi=13,sta=8,str=8
15795|Emerald Mist Gauntlets|132964|2|53|4|4|0|345|0|0|q651.555.1.53|sta=13,str=12
15823|Bricksteel Gauntlets|132963|2|50|4|3|0|186|0|0|q657.658.0.50|str=18
15858|Freewind Gloves|132950|2|55|4|1|0|48|0|0|q663.538.2.55|heal=20,mp5=2,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=14
16391|Knight-Lieutenant's Silk Gloves|132951|3|58|4|1|128|56|0|0|p11|sp=21,sta=11
16396|Knight-Lieutenant's Leather Gauntlets|132949|3|58|4|2|8|110|0|0|p11|agi=10,ap=32,sta=15
16397|Knight-Lieutenant's Dragonhide Gloves|132960|3|58|4|2|1024|110|0|0|p11|agi=12,sta=12,str=12
16403|Knight-Lieutenant's Chain Gauntlets|132944|3|58|4|3|4|231|0|0|p11|agi=11,sta=18
16406|Knight-Lieutenant's Plate Gauntlets|132957|3|58|4|4|1|410|0|0|p11|sta=15,str=16
16410|Knight-Lieutenant's Lamellar Gauntlets|132963|3|58|4|4|2|410|0|0|p11|sta=16,str=15
16496|Blood Guard's Dragonhide Gauntlets|132959|3|58|4|2|1024|110|0|0|p11|agi=12,sta=12,str=12
16510|Blood Guard's Plate Gloves|132960|3|58|4|4|1|410|0|0|p11|sta=15,str=16
16519|Blood Guard's Mail Grips|132945|3|58|4|3|64|231|0|0|p11|int=7,sp=19,sta=15,str=6
16530|Blood Guard's Chain Gauntlets|132951|3|58|4|3|4|231|0|0|p11|agi=11,sta=18
16738|Witherseed Gloves|132949|2|44|4|1|0|39|0|0|q680.400.0.44|sp=8,spi=13
16740|Shredder Operating Gloves|132952|2|26|4|1|0|27|0|0|q681.12.2.23|agi=2,int=6,sta=5
16741|Oilrag Handwraps|132946|2|26|4|2|0|59|0|0|q681.12.2.23|int=2,sp=9,sta=2
16873|Braidfur Gloves|132959|2|33|4|2|0|66|0|0|q685.98.2.32|int=7,spi=4,sta=5
16978|Warsong Gauntlets|132949|3|22|4|3|0|130|0|0|q689.12.2.22|sta=3,str=10
16986|Sandspire Gloves|132943|2|20|4|3|0|114|0|0|q690.30.2.17|sta=2,str=5
16994|Duskwing Gloves|132936|2|56|4|2|0|96|0|0|q693.576.2.56|int=14,spi=5,sta=11
17564|Knight-Lieutenant's Dreadweave Gloves|132953|3|58|4|1|256|56|0|0|p11|int=11,sta=18
17577|Blood Guard's Dreadweave Gloves|132953|3|58|4|1|256|56|0|0|p11|sp=21,sta=11
17596|Knight-Lieutenant's Satin Gloves|132964|3|58|4|1|16|56|0|0|p11|sp=21,sta=11
17736|Rockgrip Gauntlets|132962|3|48|4|3|0|198|0|0|d710.714.25|ap=28,int=11,sta=10
17770|Branchclaw Gauntlets|132964|2|44|4|4|0|295|0|0|q721.710.2.41;q721.710.1.41|hp5=4,mp5=4,sta=5,str=9
18083|Jumanza Grips|132943|3|43|4|1|0|43|0|0|d360.731.50|heal=18,int=7,mp5=4,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=10
18306|Gloves of Shadowy Mist|132956|3|53|4|1|0|52|0|0|d737.741.20|mp5=4,sp_shadow=19,sta=16
18309|Gloves of Restoration|132954|3|54|4|2|0|105|0|0|d737.742.19|heal=31,int=12,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=13
18326|Razor Gauntlets|132965|3|54|4|4|0|386|0|0|d737.742.19|str=9
18349|Gauntlets of Accuracy|132946|3|56|4|3|0|225|0|0|d737.744.25|agi=15,hit=1,spi=13
18366|Gordok's Handguards|132943|3|56|4|4|0|392|0|0|q749.737.0.56|crit=1,spi=9,sta=10,str=10
18367|Gordok's Gauntlets|132943|3|56|4|3|0|221|0|0|q749.737.0.56|crit=1,int=10,sp=11,sta=10
18368|Gordok's Gloves|132935|3|56|4|2|0|106|0|0|q749.737.0.56|agi=9,crit=1,int=10,sta=10
18369|Gordok's Handwraps|132940|3|56|4|1|0|53|0|0|q749.737.0.56|crit=1,heal=20,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10,sta=10
18377|Quickdraw Gloves|132955|3|57|4|2|0|109|0|0|d737.750.19|agi=8,def=7,dodge=0.5,int=9,sta=10,str=7
18383|Force Imbued Gauntlets|132943|3|56|4|4|0|398|0|0|d737.744.25|barmor=80,def=7,sta=14
18387|Brightspark Gloves|132950|3|55|4|1|0|53|0|0|d737.743.33|crit=1,int=16,sta=9
18527|Harmonious Gauntlets|132944|3|58|4|3|0|231|0|0|d737.775.23|heal=33,int=10,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=10,sta=10
18693|Shivery Handwraps|132950|3|58|4|1|0|55|0|0|d580.581.16|int=12,sp_frost=17,spi=9,sta=12
18722|Death Grips|132947|3|57|4|4|0|404|0|0|d532.586.17|hit=0.5,str=22
18730|Shadowy Laced Handwraps|132950|3|55|4|1|0|53|0|0|d532.602.20|int=15,mp5=3,r_shadow=12,sp=11
19116|Greenleaf Handwraps|132950|2|46|4|1|0|41|0|0|q800.404.2.46|heal=22,int=11,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
19119|Owlbeast Hide Gloves|132942|2|45|4|2|0|83|0|0|q802.404.2.44|int=9,spi=8,sta=8
19123|Everwarm Handwraps|132953|2|45|4|1|0|39|0|0|q805.442.0.45|int=10,mp5=4
19126|Slagplate Gauntlets|132956|2|45|4|4|0|295|0|0|q807.442.0.45|sta=7,str=12
20133|Skyfury Gauntlets|132964|4|58|4|3|64|249|0|0|q783.0.2.60;q783.0.1.58|crit=1,hit=1,sp=14,sta=12
20369|Azurite Fists|132964|3|50|4|3|0|195|0|0|q835.0.2.50|agi=6,crit=1,int=7,spi=6,sta=7
20650|Desert Wind Gauntlets|132962|2|60|4|4|0|356|0|0|q843.841.0.60|def=6,sta=10,str=11
20712|Wastewalker's Gauntlets|132945|3|58|4|3|0|231|0|0|q844.841.2.58|agi=10,int=10,spi=10,sta=10,str=10
20713|Desertstalkers's Gauntlets|132945|3|58|4|3|0|231|0|0|q844.841.0.58|agi=16,int=10,sta=15
20716|Sandworm Skin Gloves|132951|3|58|4|1|0|56|0|0|q844.841.0.58|int=5,sp=27,sta=8
20717|Desert Bloom Gloves|132951|3|58|4|1|0|56|0|0|q844.841.0.58|heal=51,int=5,sp_arcane=17,sp_fire=17,sp_frost=17,sp_holy=17,sp_nature=17,sp_shadow=17,spi=5,sta=5
21318|Earth Warder's Gloves|132958|2|53|4|1|0|47|0|0|q849.658.0.45|sp=22
21319|Gloves of the Pathfinder|132955|2|53|4|2|0|94|0|0|q849.658.0.45|agi=12,str=13
22256|Mana Shaping Handwraps|132951|3|52|4|1|0|51|0|0|d471.853.2|int=11,sp=16,spi=7,sta=9
22304|Ironweave Gloves|132961|3|56|4|1|400|54|0|0|d737.858.17|barmor=90,int=11,sta=17
22343|Handguards of Savagery|132945|3|59|4|3|0|231|0|0|d538.856.25|ap=36,int=10,sta=13
22410|Gauntlets of Deftness|132945|3|58|4|3|0|231|0|0|d532.583.20|agi=20,barmor=60,int=6,sta=10
226777|Feralheart Hands|132951|4|50|4|2|1024|108|0|0|v865.287.2;v866.161.1|int=13,sp=19,spi=12,sta=11
226784|Feralheart Gauntlets|132951|4|50|4|2|1024|108|0|0|v865.287.2;v866.161.1|heal=24,int=11,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=18,sta=10
226793|Feralheart Fists|132951|4|50|4|2|1024|108|0|0|v865.287.2;v866.161.1|agi=12,int=10,spi=8,sta=10,str=12
226802|Feralheart Grips|132951|4|50|4|2|1024|108|0|0|v865.287.2;v866.161.1|agi=7,def=7,dodge=1,sta=15,str=11
226828|Darkmantle Grips|132958|4|50|4|2|8|108|0|0|v865.287.2;v866.161.1|agi=22,spi=8,sta=9,str=9
226861|Gauntlets of Heroism|132960|4|50|4|4|1|393|0|0|v865.287.2;v866.161.1|crit=1,sta=14,str=18
226870|Handguards of Heroism|132960|4|50|4|4|1|393|0|0|v865.287.2;v866.161.1|def=5,dodge=1,sta=20,str=11
226883|Beastmaster's Gauntlets|132944|4|50|4|3|4|223|0|0|v865.287.2;v866.161.1|agi=14,int=10,sta=12
226911|Deathmist Wraps|132966|4|50|4|1|256|54|0|0|v865.287.2;v866.161.1|hit=1,int=13,sp=13,sta=16
226930|Sorcerer's Gauntlets|132951|4|50|4|1|128|54|0|0|v865.287.2;v866.161.1|hit=1,int=14,sp=12,spi=9,sta=12
226950|Virtuous Mitts|132948|4|50|4|1|16|54|0|0|v865.287.2;v866.161.1|heal=24,int=11,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=18,sta=10
226958|Virtuous Hands|132948|4|50|4|1|16|54|0|0|v865.287.2;v866.161.1|int=13,sp=19,spi=12,sta=11
226975|Soulforge Gauntlets|132953|4|50|4|4|2|393|0|0|v865.287.2;v866.161.1|crit=1,int=10,sp=9,sta=10,str=9
226982|Soulforge Fists|132953|4|50|4|4|2|393|0|0|v865.287.2;v866.161.1|heal=24,int=11,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=18,sta=10
226990|Soulforge Handguards|132953|4|50|4|4|2|393|0|0|v865.287.2;v866.161.1|def=5,int=11,parry=0.8,sp=12,sta=15
227006|Gauntlets of The Five Thunders|132945|4|50|4|3|64|223|0|0|v865.287.2;v866.161.1|hit=1,int=14,sp=12,spi=9,sta=12
227014|Grasp of The Five Thunders|132945|4|50|4|3|64|223|0|0|v865.287.2;v866.161.1|heal=24,int=11,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=18,sta=10
227022|Fists of The Five Thunders|132945|4|50|4|3|64|223|0|0|v865.287.2;v866.161.1|crit=1,int=10,sp=9,sta=10,str=9
250508|Veteran's Gloves|132960|3|15|4|3|0|115|0|0|c420.0|agi=3,sta=5,str=5
250509|Guard's Gloves|132949|3|15|4|3|0|115|0|0|c420.0|def=3,sta=5,str=5
250510|Protector's Gloves|132960|3|15|4|3|0|115|0|0|c420.0|def=3,sp=5,sta=5
250511|Acolyte's Gloves|132945|3|15|4|3|0|115|0|0|c420.0|heal=10,int=5,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=3
250512|Crusader's Gloves|132946|3|15|4|3|0|115|0|0|c420.0|sp=5,sta=5,str=3
250551|Officer's Gloves|132974|3|50|4|4|0|361|0|0|c420.0|agi=9,sta=11,str=16
250552|Sentinel's Gloves|132956|3|50|4|4|0|361|0|0|c420.0|def=11,sta=16,str=9
250553|Warder's Gloves|132973|3|50|4|4|0|361|0|0|c420.0|def=11,sp=11,sta=16
250554|Prefect's Gloves|132960|3|50|4|4|0|361|0|0|c420.0|heal=35,int=11,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=9
250555|Justicar's Gloves|132964|3|50|4|4|0|361|0|0|c420.0|sp=19,sta=11,str=9
250566|Officer's Gauntlet|132974|3|35|4|3|0|159|0|0|c420.0|agi=7,sta=9,str=10
250567|Sentinel's Gauntlet|132956|3|35|4|3|0|159|0|0|c420.0|def=7,sta=10,str=9
250568|Warder's Gauntlet|132973|3|35|4|3|0|159|0|0|c420.0|def=7,sp=11,sta=10
250569|Prefect's Gauntlet|132960|3|35|4|3|0|159|0|0|c420.0|heal=21,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=9
250570|Justicar's Gauntlet|132964|3|35|4|3|0|159|0|0|c420.0|sp=11,sta=9,str=7
252494|Brawler's Leather Gloves|132955|3|15|4|2|0|53|0|0|c874.0|agi=4,sta=3,str=4
252495|Trapper's Leather Gloves|132944|3|15|4|2|0|53|0|0|c874.0|agi=4,int=3,sta=4
252496|Defender's Leather Gloves|132958|3|15|4|2|0|53|0|0|c874.0|barmor=34,sta=4,str=4
252497|Totemic Leather Gloves|132946|3|15|4|2|0|53|0|0|c874.0|sp=5,sta=3,str=4
252498|Stormrider's Leather Gloves|132958|3|15|4|2|0|53|0|0|c874.0|int=4,sp=5,sta=3
252499|Wisdom's Leather Gloves|132983|3|15|4|2|0|53|0|0|c874.0|heal=10,int=4,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=3
252524|Prowler's Leather Gloves|132952|3|35|4|2|0|76|0|0|c874.0|agi=9,sta=7,str=10
252525|Skulker's Leather Gloves|132956|3|35|4|2|0|76|0|0|c874.0|agi=10,sta=7,str=9
252526|Stalker's Leather Gloves|132974|3|35|4|2|0|76|0|0|c874.0|agi=10,int=7,sta=9
252527|Warden's Leather Gloves|132952|3|35|4|2|0|76|0|0|c874.0|barmor=72,sta=10,str=9
252528|Skirmisher's Leather Gloves|132956|3|35|4|2|0|76|0|0|c874.0|sp=10,sta=7,str=10
252529|Skycaller's Leather Gloves|132948|3|35|4|2|0|76|0|0|c874.0|int=9,sp=11,sta=7
252530|Mender's Leather Gloves|132954|3|35|4|2|0|76|0|0|c874.0|heal=21,int=9,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=7
252547|Prowler's Leather Gauntlets|132951|3|50|4|2|0|99|0|0|c874.0|agi=9,int=6,sta=9,str=14
252548|Skulker's Leather Gauntlets|132949|3|50|4|2|0|99|0|0|c874.0|agi=14,spi=6,sta=9,str=9
252549|Warden's Leather Gauntlets|132955|3|50|4|2|0|99|0|0|c874.0|agi=9,barmor=62,sta=14,str=9
252550|Skycaller's Leather Gauntlets|132964|3|50|4|2|0|99|0|0|c874.0|int=9,sp=16,spi=6,sta=9
252551|Mender's Leather Gauntlets|132963|3|50|4|2|0|99|0|0|c874.0|heal=31,int=9,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=9,sta=6
252584|Stalker's Mail Gauntlets|132963|3|50|4|3|0|205|0|0|c874.0|agi=14,int=9,spi=6,sta=9
252585|Skycaller's Mail Gauntlets|132964|3|50|4|3|0|205|0|0|c874.0|int=9,sp=16,spi=6,sta=9
252586|Skirmisher's Mail Gauntlets|132953|3|50|4|3|0|205|0|0|c874.0|int=6,sp=11,sta=9,str=14
252587|Mender's Mail Gauntlets|132959|3|50|4|3|0|205|0|0|c874.0|heal=31,int=9,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=9,sta=6
253913|Pristine Gloves|132950|3|15|4|1|0|23|0|0|c323.0|heal=11,int=3,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=4
253915|Silky Gloves|132951|3|15|4|1|0|23|0|0|c323.0|int=3,sp_frost=7,sta=4
253917|Flame Gloves|132953|3|15|4|1|0|23|0|0|c323.0|int=3,sp_fire=7,sta=4
253919|Shadow Gloves|132961|3|15|4|1|0|23|0|0|c323.0|int=3,sp_shadow=7,sta=4
253921|Pearly Gloves|132954|3|15|4|1|0|23|0|0|c323.0|int=3,sp_arcane=7,sta=4
253923|Shining Gloves|132955|3|15|4|1|0|23|0|0|c323.0|int=3,sp_holy=7,sta=4
254023|Frothing Handwraps|132964|3|35|4|1|0|36|0|0|c323.0|int=7,sp_frost=14,sta=9
254025|Fiery Handwraps|132947|3|35|4|1|0|36|0|0|c323.0|int=7,sp_fire=14,sta=9
254027|Black Handwraps|132961|3|35|4|1|0|36|0|0|c323.0|int=7,sp_shadow=14,sta=9
254029|Golden Handwraps|132957|3|35|4|1|0|36|0|0|c323.0|int=7,sp_arcane=14,sta=9
254031|Radiant Handwraps|132950|3|35|4|1|0|36|0|0|c323.0|int=7,sp_holy=14,sta=9
254095|Gilded Gloves|132945|3|50|4|1|0|49|0|0|c323.0|heal=29,int=10,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=8,sta=9
254097|Frothing Gloves|132951|3|50|4|1|0|49|0|0|c323.0|int=10,sp_frost=19,spi=8,sta=9
254099|Fiery Gloves|132953|3|50|4|1|0|49|0|0|c323.0|int=10,sp_fire=19,spi=8,sta=9
254101|Black Gloves|132966|3|50|4|1|0|49|0|0|c323.0|int=10,sp_shadow=19,spi=8,sta=9
254103|Golden Gloves|132955|3|50|4|1|0|49|0|0|c323.0|int=10,sp_arcane=19,spi=8,sta=9
254105|Radiant Gloves|132954|3|50|4|1|0|49|0|0|c323.0|int=10,sp_holy=19,spi=8,sta=9
260211|Panic Hands|132953|3|51|4|2|0|100|0|0|q886.753.1.0;q886.753.2.0|agi=13,sta=13,str=13
270008|Heat Resistant Mitts|132949|2|15|4|2|0|48|0|0|q467.196.2.14|agi=4,sta=1
270012|Miner's Workgloves|132950|2|15|4|1|0|21|0|0|q44.3.1.15|sta=5
270025|Silvered Gauntlets|132955|2|22|4|3|0|118|0|0|q320.5.1.20|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=5
270029|Town Clerk's Mittens|132961|2|23|4|1|0|26|0|0|q49.9.1.22|int=7,sp=3
270030|Tattered Mittens|132961|2|23|4|1|0|26|0|0|q159.25.2.16|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=6
270045|Operator's Gloves|132956|2|27|4|2|0|60|0|0|q392.370.1.20|spi=4,sta=4,str=6
270059|Restorer's Fine Gloves|132955|2|35|4|1|0|33|0|0|q184.173.1.30|heal=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=8,sta=6
270060|Excavator Gauntlets|132962|2|35|4|3|0|144|0|0|q184.173.1.30|spi=8,str=8
270072|Alterac Assassin's Gloves|132949|2|35|4|2|0|69|0|0|q119.117.1.30|agi=12
270075|Fists of Impending Doom|132946|2|37|4|3|0|149|0|0|q172.173.0.30|ap=20,int=7
270086|Oversized Ogre's Mittens|132966|2|38|4|1|0|35|0|0|q434.189.2.38|int=11,sp=4
270089|Ironforge Agent's Gloves|132959|2|40|4|2|0|76|0|0|q187.68.1.35|agi=11,str=7
270231|Flamefist Grips|132959|3|13|4|2|0|51|0|0|d901.904.0|agi=5,spi=5
271208|Grip of Fear|132938|3|17|4|3|0|119|0|0|d871.908.0|int=6,str=6
271940|Theramore Gauntlets|132963|4|60|4|4|0|461|0|0|r922.8.1|agi=11,sta=15,str=27
271941|Theramore Gauntlets|132963|4|50|4|4|0|393|0|0|r922.8.1|agi=10,sta=12,str=23
271945|Theramore Handwraps|132956|4|60|4|1|0|63|0|0|r922.8.1|heal=24,int=27,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=15
271946|Theramore Handwraps|132956|4|50|4|1|0|54|0|0|r922.8.1|heal=22,int=23,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=12
271948|Theramore Gloves|132961|4|60|4|2|0|123|0|0|r922.8.1|agi=27,sta=15,str=11
271949|Theramore Gloves|132961|4|50|4|2|0|108|0|0|r922.8.1|agi=23,sta=12,str=10
271950|Theramore Handguards|132945|4|60|4|3|0|260|0|0|r922.8.1|barmor=100,int=21,sp=16,sta=15
271951|Theramore Handguards|132945|4|50|4|3|0|223|0|0|r922.8.1|barmor=80,int=17,sp=13,sta=12
272095|Raider Gauntlets|132963|4|60|4|4|0|461|0|0|v924.60.2;r923.8.2|agi=11,sta=15,str=27
272096|Raider Gauntlets|132963|4|50|4|4|0|393|0|0|v924.60.2;r923.8.2|agi=10,sta=12,str=23
272097|Raider Handwraps|132956|4|60|4|1|0|63|0|0|v924.60.2;r923.8.2|heal=24,int=27,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=15
272098|Raider Handwraps|132956|4|50|4|1|0|54|0|0|v924.60.2;r923.8.2|heal=22,int=23,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=12
272099|Raider Gloves|132961|4|60|4|2|0|123|0|0|v924.60.2;r923.8.2|agi=27,sta=15,str=11
272100|Raider Gloves|132961|4|50|4|2|0|108|0|0|v924.60.2;r923.8.2|agi=23,sta=12,str=10
272101|Raider Handguards|132945|4|60|4|3|0|260|0|0|v924.60.2;r923.8.2|barmor=100,int=21,sp=16,sta=15
272102|Raider Handguards|132945|4|50|4|3|0|223|0|0|v924.60.2;r923.8.2|barmor=80,int=17,sp=13,sta=12
272455|Premier Magus Gloves|132940|3|55|4|1|128|53|0|0|p0|int=10,sp=12,sta=19
272464|Premier Kodohide Gauntlets|132959|3|55|4|2|1024|106|0|0|p0|heal=11,int=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=7,sta=19
272467|Premier Shadowhide Vices|132949|3|55|4|2|8|106|0|0|p0|ap=24,crit=0.5,sta=19
272478|Premier Mortarplate Gloves|132960|3|55|4|4|1|392|0|0|p0|agi=10,sta=19,str=10
272485|Premier Linked Grips|132945|3|55|4|3|64|221|0|0|p0|int=8,sp=8,sta=19,str=8
272495|Premier Chain Gauntlets|132951|3|55|4|3|4|221|0|0|p0|agi=8,ap=12,int=6,sta=20
272505|Premier Champion's Magus Handguards|132953|4|60|4|1|128|65|0|0|p0|int=15,sp=14,sta=27
272513|Premier Champion's Mortarplate Gauntlets|132944|4|60|4|4|1|482|0|0|p0|agi=14,sta=27,str=14
272520|Premier Champion's Dragonhide Gloves|132959|4|60|4|2|1024|128|0|0|p0|agi=10,barmor=41,sta=27,str=16
272525|Premier Champion's Shadowhide Mitts|132959|4|60|4|2|8|128|0|0|p0|ap=29,crit=1,sta=27
272536|Premier Champion's Chain Gloves|132945|4|60|4|3|4|271|0|0|p0|agi=10,ap=19,int=10,sta=28
272539|Premier Champion's Linked Gauntlets|132945|4|60|4|3|64|271|0|0|p0|int=10,sp=14,sta=27,str=11
272553|Premier Felweave Gloves|132953|3|55|4|1|256|53|0|0|p0|int=13,sp=7,sta=19
272556|Premier Champion's Felweave Gloves|132953|4|60|4|1|256|65|0|0|p0|int=17,sp=12,sta=27
272569|Premier Satin Gloves|132951|3|55|4|1|16|53|0|0|p0|int=12,sp=8,sta=19
272572|Premier Champion's Satin Gloves|132961|4|60|4|1|16|65|0|0|p0|int=15,sp=14,sta=27
272614|Premier Dragonhide Grips|132959|3|55|4|2|1024|106|0|0|p0|agi=6,sta=20,str=10
272617|Premier Mail Vices|132945|3|55|4|3|64|221|0|0|p0|int=10,sp=12,sta=19
272619|Premier Silken Handwraps|132951|3|55|4|1|16|53|0|0|p0|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=20
272703|Premier Silk Gloves|132951|3|55|4|1|128|53|0|0|p0|int=10,sp=12,sta=19
272708|Premier Leather Gauntlets|132949|3|55|4|2|8|106|0|0|p0|ap=24,crit=0.5,sta=19
272709|Premier Beasthide Gloves|132960|3|55|4|2|1024|106|0|0|p0|agi=6,sta=20,str=10
272715|Premier Chainmail Gauntlets|132944|3|55|4|3|4|221|0|0|p0|agi=8,ap=12,int=6,sta=20
272717|Premier Plate Gauntlets|132957|3|55|4|4|1|392|0|0|p0|agi=10,sta=19,str=10
272719|Premier Chevalier Gauntlets|132963|3|55|4|4|2|392|0|0|p0|int=5,sp=7,sta=19,str=11
272749|Premier Lieutenant Commander's Silk Gloves|132948|4|60|4|1|128|65|0|0|p0|int=15,sp=14,sta=27
272757|Premier Lieutenant Commander's Beasthide Gauntlets|132955|4|60|4|2|1024|128|0|0|p0|agi=10,barmor=41,sta=27,str=16
272763|Premier Lieutenant Commander's Leather Handgrips|132955|4|60|4|2|8|128|0|0|p0|ap=29,crit=1,sta=27
272772|Premier Lieutenant Commander's Chainmail Grips|132944|4|60|4|3|4|271|0|0|p0|agi=10,ap=19,int=10,sta=28
272780|Premier Lieutenant Commander's Chevalier Gloves|132963|4|60|4|4|2|482|0|0|p0|crit=0.5,int=7,sp=7,sta=27,str=13
272793|Premier Lieutenant Commander's Plate Gauntlets|132963|4|60|4|4|1|482|0|0|p0|agi=14,sta=27,str=14
272796|Premier Dreadweave Gloves|132953|3|55|4|1|256|53|0|0|p0|int=13,sp=7,sta=19
272808|Premier Lieutenant Commander's Dreadweave Gloves|132948|4|60|4|1|256|65|0|0|p0|int=17,sp=12,sta=27
272812|Premier Voidcloth Gloves|132964|3|55|4|1|16|53|0|0|p0|int=12,sp=8,sta=19
272824|Premier Lieutenant Commander's Voidcloth Gloves|132948|4|60|4|1|16|65|0|0|p0|int=15,sp=14,sta=27
273034|Ephemeral Grips|132958|3|27|4|1|0|31|0|0|d934.935.0|int=7,sp_arcane=9,sp_shadow=9,sta=7
273054|Cartilage Shapers|132952|3|28|4|2|0|68|0|0|d934.942.0|agi=9,spi=8
273329|Premier Lieutenant Commander's Luminous Gloves|132963|4|60|4|4|2|482|0|0|p0|heal=27,int=12,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=29
273337|Premier Champion's Mail Gauntlets|132945|4|60|4|3|64|271|0|0|p0|int=14,sp=17,sta=27
273345|Premier Champion's Ringmail Gauntlets|132945|4|60|4|3|64|271|0|0|p0|heal=27,int=10,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=11,sta=27
273358|Premier Ringmail Vices|132945|3|55|4|3|64|221|0|0|p0|heal=15,int=7,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=6,sta=19
273363|Premier Luminous Gauntlets|132963|3|55|4|4|2|392|0|0|p0|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=20
273368|Premier Lunarhide Gloves|132960|3|55|4|2|1024|106|0|0|p0|int=8,sp=7,sta=21
273377|Premier Dreamhide Gloves|132960|3|55|4|2|1024|106|0|0|p0|heal=11,int=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=7,sta=19
273382|Premier Wyrmhide Gauntlets|132959|3|55|4|2|1024|106|0|0|p0|int=8,sp=7,sta=21
273391|Premier Lieutenant Commander's Lunarhide Gauntlets|132955|4|60|4|2|1024|128|0|0|p0|int=14,sp=12,sta=29
273399|Premier Lieutenant Commander's Dreamhide Gauntlets|132955|4|60|4|2|1024|128|0|0|p0|heal=23,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=27
273411|Premier Champion's Wyrmhide Gloves|132959|4|60|4|2|1024|128|0|0|p0|int=14,sp=12,sta=29
273419|Premier Champion's Kodohide Gloves|132959|4|60|4|2|1024|128|0|0|p0|heal=23,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=27
273427|Premier Lieutenant Commander's Mooncloth Gloves|132948|4|60|4|1|16|65|0|0|p0|heal=27,int=13,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=29
273431|Premier Champion's Silken Gloves|132961|4|60|4|1|16|65|0|0|p0|heal=27,int=13,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=29
273445|Premier Mooncloth Gloves|132964|3|55|4|1|16|53|0|0|p0|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=20
273810|Ogre Grips|132939|3|25|4|3|0|136|0|0|d9.945.0|sta=10,str=4
273824|Defias Jailbreakers|132958|3|26|4|2|0|65|0|0|d9.875.0|agi=6,sta=7
274159|Thorncursed Grips|132939|3|27|4|2|0|68|0|0|d62.270.0|ap=18
274177|Premier Flatmail Grips|132945|3|55|4|3|64|221|0|0|p0|int=8,sp=8,sta=19,str=8
274184|Premier Lieutenant Commander's Flatmail Gauntlets|132945|4|60|4|3|64|271|0|0|p0|int=10,sp=14,sta=27,str=11
274193|Premier Scalemail Vices|132945|3|55|4|3|64|221|0|0|p0|int=10,sp=12,sta=19
274199|Premier Lieutenant Commander's Scalemail Gauntlets|132945|4|60|4|3|64|271|0|0|p0|int=14,sp=17,sta=27
274207|Premier Lieutenant Commander's Linkmail Gauntlets|132945|4|60|4|3|64|271|0|0|p0|heal=27,int=10,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=11,sta=27
274220|Premier Linkmail Vices|132945|3|55|4|3|64|221|0|0|p0|heal=15,int=7,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=6,sta=19
274227|Premier Scaled Gauntlets|132963|3|55|4|4|2|392|0|0|p0|int=5,sp=7,sta=19,str=11
274236|Premier Champion's Scaled Gloves|132963|4|60|4|4|2|482|0|0|p0|crit=0.5,int=7,sp=7,sta=27,str=13
274250|Premier Champion's Lamellar Gloves|132963|4|60|4|4|2|482|0|0|p0|heal=27,int=12,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=29
274256|Premier Lamellar Gauntlets|132963|3|55|4|4|2|392|0|0|p0|heal=18,int=9,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=20
274610|Ritual-Binder's Gloves|132949|3|37|4|2|0|79|0|0|d915.962.0|agi=13,sp=8,spi=6
274745|Deckswabber's Mitts|132939|2|30|4|3|0|133|0|0|r975.4.0|agi=9,str=2
274755|Steamwheedle Grips|132952|2|50|4|1|0|45|0|0|v980.555.0;r979.5.0|int=9,spi=14
275021|Prisoner Handwraps|132955|3|39|4|1|0|40|0|0|q994.982.1.0|sp=15,spi=12
275669|Punchy's Punchers|132960|2|54|4|2|0|95|0|0|q1009.890.1.0|str=13
275715|Rocket Pilot Gloves|132950|2|52|4|1|0|46|0|0|q1012.890.1.0|sp_fire=18,spi=11
276200|Crawler's Clackers|133832|2|40|4|4|0|273|0|0|v1026.982.0;r1025.5.0|ap=12,sta=11
276395|Grimm's Packing Gloves|132957|3|57|4|1|0|52|0|0|d532.1033.0|hit=1,sta=20
276455|Swordsmith Mitts|132938|3|57|4|2|0|106|0|0|d532.1036.0|int=8,r_fire=10
276733|Grips of Control|132960|3|47|4|4|0|342|0|0|d1037.1038.0|int=12,mp5=5,sta=12
277215|Plain Handwraps|132957|2|53|4|1|0|47|0|0|q1056.890.2.0|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=17
277223|Traveled Gloves|132957|2|40|4|2|0|76|0|0|q1052.98.0.0|sp=11,str=9
278205|Longwatch Handguards|132960|4|60|4|3|0|260|0|0|R732.733.0|agi=27,crit=1,int=13
278239|Grips of Fading Life|132962|4|60|4|4|0|461|0|0|R732.928.0|crit=1.5,hp5=9,sta=-20,str=26
278264|Vaelorian's Clutches|132956|4|60|4|2|0|128|0|0|R732.1070.0|agi=17,hit=2,r_fire=10,sta=11,str=10
278277|Huntmaster's Gauntlets|132962|4|60|4|4|0|495|0|0|R732.734.0|exp=11,int=12,sp=13,sta=16,str=23
278310|Gauntlets of Lunar Resolve|132964|4|60|4|4|0|461|0|0|R732.1071.0|heal=35,int=11,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15,sta=16
278390|Godhunter Grips|132953|4|60|4|2|0|131|0|0|R732.1073.0|agi=19,hit=0.5,sta=15,str=18
278407|Gloves of Flourishing Grace|132940|4|60|4|1|0|67|0|0|R732.1077.0|crit=1,heal=31,int=14,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=24
278413|Mirewoven Mitts|132950|4|60|4|1|0|63|0|0|R732.1074.0|hit=1.2,int=12,sp_shadow=26,spi=12,sta=12
278418|Suffocating Gauntlets|132963|4|60|4|4|0|461|0|0|R732.1074.0|block=2,def=7,sta=24,str=16
278430|Rothide Handguards|132949|4|60|4|2|0|128|0|0|R732.1075.0|heal=37,int=14,r_shadow=10,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=19
278438|Soulwake Gauntlets|133824|4|60|4|3|0|271|0|0|R732.1075.0|crit=1,heal=24,int=9,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=14,sta=19
278464|Gloves of Bitter Service|132955|4|60|4|2|0|134|0|0|R732.894.0|def=10,exp=8,hit=1.1,sta=15,str=19
278496|Starbreaker Gauntlets|132964|4|60|4|3|0|298|0|0|R732.733.0|crit=1,int=15,sp_nature=19,sta=10,str=23
278508|Last Seer's Handwraps|132957|4|60|4|1|0|63|0|0|R732.1074.0|heal=33,int=21,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=10,sta=15
278510|Thunderwake Handguards|132943|4|60|4|3|0|260|0|0|R732.1074.0|hit=1.4,int=10,sp=20,sta=18
278537|Great-Horn Gauntlets|132965|4|60|4|4|0|495|0|0|R732.734.0|crit=1,hit=1.1,sta=15,str=22
278552|Grips of Influence|7734215|4|60|4|2|0|128|0|0|R701.702.0|int=14,r_shadow=5,sp=18,sta=8
278918|Gemcutter's Grips|132951|4|60|4|3|0|260|0|0|R735.1082.0|crit=1,r_arcane=10,sta=12,str=21
278923|Grips of Tortured Worlds|132958|4|60|4|1|0|69|0|0|R735.1081.0|crit=1.5,heal=33,int=23,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=-15,sta=15
278924|Mooncrusher Handguards|132942|4|60|4|2|0|134|0|0|R735.1081.0|barmor=60,def=8,exp=11,sta=22,str=17
278938|Venomclasp Gauntlets|132944|4|60|4|4|0|482|0|0|R735.1083.0|crit=1,heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=19
278941|Songwood Grasps|132948|4|60|4|2|0|131|0|0|R735.1085.0|haste=10,hit=1.9,int=12,sp=19,sta=12
278947|Hands of the Ancestors|132941|4|60|4|2|0|123|0|0|R735.1086.0|heal=53,int=16,sp_arcane=18,sp_fire=18,sp_frost=18,sp_holy=18,sp_nature=18,sp_shadow=18,spi=16
278971|Gloves of Distant Self|132954|4|60|4|1|0|67|0|0|R735.1085.0|crit=1.5,int=16,sp=25
278988|Legionmaster's Handgrips|7731375|4|60|4|3|0|286|0|0|R735.1081.0|crit=1,hit=1.2,sp=23,sta=12
279485|Gloves of Unbound Thought|132993|4|60|4|2|0|123|0|0|R732.928.0|crit=1,int=20,sp=18,sta=13
279493|Chillhowl's Dominion|132966|4|60|4|4|0|529|0|0|R735.736.0|def=6,sta=12,str=24
279503|Talons of the Iron Raven|132947|4|60|4|2|0|139|0|0|R735.899.0|agi=10,def=7,exp=20,sta=12,str=20
279824|Kor'kron Battle Gauntlets|132937|2|50|4|4|0|328|0|0|q1092.1037.2.48|crit=0.5,int=8,sta=9,str=6
279825|Theramore Defender's Gauntlets|132937|2|50|4|4|0|328|0|0|q1093.1037.1.48|crit=0.5,int=8,sta=9,str=6
279849|Runebound Gloves|132949|2|31|4|2|0|64|0|0|q872.74.1.24|ap=12,spi=4,sta=7
279877|Blight Gloves|132955|2|19|4|1|0|24|0|0|q1107.48.2.16|r_nature=4,sp=5
280026|Albinofur Grips|132960|3|58|4|3|0|231|0|0|d1122.1133.0|agi=12,sta=18
280028|Heartflame Gauntlets|132964|3|58|4|4|0|410|0|0|d1122.1134.0|crit=1,int=14,sp_holy=18
280064|Withering Grips|132938|3|55|4|2|0|106|0|0|d658.1138.0|int=12,sp=16,sta=14
280086|Octofinger Gauntlets|132955|3|52|4|4|0|373|0|0|d658.1147.0|dodge=1,hit=0.8,sta=16
280096|Tomb Robber's Gloves|132952|2|12|4|1|0|19|0|0|q1119.161.0.10|int=2,sta=1
280209|Gloves of Stolen Divinity|132959|4|60|4|2|0|134|0|0|R732.1078.0|agi=22,crit=1,sta=12,str=13
280451|Manaflare Gloves|7672596|4|60|4|1|128|67|0|0|R735.1148.0|hit=1.1,int=16,r_nature=8,sp=15,spi=12,sta=14
280875|Grimstitch Gloves|7583590|4|60|4|2|8|131|0|0|R735.1148.0|agi=16,crit=1,r_nature=8,sta=17,str=14
280888|Demonheart Gloves|7583600|4|60|4|1|256|67|0|0|R735.1148.0|crit=1,int=16,r_nature=8,sp=16,sta=17
280893|Wildstalker's Gauntlets|7699437|4|60|4|3|4|279|0|0|R735.1148.0|agi=16,crit=1,int=15,r_nature=8,spi=8,sta=12
280899|Gauntlets of Glory|7699249|4|60|4|4|1|495|0|0|R735.1148.0|agi=14,exp=12,r_nature=8,sta=16,str=17
280905|Handguards of Glory|7699249|4|60|4|4|1|495|0|0|R735.1148.0|agi=7,def=10,r_nature=8,sta=23,str=16
280913|Handguards of Conviction|7699044|4|60|4|1|16|67|0|0|R735.1148.0|heal=26,int=14,mp5=5,r_nature=8,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=13,sta=16
280920|Gloves of Conviction|7699044|4|60|4|1|16|67|0|0|R735.1148.0|int=13,r_nature=8,sp=15,sta=17
280925|Justice Gauntlets|7699055|4|60|4|4|2|495|0|0|R735.1148.0|hit=1.1,int=13,r_nature=8,sp=15,sta=16,str=14
280931|Justice Gloves|7699055|4|60|4|4|2|495|0|0|R735.1148.0|heal=29,int=24,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=16
280938|Justice Handguards|7699055|4|60|4|4|2|495|0|0|R735.1148.0|def=6,int=15,r_nature=8,sp=21,sta=20
280949|Spiritcaller Gauntlets|7672671|4|60|4|3|64|279|0|0|R735.1148.0|heal=29,int=24,r_nature=8,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=16
280952|Spiritcaller Grips|7672671|4|60|4|3|64|279|0|0|R735.1148.0|hit=1,int=12,r_nature=8,sp=14,sta=15,str=16
280958|Spiritcaller Gloves|7672671|4|60|4|3|64|279|0|0|R735.1148.0|hit=1,int=14,r_nature=8,sp=15,spi=13,sta=16
280965|Grovekeeper Handguards|7699545|4|60|4|2|1024|131|0|0|R735.1148.0|crit=1,heal=20,int=16,r_nature=8,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=17
280991|Grovekeeper Gauntlets|7699545|4|60|4|2|1024|131|0|0|R735.1148.0|def=9,exp=11,r_nature=8,sta=21,str=17
280997|Grovekeeper Mitts|7699545|4|60|4|2|1024|131|0|0|R735.1148.0|agi=16,int=13,r_nature=8,sta=17,str=14
281003|Grovekeeper Grips|7699545|4|60|4|2|1024|131|0|0|R735.1148.0|int=16,r_nature=8,sp=23,sta=17
281279|Hailgiant's Fists|132949|2|55|4|4|0|356|0|0|q1154.890.0.0|sta=14,str=12
281280|Mountain Climbers|132951|2|55|4|3|0|201|0|0|q1154.890.0.0|int=10,sta=15
281896|Surveyor's Gloves|132961|2|39|4|2|0|75|0|0|o121.1176.0|sp=12,sta=8
282012|Corsepickers|132957|2|49|4|1|0|44|0|0|o431.1184.0|sp=11,spi=12
282097|Unbreakable Golem Grips|132963|2|43|4|4|0|289|0|0|o442.1201.0|barmor=100,sta=10
282568|Fireflare Handwraps|132953|2|45|4|1|0|41|0|0|o442.1208.0|sp_fire=15,spi=11
284218|Slime-Coated Gloves|132951|2|48|4|1|0|43|0|0|o509.1251.0|int=13,r_nature=5,sp=6
284266|Wintersaber Hide Lined Gloves|132961|2|54|4|1|0|48|0|0|o555.1259.0|sta=7
284285|Feardred's Gauntlets|132963|2|49|4|3|0|183|0|0|o753.878.0|sp=13,str=11
285066|Ooze Rummagers|132949|3|54|4|1|0|52|0|0|o841.1282.0|spi=17,sta=17
286618|Clutchmother's Guards|132963|2|51|4|4|0|334|0|0|o512.1321.0|hit=1,sta=13
286662|Deep-Dweller's Grips|132951|3|35|4|1|0|36|0|0|d915.1328.0|hit=1,spi=11,sta=4
286979|Rotmender's Gloves|132956|3|17|4|1|0|25|0|0|d871.584.0|int=3,spi=8
286989|Violet Sorcerer's Wraps|132949|3|28|4|1|0|31|0|0|d934.584.0|hit=1,int=9
286992|Construct's Grips|132938|3|28|4|3|0|142|0|0|d934.1331.0|sta=4,str=12
287003|Corroded Handguards|132945|3|34|4|3|0|156|0|0|d915.584.0|crit=1,sta=5
287010|Outrider's Gloves|132953|3|39|4|2|0|82|0|0|d896.1333.0;p0|agi=13,str=9
287012|Krol'dok Warplate Gauntlets|132956|3|40|4|4|0|300|0|0|w|parry=1,sta=9
287018|Compound Gloves|132951|3|47|4|1|0|47|0|0|d1037.584.0|hit=1,sp=11,sta=15
]==]
ns.LOOT[11] = [==[
1076|Defias Renegade Ring|133344|3|21|4|0|0|0|0|0|d9.10.0|agi=4,sta=6
1116|Ring of Pure Silver|133343|2|26|4|0|0|0|0|0|q11.12.1.18|spi=6,sta=1
1156|Lavishly Jeweled Ring|133351|3|17|4|0|0|0|0|0|d3.14.45|agi=2,int=6
1319|Ring of Iron Will|132520|2|20|4|0|0|0|0|0|q32.18.1.15|spi=2,sta=4
1449|Minor Channeling Ring|133355|2|19|4|0|0|0|0|0|q37.36.1.17|int=2,sp=5
2043|Ring of Forlorn Spirits|133343|2|30|4|0|0|0|0|0|q52.24.1.22|sp=8,sta=2
2917|Tranquil Ring|133349|2|29|4|0|0|0|0|0|q72.20.1.26|int=1,spi=7
2933|Seal of Wrynn|133347|3|26|4|0|0|0|0|0|q73.74.1.16|agi=3,int=4,spi=3,sta=4,str=3
3235|Ring of Scorn|133357|2|15|4|0|0|0|0|0|q86.66.2.10|spi=-3,sta=4
3739|Skull Ring|132501|2|20|4|0|0|0|0|0|q109.55.2.20|int=3,sta=3
3760|Band of the Undercity|133345|2|27|4|0|0|0|0|0|q118.55.2.19|spi=5,sta=3
4135|Bloodbone Band|133722|2|30|4|0|0|0|0|0|q148.121.2.30|spi=2,sta=7
4535|Ironforge Memorial Ring|133355|2|26|4|0|0|0|0|0|q160.161.1.25|spi=4,sta=5
4549|Seafire Band|133346|2|41|4|0|0|0|0|0|q164.33.0.35|agi=2,sta=10,str=2
4550|Coldwater Ring|133352|2|41|4|0|0|0|0|0|q164.33.0.35|int=3,spi=9
5313|Totemic Clan Ring|134413|2|20|4|0|0|0|0|0|q206.60.2.17|int=3,spi=3
5351|Bounty Hunter's Ring|133343|2|15|4|0|0|0|0|0|q220.60.2.11|agi=3,sta=1
5622|Clergy Ring|132522|2|17|4|0|0|0|0|0|q231.209.1.13|spi=3,sta=1
5743|Prismstone Ring|133353|2|35|4|0|0|0|0|0|o33.234.0|int=9
6321|Silverlaine's Family Seal|132518|3|21|4|0|0|0|0|0|d25.247.50|sta=2,str=5
6414|Seal of Sylvanas|133357|3|24|4|0|0|0|0|0|q249.25.2.18|ap=6,sta=8
6463|Deep Fathom Ring|133357|3|19|4|0|0|0|0|0|d196.253.33|sta=3
6669|Sacred Band|133354|2|20|4|0|0|0|0|0|q265.30.2.20|sp=2,spi=4
6678|Band of Elven Grace|132521|2|23|4|0|0|0|0|0|q268.30.1.17|spi=4,sta=3
6693|Agamaggan's Clutch|133722|3|30|4|0|0|0|0|0|d62.274.33|spi=6,sta=5
6743|Sustaining Ring|133350|2|20|4|0|0|0|0|0|q285.5.1.10|hp5=4,sta=4
6748|Monkey Ring|133356|2|27|4|0|0|0|0|0|q289.62.0.23|agi=5,spi=5
6749|Tiger Band|133355|2|27|4|0|0|0|0|0|q289.62.0.23|spi=5,str=5
6750|Snake Hoop|133348|2|27|4|0|0|0|0|0|q289.62.0.23|int=5,sp=6
6757|Jaina's Signet Ring|133347|2|33|4|0|0|0|0|0|q291.74.1.28|sta=7,str=3
6790|Ring of Calm|133344|2|30|4|0|0|0|0|0|q293.98.1.30|spi=7
7686|Ironspine's Eye|133346|3|30|4|0|0|0|0|0|d93.348.33|agi=9,str=4
9447|Electrocutioner Lagnut|134066|3|29|4|0|0|0|0|0|d370.372.33|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=7,sta=4
9461|Charged Gear|134063|3|31|4|0|0|0|0|0|d370.376.25|r_arcane=5,r_nature=5
9533|Masons Fraternity Ring|133345|3|44|4|0|0|0|0|0|q384.360.0.40|agi=14,sta=5
9538|Talvash's Gold Ring|133345|3|32|4|0|0|0|0|0|q386.161.1.28|def=3,sta=10
9588|Nogg's Gold Ring|133345|3|32|4|0|0|0|0|0|q387.287.2.28|def=3,sta=10
9622|Reedknot Ring|132522|2|30|4|0|0|0|0|0|q188.189.0.30|sp=7,sta=3
9642|Band of the Great Tortoise|133352|2|45|4|0|0|0|0|0|q401.400.0.40|barmor=120
9655|Seedtime Hoop|133354|2|45|4|0|0|0|0|0|q408.397.1.42|spi=10,str=4
10710|Dragonclaw Ring|133346|2|34|4|0|0|0|0|0|q439.440.0.32|hp5=5,sta=7
10739|Ring of Fortitude|133353|2|48|4|0|0|0|0|0|q441.442.1.45|spi=6,sta=10
10780|Mark of Hakkar|133347|2|46|4|0|0|0|0|0|d40.10.0|sta=9,str=6
10795|Drakeclaw Band|133346|3|49|4|0|0|0|0|0|d40.455.5|def=4
11118|Archaedic Stone|135241|3|43|4|0|0|0|0|0|d173.368.33|barmor=50
11669|Naglering|133347|3|54|4|0|0|0|0|0|d471.477.25|barmor=60,def=5,sta=10
11824|Cyclopean Band|133350|3|49|4|0|0|0|0|0|d471.476.25|int=7,sp=9,spi=4,sta=8,str=4
11862|White Bone Band|133722|2|48|4|0|0|0|0|0|q500.287.2.48|ap=24
11868|Choking Band|133357|2|48|4|0|0|0|0|0|q503.504.1.48|spi=13
11869|Sha'ni's Ring|133348|2|48|4|0|0|0|0|0|q505.504.2.48|spi=6,sta=10
11934|Emperor's Seal|133366|3|55|4|0|0|0|0|0|d471.480.20|r_arcane=6,r_frost=6
12038|Lagrave's Seal|133345|2|49|4|0|0|0|0|0|q526.471.2.48|int=7,sp=8,spi=7
12102|Ring of the Aristocrat|133357|2|50|4|0|0|0|0|0|q531.161.1.50|spi=6,sta=10
12344|Seal of Ascension|133343|3|57|4|0|0|0|0|0|q537.538.0.57|r_fire=10,r_frost=10,r_nature=10
12543|Songstone of Ironforge|133347|3|55|4|0|0|0|0|0|q542.471.1.50|int=7,sp=18
12544|Thrall's Resolve|133347|3|55|4|0|0|0|0|0|q543.471.2.48|barmor=150,sta=7,str=6
12545|Eye of Orgrimmar|133347|3|55|4|0|0|0|0|0|q543.471.2.48|int=7,sp=18
12548|Magni's Will|133347|3|55|4|0|0|0|0|0|q542.471.1.50|crit=1,sta=8,str=7
12926|Flaming Band|135926|3|56|4|0|0|0|0|0|d538.561.20|sp_fire=24
13098|Painweaver Band|133360|3|58|4|0|0|0|0|0|d538.548.25|ap=12,crit=1,sta=9
13178|Rosewine Circle|133364|3|55|4|0|0|0|0|0|d538.566.25|heal=24,mp5=6,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8
13217|Band of the Penitent|133372|2|56|4|0|0|0|0|0|q574.532.0.55|crit=1,hp5=6
13283|Magus Ring|135926|3|54|4|0|0|0|0|0|d538.578.33|hit=0.5,int=12,spi=7,sta=8
13345|Seal of Rivendare|133358|3|58|4|0|0|0|0|0|d532.583.14|int=17,sp=8
13373|Band of Flesh|133721|3|57|4|0|0|0|0|0|d532.585.14|agi=3,barmor=40,sta=16,str=6
13392|The Postmaster's Seal|133365|3|56|4|0|0|0|0|0|d532.590.17|int=3,sp=13,spi=12,sta=6
13475|Dalson Family Wedding Ring|133345|2|52|4|0|0|0|0|0|q597.559.0.52|sta=13
13812|Ring of the Dawn|133375|2|53|4|0|0|0|0|0|q605.576.0.53|sta=14
15467|Inventor's League Ring|133364|2|26|4|0|0|0|0|0|q636.281.2.24|spi=4,sta=4
15689|Trader's Ring|133369|2|30|4|0|0|0|0|0|q640.98.0.30|sta=8
15702|Chemist's Ring|133722|2|50|4|0|0|0|0|0|q644.48.2.48|int=10,spi=4,sta=4
15855|Ring of Protection|133368|3|55|4|0|0|0|0|0|q662.576.0.50|barmor=150,sta=9
16058|Fordring's Seal|133361|3|58|4|0|0|0|0|0|q628.559.0.52|heal=37,int=6,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=5
17001|Elemental Circle|133371|3|57|4|0|0|0|0|0|q696.532.2.56|r_fire=13,r_frost=13
17045|Blood of the Martyr|133367|3|56|4|0|0|0|0|0|q700.532.0.55|int=10,sp=12,sta=10
17692|Horn Ring|133344|2|20|4|0|0|0|0|0|q707.12.2.20|spi=2,sta=3
17694|Band of the Fist|133344|2|23|4|0|0|0|0|0|q708.5.2.17|agi=4,str=4
17713|Blackstone Ring|133359|3|49|4|0|0|0|0|0|d710.711.27|ap=20,hit=1,sta=6
17768|Woodseed Hoop|133360|2|44|4|0|0|0|0|0|q721.710.2.41;q721.710.1.41|int=10,sp=6
18022|Royal Seal of Alexis|133372|3|57|4|0|0|0|0|0|q696.532.2.56|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=10
18103|Band of Rumination|133358|3|58|4|0|0|0|0|0|d538.546.23|crit=1,mp5=5
18302|Band of Vigor|133362|3|53|4|0|0|0|0|0|d737.738.25|agi=7,spi=10,sta=7,str=8
18314|Ring of Demonic Guile|133373|3|54|4|0|0|0|0|0|d737.742.19|hit=1,int=10,mp5=4
18315|Ring of Demonic Potency|133370|3|54|4|0|0|0|0|0|d737.742.19|def=7,hp5=12,sta=10
18345|Murmuring Ring|133357|3|55|4|0|0|0|0|0|d737.743.33|int=13
18395|Emerald Flame Ring|133353|3|57|4|0|0|0|0|0|d737.751.19|heal=15,int=12,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=8,sta=7
18398|Tidal Loop|133352|3|60|4|0|0|0|0|0|q752.753.0.60|int=7,r_fire=15,spi=4,sta=4
18399|Ocean's Breeze|133370|3|60|4|0|0|0|0|0|q752.753.0.60|agi=7,r_fire=15,sta=4,str=4
18400|Ring of Living Stone|133361|2|54|4|0|0|0|0|0|q754.755.0.54|sta=9,str=10
18402|Glowing Crystal Ring|133363|2|54|4|0|0|0|0|0|q754.755.0.54|int=12,sta=5
18403|Dragonslayer's Signet|133369|4|60|4|0|0|0|0|0|q756.287.2.60;q757.74.1.60|crit=1,int=11,r_fire=6,sp=7,sta=11
18464|Gordok Nose Ring|133348|2|55|4|0|0|0|0|0|d737.762.12|sta=12,str=8
18500|Tarnished Elven Ring|133355|3|56|4|0|0|0|0|0|d737.772.0|agi=10,hit=1,r_arcane=10
18522|Band of the Ogre King|133374|3|58|4|0|0|0|0|0|d737.775.23|sta=13,str=14
18585|Band of Allegiance|133351|3|30|4|0|0|0|0|0|q777.189.2.30|sta=4,str=9
18586|Lonetree's Circle|133355|3|30|4|0|0|0|0|0|q777.189.2.30|int=6,spi=4,sta=6
18684|Dimly Opalescent Ring|133357|3|56|4|0|0|0|0|0|d580.619.4|int=7
18760|Necromantic Band|133351|3|58|4|0|0|0|0|0|d580.781.25|hp5=17,r_shadow=15
18813|Ring of Binding|133355|4|60|4|0|0|0|0|0|R701.702.25|barmor=40,def=6,exp=5,r_arcane=8,r_fire=8,r_frost=8,r_nature=8,r_shadow=8
19038|Ring of Subtlety|133345|2|43|4|0|0|0|0|0|q787.397.2.39|mp5=4
19302|Darkmoon Ring|133376|3|50|4|0|0|0|0|0|v814.79.0|hp5=14,sta=14
19325|Don Julio's Band|133377|4|55|4|0|0|0|0|0|v793.706.1;v794.117.1|ap=14,crit=1,hit=1,sta=10
19510|Legionnaire's Band|133363|3|58|4|0|0|0|0|0|v818.60.2;p0|agi=11,sta=8,str=12
19511|Legionnaire's Band|133363|3|48|4|0|0|0|0|0|v818.60.2;p0|agi=9,sta=6,str=10
19512|Legionnaire's Band|133363|3|38|4|0|0|0|0|0|v818.60.2;p0|agi=8,sta=5,str=8
19513|Legionnaire's Band|133363|3|28|4|0|0|0|0|0|v818.60.2;p0|agi=6,sta=4,str=6
19514|Protector's Band|133352|3|58|4|0|0|0|0|0|v819.12.1|agi=11,sta=8,str=12
19515|Protector's Band|133352|3|38|4|0|0|0|0|0|v819.12.1|agi=8,sta=5,str=8
19516|Protector's Band|133352|3|48|4|0|0|0|0|0|v819.12.1|agi=9,sta=6,str=10
19517|Protector's Band|133352|3|28|4|0|0|0|0|0|v819.12.1|agi=6,sta=4,str=6
19518|Advisor's Ring|133362|3|58|4|0|0|0|0|0|v818.60.2|mp5=4,sp=14,sta=8
19519|Advisor's Ring|133362|3|48|4|0|0|0|0|0|v818.60.2|mp5=4,sp=12,sta=6
19520|Advisor's Ring|133362|3|38|4|0|0|0|0|0|v818.60.2|mp5=3,sp=9,sta=5
19521|Advisor's Ring|133362|3|28|4|0|0|0|0|0|v818.60.2|mp5=2,sp=7,sta=4
19522|Lorekeeper's Ring|133370|3|58|4|0|0|0|0|0|v819.12.1|mp5=4,sp=14,sta=8
19523|Lorekeeper's Ring|133370|3|48|4|0|0|0|0|0|v819.12.1|mp5=4,sp=12,sta=6
19524|Lorekeeper's Ring|133370|3|38|4|0|0|0|0|0|v819.12.1|mp5=3,sp=9,sta=5
19525|Lorekeeper's Ring|133370|3|28|4|0|0|0|0|0|v819.12.1|mp5=2,sp=7,sta=4
20006|Circle of Hope|133374|3|50|4|0|0|0|0|0|q824.0.0.50|r_shadow=6,sp_holy=21
20426|Advisor's Ring|133362|3|18|4|0|0|0|0|0|v818.60.2|mp5=2,sp=5,sta=2
20429|Legionnaire's Band|133363|3|18|4|0|0|0|0|0|v818.60.2;p0|agi=4,sta=2,str=4
20431|Lorekeeper's Ring|133370|3|18|4|0|0|0|0|0|v819.12.1|mp5=2,sp=5,sta=2
20439|Protector's Band|133352|3|18|4|0|0|0|0|0|v819.12.1|agi=4,sta=2,str=4
20505|Chivalrous Signet|133385|3|50|4|0|0|0|0|0|q836.0.1.50|heal=18,int=7,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=7,str=7
21563|Don Rodrigo's Band|133376|4|60|4|0|0|0|0|0|v793.706.1;v794.117.1|crit=1,sta=6
22255|Magma Forged Band|133346|3|52|4|0|0|0|0|0|d471.522.0|agi=12,sta=7,str=7
22257|Bloodclot Band|133378|3|52|4|0|0|0|0|0|d471.482.30|heal=15,int=8,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=6,sta=8
22326|Amalgam's Band|133361|3|58|4|0|0|0|0|0|d580.857.20|crit=1,int=6,mp5=3,sta=5
22331|Band of the Steadfast Hero|133375|3|57|4|0|0|0|0|0|d580.857.20|def=7,sta=12,str=7
22334|Band of Mending|133347|3|57|4|0|0|0|0|0|d532.533.0|heal=31,int=7,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=6,sta=7
22339|Rune Band of Wizardry|133377|3|59|4|0|0|0|0|0|d538.856.25|hit=1,r_arcane=7,sp=13,sta=7
22433|Don Mauricio's Band of Domination|133358|3|58|4|0|0|0|0|0|d580.593.14|crit=1,sp=11,sta=10
260216|Ouroboros Ring|133382|3|57|4|0|0|0|0|0|q888.658.0.47|barmor=100,sta=13,str=7
260217|Eagle's Head Signet|514159|3|57|4|0|0|0|0|0|q888.658.0.47|agi=14,int=8,spi=7
260218|Malefactor's End|133408|3|57|4|0|0|0|0|0|q888.658.0.47|int=14,mp5=4,sta=6
260219|Engraved Band|1379209|3|57|4|0|0|0|0|0|q888.658.0.47|crit=0.5,spi=10,str=14
270081|Purified Ring|133343|3|39|4|0|0|0|0|0|q461.440.2.37;q462.440.1.39|int=12,sp=5
270109|Smotts' Pinky Ring|133354|2|45|4|0|0|0|0|0|q144.121.0.40|sp=4,sta=11
270119|Dark Iron Signet|133346|2|49|4|0|0|0|0|0|q526.471.2.48|ap=14,crit=0.5,sta=5
271670|Curl of Life|133354|2|28|4|0|0|0|0|0|q912.20.1.24|sp=5,sta=5
271908|Theramore Signet|133370|3|58|4|0|0|0|0|0|r922.6.1|ap=17,sta=16
271909|Theramore Signet|133370|3|48|4|0|0|0|0|0|r922.6.1|ap=15,sta=14
271910|Theramore Signet|133370|3|38|4|0|0|0|0|0|r922.6.1|ap=12,sta=11
271911|Theramore Signet|133370|3|28|4|0|0|0|0|0|r922.6.1|ap=9,sta=8
271913|Militant's Band|133370|3|58|4|0|0|0|0|0|r922.6.1|mp5=4,sta=16
271914|Militant's Band|133370|3|48|4|0|0|0|0|0|r922.6.1|mp5=3,sta=14
271915|Militant's Band|133370|3|38|4|0|0|0|0|0|r922.6.1|mp5=3,sta=11
271916|Militant's Band|133370|3|28|4|0|0|0|0|0|r922.6.1|mp5=2,sta=8
272064|Insurgent's Band|133362|3|58|4|0|0|0|0|0|v924.60.2;r923.6.2|ap=17,sta=16
272065|Insurgent's Band|133362|3|48|4|0|0|0|0|0|v924.60.2;r923.6.2|ap=15,sta=14
272066|Insurgent's Band|133362|3|38|4|0|0|0|0|0|v924.60.2;r923.6.2|ap=12,sta=11
272067|Insurgent's Band|133362|3|28|4|0|0|0|0|0|v924.60.2;r923.6.2|ap=9,sta=8
272068|Darkspear Signet|133370|3|58|4|0|0|0|0|0|v924.60.2;r923.6.2|mp5=4,sta=16
272069|Darkspear Signet|133370|3|48|4|0|0|0|0|0|v924.60.2;r923.6.2|mp5=3,sta=14
272070|Darkspear Signet|133370|3|38|4|0|0|0|0|0|v924.60.2;r923.6.2|mp5=3,sta=11
272071|Darkspear Signet|133370|3|28|4|0|0|0|0|0|v924.60.2;r923.6.2|mp5=2,sta=8
272406|Channeler's Ring|133366|3|60|4|0|0|0|0|0|v868.121.0|hit=1,int=14,sp=9
272407|Blessed Band of Light|133402|3|60|4|0|0|0|0|0|v868.121.0|heal=31,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=8,sta=10
272408|Cutthroat's Signet|133343|3|60|4|0|0|0|0|0|v868.121.0|agi=14,hit=1,sta=8
272409|Ring of Awareness|133343|3|60|4|0|0|0|0|0|v868.121.0|def=9,sta=10,str=8
273030|Ring of Power Regulation|133370|3|28|4|0|0|0|0|0|d914.933.0|mp5=3,sp=6
273031|Runemender's Seal|133370|3|27|4|0|0|0|0|0|d934.935.0|heal=9,int=6,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=6
273032|Bonebinder's Signet|133370|3|25|4|0|0|0|0|0|d934.936.0|barmor=40,spi=6,str=5
273800|Thomas's Ring|133364|2|53|4|0|0|0|0|0|q943.890.1.0|ap=20,spi=9
273806|Dark Horde Band|133357|3|21|4|0|0|0|0|0|d9.944.0|sp=6,sta=6
273839|Spiked Shell Band|133344|3|22|4|0|0|0|0|0|d5.308.0|sta=5
274078|Boar Signet|133368|2|27|4|0|0|0|0|0|q289.62.0.23|block=1,sta=5
274295|Band of Crimson Light|133367|3|37|4|0|0|0|0|0|d93.352.0|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
274614|Knucklebone Ring|133722|3|36|4|0|0|0|0|0|d915.961.0|sta=7
274642|Blood Ritual Ring|133367|3|43|4|0|0|0|0|0|d360.731.0|def=3,sta=13
274746|Sea Giant's Toe Ring|133344|2|30|4|0|0|0|0|0|r975.4.0|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
274754|Suspicious Spare Part|134066|3|40|4|0|0|0|0|0|v978.400.0;r977.6.0|sta=11,str=7
275000|Zarmok's Plated Signet|133359|3|40|4|0|0|0|0|0|d896.989.0|bv=11,hit=0.5,sta=9
275043|Bloodmaster's Ring|133367|3|40|4|0|0|0|0|0|q998.982.2.0|int=6,sp=9,sta=7
275044|Bloodsport Band|133346|3|40|4|0|0|0|0|0|q998.982.2.0|ap=22,hp5=5,sta=6
275045|Ogre Horn Ring|133722|3|40|4|0|0|0|0|0|q998.982.2.0|agi=3,def=3,sta=10,str=4
275685|Stormwind Intelligence Seal|133368|2|54|4|0|0|0|0|0|q1009.890.1.0|agi=9,heal=11,int=8,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
275738|Jereman's Bauble|133358|3|56|4|0|0|0|0|0|q1014.890.0.0|int=11,sp=15,spi=7
275740|Ring of Nature's Cycles|133353|3|56|4|0|0|0|0|0|q1013.890.0.0|heal=20,hp5=9,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=14
275831|Highfeather Bangle|133365|2|53|4|0|0|0|0|0|q1018.890.0.0|agi=12,int=5
275968|Initiate's Signet of Ferocity|133367|3|60|4|0|0|0|0|0|r1022.5.0|ap=20,hit=1,sta=10
275969|Initiate's Signet of Brilliance|133351|3|60|4|0|0|0|0|0|r1022.5.0|crit=1,sp=8,sta=6
275970|Initiate's Signet of Resolve|133353|3|60|4|0|0|0|0|0|r1022.5.0|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10,sta=10
275971|Initiate's Signet of Vigilance|133352|3|60|4|0|0|0|0|0|r1022.5.0|def=6,exp=10,sta=10
275972|Tracker's Signet of Ferocity|133367|3|60|4|0|0|0|0|0|r1022.6.0|ap=24,hit=1,sta=11
275973|Tracker's Signet of Brilliance|133351|3|60|4|0|0|0|0|0|r1022.6.0|crit=1,sp=10,sta=8
275974|Tracker's Signet of Resolve|133353|3|60|4|0|0|0|0|0|r1022.6.0|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=11,sta=10
275975|Tracker's Signet of Vigilance|133352|3|60|4|0|0|0|0|0|r1022.6.0|def=7,exp=10,sta=14
275976|Watcher's Signet of Ferocity|133367|4|60|4|0|0|0|0|0|r1022.7.0|ap=30,hit=1,sta=13
275977|Watcher's Signet of Brilliance|133351|4|60|4|0|0|0|0|0|r1022.7.0|crit=1,sp=15,sta=10
275979|Watcher's Signet of Resolve|133353|4|60|4|0|0|0|0|0|r1022.7.0|heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=13,sta=10
275980|Watcher's Signet of Vigilance|133352|4|60|4|0|0|0|0|0|r1022.7.0|def=8,exp=10,sta=16
275981|Warden's Signet of Ferocity|133367|4|60|4|0|0|0|0|0|r1022.8.0|ap=35,hit=1,sta=15
275982|Warden's Signet of Brilliance|133351|4|60|4|0|0|0|0|0|r1022.8.0|crit=1,sp=18,sta=13
275983|Warden's Signet of Resolve|133353|4|60|4|0|0|0|0|0|r1022.8.0|heal=39,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=15,sta=10
275984|Warden's Signet of Vigilance|133352|4|60|4|0|0|0|0|0|r1022.8.0|def=8,exp=10,sta=19
276073|Band of the Damned|133359|3|56|4|0|0|0|0|0|d580.618.0|int=11,sp=15,spi=6
276202|Disengagement Ring|133384|2|40|4|0|0|0|0|0|v1026.982.0;r1025.5.0|agi=8,spi=5
276333|Sawyer Family Seal|133369|2|52|4|0|0|0|0|0|q1028.890.2.0|bv=14,sta=9
276396|Ezra's Seal of Authenticity|133363|3|57|4|0|0|0|0|0|d532.1033.0|def=3,dodge=0.5,sta=12,str=9
276734|Wrex's Pinky Ring|133406|3|47|4|0|0|0|0|0|d1037.1038.0|agi=11,hp5=9,sta=9
276899|Knucklebound Thimble|133343|3|33|4|0|0|0|0|0|q1045.93.1.30|barmor=50,hp5=9,sta=8
277208|Determined Band|133345|2|40|4|0|0|0|0|0|q1052.98.0.0|ap=9,sta=8
277209|Ponderous Loop|133356|2|35|4|0|0|0|0|0|q1051.68.0.0|int=7,sta=4
277210|Pyrewood Signet Ring|133344|3|20|4|0|8|0|0|0|q1053.0.0.20|agi=4,hit=0.4,sta=4
278269|Basaltus' Seal|133379|4|60|4|0|0|0|0|0|R732.1070.0|bv=23,def=6,sta=15,str=9
278311|Ring of Last Light|133376|4|60|4|0|0|0|0|0|R732.1071.0|crit=1,hit=0.8,sta=10,str=12
278395|Band of the Bound Wyrm|133383|4|60|4|0|0|0|0|0|R732.894.0|hit=1.3,sp=15,sta=8
278426|Gloomrunner's Ring|133350|4|60|4|0|0|0|0|0|R732.1074.0|agi=13,hit=1.5,sta=13
278433|Loop of Lingering Echoes|133381|4|60|4|0|0|0|0|0|R732.1075.0|ap=38,crit=1,int=9
278498|Astraea's Promise|133373|4|60|4|0|0|0|0|0|R732.1070.0|heal=40,int=11,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=14,sta=10
278506|Ring of Root and Star|134413|4|60|4|0|0|0|0|0|R732.1077.0|def=4,exp=11,sta=15,str=7
278519|Votive Ring|133398|4|60|4|0|0|0|0|0|R732.733.0|heal=33,int=10,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=11,sta=10
278547|Nighthunt Signet|133370|4|60|4|0|0|0|0|0|R732.734.0|agi=9,int=8,sp=14,sta=10,str=9
278921|Ring of Violet Diamonds|133351|4|60|4|0|0|0|0|0|R735.1082.0|exp=10,int=10,sp=19,str=11
278927|Purified Loop|133371|4|60|4|0|0|0|0|0|R735.1084.0|def=6,int=8,sp_holy=23,sta=13
278945|The Uncertain Circle|133363|4|60|4|0|0|0|0|0|R735.1085.0|agi=20,exp=9,sta=12
278981|Signet of Darkhallow|133358|4|60|4|0|0|0|0|0|R735.899.0|hit=1.2,int=9,sp=16,sta=9
279499|Paradox Band|133352|4|60|4|0|0|0|0|0|R735.1085.0|sp_arcane=37,sta=10
279512|Ring of Feral Hunger|133366|4|60|4|0|0|0|0|0|R735.10.0|int=10,sp=13,sta=12,str=13
279518|Nordrassil's Ward|133406|4|60|4|0|0|0|0|0|R732.10.0|barmor=80,def=8,sta=18,str=8
279845|Solid Gold Band|133345|2|31|4|0|0|0|0|0|q1097.0.2.24|heal=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=5
279867|Slain Baron's Signet|133361|2|18|4|0|0|0|0|0|q1102.0.1.16;q1103.0.2.15|def=1,sta=3
280015|Venomvessel Ring|133383|3|58|4|0|0|0|0|0|d1122.1129.0|hit=1.1,spi=9,sta=11
280212|Band of Fallen Ambition|133427|4|60|4|0|0|0|0|0|R732.1078.0|agi=14,hit=1.6,str=16
280213|Darkened Apotheosis Signet|133387|4|60|4|0|0|0|0|0|R732.1078.0|heal=40,int=9,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,sta=10
281288|Shen'dorei Signet|133375|2|52|4|0|0|0|0|0|q1155.576.1.0;q1156.576.2.0|int=7,sta=7,str=7
281320|Rune-Etched Ring|133357|3|27|4|0|0|0|0|0|q1162.20.1.0|sta=10
281634|Field Researcher's Loop|133344|3|30|4|0|0|0|0|0|q1048.0.0.0|agi=7,sta=7
281635|Philanthropist's Ring|133356|3|30|4|0|0|0|0|0|q1048.0.0.0|int=5,sp=10
282026|Unyielding Battle Signet|133358|2|53|4|0|0|0|0|0|o431.1190.0|spi=3,sta=12,str=3
282080|Flame Seared Signet|133346|2|52|4|0|0|0|0|0|o504.1197.0|sp=6,sta=8
282705|Ruul's Secondstone|133351|3|36|4|0|0|0|0|0|o33.1216.0|sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=9
284041|Ironback Signet|133359|2|48|4|0|0|0|0|0|o404.1222.0|def=4,sta=10
284079|High Clerist's Seal|133359|3|60|4|0|0|0|0|0|o559.1234.0|heal=16,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=14,sta=11
284102|Signet of the Soulless Rider|133359|3|57|4|0|0|0|0|0|o576.1240.0|hit=0.5,spi=9,str=14
284253|Eternally Frozen Band|133370|3|57|4|0|0|0|0|0|o555.1255.0|r_frost=15,sp_frost=16
284282|Queen Guard's Royal Seal|133351|3|45|4|0|0|0|0|0|o753.1262.0|agi=8,sta=6,str=11
284715|First Mate Band|133343|3|17|4|0|0|0|0|0|d3.192.0|sta=5,str=4
285190|Wyvern Heart Band|133367|3|29|4|0|0|0|0|0|o281.1290.0|agi=5,ap=15,sta=5
285330|Signet of the Zhevra|133345|3|18|4|0|0|0|0|0|o60.1293.0|agi=6,spi=2
286428|Band of Bossman|133375|3|40|4|0|0|0|0|0|d896.1305.0|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=5,sta=6
286554|Warleader's Signet|133358|3|42|4|0|0|0|0|0|o400.1308.0|sta=6,str=12
286597|Calm Air Band|133370|2|55|4|0|0|0|0|0|o841.1315.0|heal=19,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11
286651|Flamestarter's Signet|133346|3|35|4|0|0|0|0|0|d915.1327.0|int=10,sp_fire=9
287043|Predaceous Band|133356|3|55|4|0|0|0|0|0|d1122.584.0|sta=14
]==]
ns.LOOT[12] = [==[
744|Thunderbrew's Boot Flask|132788|2|40|4|0|0|0|0|0|q1.2.1.40|spi=8
1404|Tidal Charm|134414|2|37|4|0|0|0|0|0|o33.34.45|
1490|Guardian Talisman|133438|2|45|4|0|0|0|0|0|q39.40.2.38;q41.40.1.41|sta=9
2820|Nifty Stopwatch|134376|2|45|4|0|0|0|0|0|q67.68.0.35|
3456|Dog Whistle|132161|3|30|4|0|0|0|0|0|d93.94.33|r_shadow=5
4130|Smotts' Compass|134377|2|45|4|0|0|0|0|0|q144.121.0.40|dodge=1
4381|Minor Recombobulator|133001|2|23|4|0|0|0|0|0|c153.140|
7506|Gnomish Universal Remote|134376|2|20|4|0|0|0|0|0|c153.125|
7734|Six Demon Bag|133622|3|46|4|0|0|0|0|0|w|
10418|Glimmering Mithril Insignia|133435|2|45|4|0|0|0|0|0|q423.0.0.40|barmor=100
10455|Chained Essence of Eranikus|135229|2|55|4|0|0|0|0|0|q424.40.0.48|
10659|Shard of the Splithooves|134095|2|52|4|0|0|0|0|0|q430.431.0.45|hp5=6,mp5=6
10779|Demon's Blood|136168|2|55|4|0|0|0|0|0|q453.431.0.45|def=4,hp5=11,r_shadow=15
11122|Carrot on a Stick|134010|2|45|4|0|0|0|0|0|q377.360.0.40|
11810|Force of Will|133276|3|55|4|0|0|0|0|0|d471.493.20|def=4
11811|Smoking Heart of the Mountain|134084|3|50|4|0|0|0|0|0|c494.265|r_fire=7,r_frost=7,r_nature=7,r_shadow=7
11815|Hand of Justice|133434|3|55|4|0|0|0|0|0|d471.480.20|ap=12
11819|Second Wind|133439|3|54|4|0|0|0|0|0|d471.477.25|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5
11832|Burst of Knowledge|133282|3|53|4|0|0|0|0|0|d471.492.25|mp5=8
11905|Linken's Boomerang|135646|2|51|4|0|0|0|0|0|q515.512.0.47|
12065|Ward of the Elements|133435|2|55|4|0|0|0|0|0|q529.471.1.50|r_arcane=7,r_fire=7,r_frost=7,r_nature=7,r_shadow=7
12930|Briarwood Reed|134413|3|55|4|0|0|0|0|0|d538.549.33|sp=15
13164|Heart of the Scale|134084|3|56|4|0|0|0|0|0|d538.563.14|
13171|Smokey's Lighter|135825|2|56|4|0|0|0|0|0|q565.532.0.55|
13209|Seal of the Dawn|133612|3|56|4|0|0|0|0|0|q572.532.0.55|
13213|Smolderweb's Eye|134120|3|55|4|0|0|0|0|0|d538.568.25|hit=1,r_nature=5
13382|Cannonball Runner|133712|3|56|4|0|0|0|0|0|d532.588.10|hit=0.5
13503|Alchemist's Stone|134334|2|45|4|0|0|0|0|0|c599.300|spi=4
13515|Ramstein's Lightning Bolts|134068|3|57|4|0|0|0|0|0|d532.585.14|
13544|Spectral Essence|134337|2|55|4|0|0|0|0|0|q603.580.0.55|
13965|Blackhand's Breadth|133604|3|58|4|0|0|0|0|0|q608.538.2.55;q609.538.1.55|crit=1
13966|Mark of Tyranny|133442|3|58|4|0|0|0|0|0|q608.538.2.55;q609.538.1.55|dodge=1
13968|Eye of the Beast|133441|3|58|4|0|0|0|0|0|q608.538.2.55;q609.538.1.55|scrit=1
14022|Barov Peasant Caller|133706|3|57|4|0|0|0|0|0|q611.559.2.52|
14023|Barov Peasant Caller|133706|3|57|4|0|0|0|0|0|q611.559.1.52|
15867|Prismcharm|134139|2|55|4|0|0|0|0|0|q566.538.0.55|
15873|Ragged John's Neverending Cup|132790|3|55|4|0|0|0|0|0|q669.538.0.55|
16022|Arcanite Dragonling|134153|3|50|4|0|0|0|0|0|c153.300|
17064|Shard of the Scale|134317|4|60|4|0|0|0|0|0|R701.702.8|mp5=8
17690|Frostwolf Insignia Rank 1|133283|2|55|4|0|0|0|0|0|q705.706.2.51;p0|r_frost=5
17691|Stormpike Insignia Rank 1|133429|2|55|4|0|0|0|0|0|q705.706.1.51;p0|r_frost=5
17744|Heart of Noxxion|134125|3|46|4|0|0|0|0|0|d710.717.33|r_nature=12
17759|Mark of Resolution|133440|2|55|4|0|0|0|0|0|q720.559.2.50;q720.559.1.50|
17774|Mark of the Chosen|133441|2|43|4|0|0|0|0|0|q723.710.0.39|
17900|Stormpike Insignia Rank 2|133429|2|55|4|0|0|0|0|0|q725.706.1.51;p0|hp5=9,r_frost=5
17901|Stormpike Insignia Rank 3|133430|2|55|4|0|0|0|0|0|q726.706.1.51;p0|dodge=1,hp5=9,r_frost=5
17902|Stormpike Insignia Rank 4|133431|3|55|4|0|0|0|0|0|q727.706.1.51;p0|dodge=1,hp5=18,r_frost=8
17903|Stormpike Insignia Rank 5|133432|3|55|4|0|0|0|0|0|q728.706.1.51;p0|dodge=1,hp5=25,r_frost=10
17904|Stormpike Insignia Rank 6|133433|4|55|4|0|0|0|0|0|q729.706.1.51;p0|dodge=2,hp5=30,r_frost=10
17905|Frostwolf Insignia Rank 2|133283|2|55|4|0|0|0|0|0|q725.706.2.51;p0|hp5=9,r_frost=5
17906|Frostwolf Insignia Rank 3|133284|2|55|4|0|0|0|0|0|q730.706.2.51;p0|dodge=1,hp5=9,r_frost=5
17907|Frostwolf Insignia Rank 4|133285|3|55|4|0|0|0|0|0|q727.706.2.51;p0|dodge=1,hp5=18,r_frost=8
17908|Frostwolf Insignia Rank 5|133286|3|55|4|0|0|0|0|0|q728.706.2.51;p0|dodge=1,hp5=25,r_frost=10
17909|Frostwolf Insignia Rank 6|133287|4|55|4|0|0|0|0|0|q729.706.2.51;p0|dodge=2,hp5=30,r_frost=10
18354|Pimgib's Collar|133280|3|55|4|0|31488|0|0|0|d737.748.14|sp_fire=14
18370|Vigilance Charm|134458|3|57|4|0|0|0|0|0|d737.750.19|str=10
18371|Mindtap Talisman|132489|3|56|4|0|0|0|0|0|d737.746.20|mp5=6
18406|Onyxia Blood Talisman|136168|4|60|4|0|0|0|0|0|q756.287.2.60;q757.74.1.60|def=8,hp5=12,parry=1,r_fire=25
18465|Royal Seal of Eldre'Thalas|133443|3|57|4|0|8|0|0|0|q763.737.0.54|hit=1,r_nature=15
18466|Royal Seal of Eldre'Thalas|133443|3|57|4|0|1|0|0|0|q764.737.0.54|bv=30,r_nature=15
18467|Royal Seal of Eldre'Thalas|133443|3|57|4|0|256|0|0|0|q765.737.0.54|r_nature=15,sp=18
18468|Royal Seal of Eldre'Thalas|133443|3|57|4|0|128|0|0|0|q766.737.0.54|mp5=4,r_nature=15,sp_arcane=21
18469|Royal Seal of Eldre'Thalas|133443|3|57|4|0|16|0|0|0|q767.737.0.54|heal=22,r_nature=15,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=16
18470|Royal Seal of Eldre'Thalas|133443|3|57|4|0|1024|0|0|0|q768.737.0.54|heal=22,r_nature=15,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=16
18471|Royal Seal of Eldre'Thalas|133443|3|57|4|0|64|0|0|0|q769.737.0.54|r_nature=15,sp=18
18472|Royal Seal of Eldre'Thalas|133443|3|57|4|0|2|0|0|0|q770.737.0.54|heal=22,mp5=9,r_nature=15,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
18473|Royal Seal of Eldre'Thalas|133443|3|57|4|0|4|0|0|0|q771.737.0.54|agi=10,r_nature=15
18537|Counterattack Lodestone|135228|3|58|4|0|0|0|0|0|d737.772.0|ap=30
18637|Major Recombobulator|133867|2|50|4|0|0|0|0|0|c153.275|
18706|Arena Master|133608|2|35|4|0|0|0|0|0|o121.779.0|sta=7
18834|Insignia of the Horde|133453|3|1|4|0|1|0|0|0|p6|
18845|Insignia of the Horde|133453|3|1|4|0|64|0|0|0|p6|
18846|Insignia of the Horde|133453|3|1|4|0|4|0|0|0|p6|
18849|Insignia of the Horde|133453|3|1|4|0|8|0|0|0|p6|
18850|Insignia of the Horde|133453|3|1|4|0|128|0|0|0|p6|
18851|Insignia of the Horde|133453|3|1|4|0|16|0|0|0|p6|
18852|Insignia of the Horde|133453|3|1|4|0|256|0|0|0|p6|
18853|Insignia of the Horde|133453|3|1|4|0|1024|0|0|0|p6|
18854|Insignia of the Alliance|133452|3|1|4|0|1|0|0|0|p6|
18856|Insignia of the Alliance|133452|3|1|4|0|4|0|0|0|p6|
18857|Insignia of the Alliance|133452|3|1|4|0|8|0|0|0|p6|
18858|Insignia of the Alliance|133452|3|1|4|0|256|0|0|0|p6|
18859|Insignia of the Alliance|133452|3|1|4|0|128|0|0|0|p6|
18862|Insignia of the Alliance|133452|3|1|4|0|16|0|0|0|p6|
18863|Insignia of the Alliance|133452|3|1|4|0|1024|0|0|0|p6|
18864|Insignia of the Alliance|133452|3|1|4|0|2|0|0|0|p6|
18951|Evonice's Landin' Pilla|133612|2|45|4|0|0|0|0|0|q784.442.0.45|spi=10
19024|Arena Grand Master|133599|3|50|4|0|0|0|0|0|q786.121.0.1|dodge=1
19120|Rune of the Guard Captain|134420|2|46|4|0|0|0|0|0|q803.404.2.46|ap=14,hit=0.7
19141|Luffa|132911|2|45|4|0|0|0|0|0|q809.442.0.45|
19287|Darkmoon Card: Heroism|134488|4|60|4|0|0|0|0|0|q810.0.0.1|
19288|Darkmoon Card: Blue Dragon|134484|4|60|4|0|0|0|0|0|q811.0.0.1|
19289|Darkmoon Card: Maelstrom|134491|4|60|4|0|0|0|0|0|q812.0.0.1|
19290|Darkmoon Card: Twisting Nether|134495|4|60|4|0|0|0|0|0|q813.0.0.1|
19812|Rune of the Dawn|134419|3|56|4|0|0|0|0|0|q572.532.0.55|
19979|Hook of the Master Angler|136245|3|60|4|0|0|0|0|0|q821.0.0.60|
19990|Blessed Prayer Beads|133298|3|50|4|0|16|0|0|0|q824.0.0.50|heal=11,r_shadow=7,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
19991|Devilsaur Eye|133884|3|50|4|0|4|0|0|0|q825.0.0.50|ap=16
19992|Devilsaur Tooth|133724|3|50|4|0|4|0|0|0|q825.0.0.50|agi=7
20036|Fire Ruby|134085|3|50|4|0|128|0|0|0|q826.0.0.50|sp_fire=14
20071|Talisman of Arathor|133438|3|58|4|0|0|0|0|0|v828.33.1;r827.5.1|sta=12
20072|Defiler's Talisman|133438|3|58|4|0|0|0|0|0|v830.33.2;r829.5.2;p0|sta=12
20130|Diamond Flask|132788|3|50|4|0|1|0|0|0|q832.0.0.50|
20503|Enamored Water Spirit|135463|3|50|4|0|64|0|0|0|q835.0.2.50|mp5=4,r_frost=15
20512|Sanctified Orb|134123|3|50|4|0|2|0|0|0|q836.0.1.50|sp=15
20534|Abyss Shard|134072|3|50|4|0|256|0|0|0|q837.0.0.50|r_shadow=10,sp=12
21115|Defiler's Talisman|133438|3|48|4|0|0|0|0|0|v830.33.2;r829.5.2;p0|sta=10
21116|Defiler's Talisman|133438|3|38|4|0|0|0|0|0|v830.33.2;r829.5.2;p0|sta=8
21117|Talisman of Arathor|133438|3|48|4|0|0|0|0|0|v828.33.1;r827.5.1|sta=10
21118|Talisman of Arathor|133438|3|38|4|0|0|0|0|0|v828.33.1;r827.5.1|sta=8
21119|Talisman of Arathor|133438|3|28|4|0|0|0|0|0|v828.33.1;r827.5.1|sta=6
21120|Defiler's Talisman|133438|3|28|4|0|0|0|0|0|v830.33.2;r829.5.2;p0|sta=6
21326|Defender of the Timbermaw|134227|4|57|4|0|0|0|0|0|q851.658.0.45;r850.8.0|
21565|Rune of Perfection|134418|3|40|4|0|0|0|0|0|v819.12.1;v818.60.2|sta=8
21566|Rune of Perfection|134418|3|20|4|0|0|0|0|0|v819.12.1;v818.60.2|sta=4
21567|Rune of Duty|134415|3|40|4|0|0|0|0|0|v819.12.1;v818.60.2|r_arcane=10,r_fire=10,r_frost=10,r_nature=10,r_shadow=10,sta=8
21568|Rune of Duty|134415|3|20|4|0|0|0|0|0|v819.12.1;v818.60.2|r_arcane=6,r_fire=6,r_frost=6,r_nature=6,r_shadow=6,sta=4
22268|Draconic Infused Emblem|133442|3|58|4|0|0|0|0|0|d538.548.25|r_fire=15
22321|Heart of Wyrmthalak|134084|3|56|4|0|0|0|0|0|d538.563.14|r_fire=13
209611|Insignia of the Alliance|133452|3|1|4|0|4|0|0|0|p0|
209612|Insignia of the Alliance|133452|3|1|4|0|8|0|0|0|p0|
209613|Insignia of the Alliance|133452|3|1|4|0|16|0|0|0|p0|
209614|Insignia of the Alliance|133452|3|1|4|0|2|0|0|0|p0|
209615|Insignia of the Alliance|133452|3|1|4|0|256|0|0|0|p0|
209616|Insignia of the Alliance|133452|3|1|4|0|1|0|0|0|p0|
209617|Insignia of the Alliance|133452|3|1|4|0|1024|0|0|0|p0|
209618|Insignia of the Alliance|133452|3|1|4|0|128|0|0|0|p0|
209619|Insignia of the Horde|133453|3|1|4|0|1|0|0|0|p0|
209620|Insignia of the Horde|133453|3|1|4|0|256|0|0|0|p0|
209621|Insignia of the Horde|133453|3|1|4|0|16|0|0|0|p0|
209622|Insignia of the Horde|133453|3|1|4|0|8|0|0|0|p0|
209623|Insignia of the Horde|133453|3|1|4|0|128|0|0|0|p0|
209624|Insignia of the Horde|133453|3|1|4|0|1024|0|0|0|p0|
209625|Insignia of the Horde|133453|3|1|4|0|64|0|0|0|p0|
209626|Insignia of the Horde|133453|3|1|4|0|4|0|0|0|p0|
219345|Infernal Lasso|136091|3|50|4|0|0|0|0|0|q863.431.0.0|sp=8
249469|Frozen Heart of the Mountain|134131|3|50|4|0|0|0|0|0|c494.0|hit=0.9,r_fire=7,r_frost=7,r_nature=7,r_shadow=7
249470|Molten Heart of the Mountain|134128|3|50|4|0|0|0|0|0|c494.0|r_fire=7,r_frost=7,r_nature=7,r_shadow=7
249473|Dormant Heart of the Mountain|134094|3|50|4|0|0|0|0|0|c494.0|r_fire=7,r_frost=7,r_nature=7,r_shadow=7
260205|Highborne Research Tablet|134464|2|50|4|0|0|0|0|0|q884.753.1.0|
260308|Hyjal Postal Clasp|959837|2|53|4|0|0|0|0|0|q889.890.0.0|r_frost=10,r_nature=10
260819|EZ-Thro Field Transporter: Gadgetzan|133860|2|55|4|0|0|0|0|0|c153.0|
260820|SAF-T Emergency Ripper: Everlook|133859|2|55|4|0|0|0|0|0|c153.0|
260821|EZ and SAF Field Transporter: Mt. Hyjal|133868|2|60|4|0|0|0|0|0|c153.0|
260824|Gnomish Poultryizer|133864|3|60|4|0|0|0|0|0|c153.0|
268873|Defender of the Barkskin|134228|4|55|4|0|0|0|0|0|v898.890.0|
269741|Scented Runewood Brooch|463480|2|53|4|0|0|0|0|0|q900.890.0.0|
270225|Jewel of the Guard Captain|134891|2|46|4|0|0|0|0|0|q803.404.2.46|crit=0.5,sp=8
270226|Golden Banana|133980|2|45|4|0|0|0|0|0|q132.121.0.45|
270275|Cleansed Vilebranch Medallion|133792|2|46|4|0|0|0|0|0|q407.404.1.40|ap=14,hit=0.7
270276|Cleansed Vilebranch Icon|133791|2|46|4|0|0|0|0|0|q407.404.1.40|crit=0.5,sp=8
271903|Enriched Seal|134419|3|48|4|0|0|0|0|0|r922.5.1|mp5=5,sta=10
271904|Volunteer's Lucky Seal|134421|3|33|4|0|0|0|0|0|r922.5.1|r_arcane=8,r_fire=8,r_frost=8,r_nature=8,r_shadow=8,sta=7
271905|Enriched Seal|134419|3|33|4|0|0|0|0|0|r922.5.1|mp5=3,sta=7
271906|Volunteer's Lucky Seal|134421|3|48|4|0|0|0|0|0|r922.5.1|r_arcane=12,r_fire=12,r_frost=12,r_nature=12,r_shadow=12,sta=10
272059|Darkspear Voodoo Seal|134419|3|33|4|0|0|0|0|0|v924.60.2;r923.5.2|mp5=3,sta=7
272060|Relentless Raider's Seal|134421|3|48|4|0|0|0|0|0|v924.60.2;r923.5.2|r_arcane=12,r_fire=12,r_frost=12,r_nature=12,r_shadow=12,sta=10
272061|Darkspear Voodoo Seal|134419|3|48|4|0|0|0|0|0|v924.60.2;r923.5.2|mp5=5,sta=10
272062|Relentless Raider's Seal|134421|3|33|4|0|0|0|0|0|v924.60.2;r923.5.2|r_arcane=8,r_fire=8,r_frost=8,r_nature=8,r_shadow=8,sta=7
272437|Adaptive Combat Assistant|3610508|3|60|4|0|0|0|0|0|v868.121.0|exp=11
272438|Weakness Analyzer|321487|3|60|4|0|0|0|0|0|v868.121.0|sp=18
272439|Serenity Field|465877|3|60|4|0|0|0|0|0|v868.121.0|heal=21,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
272440|Defender's Grip Stabilizer|4620673|3|60|4|0|0|0|0|0|v868.121.0|def=13
273298|Lookie's Spyglass|134440|3|18|4|0|0|0|0|0|d3.194.0|spi=1
273643|Worgenbane Talisman|133439|3|21|4|0|0|0|0|0|d25.82.0|mp5=2
273840|Cursed Murloc Eye|136155|3|24|4|0|0|0|0|0|d5.307.0|
274152|Roogug's Severed Head|134172|3|25|4|0|0|0|0|0|d62.876.0|spi=6
274386|Toy Soldier|133070|2|53|4|0|0|0|0|0|q951.890.0.0|hp5=16
274444|Greater Insignia of the Horde|133453|3|1|4|0|0|0|0|0|v953.954.2|
274445|Greater Insignia of the Alliance|133452|3|1|4|0|0|0|0|0|v955.956.0|
274615|Heart of the Primeval|132852|3|35|4|0|0|0|0|0|d915.963.0|r_frost=18
274641|Theka's Last Breath|134457|3|42|4|0|0|0|0|0|d360.964.0|mp5=6
274648|The Desert Rose|134128|3|42|4|0|0|0|0|0|d360.966.0|
274759|Everlook Pathcarver|133874|3|50|4|0|0|0|0|0|v980.555.0;r979.6.0|r_nature=20
274760|Everlook Delivery Bot|133861|3|50|4|0|0|0|0|0|v980.555.0;r979.6.0|r_frost=20
274761|Parachute-Priest Pager|133863|3|50|4|0|0|0|0|0|v980.555.0;r979.6.0|r_shadow=20
275009|Emblem of Slamming|133793|3|42|4|0|0|0|0|0|d896.992.0|ap=14
275347|Lichbane|133439|2|54|4|0|0|0|0|0|q1001.890.1.0;q1001.890.2.0|r_arcane=4,r_fire=4,r_frost=4,r_nature=4,r_shadow=4
276337|Thaelemaches' Talisman|133442|2|54|4|0|0|0|0|0|q1030.890.0.0|ap=18,r_fire=6,r_shadow=6
276743|Fingerbreaker Stamp|133597|3|48|4|0|0|0|0|0|d1037.1041.0|def=6
276744|Zarla's Snack Pouch|133627|3|50|4|0|0|0|0|0|d1037.1042.0|r_nature=13,sp=11
277556|Razza's Heart|134339|2|55|4|0|0|0|0|0|o397.1062.0|r_nature=15
277557|Skarr's Broken Gauntlet|134518|2|55|4|0|0|0|0|0|o397.1063.0|r_fire=15
277558|Mushgog's Crown of Thorns|136104|2|55|4|0|0|0|0|0|o397.1064.0|r_shadow=15
277559|Shen'dralar Relic|134902|3|55|4|0|0|0|0|0|q1065.1066.0.0|r_arcane=7,r_fire=7,r_frost=7,r_nature=7,r_shadow=7,sta=9
277844|Mirage Mirror|458243|2|35|4|0|0|0|0|0|q1067.68.0.0|
278208|Seed of Eternity|464030|4|60|4|0|0|0|0|0|R732.733.0|def=10,sta=10
278304|Prism of Duality|236151|4|60|4|0|0|0|0|0|R732.1071.0|hit=1.2
278419|Old Gloomlurker Eye|132848|4|60|4|0|0|0|0|0|R732.1074.0|r_nature=15
278476|Bark of the Scale|134217|4|60|4|0|0|0|0|0|R732.894.0|r_nature=15
278487|Wild God's Favor|1045105|4|60|4|0|0|0|0|0|R732.1078.0|r_nature=20
278939|The Hanging Thread|136113|4|60|4|0|0|0|0|0|R735.1083.0|ap=30,r_shadow=15,sta=10
278975|Inverted Stopwatch|134377|4|60|4|0|0|0|0|0|R735.1085.0|haste=15
278990|Left Tusk of Umbrinoth|237378|4|60|4|0|0|0|0|0|R735.1081.0|hit=1.1
280032|Bolt's Charged Eyeball|133884|3|58|4|0|0|0|0|0|d1122.1135.0|
280060|Lucky Shovelnose Tuft|132184|3|55|4|0|0|0|0|0|d658.1137.0|spi=11,str=11
280065|Behemoth Bones|133718|3|56|4|0|0|0|0|0|d658.1139.0|ap=34
280071|Flamebreak Talisman|134396|3|56|4|0|0|0|0|0|d658.1141.0|r_fire=17
280074|Scalding Flamehoof|134060|3|57|4|0|0|0|0|0|d658.1142.0|agi=4,int=4,spi=4,sta=4,str=4
280573|Right Tusk of Umbrinoth|134229|4|60|4|0|0|0|0|0|R735.1081.0|exp=11
280766|Satchel of Potions|133633|2|28|4|0|0|0|0|0|q1150.287.2.24|
282778|Mark of the Red Flight|134317|3|41|4|0|0|0|0|0|o117.1219.0|
284231|Sayaad Charm|136129|3|58|4|0|0|0|0|0|o555.1254.0|r_shadow=20
286556|Winds of Tanaris|796638|3|48|4|0|0|0|0|0|o400.1309.0|ap=16,r_nature=12
286646|Gill's Gills|133966|3|35|4|0|0|0|0|0|d915.1326.0|ap=12,r_frost=10
291869|Wild God's Blessing|666950|4|60|4|0|0|0|0|0|R732.1078.0|r_nature=20
]==]
ns.LOOT[13] = [==[
1292|Butcher's Cleaver|132417|3|20|2|0|0|0|16.18|1.7|d25.26.33|agi=2,str=5
1937|Buzz Saw|135325|3|18|2|7|0|0|15.22|2.3|d3.45.10|agi=3,sta=3
2074|Solid Shortblade|135324|2|14|2|7|0|0|9.4|2.5|q53.3.1.14|sta=1,str=1
2089|Scrimshaw Dagger|135637|2|14|2|15|0|0|9.72|1.8|q53.3.1.14|sta=2
2218|Craftsman's Dagger|135641|2|8|2|15|0|0|6.76|1.7|q7.8.1.8|agi=1
2908|Thornblade|135651|2|16|2|15|0|0|10.0|1.6|q70.36.1.16|agi=3
2941|Prison Shank|135654|3|23|2|15|0|0|17.78|1.8|d9.75.33|agi=6,sta=2
2942|Iron Knuckles|132938|3|23|2|13|0|0|17.65|1.7|d9.75.33|
3572|Daryl's Shortsword|135274|2|12|2|7|0|0|8.7|2.3|q107.36.1.11|agi=2
3581|Serrated Knife|135637|2|13|2|15|0|0|9.06|1.6|q95.66.2.12|agi=1,sta=1
4947|Jagged Dagger|135638|2|6|2|15|0|0|6.0|1.5|q177.178.2.4|str=1
4974|Compact Fighting Knife|135641|2|7|2|15|0|0|6.33|1.5|q179.79.2.5|agi=1
4987|Dwarf Captain's Sword|135326|2|40|2|7|0|0|26.6|2.5|q187.68.1.35|sta=9
5191|Cruel Barb|135325|3|19|2|7|0|0|15.54|2.8|d3.191.20|ap=12
5192|Thief's Blade|135325|3|17|2|7|0|0|14.41|1.7|d3.192.40|agi=4
5196|Smite's Reaver|132416|3|17|2|0|0|0|13.95|1.9|d3.192.40|spi=3,str=3
5197|Cookie's Tenderizer|132906|3|16|2|4|0|0|13.93|2.8|d3.194.65|spi=4
5279|Harpy Skinner|135650|2|15|2|15|0|0|9.64|1.4|q202.60.2.12|agi=3
5321|Elegant Shortsword|135276|2|15|2|7|0|0|10.0|2.0|q202.60.2.12|sta=3
5627|Relic Blade|135641|2|15|2|15|0|0|10.0|1.8|q233.209.1.15|sta=3
6220|Meteor Shard|135661|3|23|2|15|0|0|17.78|1.8|d25.245.33|r_fire=3
6448|Tail Spike|135646|3|17|2|15|0|0|13.89|1.8|d196.251.50|agi=3,str=3
6472|Stinging Viper|135472|3|19|2|4|0|0|15.54|2.8|d196.254.50|
6633|Butcher's Slicer|135314|3|18|2|7|0|0|15.0|2.9|d25.26.33|ap=6,sta=3
6681|Thornspike|135646|3|27|2|15|0|0|20.59|1.7|d62.270.100|
6692|Pronged Reaver|132409|3|30|2|0|0|0|22.92|2.4|d62.274.33|spi=5,str=5
6802|Sword of Omen|135317|3|39|2|7|0|0|29.74|1.9|q298.93.2.33|agi=3,sta=4,str=9
6829|Sword of Serenity|135328|3|39|2|7|0|0|30.0|2.2|q302.93.1.34|spi=4,sta=9
6831|Black Menace|135311|3|39|2|15|0|0|29.67|1.5|q302.93.1.34|
6904|Bite of Serra'kis|134298|3|23|2|15|0|0|17.69|1.3|d5.306.33|r_nature=2
6969|Elunite Dagger|135641|2|10|2|15|1|0|7.65|1.7|q311.0.1.10|sta=1
6980|Haggard's Dagger|135651|2|10|2|15|1|0|7.65|1.7|q319.0.1.10|sta=1
6981|Umbral Dagger|135651|2|10|2|15|1|0|7.65|1.7|q318.0.1.10|sta=1
7116|Heirloom Dagger|135651|2|10|2|15|1|0|7.65|1.7|q325.0.2.10|sta=1
7298|Blade of Cunning|135662|2|10|2|15|8|0|6.75|2.0|q331.0.2.10;q332.0.2.10|agi=2
7327|Thun'grim's Dagger|135641|2|10|2|15|1|0|7.65|1.7|q333.0.2.10|sta=1
7682|Torturing Poker|135124|3|29|2|15|0|0|22.06|1.7|d93.346.50|
7683|Bloody Brass Knuckles|132945|3|29|2|13|0|0|21.88|1.6|d93.346.50|ap=12
7687|Ironspine's Fist|133056|3|30|2|4|0|0|22.92|2.4|d93.348.33|str=7
9379|Sang'thraze the Deflector|135355|3|45|2|7|0|0|33.24|1.7|d360.361.25|
9401|Nordic Longshank|135325|3|38|2|7|0|0|29.32|2.2|d173.363.50|agi=8,sta=5
9453|Toxic Revenger|135638|3|27|2|15|0|0|20.53|1.9|d370.374.33|
9467|Gahz'rilla Fang|134298|3|43|2|15|0|0|32.22|1.8|d360.377.50|
9520|Silent Hunter|135654|2|36|2|15|0|0|23.06|1.8|q381.33.2.30|agi=7
9680|Tok'kar's Murloc Shanker|135654|2|38|2|15|0|0|25.0|1.6|q414.301.2.35|agi=6,sta=3
9718|Reforged Blade of Heroes|135280|3|33|2|7|0|0|25.68|2.2|c420.0|sta=8,str=3
10697|Enchanted Azsharite Felbane Dagger|135341|2|55|2|15|0|0|35.67|1.5|q432.121.0.45|ap=18
10703|Fiendish Skiv|135322|2|40|2|15|0|0|26.58|1.9|q435.189.2.38|str=8
10750|Lifeforce Dirk|135322|3|49|2|15|0|0|35.94|1.6|q446.40.0.40|sta=11
10761|Coldrage Dagger|135344|3|38|2|15|0|0|29.0|1.5|d440.449.20|r_frost=3
10772|Glutton's Cleaver|132417|3|37|2|0|0|0|28.75|2.0|d440.451.50|
10797|Firebreather|135279|3|48|2|7|0|0|35.23|2.2|d40.455.5|
10804|Fist of the Damned|133048|3|49|2|4|0|0|35.79|1.9|d40.458.33|def=2
10823|Vanquisher's Sword|135345|3|39|2|7|0|0|30.0|2.2|q461.440.2.37;q462.440.1.39|ap=22
10847|Dragon's Call|135348|4|52|2|7|0|0|41.4|2.5|d40.464.0|
11635|Hookfang Shanker|135646|3|49|2|15|0|0|35.71|1.4|d471.475.25|
11744|Bloodfist|132945|3|51|2|13|0|0|36.67|1.5|d471.484.33|ap=12,sta=6
11856|Ceremonial Elven Blade|135311|2|40|2|15|0|0|26.67|1.8|q497.397.1.40|agi=6,sta=3
12061|Blade of Reckoning|135327|2|55|2|7|0|0|35.83|2.4|q529.471.1.50|ap=15,sta=6
12062|Skilled Fighting Blade|135322|2|55|2|15|0|0|35.71|1.4|q529.471.1.50|
12582|Keris of Zul'Serak|135648|3|55|2|15|0|0|39.44|1.8|d538.545.17|
12590|Felstriker|135661|4|58|2|15|0|0|45.59|1.7|d538.546.1|
12773|Ornate Thorium Handaxe|132403|2|50|2|0|0|0|32.63|1.9|c420.275|str=10
13182|Phase Blade|135346|3|52|2|7|0|0|37.62|2.1|d538.567.50|sta=12,str=7
13183|Venomspitter|135472|3|55|2|4|0|0|39.47|1.9|d538.568.25|
13198|Hurd Smasher|132945|3|55|2|13|0|0|39.44|1.8|d538.570.33|
13204|Bashguuder|133490|3|55|2|4|0|0|39.44|1.8|d538.570.33|str=9
13218|Fang of the Crystal Spider|135652|3|56|2|15|0|0|40.31|1.6|d538.569.33|
13246|Argent Avenger|135275|3|57|2|7|0|0|40.68|2.2|q575.576.0.55|ap=14
13286|Rivenspike|134710|3|53|2|0|0|0|38.1|2.9|d538.550.50|
13361|Skullforge Reaver|135302|3|58|2|7|0|0|41.4|2.5|d532.583.14|
13368|Bonescraper|135648|3|58|2|15|0|0|40.71|1.4|d532.583.14|ap=30
13401|The Cruel Hand of Timmy|133729|3|55|2|4|0|0|39.44|1.8|d532.594.20|
13984|Darrowspike|135657|3|58|2|15|0|0|41.33|1.5|q610.580.0.57|
14024|Frightalon|135652|3|56|2|15|0|0|40.0|1.4|d580.603.11|ap=20
14151|Chanting Blade|135661|3|13|2|15|0|0|12.0|1.5|d612.614.33|agi=2,sta=3
14487|Bonechill Hammer|133050|3|58|2|4|0|0|40.62|2.4|d580.581.16|
15335|Briarsteel Shortsword|135321|2|12|2|7|0|0|7.2|2.5|q624.209.1.12|sta=1
15396|Curvewood Dagger|135641|2|12|2|15|0|0|7.0|1.5|q624.209.1.12|sta=1
15443|Kris of Orgrimmar|135641|3|13|2|15|0|0|12.0|1.5|q629.287.2.9|sta=4,heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11
15705|Tidecrest Blade|135349|2|52|2|7|0|0|34.04|2.6|q646.509.0.49|spi=5,str=8
15706|Hunt Tracker Blade|135651|2|52|2|15|0|0|33.67|1.5|q646.509.0.49|agi=8,spi=5
15782|Beaststalker Blade|135343|2|55|2|7|0|0|35.91|2.2|q648.555.2.53|ap=18
15783|Beasthunter Dagger|135650|2|55|2|15|0|0|35.59|1.7|q648.555.2.53|ap=18
15800|Intrepid Shortsword|135327|2|53|2|7|0|0|34.52|2.1|q653.559.1.50;q653.559.2.50|sta=11
15806|Mirah's Song|135344|3|56|2|7|0|0|40.0|1.8|q603.580.0.55|agi=9,hp5=8,str=9
15814|Hameya's Slayer|135344|2|55|2|7|0|0|35.75|2.0|q656.576.0.54|
15853|Windreaper|132399|3|57|2|0|0|0|39.35|2.3|q661.580.0.57|
15862|Blitzcleaver|135576|2|50|2|0|0|0|32.05|2.2|q666.555.0.50|ap=20
16886|Outlaw Sabre|135343|3|27|2|7|0|0|20.37|2.7|q686.5.2.21|ap=16
16890|Slatemetal Cutlass|135343|2|20|2|7|0|0|12.27|2.2|q687.12.2.20|agi=2,str=2
16891|Claystone Shortsword|135324|2|16|2|7|0|0|10.45|2.2|q688.30.2.15|sta=3
17002|Ichor Spitter|135575|2|56|2|0|0|0|36.46|2.4|q697.576.2.56|
17046|Gutterblade|132417|2|26|2|0|0|0|16.14|2.2|q11.12.1.18|sta=3,str=3
17068|Deathbringer|132400|4|60|2|0|0|0|51.55|2.9|R701.702.8|
17075|Vis'kag the Bloodletter|135316|4|60|2|7|0|0|51.54|2.6|R701.702.8|
17705|Thrash Blade|135346|3|48|2|7|0|0|35.19|2.7|q709.710.2.45;q709.710.1.45|
17752|Satyr's Lash|135645|3|45|2|15|0|0|33.24|1.7|d710.719.33|agi=5
18310|Fiendish Machete|135316|3|54|2|7|0|0|38.75|2.4|d737.742.19|agi=5,ap=18
18347|Well Balanced Axe|132402|3|56|2|0|0|0|40.0|1.9|d737.744.25|agi=11,sta=9
18376|Timeworn Mace|133482|3|57|2|4|0|0|40.68|2.2|d737.751.19|barmor=50,sta=11,str=7
18462|Jagged Bone Fist|132947|2|55|2|13|0|0|35.83|1.8|d737.762.12|sta=7,str=8
18463|Ogre Pocket Knife|135274|2|55|2|7|0|0|35.83|2.4|d737.762.12|ap=16,sta=5
18484|Cho'Rush's Blade|135640|3|56|2|7|0|0|40.0|2.4|d737.772.25|ap=20
18498|Hedgecutter|132402|3|55|2|0|0|0|39.47|1.9|d737.761.8|sta=11,str=5
18683|Hammer of the Vesper|133050|3|56|2|4|0|0|40.2|2.5|d580.619.4|sta=12,str=8
18737|Bone Slicing Hatchet|132402|3|57|2|0|0|0|40.59|1.7|d532.600.20|agi=13,sta=5
18758|Specter's Blade|135654|3|58|2|15|0|0|40.83|1.8|d580.781.25|ap=24
18957|Brushwood Blade|135276|2|5|2|7|0|0|5.33|3.0|q388.226.1.3|sta=1
19040|Zorbin's Mega-Slicer|135346|2|45|2|7|0|0|28.7|2.3|q789.397.0.45|agi=6,sta=5
19099|Glacial Blade|135642|3|60|2|15|0|0|42.5|1.8|v791.706.2;v792.117.2|agi=10
19100|Electrified Dagger|135651|3|60|2|15|0|0|42.5|1.8|v793.706.1;v794.117.1|agi=10
19103|Frostbite|132416|3|60|2|0|0|0|42.59|2.7|v791.706.2;v792.117.2|str=15
19104|Stormstrike Hammer|133058|3|60|2|4|0|0|42.59|2.7|v793.706.1;v794.117.1|str=15
19324|The Lobotomizer|135330|4|55|2|15|0|0|43.33|1.8|v793.706.1;v794.117.1|
19542|Scout's Blade|135651|3|58|2|15|0|0|41.47|1.7|v818.60.2;p0|agi=13,sta=5
19543|Scout's Blade|135651|3|48|2|15|0|0|35.0|1.7|v818.60.2;p0|agi=11,sta=5
19544|Scout's Blade|135651|3|38|2|15|0|0|29.12|1.7|v818.60.2;p0|agi=8,sta=3
19545|Scout's Blade|135651|3|28|2|15|0|0|21.18|1.7|v818.60.2;p0|agi=7,sta=3
19546|Sentinel's Blade|135650|3|58|2|15|0|0|41.47|1.7|v819.12.1;p0|agi=13,sta=5
19547|Sentinel's Blade|135650|3|48|2|15|0|0|35.0|1.7|v819.12.1;p0|agi=11,sta=5
19548|Sentinel's Blade|135650|3|38|2|15|0|0|29.12|1.7|v819.12.1;p0|agi=8,sta=3
19549|Sentinel's Blade|135650|3|28|2|15|0|0|21.18|1.7|v819.12.1;p0|agi=7,sta=3
19550|Legionnaire's Sword|135341|3|58|2|7|0|0|41.48|2.7|v818.60.2;p0|sta=5,str=13
19551|Legionnaire's Sword|135341|3|48|2|7|0|0|35.19|2.7|v818.60.2;p0|sta=5,str=11
19552|Legionnaire's Sword|135341|3|38|2|7|0|0|29.26|2.7|v818.60.2;p0|sta=3,str=8
19553|Legionnaire's Sword|135341|3|28|2|7|0|0|21.3|2.7|v818.60.2;p0|sta=3,str=7
19554|Protector's Sword|135328|3|58|2|7|0|0|41.48|2.7|v819.12.1|sta=5,str=13
19555|Protector's Sword|135328|3|48|2|7|0|0|35.19|2.7|v819.12.1|sta=5,str=11
19556|Protector's Sword|135328|3|38|2|7|0|0|29.26|2.7|v819.12.1|sta=3,str=8
19557|Protector's Sword|135328|3|28|2|7|0|0|21.3|2.7|v819.12.1|sta=3,str=7
20430|Legionnaire's Sword|135341|3|18|2|7|0|0|15.0|2.7|v818.60.2;p0|sta=2,str=4
20440|Protector's Sword|135328|3|18|2|7|0|0|15.0|2.7|v819.12.1|sta=2,str=4
20441|Scout's Blade|135651|3|18|2|15|0|0|15.29|1.7|v818.60.2;p0|agi=4,sta=2
20443|Sentinel's Blade|135650|3|18|2|15|0|0|15.29|1.7|v819.12.1;p0|agi=4,sta=2
22317|Lefty's Brass Knuckle|132945|3|56|2|13|0|0|40.0|1.5|d471.859.0|agi=12,str=8
22322|The Jaw Breaker|133490|3|56|2|4|0|0|40.31|1.6|d538.860.20|ap=6,crit=1
213105|Shawarmageddon|133969|2|35|2|4|0|0|22.12|2.6|q861.33.0.0|
250614|Thorium Cestus|132945|3|50|2|13|0|0|36.46|2.4|c420.0|ap=16,sta=9
251485|Edward's Knife|135650|2|19|2|15|0|0|12.19|1.6|q869.66.2.15|agi=2,sta=2
260172|Assassin's Dagger|135648|2|47|2|15|0|0|31.11|1.8|q880.753.2.0|agi=6,str=6
260180|Scout's Dagger|135637|2|47|2|15|0|0|31.11|1.8|q881.753.1.0|agi=6,str=6
260213|Great Bear Claw|134297|2|55|2|13|0|0|35.83|2.4|q887.658.0.45|agi=4,sta=5,str=8
269027|Sonya's Darkened Glaive|7816729|4|60|2|7|0|0|51.6|2.5|R735.899.0|sta=-10
270092|Blackwater Scimitar|135346|2|40|2|7|0|0|26.58|1.9|q150.121.0.37|agi=5,str=5
271204|Meathook Slicer|134298|3|15|2|15|0|0|13.61|1.8|d871.907.0|sta=5
271218|Vileblood Scimitar|135314|3|17|2|7|0|0|14.62|2.6|d871.910.0|spi=5
271664|Hornbeam Heft|132392|2|28|2|0|0|0|17.08|2.4|q912.20.1.24|str=6
271802|Bludgeon of Betrayed Virtues|133045|3|35|2|4|0|0|28.64|2.2|q919.98.0.0|agi=2,sta=6,str=3
272180|Spectral Magister's Commission|135351|2|38|2|7|0|0|24.76|2.1|q925.921.0.0|int=4,str=5
272452|Premier High Warlord's Blade|135291|4|60|2|7|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272592|Premier High Warlord's Cleaver|132393|4|60|2|0|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272596|Premier High Warlord's Razor|135649|4|60|2|15|0|0|49.75|2.0|p0|ap=21,crit=0.5,sta=14
272600|Premier High Warlord's Bludgeon|133057|4|60|2|4|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272684|Premier High Warlord's Quickblade|135275|4|60|2|7|0|0|49.72|1.8|p0|ap=21,crit=0.5,sta=14
272693|Premier Grand Marshal's Longsword|135291|4|60|2|7|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272839|Premier Grand Marshal's Handaxe|132418|4|60|2|0|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272843|Premier Grand Marshal's Dirk|135662|4|60|2|15|0|0|49.75|2.0|p0|ap=21,crit=0.5,sta=14
272847|Premier Grand Marshal's Punisher|133488|4|60|2|4|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272859|Premier Grand Marshal's Swiftblade|135275|4|60|2|7|0|0|49.72|1.8|p0|ap=21,crit=0.5,sta=14
274265|Brush Cutter|132405|2|52|2|0|0|0|33.93|2.8|q950.890.0.0|sta=5
274271|Deadhead Blade|135651|2|52|2|15|0|0|33.89|1.8|q950.890.0.0|agi=5
274383|Kanai's Knife|135651|2|53|2|15|0|0|34.71|1.7|q951.890.0.0|agi=9,ap=10
274517|Unerring Purpose|135321|2|56|2|7|0|0|33.39|2.8|o890.957.0|ap=16,str=5
274598|Bloodslash Axe|132404|3|34|2|0|0|0|26.6|2.5|d915.958.0|hp5=6,sta=5,str=5
274753|Jhordy's Misplaced Screwdriver|135650|3|40|2|15|0|0|30.26|1.9|v978.400.0;r977.6.0|agi=9,int=-1,str=6
274920|Twilight Carver|135316|2|35|2|7|0|0|22.4|2.5|q981.982.1.0|ap=10,sta=4
274952|Jom-jom's Gabbar|135661|2|37|2|15|0|0|24.21|1.9|q985.982.2.0|
274995|Slavecrusher Scepter|133487|3|39|2|4|0|0|29.81|2.6|d896.988.0|sta=9,str=6
275007|Mugg's Jabber|135593|3|42|2|13|0|0|31.54|2.6|d896.992.0|agi=5,sta=6
275008|Mugg's Crosser|135593|3|42|2|13|0|0|31.54|2.6|d896.992.0|sta=6,str=5
275025|Dunston's Ogre Duster|133045|3|39|2|4|0|0|29.81|2.6|q994.982.1.0|sta=4,str=10
275700|Glaive Thrower Muffler|133027|2|53|2|4|0|0|34.44|1.8|q1010.890.0.0|sta=7,str=6
276338|Claw of Shalla'kal|132116|2|52|2|13|0|0|34.0|2.5|q1031.890.0.0|ap=10
276398|Scarlet Malice|133048|3|56|2|4|0|0|39.35|2.3|d532.1034.0|ap=16,sta=10
276419|Lightcrest Hammer|133060|3|56|2|4|0|0|39.38|2.4|d532.1035.0|
276738|Katerina's Shanker|135655|3|49|2|15|0|0|35.59|1.7|d1037.1040.0|agi=7,dodge=0.5
276786|Quel'Shalla, the Perfect Darkness|7816729|4|60|2|7|0|0|51.6|2.5|u|ap=20,crit=1,sta=-10
277246|Ruby-Adorned Blade|135277|3|31|2|7|8|0|23.91|2.3|q1059.0.0.25|agi=3,sta=8
277979|Mauler's Mutton|133974|2|39|2|4|0|0|25.83|2.4|q1068.121.2.0;q1069.121.1.0|spi=6,sta=5
278209|Bandalar's Grasp|7957629|4|60|2|13|0|0|51.54|2.6|R732.733.0|hit=1.1,sta=6,sp=98
278218|Rumination|7957676|4|60|2|7|0|0|51.6|2.5|R732.1070.0|ap=24
278220|Stormwraith's Talon|7816732|4|60|2|13|0|0|51.43|2.1|R732.734.0|agi=6,crit=0.5,exp=11,sta=11
278222|Beastbreaker|7957558|4|60|2|4|0|0|51.58|1.9|R732.1072.0|ap=18,sta=7
278224|Yjn'raathma, Sword of the Still Wind|7957676|4|60|2|7|0|0|51.54|2.6|R732.1073.0|agi=7,hit=1.1,sta=6
278227|Dreadmire Hatchet|7957674|4|60|2|0|0|0|51.48|2.7|R732.1074.0|sta=7,str=12
278447|Sacred Glade Talwar|135347|4|60|2|7|0|0|51.59|2.2|R732.1077.0|agi=9,sta=5,str=10
278461|Secare'alas, Edge of Shattering Skies|135674|4|60|2|15|0|0|51.25|1.6|R732.894.0|hit=1.3,sta=8
278555|Deepscar Knucklebreaker|8095489|4|60|2|4|0|0|51.48|2.7|R735.736.0|ap=18,crit=0.5,sta=5
278665|Riftbite|7816730|4|60|2|0|0|0|51.67|1.8|R735.1085.0|
278670|Edge of Obsession|7869437|4|60|2|15|0|0|51.67|1.8|R735.1079.0|agi=14,sta=6
279474|Dustwallow Dirk|135311|3|50|2|15|0|0|36.47|1.7|q1089.74.1.0;q1090.1037.2.48|agi=6,sta=10
279852|Rock on Stick|133046|3|42|2|4|0|0|31.54|2.6|q1091.896.2.40;q1091.896.1.40|str=4
279857|Kroog's Backscratcher|135665|3|38|2|15|0|0|29.17|1.8|d896.1101.0|ap=14,spi=7
279876|Plaguefang|135689|2|19|2|7|0|0|12.38|2.1|q1107.48.2.16|
279887|I'lalai Flayer|132397|3|37|2|0|0|0|28.65|2.6|q1113.121.2.30|agi=3,sta=8,str=4
279908|Crystal-Infused Cleaver|132415|3|57|2|0|0|0|40.8|2.5|q1126.1122.1.55|crit=0.5,spi=9,str=6
280012|Talon of Tor'Rel|135345|3|58|2|7|0|0|41.39|1.8|d1122.1128.0|ap=16,sta=5
280021|Tooth of the Matriarch|136231|3|58|2|15|0|0|41.47|1.7|d1122.1131.0|agi=10,crit=0.5,r_nature=7
280022|Scaleguard Scimitar|135343|3|58|2|7|0|0|41.36|2.2|d1122.1131.0|ap=14,bv=12,sta=8
280029|Cinderedge Crescent|132400|3|58|2|0|0|0|41.25|2.4|d1122.1134.0|ap=14,crit=0.5,sta=10
280068|Bloody Claws of Attack|134294|3|56|2|13|0|0|40.19|2.6|d658.1140.0|ap=8,crit=0.5
280077|Fist of Revelation|132947|3|52|2|13|0|0|37.73|2.2|d658.1143.0|hit=0.6,spi=9,sta=6,heal=124,sp_arcane=41,sp_fire=41,sp_frost=41,sp_holy=41,sp_nature=41,sp_shadow=41
280085|Tunnelweb Pincer|135311|3|52|2|15|0|0|37.5|1.6|d658.1147.0|agi=7,crit=0.43,sta=8
280207|Amalgamation Splitter|135792|4|60|2|0|0|0|51.5|2.0|R732.1078.0|agi=14,sta=9
280805|Serrated Raptor Claw|135652|2|28|2|15|0|0|17.19|1.6|q1150.287.2.24|agi=3,ap=6
281314|Subdued Dragon's Fang|135637|3|27|2|15|0|0|20.59|1.7|q1161.20.1.0|agi=7,sta=2
281587|Greatflank Flayer|135346|3|55|2|7|0|0|39.35|2.3|q1164.890.2.0|def=3,sta=11,str=5
281665|Twilight Forgehammer|133057|3|41|2|4|0|0|31.0|2.5|o982.1171.0|
282010|Tusk of Grunter|133723|2|47|2|15|0|0|31.18|1.7|o431.1183.0|agi=4,str=7
282023|Clack's Claw|135663|2|50|2|13|0|0|32.8|2.5|o431.1189.0|spi=4,str=8
282550|Combat Tuning Wrench|134520|2|38|2|4|0|0|25.0|2.3|o68.1202.0|agi=5,str=5
282639|Emogg's "Crusher"|135578|3|16|2|0|0|0|14.04|2.6|o36.1212.0|sta=2,str=4
282703|Needletooth's Needletooth|134298|2|32|2|15|0|0|19.71|1.7|o33.1214.0|
284046|Witherheart's Stabber|135637|2|42|2|15|0|0|28.08|1.3|o404.1225.0|agi=7,spi=2
284157|Ranger Lord's Longsword|135327|2|57|2|7|0|0|37.0|2.5|o576.1244.0|agi=9,sta=5
284283|Horn of Antilos|135650|2|47|2|15|0|0|30.96|2.6|o753.1263.0|int=6,sta=5,sp=44
284386|Whipfang's Skinsearer|135660|3|19|2|15|0|0|15.59|1.7|o30.1265.0|
284667|Flame Seared Sword|135312|3|23|2|7|0|0|17.69|2.6|o12.1271.0|
285043|Snarling Fang|134298|2|42|2|15|0|0|28.06|1.8|o397.1279.0|ap=9,sta=6
285102|Darkmist Dirk|134298|2|37|2|15|0|0|24.06|1.6|o189.1287.0|ap=8,sta=5
285346|Alliance Outrunner's Sword|135321|3|22|2|7|0|0|17.14|2.1|o60.1300.0|agi=5,ap=6
286430|Toofbreaker|133488|3|40|2|4|0|0|30.26|1.9|d896.1305.0|sta=5,str=7
286613|King Mosh's Tooth|135646|3|57|2|15|0|0|40.62|1.6|o512.1318.0|agi=11,ap=13
286650|Pyromancer's Baton|135432|3|35|2|4|0|0|27.5|2.4|d915.1327.0|
286996|City Guard's Tarnished Blade|135324|3|29|2|7|0|0|22.4|2.5|d934.584.0|sp=5,sta=6
287006|Resurged Axe|132416|3|35|2|0|0|0|27.31|2.6|d915.584.0|int=7,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
287034|Grove Subjugator's Blade|135661|3|55|2|15|0|0|39.44|1.8|w|crit=1,spi=-10,sta=6,sp=68
287045|Ancient Mattock|7816730|3|56|2|0|0|0|40.19|2.6|d1122.584.0|spi=8,sta=8
]==]
ns.LOOT[14] = [==[
1276|Fire Hardened Buckler|134955|2|22|4|6|0|528|0|0|q22.18.1.18|spi=5
1547|Shield of the Faith|135940|2|25|4|6|0|578|0|0|q42.24.1.23|spi=6
1557|Buckler of the Seas|134955|2|15|4|6|0|411|0|0|q15.2.0.15|sp=2,spi=2
2916|Gold Lion Shield|134948|2|29|4|6|0|645|0|0|q72.20.1.26|spi=3,sta=5,str=2
3160|Ironplate Buckler|134956|2|10|4|6|0|328|0|0|q81.36.1.9|sp=2
3450|Faerleia's Shield|134950|2|12|4|6|0|328|0|0|q65.66.2.12|str=2
3743|Sentry Buckler|134955|2|23|4|6|0|545|0|0|q110.55.2.19|int=1,spi=5
3761|Deadskull Shield|134947|2|27|4|6|0|611|0|0|q118.55.2.19|sta=7,str=1
3763|Lunar Buckler|134956|2|35|4|6|0|963|0|0|q119.117.1.30|spi=8,str=3,bv=17
4115|Grom'gol Buckler|134948|2|33|4|6|0|695|0|0|q130.121.2.33|spi=7,sta=3,str=2
4129|Collection Plate|134952|2|39|4|6|0|1380|0|0|q143.121.0.30|sta=9,str=2,bv=20
4507|Pit Fighter's Shield|134953|2|37|4|6|0|1148|0|0|q156.33.2.32|sta=3,str=8,bv=18
4652|Salbac Shield|134957|2|40|4|6|0|1408|0|0|q167.68.1.35|spi=3,str=9,bv=20
4975|Vigilant Buckler|134956|2|34|4|6|0|728|0|0|q180.33.1.30|block=1,sta=7
5302|Cobalt Buckler|134956|2|15|4|6|0|411|0|0|q203.60.2.10|sta=3
5325|Welding Shield|134952|2|11|4|6|0|345|0|0|q214.60.0.10|sta=2
5357|Ward of the Vale|134955|2|22|4|6|0|528|0|0|q221.60.2.10|int=1,spi=5
5443|Gold-plated Buckler|134948|3|17|4|6|0|509|0|0|d3.224.35|agi=2,sta=5,bv=10
6187|Dwarven Defender|134951|2|12|4|6|0|361|0|0|q35.36.1.10|sta=3
6223|Crest of Darkshire|134951|2|30|4|6|0|661|0|0|q103.24.1.20|sta=7,str=2
6320|Commander's Crest|134949|3|21|4|6|0|585|0|0|d25.82.50|hp5=4,sta=3,str=5,bv=12
6447|Worn Turtle Shell Shield|134967|3|16|4|6|0|490|0|0|d196.250.50|barmor=40,mp5=2,bv=9
6630|Seedcloud Buckler|134956|3|19|4|6|0|547|0|0|d196.259.33|int=5,sp=5,bv=11
6676|Constable Buckler|134955|2|22|4|6|0|528|0|0|q266.30.1.20|spi=3,sta=4
6694|Heart of Agamaggan|134948|3|30|4|6|0|757|0|0|d62.274.33|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=7,bv=17
6725|Marbled Buckler|134956|3|31|4|6|0|776|0|0|q151.62.1.29;q152.62.2.29|agi=5,spi=5,sta=5,str=5,bv=17
6746|Basalt Buckler|134956|2|35|4|6|0|963|0|0|q288.98.2.25|int=8,sta=2,bv=17
6828|Visionary Buckler|134956|2|33|4|6|0|711|0|0|q300.301.0.30|spi=7,sta=4
6970|Furen's Favor|134951|2|20|4|6|1|411|0|0|q312.0.1.20|str=3
7002|Arctic Buckler|134948|3|24|4|6|0|642|0|0|q321.5.1.18;q321.5.2.18|r_frost=5,spi=3,sta=8,bv=13
7120|Ruga's Bulwark|134960|2|20|4|6|1|411|0|0|q326.0.2.20|str=3
7726|Aegis of the Scarlet Commander|134951|3|39|4|6|0|1548|0|0|d93.354.25|sta=8,str=7,bv=23
7747|Vile Protector|134948|3|35|4|6|0|1078|0|0|q357.93.2.28|str=6,bv=20
9403|Battered Viking Shield|134953|3|37|4|6|0|1287|0|0|d173.364.50|heal=13,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=10,bv=22
9404|Olaf's All Purpose Shield|134948|3|37|4|6|0|1287|0|0|d173.364.50|sta=11,bv=22
9458|Thermaplugg's Central Core|134956|3|31|4|6|0|776|0|0|d370.376.25|spi=3,bv=17
9522|Energized Stone Circle|134956|2|33|4|6|0|711|0|0|q382.173.0.30|barmor=40,heal=10,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=4
9607|Bastion of Stormwind|134952|2|20|4|6|2|495|0|0|q391.0.1.20|def=3
9643|Optomatic Deflector|134948|2|46|4|6|0|1578|0|0|q402.400.0.43|block=2,str=5,bv=25
9661|Earthclasp Barrier|134959|2|39|4|6|0|1257|0|0|q411.397.2.39|spi=9,sta=1,bv=19
9706|Tharg's Disk|134961|2|38|4|6|0|1257|0|0|q419.189.2.38|sta=10,bv=19
10686|Aegis of Battle|134948|2|50|4|6|0|1691|0|0|q406.404.2.40|agi=6,sta=10,bv=29
10767|Savage Boar's Guard|134963|3|37|4|6|0|1287|0|0|d440.447.33|sta=6,str=11,bv=22
10835|Crest of Supremacy|134950|3|51|4|6|0|1930|0|0|d40.464.31|agi=6,def=5,int=7,sta=7,str=6,bv=35
11631|Stoneshell Guard|134948|3|47|4|6|0|1803|0|0|d471.474.25|barmor=100,sta=9,str=7,bv=31
11785|Rock Golem Bulwark|134952|3|53|4|6|0|1994|0|0|d471.490.25|r_arcane=10,r_nature=10,sta=10,bv=36
11915|Shizzle's Drizzle Blocker|134953|2|50|4|6|0|1691|0|0|q519.512.0.49|sta=1,str=13,bv=29
12602|Draconian Deflector|134966|3|58|4|6|0|2153|0|0|d538.548.25|def=10,r_fire=8,sta=7,bv=40
13205|Rhombeard Protector|134960|3|56|4|6|0|2089|0|0|d538.571.25|int=14,sp=12,spi=7,bv=38
13243|Argent Defender|134951|3|57|4|6|0|2121|0|0|q575.576.0.55|sta=11,bv=39
13245|Kresh's Back|134964|3|18|4|6|0|528|0|0|d196.250.50|def=5,bv=10
13375|Crest of Retribution|134965|3|57|4|6|0|2057|0|0|d532.585.14|block=1.2,str=14,bv=38
13529|Husk of Nerub'enkan|134948|3|56|4|6|0|2089|0|0|d532.601.20|def=2,r_nature=15,sta=10,bv=38
14002|Darrowshire Strongguard|134951|3|58|4|6|0|2153|0|0|q610.580.0.57|def=5,r_frost=10,r_nature=10,sta=8,bv=40
14528|Rattlecage Buckler|134948|3|57|4|6|0|2121|0|0|d580.615.14|heal=15,int=12,r_shadow=7,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=7,bv=39
15207|Steelcap Shield|134957|2|17|4|6|0|411|0|0|q623.209.1.17|sta=2,str=2
15466|Clink Shield|134967|2|24|4|6|0|545|0|0|q635.281.2.24|agi=2,sta=4,str=3
15695|Studded Ring Shield|134953|2|33|4|6|0|711|0|0|q642.98.0.32|sta=4,str=6
15865|Anchorhold Buckler|134956|2|34|4|6|0|728|0|0|q667.98.0.34|int=6,sp=5
16660|Driftmire Shield|134962|2|23|4|6|0|528|0|0|q679.12.2.23|int=3,sta=3,str=2
16788|Captain Rackmore's Wheel|134956|2|31|4|6|0|678|0|0|q683.98.0.30|sta=8
16998|Sacred Protector|134952|3|57|4|6|0|2121|0|0|q694.576.2.56;q695.576.1.56|int=10,sta=15,bv=39
17508|Forcestone Buckler|134948|3|35|4|6|0|1078|0|0|q357.93.2.28|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8,sta=4,bv=20
17718|Gizlock's Hypertech Buckler|134956|3|48|4|6|0|1835|0|0|d710.712.33|heal=13,int=10,mp5=4,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,bv=32
18303|Nimble Buckler|134956|2|53|4|6|0|1776|0|0|d737.739.0|agi=9,block=2,bv=32
18352|Petrified Bark Shield|134964|3|56|4|6|0|2089|0|0|d737.747.25|bv=62,r_nature=10
18485|Observer's Shield|134959|3|56|4|6|0|2089|0|0|d737.772.25|hit=1,int=14,sta=7,bv=38
18499|Barrier Shield|134956|3|57|4|6|0|2121|0|0|d737.772.0|block=2,bv=62
18535|Milli's Shield|134958|3|56|4|6|0|2026|0|0|q776.755.0.56|barmor=90,heal=15,hp5=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=7,bv=37
18696|Intricately Runed Shield|134948|3|58|4|6|0|2121|0|0|d580.581.16|bv=62,sp=6,sta=8
18756|Dreadguard's Protector|134963|3|58|4|6|0|2121|0|0|d737.780.25|sta=5,str=18,bv=39
19321|The Immovable Object|135835|4|60|4|6|0|2291|0|0|v793.706.1;v794.117.1|bv=66,sta=14
22336|Draconian Aegis of the Legion|134948|3|59|4|6|0|2153|0|0|d538.856.25|sp=18,sta=7,bv=40
260210|A Bigger Shield|134957|3|51|4|6|0|1930|0|0|q886.753.1.0;q886.753.2.0|agi=7,def=4,sta=7,bv=35
271213|Mirror of Rath'mael|134948|3|19|4|6|0|547|0|0|d871.911.0|block=1,str=5,bv=11
272591|Premier High Warlord's Shield Wall|134965|4|60|4|6|0|2575|0|0|p0|sta=19,str=11,bv=47
272838|Premier Grand Marshal's Aegis|134951|4|60|4|6|0|2575|0|0|p0|sta=19,str=11,bv=47
273055|Bonepile Gaze|134948|3|28|4|6|0|718|0|0|d934.942.0|bv=23,sta=5,str=5
273811|Repurposed Rack|134957|3|25|4|6|0|661|0|0|d9.945.0|sp=7,str=6,bv=14
274043|Irradiated Shield|134949|3|29|4|6|0|738|0|0|d370.371.0|sp_nature=14,spi=9,sta=-10,bv=16
274290|Painwalker Buckler|134953|3|29|4|6|0|738|0|0|d93.346.0|heal=13,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=6,bv=16
274418|Burrow Barricade|134962|3|53|4|6|0|1994|0|0|v898.890.0|barmor=82,sta=15,bv=36
274608|Maw of Min'loth|135461|3|37|4|6|0|1287|0|0|d915.962.0|sta=8,bv=22
274652|Wall of Water|134962|3|43|4|6|0|1676|0|0|d360.967.0|mp5=3,sp=14,bv=27
275049|Farholde Bastion|134949|2|41|4|6|0|1436|0|0|q999.982.1.0|sta=5,str=9,bv=21
275051|Twilight Barrier|134949|2|41|4|6|0|1436|0|0|q999.982.2.0|sta=5,str=9,bv=21
275649|Bramblebark Barrier|134955|2|54|4|6|0|1805|0|0|q1007.890.0.0|sta=7,str=6,bv=33
275864|Putridus Wall|134959|3|45|4|6|0|1739|0|0|d710.719.0|def=5,r_nature=8,sta=10,bv=29
276204|Thrash's Trash|134948|3|40|4|6|0|1580|0|0|v1026.982.0;r1025.6.0|heal=5,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,sta=5,bv=24
276334|Hand-Hewn Buckler|134955|2|52|4|6|0|1748|0|0|q1028.890.2.0|sp=11,sta=9,bv=31
276456|Plague Defiled Buckler|134955|3|57|4|6|0|2057|0|0|d532.1036.0|r_nature=10,sp=13,sta=8,bv=38
276754|Sunderbark Vigil|134959|3|50|4|6|0|1898|0|0|q1043.890.0.0|heal=18,mp5=3,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=12,bv=34
276879|Backroom Bulwark|134953|3|51|4|6|0|1930|0|0|d471.484.0|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8,sta=12,bv=35
277258|Crest of Elucidation|135940|3|40|4|6|0|1580|0|0|q1048.0.0.0|heal=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=12,bv=24
278216|Bulwark of Lost Seasons|7956963|4|60|4|6|0|2645|0|0|R732.928.0|def=8,sta=13,bv=48
278468|Premier Grand Marshal's Barricade|134951|4|60|4|6|0|2575|0|0|p0|heal=18,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=19,bv=47
278469|Premier High Warlord's Barricade|134965|4|60|4|6|0|2575|0|0|p0|heal=18,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=19,bv=47
278658|Crystalline Rampart|7869438|4|60|4|6|0|2645|0|0|R735.1082.0|hit=1,int=11,sp=19,sta=11,bv=48
278992|Barrow Bastion|7869438|4|60|4|6|0|2468|0|0|R735.10.0|def=6,dodge=1,r_nature=10,sta=15,bv=44
279831|Fatebound Buckler|134948|3|50|4|6|0|1898|0|0|q1089.74.1.0;q1090.1037.2.48|agi=5,bv=46,sta=9,str=8
280014|Raptorscale Bulwark|134967|3|58|4|6|0|2153|0|0|d1122.1128.0|parry=0.6,r_nature=10,str=12,bv=40
280063|Bloodfur Bulwark|134959|3|55|4|6|0|2057|0|0|d658.1138.0|block=2,bv=53,sta=10
280696|Elementalist's Guard|134955|3|35|4|6|0|1078|0|0|q1149.0.2.30;q1149.0.1.30|int=6,mp5=2,sta=9,bv=20
281637|Antique Bulwark|134948|3|53|4|6|0|1994|0|0|q1048.0.0.0|def=8,sta=13,bv=36
281650|Dragonscale Buckler|136162|3|38|4|6|0|1410|0|0|o982.1169.0|def=3,r_fire=7,sta=9,bv=23
282555|Shadowforge Shield|134949|2|37|4|6|0|1148|0|0|o68.1203.0|sp=8,sta=7,bv=18
284066|Husk of the Husk|134970|2|59|4|6|0|1946|0|0|o559.1231.0|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,bv=37
285344|Guard Captain's Barrier|134950|3|24|4|6|0|642|0|0|o60.1298.0|def=4,str=6,bv=13
286609|Krellack's Carapace|134967|2|53|4|6|0|1776|0|0|o841.1316.0|def=7,spi=6,bv=32
286982|Unearthed Barrier|134948|3|27|4|6|0|699|0|0|w|sta=8,bv=15
]==]
ns.LOOT[15] = [==[
2903|Daryl's Hunting Bow|135490|2|11|2|2|0|0|5.87|2.3|q69.36.1.11|agi=1
2904|Daryl's Hunting Rifle|135612|2|11|2|3|0|0|6.4|2.5|q69.36.1.11|str=1
3078|Naga Heartpiercer|135492|3|22|2|2|0|0|13.33|2.4|d5.6.33|
3079|Skorn's Rifle|135610|2|7|2|3|0|0|5.0|1.9|q78.79.2.6|agi=1
3463|Silver Star|132330|2|30|2|16|0|0|16.3|2.3|q97.98.0.30|agi=4
3493|Raptor's End|135491|2|25|2|2|0|0|12.07|2.9|q99.20.1.22|agi=2,sta=2
3567|Dwarven Fishing Pole|135610|2|20|2|3|0|0|7.37|1.9|q105.18.1.20|str=2
3742|Bow of Plunder|135490|2|23|2|2|0|0|11.35|2.6|q110.55.2.19|agi=2,sta=2
4086|Flash Rifle|135616|2|32|2|3|0|0|15.28|1.8|q123.68.0.30|sta=3,str=4
4127|Shrapnel Blaster|135611|2|35|2|3|0|0|17.37|1.9|q141.121.1.30|agi=4,int=3
4547|Gnomish Zapper|135464|2|35|2|19|0|0|32.69|1.3|q163.33.0.35|sp=3,sta=4
5198|Cookie's Stirring Rod|135139|3|17|2|19|0|0|22.31|1.3|d3.194.35|
5240|Torchlight Wand|135139|2|16|2|19|0|0|15.77|1.3|q15.2.0.15|sp=2
5241|Dwarven Flamestick|135139|2|13|2|19|0|0|13.61|1.8|q80.36.1.13|spi=2
5242|Cinder Wand|135139|2|11|2|19|0|0|11.79|1.4|q106.66.2.9|sp=1
5243|Firebelcher|135473|3|18|2|19|0|0|23.24|1.7|d196.197.50|
5244|Consecrated Wand|135464|2|25|2|19|0|0|24.17|1.2|q42.24.1.23|int=2,spi=2
5246|Excavation Rod|135139|2|25|2|19|0|0|24.21|1.9|q99.20.1.22|sp=2,sta=2
5247|Rod of Sorrow|135144|2|35|2|19|0|0|32.63|1.9|q171.33.1.30|spi=3,sta=4
5248|Flash Wand|135464|2|32|2|19|0|0|30.38|1.3|q123.68.0.30|int=4,spi=3
5249|Burning Sliver|135473|2|35|2|19|0|0|32.69|1.3|q119.117.1.30|sp=6
5250|Charred Wand|135139|2|23|2|19|0|0|22.22|1.8|q110.55.2.19|int=2,sp=2
5252|Wand of Decay|135466|2|16|2|19|0|0|15.67|1.5|q198.66.2.16|int=2
5253|Goblin Igniter|135473|2|35|2|19|0|0|32.75|2.0|q142.121.0.30|int=4,spi=3
5309|Privateer Musket|135613|2|15|2|3|0|0|7.83|2.3|q204.60.2.13|agi=2
5326|Flaring Baton|135139|2|13|2|19|0|0|13.68|1.9|q215.60.0.13|int=2
5346|Orcish Battle Bow|135496|2|9|2|2|0|0|5.53|1.9|q219.60.2.9|str=1
5356|Branding Rod|135124|2|22|2|19|0|0|21.56|1.6|q221.60.2.10|int=2,sp=2
5604|Elven Wand|135139|2|8|2|19|0|0|9.38|1.6|q227.209.1.7|int=1
5817|Lunaris Bow|135489|2|25|2|2|0|0|12.22|2.7|q238.12.1.25|agi=2,sta=2
5818|Moonbeam Wand|135473|2|25|2|19|0|0|24.17|1.8|q238.12.1.25|int=2,sp=2
6469|Venomstrike|135498|3|19|2|2|0|0|12.08|2.4|d196.241.25|
6677|Spellcrafter Wand|135467|2|21|2|19|0|0|20.29|1.7|q267.30.1.17|sp=4
6696|Nightstalker Bow|135500|3|29|2|2|0|0|17.06|1.7|d62.275.33|agi=3,r_shadow=5
6729|Fizzle's Zippy Lighter|135473|2|33|2|19|0|0|31.0|1.5|q282.281.0.28|int=3,sp=4
6739|Cliffrunner's Aim|135496|2|24|2|2|0|0|11.96|2.3|q284.278.2.20|agi=2,int=2
6797|Eyepoker|135465|2|32|2|19|0|0|30.59|1.7|q296.189.2.30|spi=4,sta=3
6798|Blasting Hackbut|135613|2|32|2|3|0|0|15.36|2.8|q296.189.2.30|agi=3,sta=4
6806|Dancing Flame|135466|2|33|2|19|0|0|31.07|1.4|q299.281.2.25|int=4,sp=4
7001|Gravestone Scepter|135466|3|24|2|19|0|0|29.0|1.5|q321.5.1.18;q321.5.2.18|sp_shadow=6,spi=3
7513|Ragefire Wand|135471|3|35|2|19|128|0|37.14|1.4|q342.0.0.30|int=3,sp_fire=9
7514|Icefury Wand|135467|3|35|2|19|128|0|37.19|1.6|q342.0.0.30|int=3,sp_frost=9
7607|Sable Wand|135139|2|17|2|19|0|0|16.94|1.8|q344.3.1.15|spi=2
7708|Necrotic Wand|135466|3|30|2|19|0|0|33.21|1.4|d93.350.33|heal=9,r_shadow=4,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
8071|Sizzle Stick|135139|2|18|2|19|0|0|17.65|1.7|q256.196.0.15|sp=2
9400|Baelog's Shortbow|135499|3|38|2|2|0|0|22.61|2.3|d173.363.50|sta=5,str=5
9412|Galgann's Fireblaster|135616|3|42|2|3|0|0|24.62|2.6|d173.367.25|
9456|Glass Shooter|135611|3|30|2|3|0|0|17.93|2.9|d370.375.33|ap=12
9489|Gyromatic Icemaker|135467|3|26|2|19|0|0|30.36|1.4|d370.10.0|r_frost=5
9654|Cairnstone Sliver|135469|2|45|2|19|0|0|41.39|1.8|q408.397.1.42|int=5,spi=5
10704|Chillnail Splinter|135463|2|41|2|19|0|0|37.14|1.4|q435.189.2.38|spi=6
10766|Plaguerot Sprig|135465|3|37|2|19|0|0|39.38|1.6|d440.448.50|r_shadow=5,sp=6
10836|Rod of Corrosion|135466|3|51|2|19|0|0|55.0|1.3|d40.464.31|r_nature=10
11263|Nether Force Wand|135469|3|35|2|19|128|0|37.33|1.5|q342.0.0.30|int=3,sp_arcane=9
11628|Houndmaster's Bow|135492|3|48|2|2|0|0|27.22|1.8|d471.472.25|ap=12,str=3
11629|Houndmaster's Rifle|135616|3|48|2|3|0|0|27.39|2.3|d471.472.25|agi=3,ap=12
11748|Pyric Caduceus|135150|3|48|2|19|0|0|52.5|1.8|d471.486.25|sp_fire=13,spi=3
11860|Charged Lightning Rod|135470|2|43|2|19|0|0|37.33|1.5|q499.442.0.43|int=4,sp=5
12296|Spark of the People's Militia|135139|2|12|2|19|0|0|12.78|1.8|q38.2.1.9|sp=1
12605|Serpentine Skuller|133729|3|55|2|19|0|0|59.64|1.4|d538.549.33|r_shadow=9
12651|Blackcrow|135533|3|54|2|18|0|0|30.31|3.2|d538.552.17|agi=3,hit=0.9
12653|Riphook|135496|3|54|2|2|0|0|30.23|2.2|d538.552.17|ap=22
13173|Flightblade Throwing Axe|135424|3|55|2|16|0|0|35.45|2.2|d538.545.100|spi=6,str=9
13380|Willey's Portable Howitzer|135616|3|56|2|3|0|0|31.21|2.9|d532.588.10|ap=10,sta=9
13396|Skul's Ghastly Touch|133729|3|55|2|19|0|0|59.72|1.8|d532.591.33|r_shadow=3,sp_shadow=14
13474|Farmer Dalson's Shotgun|135613|2|52|2|3|0|0|25.79|1.9|q597.559.0.52|sta=8
13534|Banshee Finger|135654|3|55|2|19|0|0|59.74|1.9|d532.602.20|mp5=1,r_frost=10
13938|Bonecreeper Stylus|133732|3|57|2|19|0|0|62.63|1.9|d580.593.14|int=5,sp=11
15204|Moonstone Wand|135469|2|15|2|19|0|0|13.61|1.8|q622.209.1.15|int=2
15205|Owlsight Rifle|135613|2|17|2|3|0|0|7.88|2.6|q623.209.1.17|agi=2
15465|Stingshot Wand|135469|2|24|2|19|0|0|22.22|1.8|q635.281.2.24|int=2,sta=2
15691|Sidegunner Shottie|135613|2|33|2|3|0|0|16.03|2.9|q642.98.0.32|agi=3,str=3
15692|Kodo Brander|135469|2|33|2|19|0|0|31.05|1.9|q642.98.0.32|sp=4,sta=3
16622|Thornflinger|135494|2|52|2|2|0|0|26.61|2.8|q677.555.1.52|agi=8
16789|Captain Rackmore's Tiller|135145|2|31|2|19|0|0|29.67|1.5|q683.98.0.30|heal=6,sp_arcane=2,sp_fire=2,sp_frost=2,sp_holy=2,sp_nature=2,sp_shadow=2,spi=3
16992|Smokey's Explosive Launcher|135617|2|55|2|3|0|0|27.78|2.7|q692.576.0.54|r_fire=8
16993|Smokey's Fireshooter|135465|2|55|2|19|0|0|53.16|1.9|q692.576.0.54|r_fire=8
16996|Gorewood Bow|135492|3|57|2|2|0|0|31.8|2.5|q694.576.2.56;q695.576.1.56|agi=3,sta=9,str=2
16997|Stormrager|135467|3|57|2|19|0|0|62.69|1.3|q694.576.2.56;q695.576.1.56|int=5,sta=8
17042|Nail Spitter|135610|2|33|2|3|0|0|16.05|1.9|q699.440.2.28|sta=4,str=3
17686|Master Hunter's Bow|135499|2|38|2|2|0|0|19.38|2.4|q703.121.0.28|agi=6
17687|Master Hunter's Rifle|135614|2|38|2|3|0|0|19.42|2.6|q703.121.0.28|agi=4,str=4
17717|Megashot Rifle|135614|3|48|2|3|0|0|27.4|2.5|d710.712.33|r_arcane=5,rap=19
17745|Noxious Shooter|135466|3|46|2|19|0|0|50.0|1.6|d710.717.33|r_nature=5,sp=5,sta=5
17753|Verdant Keeper's Aim|135491|3|48|2|2|0|0|27.32|2.8|q709.710.2.45;q709.710.1.45|
18301|Lethtendris's Wand|135468|3|53|2|19|0|0|56.76|1.7|d737.738.25|r_arcane=5,sp=9
18323|Satyr's Bow|135491|3|53|2|2|0|0|29.79|2.4|d737.741.20|ap=4,hit=1
18388|Stoneshatter|135537|3|57|2|18|0|0|31.72|2.9|d737.751.19|hit=1
18460|Unsophisticated Hand Cannon|135616|2|55|2|3|0|0|27.8|2.5|d737.762.12|str=8
18482|Ogre Toothpick Shooter|135493|2|55|2|2|0|0|27.95|2.2|d737.772.0|agi=6,sta=5
18483|Mana Channeling Wand|135467|3|56|2|19|0|0|60.94|1.6|d737.772.25|mp5=2
18680|Ancient Bone Bow|135496|3|56|2|2|0|0|31.25|2.8|d580.619.4|agi=11
18729|Screeching Bow|135500|3|55|2|2|0|0|30.65|2.3|d532.602.20|r_shadow=10,sta=4
18738|Carapace Spine Crossbow|135533|3|56|2|18|0|0|31.21|3.3|d532.601.20|agi=5,sta=9
18755|Xorothian Firestick|135612|3|58|2|3|0|0|31.73|2.6|d737.780.25|agi=4,r_shadow=4,sta=4
18761|Oblivion's Touch|135474|3|58|2|19|0|0|62.5|1.8|d580.781.25|int=7,sp=9
19107|Bloodseeker|135536|3|58|2|18|0|0|32.27|3.3|q795.706.2.51;q796.706.1.51|agi=7,str=8
19108|Wand of Biting Cold|135463|3|58|2|19|0|0|64.0|1.5|q795.706.2.51;q796.706.1.51|sp_frost=16
19114|Highland Bow|135496|2|46|2|2|0|0|23.6|2.5|q799.404.2.46|agi=5,sta=4
19118|Nature's Breath|135474|2|46|2|19|0|0|41.07|1.4|q801.404.2.46|int=6,sta=3
19558|Outrider's Bow|135494|3|58|2|2|0|0|32.29|2.4|v818.60.2;p0|agi=4,sta=10
19559|Outrider's Bow|135494|3|48|2|2|0|0|27.5|2.4|v818.60.2;p0|agi=3,sta=8
19560|Outrider's Bow|135494|3|38|2|2|0|0|22.71|2.4|v818.60.2;p0|agi=3,sta=6
19561|Outrider's Bow|135494|3|28|2|2|0|0|16.67|2.4|v818.60.2;p0|agi=2,sta=5
19562|Outrunner's Bow|135490|3|58|2|2|0|0|32.29|2.4|v819.12.1|agi=4,sta=10
19563|Outrunner's Bow|135490|3|48|2|2|0|0|27.5|2.4|v819.12.1|agi=3,sta=8
19564|Outrunner's Bow|135490|3|38|2|2|0|0|22.71|2.4|v819.12.1|agi=3,sta=6
19565|Outrunner's Bow|135490|3|28|2|2|0|0|16.67|2.4|v819.12.1|agi=2,sta=5
20082|Woestave|135471|3|50|2|19|0|0|51.32|1.9|q824.0.0.50|sp_shadow=11,sta=3
20086|Dusksteel Throwing Knife|135427|2|50|2|16|0|0|27.78|1.8|q831.117.0.50|agi=7
20437|Outrider's Bow|135494|3|18|2|2|0|0|11.67|2.4|v818.60.2;p0|agi=2,sta=3
20438|Outrunner's Bow|135490|3|18|2|2|0|0|11.67|2.4|v819.12.1|agi=2,sta=3
20646|Sandstrider's Mark|135491|2|54|2|2|0|0|27.39|2.3|q842.841.0.54|sta=8
22254|Wand of Eternal Light|135464|3|52|2|19|0|0|55.67|1.5|d471.522.0|heal=9,int=6,mp5=2,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
22318|Malgen's Long Bow|135500|3|56|2|2|0|0|31.21|2.9|d471.859.0|ap=18,sta=4
22408|Ritssyn's Wand of Bad Mojo|135469|3|58|2|19|0|0|63.85|1.3|d532.583.20|sp=11,sta=5
228165|Dragonslayer's Javelin|135130|4|60|2|16|0|0|46.35|2.6|R701.702.0|ap=12,crit=0.5,sta=4
249385|Brilliant Wand|135469|3|55|2|19|0|0|59.58|1.2|c494.0|int=7,sp=9
270084|Master Hunter's Wand|135465|2|38|2|19|0|0|34.67|1.5|q703.121.0.28|sp=7
270106|Vicious Throwing Stars|135427|2|46|2|16|0|0|26.67|1.8|q801.404.2.46|agi=5,str=5
270107|Bloodstained Longbow|135496|2|46|2|2|0|0|23.33|2.7|q801.404.2.46|agi=6,sta=2
272594|Premier High Warlord's Recurve|135496|4|60|2|2|0|0|38.61|1.8|p0|ap=20,sta=10
272595|Premier High Warlord's Crossbow|135539|4|60|2|18|0|0|38.79|2.9|p0|ap=20,sta=10
272599|Premier High Warlord's Street Sweeper|135615|4|60|2|3|0|0|38.79|2.9|p0|ap=20,sta=10
272841|Premier Grand Marshal's Bullseye|135500|4|60|2|2|0|0|38.61|1.8|p0|ap=20,sta=10
272842|Premier Grand Marshal's Repeater|135533|4|60|2|18|0|0|38.79|2.9|p0|ap=20,sta=10
272846|Premier Grand Marshal's Hand Cannon|135617|4|60|2|3|0|0|38.79|2.9|p0|ap=20,sta=10
272999|Barbaric Crossbow|135531|3|13|2|18|0|0|9.5|2.0|d612.929.0|
273029|Golemsight Long Gun|134536|3|28|2|3|0|0|16.6|2.5|d914.933.0|agi=6
273033|Gravespike Repeater|135535|3|26|2|18|0|0|15.43|2.3|d934.936.0|ap=8
273043|Wand of Mana Concentration|135468|3|27|2|19|0|0|31.18|1.7|d934.939.0|int=4,mp5=2
273829|Concealed Hand Crossbow|135531|3|26|2|18|0|0|15.25|2.0|d9.875.0|rap=12
273843|Fallenroot Longbow|135491|3|23|2|2|0|0|13.86|2.2|d5.947.0|agi=2,sta=4
274084|Quilboar Blaster|135614|3|31|2|3|0|0|18.57|2.8|q151.62.1.29;q152.62.2.29|agi=4,spi=4
274092|Sharpened Cutlery|135426|3|19|2|16|0|0|14.72|1.8|d9.949.0|
274160|Quilrager Throwing Axe|135421|3|31|2|16|0|0|21.67|1.8|d62.273.0|barmor=40,str=4
274292|Houndmaster Boomerang|135646|3|31|2|16|0|0|21.67|1.8|d93.94.0|ap=4,sta=4
274293|Spellsever Crossbow|135536|3|34|2|18|0|0|20.83|2.4|d93.351.0|ap=8
274425|White Obsidian Wand|135469|3|39|2|19|0|0|41.47|1.7|d173.952.0|sp=6
274604|Frosty Blunderbuss|135612|3|35|2|3|0|0|21.25|2.8|d915.960.0|ap=10,sta=4
274643|Gutcutter Hatchet|135422|3|43|2|16|0|0|29.0|2.0|d360.965.0|ap=12,sta=6
274646|Arch of the Covenant|135503|3|42|2|2|0|0|24.62|2.6|d360.966.0|agi=5,r_nature=6
274655|Peacekeeper Wand|135475|3|43|2|19|0|0|45.53|1.9|d360.968.0|mp5=3,sp=4
274748|Booty Bay Bruiser's Buckshot|135611|3|30|2|3|0|0|18.04|2.8|v976.121.0;r975.6.0|ap=9,sta=3
274919|Neophyte's Wand|135471|2|35|2|19|0|0|32.75|2.0|q981.982.1.0|sp_shadow=7
275040|Head-Harvest Crossbow|135536|2|40|2|18|0|0|20.93|2.7|q997.982.2.0|agi=3,ap=6
275296|Deadwood Boomstick|135613|2|53|2|3|0|0|26.83|3.0|q1000.890.0.0|ap=8,sta=6
275439|Blunderflame Bone Bow|135496|2|52|2|2|0|0|26.61|2.8|q1004.890.1.0|
275441|Cremation Longbow|135496|2|52|2|2|0|0|26.61|2.8|q1004.890.2.0|
275837|Felflick's Fire Flicker|135473|2|53|2|19|0|0|51.25|2.4|q1021.890.0.0|sp=8
276332|Abigail's Hope|135536|2|52|2|18|0|0|26.48|2.7|q1028.890.2.0|sta=6,str=5
276735|Tidesong Wand|135463|3|47|2|19|0|0|51.0|2.0|d1037.1039.0|crit=0.5,int=4,sta=3
276902|Youngster's First Bow|135493|2|49|2|2|0|0|25.18|2.8|q1046.934.1.0|ap=7,sta=5
277254|Truthseeker's Bow|135489|3|40|2|2|0|0|23.75|2.8|q1048.0.0.0|agi=7,sta=3
277256|Dudd's Second-Favorite Wand|135463|2|40|2|19|0|0|35.67|1.5|q1061.121.0.0|int=5,mp5=1
278219|Featherstorm Longbow|7957680|4|60|2|2|0|0|40.17|2.9|R732.734.0|
278226|Wand of Forgotten Wails|7956964|4|60|2|19|0|0|85.5|2.0|R732.1074.0|int=7,sp=14,sta=5
278260|Wraithfang Knives|135428|4|60|2|16|0|0|46.39|1.8|R732.1070.0|ap=10,hit=1.1,sta=7
278305|Wand of Pale Light|7956964|4|60|2|19|0|0|85.29|1.7|R732.1071.0|heal=24,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=11
278540|Starlight Throwing Knives|135429|4|60|2|16|0|0|46.56|1.6|R732.1071.0|def=4,str=10
278666|Crystalstring Hornbow|7816779|4|60|2|2|0|0|40.19|2.7|R735.736.0|ap=14,hit=1.1,sta=6
278667|Sorrow's Reflection|7816757|4|60|2|19|0|0|85.56|1.8|R735.1084.0|crit=0.5,heal=24,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=4
278957|Buriza-Do Kyanon|7826351|4|60|2|18|0|0|40.16|3.1|R735.899.0|agi=8
279847|Unstable Power Core|135143|2|31|2|19|0|0|29.71|1.7|q1098.48.2.24|sta=4
279894|Calibrated Blunderbuss|135610|3|13|2|3|0|0|9.57|2.3|q1117.901.1.9|sta=3
279896|Deepblaze|135473|3|13|2|19|0|0|18.53|1.7|q1117.901.1.9|r_fire=3
280020|Deep Jungle Rifle|135613|3|58|2|3|0|0|32.26|3.1|d1122.1130.0|ap=14,hit=0.5,sta=5
280031|Sparklance Wand|135466|3|58|2|19|0|0|64.12|1.7|d1122.1135.0|crit=0.5,sp_arcane=7,spi=4
280083|Truesight Rifle|135612|3|52|2|3|0|0|29.29|2.8|d658.1146.0|ap=8,crit=0.5,sta=4
281600|Wail of Death|135474|2|56|2|19|0|0|54.17|1.8|o890.1167.0|spi=4,sta=6
282020|Stonegaze Wand|135465|2|46|2|19|0|0|42.33|1.5|o431.1187.0|heal=7,sta=6
282029|Reaver's Repeater|135616|2|53|2|3|0|0|27.04|2.7|o504.1191.0|rap=13,sta=5
282561|Siegebreaker's Blaster|135613|3|37|2|3|0|0|22.31|2.6|o68.1207.0|
282710|Dun Garok Rifle|135612|3|25|2|3|0|0|14.81|2.6|o55.1218.0|agi=3,spi=3
284050|High Elf's Recurve|135493|2|46|2|2|0|0|23.6|2.5|o404.1226.0|agi=3
284070|Dreadwhisper's Touch|135645|2|55|2|19|0|0|53.12|1.6|o559.1233.0|sta=11
284587|Ankle Slicers|135431|4|58|2|16|0|0|40.83|1.8|w|ap=12,sta=9
284859|Silithid Sinew Crossbow|135533|2|44|2|18|0|0|22.78|2.7|o397.1277.0|agi=3,sta=5
285100|Serrated Raptor Teeth|133724|2|35|2|16|0|0|19.71|1.7|o189.1285.0|agi=4
285275|Satchel of Copper Bombs|133626|2|13|2|16|0|0|8.0|2.0|c153.0|sta=2
285276|Satchel of Bronze Bombs|133635|2|28|2|16|0|0|15.25|2.0|c153.0|sta=4
285277|Satchel of Iron Bombs|133640|2|41|2|16|0|0|24.5|2.0|c153.0|sta=6
285278|Satchel of Dark Iron Bombs|133629|2|52|2|16|0|0|30.5|2.0|c153.0|sta=8
285279|Cracked Blacksmith Hammer|133057|2|17|2|16|0|0|10.0|2.2|c420.0|str=2
285280|Mithril Blacksmith Hammer|133057|2|34|2|16|0|0|19.29|2.1|c420.0|str=5
285281|Arcanite Blacksmith Hammer|133057|3|49|2|16|0|0|32.05|2.2|c420.0|spi=4,str=6
285284|Balanced Knives|135662|2|51|2|16|0|0|30.0|1.7|w|
285292|Dull Sawblade|134427|3|16|2|16|0|0|12.65|1.7|d3.45.0|ap=6,sta=2
285347|Alliance Outrunner Bow|135493|3|22|2|2|0|0|13.33|2.4|o60.1301.0|agi=4,spi=3
287004|Touch of the Depths|135467|3|35|2|19|0|0|37.11|1.9|d915.584.0|int=5,sp_frost=5
287026|Escape Plan|134536|3|49|2|3|0|0|27.86|2.8|d1037.584.0|agi=11
287036|Satyr's Touch|135469|3|54|2|19|0|0|58.42|1.9|w|hit=0.5,sta=9
287068|Excavated Dagger|135655|3|28|2|16|0|0|19.17|1.8|w|agi=4,str=4
287070|Skypierce Javelin|135128|3|40|2|16|0|0|27.41|2.9|w|crit=0.5,str=3
287071|Goblin Switchblade|135653|2|36|2|16|0|0|20.67|1.5|q142.121.0.30|agi=3
287072|Bladewhisper's Namesake|135650|2|37|2|16|0|0|21.43|2.1|q1023.982.1.0|sta=4
287073|Orwin's Axe|135419|2|38|2|16|0|0|22.5|2.0|q410.397.2.38|sta=4,str=4
287074|Lard's Lunch Slicer|135650|2|44|2|16|0|0|26.25|1.6|q1335.404.2.0|hp5=2,sta=5
287075|Belgrom's Revenge|132414|2|50|2|16|0|0|29.69|1.6|q1336.287.2.0|ap=14
287076|Noggle's Razorblade|135662|2|53|2|16|0|0|31.05|1.9|q1337.841.0.0|agi=7,str=2
287077|Demonbane Knife|135648|2|54|2|16|0|0|31.67|1.8|q1015.890.2.0|ap=6,spi=4
290333|Berdun's Trusty Rifle|135613|2|43|2|3|0|0|22.33|3.0|q1338.753.1.0;q1338.753.2.0|str=6
]==]
ns.LOOT[16] = [==[
1270|Finely Woven Cloak|133767|2|12|4|1|0|14|0|0|q17.18.1.12|spi=2
2805|Yeti Fur Cloak|133756|2|29|4|1|0|23|0|0|q61.55.1.29|agi=6,str=3
2902|Cloak of the Faith|133758|2|25|4|1|0|21|0|0|q42.24.1.23|spi=4,sta=4
2953|Watch Master's Cloak|133757|2|28|4|1|0|23|0|0|q23.24.1.20|sta=7
3449|Mystic Shawl|133765|2|12|4|1|0|14|0|0|q65.66.2.12|sp=2
3511|Cloak of the People's Militia|133766|2|10|4|1|0|14|0|0|q100.2.1.10|agi=2
3561|Resilient Poncho|133756|2|21|4|1|0|20|0|0|q58.20.1.18|sta=5
3582|Acidproof Cloak|133753|2|13|4|1|0|16|0|0|q91.66.2.9|sta=3
3749|High Apothecary Cloak|133765|2|25|4|1|0|21|0|0|q111.55.2.24|spi=5,sta=2
4113|Medicine Blanket|133762|2|40|4|1|0|30|0|0|q128.121.0.40|spi=9,sta=4
4114|Darktide Cape|133758|2|37|4|1|0|28|0|0|q129.121.0.37|agi=6,sta=7
4504|Dwarven Guard Cloak|133757|2|28|4|1|0|22|0|0|q155.20.1.28|agi=1,sta=6
4643|Grimsteel Cape|133754|2|30|4|1|0|23|0|0|q166.93.2.25|agi=2,sta=7
4772|Warm Cloak|133764|2|8|4|1|0|12|0|0|o79.175.46|spi=1
5193|Cape of the Brotherhood|133760|3|19|4|1|0|21|0|0|d3.191.30|agi=5,sta=3
5314|Boar Hunter's Cape|133762|2|15|4|1|0|17|0|0|q207.60.2.14|agi=3
5343|Barkeeper's Cloak|133755|2|13|4|1|0|16|0|0|q218.60.0.13|sta=3
5444|Miner's Cape|133763|3|17|4|1|0|20|0|0|d3.224.65|ap=4,sta=5
5610|Gustweald Cloak|133763|2|12|4|1|0|14|0|0|q229.209.1.12|sta=2
6314|Wolfmaster Cape|133762|3|22|4|1|0|22|0|0|d25.112.50|ap=10,sta=3
6340|Fenrus' Hide|134367|3|22|4|1|0|22|0|0|d25.85.50|agi=4,sta=6
6449|Glowing Lizardscale Cloak|132656|3|18|4|1|0|20|0|0|d196.251.50|agi=6,r_nature=2
6629|Sporid Cape|133769|3|17|4|1|0|20|0|0|d196.259.33|sta=6
6632|Feyscale Cloak|133754|3|16|4|1|0|19|0|0|d196.197.50|sp=3,sta=5
6667|Engineer's Cloak|133765|2|22|4|1|0|20|0|0|q264.30.0.16|int=2,sta=5
6745|Swiftrunner Cape|133765|2|30|4|1|0|23|0|0|q286.287.2.30|agi=6,sta=2
6751|Mourning Shawl|133763|2|27|4|1|0|22|0|0|q290.62.1.25|spi=-3,sta=8
6789|Ceremonial Centaur Blanket|133764|2|35|4|1|0|28|0|0|q292.98.0.30|int=2,spi=9
6832|Cloak of Blight|132656|3|37|4|1|0|30|0|0|q303.24.2.37|spi=13
6901|Glowing Thresher Cape|134305|3|24|4|1|0|23|0|0|d5.306.33|heal=7,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=8
7004|Prelacy Cape|133770|2|21|4|1|0|20|0|0|q322.5.1.18|heal=7,sp_arcane=2,sp_fire=2,sp_frost=2,sp_holy=2,sp_nature=2,sp_shadow=2,spi=3
7739|Timberland Cape|133769|2|13|4|1|0|16|0|0|q355.209.1.10|spi=3
9605|Repairman's Cape|133758|2|27|4|1|0|22|0|0|q390.370.1.25|heal=6,int=3,sp_arcane=2,sp_fire=2,sp_frost=2,sp_holy=2,sp_nature=2,sp_shadow=2,spi=5
9635|Master Apothecary Cape|133763|2|40|4|1|0|30|0|0|q398.48.2.38|int=1,spi=10
9648|Chainlink Towel|133757|2|43|4|1|0|31|0|0|q405.397.0.40|int=3,spi=10
9660|Stargazer Cloak|133760|2|38|4|1|0|28|0|0|q410.397.2.38|spi=10
9699|Garrison Cloak|133754|2|30|4|1|0|23|0|0|q417.98.1.30|agi=3,sta=6
9703|Scorched Cape|133774|2|38|4|1|0|28|0|0|q418.189.2.38|spi=9,sta=2
10638|Long Draping Cape|133770|2|10|4|1|0|14|0|0|q427.48.2.10|sta=2
10776|Silky Spider Cape|133769|3|37|4|1|0|30|0|0|d440.452.33|sta=10
10802|Wingveil Cloak|133754|2|47|4|1|0|34|0|0|d40.457.26|heal=7,sp_arcane=2,sp_fire=2,sp_frost=2,sp_holy=2,sp_nature=2,sp_shadow=2,spi=11
10821|Sower's Cloak|133762|2|10|4|1|0|14|0|0|q460.60.2.10|spi=2
10843|Featherskin Cape|133757|3|49|4|1|0|39|0|0|d40.465.31|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=15,sta=4
11311|Emberscale Cape|133760|3|42|4|1|0|34|0|0|d173.367.25|r_fire=4,sta=14
11623|Spritecaster Cape|133772|3|48|4|1|0|37|0|0|d471.472.25|int=6,sp=14,spi=6,sta=5
11626|Blackveil Cape|133770|3|48|4|1|0|38|0|0|d471.473.25|agi=14,spi=4,str=6
11677|Graverot Cape|133771|3|50|4|1|0|39|0|0|d471.478.33|barmor=40,spi=5,sta=15
11812|Cape of the Fire Salamander|133770|3|53|4|1|0|41|0|0|d471.492.25|dodge=0.5,r_fire=12,spi=6,sta=9
11858|Battlehard Cape|133760|2|40|4|1|0|30|0|0|q498.397.2.37|ap=10,sta=8
11873|Ethereal Mist Cape|133757|2|51|4|1|0|36|0|0|q508.509.1.49|int=3,spi=12
11930|The Emperor's New Cape|133772|3|55|4|1|0|43|0|0|d471.480.20|agi=8,sta=16
12066|Shaleskin Cape|133754|2|53|4|1|0|38|0|0|q530.471.0.52|agi=6,sta=11
12110|Raincaster Drape|133768|2|53|4|1|0|38|0|0|q534.471.2.52|crit=0.5,heal=16,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=7
12113|Sunborne Cape|133760|2|51|4|1|0|36|0|0|q535.471.2.48;q536.471.1.48|mp5=3,sp_fire=13,spi=5
12465|Nightfall Drape|133757|3|48|4|1|0|38|0|0|d40.455.5|sp=9,sta=14
12608|Butcher's Apron|133770|3|53|4|1|0|41|0|0|d538.550.50|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=15,sta=7
12905|Wildfire Cape|132657|3|56|4|1|0|43|0|0|d538.561.20|r_fire=20
12967|Bloodmoon Cloak|133757|3|58|4|1|0|45|0|0|d538.553.19|def=3,r_arcane=5,sta=17
12968|Frostweaver Cape|133770|3|58|4|1|0|45|0|0|d538.553.19|int=13,r_frost=10,sp_frost=13
13203|Armswake Cloak|133771|3|55|4|1|0|43|0|0|d538.570.33|ap=16,sta=15
13340|Cape of the Black Baron|133772|3|58|4|1|0|45|0|0|d532.583.14|agi=15,ap=20
13376|Royal Tribunal Cloak|133766|3|54|4|1|0|42|0|0|d532.586.17|int=16,sp=5,sta=5
13386|Archivist Cape|133771|3|56|4|1|0|43|0|0|d532.589.20|mp5=4
13397|Stoneskin Gargoyle Cape|133771|3|57|4|1|0|44|0|0|d532.592.33|agi=8,barmor=50,sta=14,str=7
14149|Subterranean Cape|133770|3|13|4|1|0|17|0|0|d612.613.33|hp5=5,str=3
15421|Shroud of the Exile|133759|3|58|4|1|0|45|0|0|q628.559.0.52|int=10,sp=12,spi=7,sta=7
15468|Windsong Drape|133757|2|25|4|1|0|21|0|0|q637.281.2.25|sp=5,spi=4
15703|Chemist's Smock|133763|2|50|4|1|0|36|0|0|q644.48.2.48|agi=3,sta=12
15789|Deep River Cloak|133768|2|51|4|1|0|36|0|0|q650.555.0.51|agi=11,sta=7
15804|Cerise Drape|133770|2|51|4|1|0|36|0|0|q654.559.1.51;q654.559.2.51|agi=6,int=6,spi=6,sta=7
15815|Hameya's Cloak|133770|2|55|4|1|0|39|0|0|q656.576.0.54|r_arcane=15
16315|Sergeant Major's Cape|133773|3|25|4|1|0|24|0|0|p9|agi=4,int=4,spi=4,sta=4,str=4
16336|Sergeant Major's Cape|133773|3|40|4|1|0|32|0|0|p9|agi=6,int=6,spi=6,sta=6,str=6
16337|Sergeant Major's Cape|133773|3|55|4|1|0|43|0|0|p9|agi=8,int=8,spi=8,sta=8,str=8
16341|Sergeant's Cloak|133759|3|45|4|1|0|36|0|0|p7|barmor=60,sta=14
16342|Sergeant's Cape|133773|3|58|4|1|0|45|0|0|p7|barmor=70,sta=17
16658|Wildhunter Cloak|133762|2|27|4|1|0|22|0|0|q678.12.2.20|ap=10,sta=2
16661|Soft Willow Cape|133767|2|23|4|1|0|20|0|0|q679.12.2.23|int=5
16990|Spritekin Cloak|133754|2|22|4|1|0|20|0|0|q691.30.2.18|agi=4,sta=3
17078|Sapphiron Drape|133768|4|60|4|1|0|52|0|0|R701.702.25|crit=0.5,int=11,r_arcane=6,r_frost=6,sp=18,sta=9
17523|Smokey's Drape|133770|2|54|4|1|0|38|0|0|q692.576.0.54|r_fire=10,sta=9
17739|Grovekeeper's Drape|133769|3|47|4|1|0|37|0|0|d710.715.33|r_nature=10,sta=12
18204|Eskhandar's Pelt|133759|4|60|4|1|0|50|0|0|R735.736.0|ap=16,crit=1,hit=1,sta=10
18328|Shadewood Cloak|133769|3|54|4|1|0|42|0|0|d737.742.19|r_nature=8,sta=8,str=13
18350|Amplifying Cloak|133770|3|56|4|1|0|43|0|0|d737.746.20|sp=15,spi=14
18382|Fluctuating Cloak|133766|3|57|4|1|0|44|0|0|d737.751.19|hp5=15
18389|Cloak of the Cosmos|133753|3|57|4|1|0|44|0|0|d737.750.19|heal=20,int=14,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=7
18427|Sergeant's Cloak|133759|3|30|4|1|0|26|0|0|p7|barmor=40,sta=9
18440|Sergeant's Cape|133773|3|30|4|1|0|26|0|0|p7|barmor=40,sta=9
18441|Sergeant's Cape|133773|3|45|4|1|0|36|0|0|p7|barmor=60,sta=14
18461|Sergeant's Cloak|133759|3|58|4|1|0|45|0|0|p7|barmor=70,sta=17
18495|Redoubt Cloak|133773|3|58|4|1|0|45|0|0|d737.772.0|def=7,sta=15
18496|Heliotrope Cloak|133754|3|55|4|1|0|43|0|0|d737.761.8|crit=1,int=10
18689|Phantasmal Cloak|133772|3|57|4|1|0|44|0|0|d580.616.14|barmor=70,sta=11,str=12
18734|Pale Moon Cloak|133763|3|57|4|1|0|44|0|0|d532.600.20|hit=0.3,r_shadow=10,sta=12,str=9
19083|Frostwolf Legionnaire's Cloak|133768|3|55|4|1|0|43|0|0|v791.706.2;v792.117.2;p0|ap=24,r_frost=5,sta=11
19084|Stormpike Soldier's Cloak|133770|3|55|4|1|0|43|0|0|v793.706.1;v794.117.1;p0|ap=24,r_frost=5,sta=11
19085|Frostwolf Advisor's Cloak|133768|3|55|4|1|0|43|0|0|v791.706.2;v792.117.2;p0|r_frost=5,sp=14,sta=11
19086|Stormpike Sage's Cloak|133770|3|55|4|1|0|43|0|0|v793.706.1;v794.117.1;p0|r_frost=5,sp=14,sta=11
19121|Deep Woodlands Cloak|133769|3|46|4|1|0|37|0|0|q804.404.2.46|int=9,sp=12,sta=6
19526|Battle Healer's Cloak|133770|3|58|4|1|0|45|0|0|v818.60.2|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=8,sta=11
19527|Battle Healer's Cloak|133770|3|48|4|1|0|38|0|0|v818.60.2|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=6,sta=9
19528|Battle Healer's Cloak|133770|3|38|4|1|0|31|0|0|v818.60.2|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=5,sta=8
19529|Battle Healer's Cloak|133770|3|28|4|1|0|25|0|0|v818.60.2|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=4,sta=6
19530|Caretaker's Cape|133765|3|58|4|1|0|45|0|0|v819.12.1|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=8,sta=11
19531|Caretaker's Cape|133765|3|48|4|1|0|38|0|0|v819.12.1|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=6,sta=9
19532|Caretaker's Cape|133765|3|38|4|1|0|31|0|0|v819.12.1|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=5,sta=8
19533|Caretaker's Cape|133765|3|28|4|1|0|25|0|0|v819.12.1|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=4,sta=6
19982|Duskbat Drape|133772|3|50|4|1|0|37|0|0|q823.0.0.50|agi=14
20068|Deathguard's Cloak|133754|4|60|4|1|0|50|0|0|v830.33.2;r829.8.2|agi=5,ap=34,sta=11
20073|Cloak of the Honor Guard|133754|4|60|4|1|0|50|0|0|v828.33.1;r827.8.1|agi=5,ap=34,sta=11
20218|Faded Hakkari Cloak|133765|3|54|4|1|0|42|0|0|q833.834.0.40|int=8,mp5=6,sta=5
20219|Tattered Hakkari Cape|133766|3|54|4|1|0|42|0|0|q833.834.0.40|hp5=12,sta=10,str=11
20427|Battle Healer's Cloak|133770|3|18|4|1|0|20|0|0|v818.60.2|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=2,sta=4
20428|Caretaker's Cape|133765|3|18|4|1|0|20|0|0|v819.12.1|heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=2,sta=4
22269|Shadow Prowler's Cloak|133772|3|58|4|1|0|45|0|0|d538.548.25|agi=16,sta=9
22330|Shroud of Arcane Mastery|133768|3|56|4|1|0|43|0|0|d471.859.0|int=10,sta=10
22337|Shroud of Domination|133771|3|59|4|1|0|45|0|0|d538.856.25|sta=8,str=17
219343|Filcher's Cowl|133754|3|45|4|1|0|36|0|0|q862.0.0.0|agi=11,spi=7
260168|Mourner's Shroud|133755|2|47|4|1|0|34|0|0|q879.753.0.0|sta=9,str=7
271097|Spiritwraith Drape|133764|3|13|4|1|0|17|0|0|d901.902.0|agi=3,spi=4
271716|Explorer's League Dustcover|133773|3|28|4|1|0|25|0|0|q913.914.1.24|agi=5,int=5,spi=5
271719|Furs of the Earthen Ring|133756|3|28|4|1|0|25|0|0|q916.914.2.24|int=5,spi=5,str=5
271810|Corpsefeeder's Shedding|133763|3|38|4|1|0|31|0|0|q920.921.0.0|agi=4,sta=11,str=4
271907|Expeditionary's Cape|133772|3|58|4|1|0|45|0|0|r922.6.1|int=16,spi=6,sta=8
271921|Expeditionary's Cape|133772|3|48|4|1|0|38|0|0|r922.6.1|int=14,spi=5,sta=7
271922|Expeditionary's Cape|133772|3|38|4|1|0|31|0|0|r922.6.1|int=11,spi=4,sta=6
272063|Darkspear Raider's Cloak|133772|3|58|4|1|0|45|0|0|v924.60.2;r923.6.2|int=16,spi=6,sta=8
272076|Darkspear Raider's Cloak|133772|3|48|4|1|0|38|0|0|v924.60.2;r923.6.2|int=14,spi=5,sta=7
272077|Darkspear Raider's Cloak|133772|3|38|4|1|0|31|0|0|v924.60.2;r923.6.2|int=11,spi=4,sta=6
272411|Arcanoweave Cloak|133757|3|60|4|1|0|46|0|0|v868.121.0|hit=1,int=8,sp=16
272413|Drape of Recovery|133758|3|60|4|1|0|46|0|0|v868.121.0|heal=31,mp5=4,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=8
272414|Howler's Furs|133762|3|60|4|1|0|46|0|0|v868.121.0|ap=28,hit=1,sta=8
272415|Stalwart Cloak|133768|3|60|4|1|0|46|0|0|v868.121.0|barmor=80,hit=1,sta=14
272451|Sergeant's Cloak|133759|3|45|4|1|0|36|0|0|p0|barmor=60,sta=14
272578|Premier Sergeant's Cloak|133759|3|55|4|1|0|43|0|0|p0|agi=8,int=8,spi=8,sta=8,str=8
272589|Premier Sergeant's Cape|133759|3|55|4|1|0|43|0|0|p0|barmor=67,sta=16
272698|Premier Sergeant's Cloak|133773|3|55|4|1|0|43|0|0|p0|agi=8,int=8,spi=8,sta=8,str=8
272699|Premier Sergeant's Cape|133773|3|55|4|1|0|43|0|0|p0|barmor=67,sta=16
273005|Satyrskin Cloak|133770|3|13|4|1|0|17|0|0|d612.930.0|r_fire=3,sta=3
273045|Drape of Shifting Energy|133770|3|27|4|1|0|24|0|0|d934.939.0|ap=12,spi=7
273825|Red Wool Cloak|133770|3|26|4|1|0|24|0|0|d9.875.0|heal=9,mp5=3,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
274035|Staghide Drape|133762|2|52|4|1|0|37|0|0|q948.890.0.0|agi=7,spi=8,sta=7
274149|Thornweaver Drape|133763|3|25|4|1|0|24|0|0|d62.876.0|sp=7,spi=6
274612|Waterlogged Burial Shroud|133767|3|35|4|1|0|29|0|0|d915.963.0|ap=12,crit=0.5,sta=7
274613|Priestess Cloak|133767|3|35|4|1|0|29|0|0|d915.959.0|heal=11,int=9,mp5=4,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
274645|Desert Ziggurat Drape|133759|3|43|4|1|0|34|0|0|d360.965.0|r_fire=7,r_nature=7,sta=9
274740|Quilted Cloak|133757|2|20|4|1|0|19|0|0|r973.4.0|agi=3,sta=4
274752|Sandstorm Cover|133758|2|40|4|1|0|30|0|0|v978.400.0;r977.5.0|sp=4,spi=8
275046|Twilight Overlord Drape|133774|2|41|4|1|0|30|0|0|q999.982.1.0|heal=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=9
275050|Cloak of the Cult|133774|2|41|4|1|0|30|0|0|q999.982.2.0|heal=11,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,sta=9
275668|Summit Drape|133769|2|54|4|1|0|38|0|0|q1008.890.0.0|int=10,str=8
275711|Chimaera Wing Cape|133762|3|56|4|1|0|43|0|0|q1011.890.0.0|heal=22,r_nature=10,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=10
275833|Bristlecone Cloak|133755|2|52|4|1|0|37|0|0|q1019.890.0.0|sta=10
276072|Soulwoven Drape|133772|3|56|4|1|0|43|0|0|d580.618.0|heal=20,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=8
276737|Cloak of the Tidemistress|133757|3|47|4|1|0|37|0|0|d1037.1039.0|barmor=60,hit=0.5,sta=13
276901|Uncle's Heroism|133754|2|49|4|1|0|35|0|0|q1046.934.1.0|spi=6,str=10
277205|Cloak of the Divine Storm|133756|3|30|4|1|0|26|0|0|q1049.0.1.0|sp_holy=8,sta=5,str=5
277206|Brilliant Cloak|133768|2|36|4|1|0|27|0|0|q1050.117.0.0|int=5,sp=6,sta=5
277207|Well-Weathered Cloak|133759|2|35|4|1|0|26|0|0|q1051.68.0.0|hp5=8,sta=6
278215|Drape of the Black Thorn|133753|4|60|4|1|0|50|0|0|R732.733.0|ap=28,crit=1,sta=14
278259|Phantom Commander Cloak|7583589|4|60|4|1|0|52|0|0|R732.1070.0|agi=23,ap=10
278270|Decayer's Drape|7583598|4|60|4|1|0|50|0|0|R732.928.0|hit=1,sp=16,sta=8
278317|Shroud of Vitality|7699544|4|60|4|1|0|52|0|0|R732.1072.0|heal=37,int=7,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15,sta=8
278412|Cloak of the Unerring|7699247|4|60|4|1|0|54|0|0|R732.1073.0|agi=7,hit=1,sta=12,str=16
278446|Cloak of the Verdant Conclave|133761|4|60|4|1|0|54|0|0|R732.1077.0|def=7,exp=16,sta=10,str=10
278514|Shroud of Bygone Thrones|7672669|4|60|4|1|0|50|0|0|R732.1074.0|agi=11,int=11,sta=12,str=11
278539|Astral Veil|7672594|4|60|4|1|0|52|0|0|R732.1070.0|hit=1.1,int=10,sp=19,sta=10
278550|Regent's Veil|7699053|4|60|4|1|0|52|0|0|R701.702.0|def=4,hit=1,sta=21,str=7
278917|Drape of the Black March|7699043|4|60|4|1|0|55|0|0|R735.1081.0|crit=1.5,heal=26,int=6,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=8
278962|Omenfur Pelt|7699435|4|60|4|1|0|50|0|0|R735.1086.0|agi=18,hit=1.3,sta=10
279835|Vine Pruner's Cloak|133765|2|31|4|1|0|24|0|0|q1094.74.1.24|sp=5,sta=6
279848|Construct Cloak|133754|2|31|4|1|0|24|0|0|q1098.48.2.24|spi=5,str=5
279855|Torn Cultist Cloak|133771|2|41|4|1|0|30|0|0|q1100.896.1.39|int=7,mp5=3
279865|Grave Shroud|133762|2|18|4|1|0|18|0|0|q1102.0.1.16;q1103.0.2.15|sta=3,str=3
279884|South Seas Shroud|133754|2|37|4|1|0|28|0|0|q1112.915.0.34|def=3,spi=3,sta=7
279891|Guidance of Ursoc|133760|2|52|4|1|0|37|0|0|q1115.658.0.47|sta=4,str=10
279892|Wisdom of Ursol|133757|2|52|4|1|0|37|0|0|q1115.658.0.47|heal=14,int=10,mp5=4,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5
279899|Catacomb Cloak|133763|2|12|4|1|0|15|0|0|q1120.0.0.10|ap=3,sta=2
280045|Regal Direhorn Drape|133770|3|58|4|1|0|45|0|0|d1122.1131.0|ap=18,sp=12,sta=11
280062|Cloak of the Fleshborer|133763|3|55|4|1|0|43|0|0|d658.1138.0|agi=6,int=6,spi=6,sta=6,str=6
280205|Cloak of Wild Majesty|133755|4|60|4|1|0|55|0|0|R732.1078.0|haste=10,heal=33,int=11,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=6,sta=11
281319|Golem War Cloak|133772|3|27|4|1|0|24|0|0|q1162.20.1.0|barmor=72,str=6
281599|Ragged Colors|133757|2|55|4|1|0|39|0|0|o890.1166.0|ap=25,spi=5
281746|Kurmokk's Pelt|134354|2|37|4|1|0|28|0|0|o121.1174.0|def=4,str=7
282005|Saltwater Shawl|133757|2|40|4|1|0|30|0|0|o301.1179.0|int=7,spi=7
284100|Horseman's Unyielding Shroud|133772|3|57|4|1|0|44|0|0|o576.1238.0|ap=27,sta=13
284197|Hide of Mongress|133755|2|47|4|1|0|34|0|0|o509.1248.0|def=5,sta=8
284262|Howling Hide|133770|2|52|4|1|0|37|0|0|o555.1258.0|str=12
284383|Faerie Dragon's Skin|133769|3|27|4|1|0|24|0|0|o30.1264.0|sp_nature=8,spi=5,sta=5
284866|Windserpent Scaled Cloak|133769|2|46|4|1|0|33|0|0|o397.1278.0|agi=10,hit=0.5
285329|Raptor Hide Cloak|133769|3|16|4|1|0|19|0|0|o60.1292.0|spi=3,sta=4
286572|Ogre Casting Cloak|133764|2|46|4|1|0|33|0|0|o400.1313.0|sp=5,str=10
286994|Tattered Kirin Tor Cloak|133757|3|28|4|1|0|25|0|0|d934.584.0|hit=0.5,int=8
287044|Predator's Shroud|133769|3|55|4|1|0|43|0|0|d1122.584.0|agi=9,ap=11,sta=14
]==]
ns.LOOT[17] = [==[
872|Rockslicer|135419|3|18|2|1|0|0|19.7|3.3|d3.4.5|r_nature=7,str=7
1155|Rod of the Sleepwalker|135143|3|24|2|10|0|0|23.75|2.8|d5.13.50|spi=11,sp=32
1264|Headbasher|133482|3|24|2|5|0|0|23.7|2.3|q16.9.1.22|int=10,sta=5,str=9
1317|Hardened Root Staff|135153|2|22|2|10|0|0|18.33|3.3|q31.9.1.22|spi=9,str=1
1566|Edge of the People's Militia|135326|2|12|2|8|0|0|11.21|2.9|q38.2.1.9|sta=5
1893|Miner's Revenge|134709|2|15|2|1|0|0|13.0|3.5|q44.3.1.15|spi=6
2000|Archeus|135278|2|30|2|8|0|0|23.94|3.3|q46.24.1.28|
2042|Staff of Westfall|135147|3|19|2|10|0|0|20.5|3.0|q51.3.1.14|int=5,spi=6,heal=48,sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16
2280|Kam's Walking Stick|135143|3|24|2|10|0|0|23.75|2.8|d9.57.1|agi=10,int=3,sp=32
2907|Dwarven Tree Chopper|135419|2|16|2|1|0|0|13.03|3.3|q70.36.1.16|exp=6
2950|Icicle Rod|135152|2|20|2|10|0|0|16.84|3.8|q77.20.1.20|int=4,sp_frost=10
3103|Coldridge Hammer|133052|2|7|2|5|0|0|8.33|2.7|q64.8.1.6|spi=1,str=1
3191|Arced War Axe|132397|3|21|2|1|0|0|21.67|3.3|d25.82.50|sta=9,str=9
3209|Ancient War Sword|135280|2|27|2|8|0|0|21.67|3.3|q83.20.1.23|sta=6,str=9
3440|Bonecracker|133479|2|8|2|5|0|0|9.06|3.2|q89.90.2.7|str=3
3446|Darkwood Staff|135153|2|8|2|10|0|0|9.06|3.2|q89.90.2.7|sta=3
3452|Ceranium Rod|135144|2|17|2|10|0|0|14.44|2.7|q92.66.2.10|sta=7
3586|Logsplitter|132402|2|11|2|1|0|0|10.83|3.6|q106.66.2.9|sta=2,str=3
3822|Runic Darkblade|135272|2|27|2|8|0|0|21.67|3.3|q118.55.2.19|
4128|Silver Spade|134436|2|36|2|5|0|0|30.14|3.7|q142.121.0.30|spi=15,sta=4
4134|Nimboya's Mystical Staff|135150|2|41|2|10|0|0|35.65|2.3|q147.121.2.30|int=8,spi=15,sp=38
4548|Servomechanic Sledgehammer|133041|2|36|2|5|0|0|30.23|2.2|q163.33.0.35|exp=10
4939|Steady Bastard Sword|135344|2|6|2|8|0|0|7.59|2.7|q177.178.2.4|agi=2
4964|Goblin Smasher|133052|2|7|2|5|0|0|8.23|3.1|q179.79.2.5|str=2
4983|Rock Pulverizer|133054|2|37|2|5|0|0|31.22|3.7|q185.68.1.30|ap=34
5187|Rhahk'Zor's Hammer|133046|3|16|2|5|0|0|18.44|3.2|d3.4.95|sp=8,sta=8
5194|Taskmaster Axe|135424|3|18|2|1|0|0|19.63|2.7|d3.193.35|spi=8,sta=8,heal=45,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15
5200|Impaling Harpoon|135130|3|17|2|6|0|0|18.96|2.4|d3.195.30|agi=9,int=5
5201|Emberstone Staff|135150|3|17|2|10|0|0|19.0|3.0|d3.195.40|r_fire=8,sta=8,sp=24
5306|Wind Rider Staff|135225|2|15|2|10|0|0|13.04|2.8|q203.60.2.10|spi=6
5318|Zhovur Axe|135572|2|15|2|1|0|0|13.06|3.1|q202.60.2.12|sta=6
5322|Demolition Hammer|133053|2|21|2|5|0|0|17.61|2.3|q212.60.2.17|str=9
5340|Cauldron Stirrer|135145|2|10|2|10|0|0|10.16|3.1|q216.60.2.10|sta=4
5345|Stonewood Hammer|133052|2|9|2|5|0|0|9.53|3.2|q219.60.2.9|sta=3
5613|Staff of the Purifier|135160|2|18|2|10|0|0|15.27|3.7|q231.209.1.13|spi=8
5614|Seraph's Strike|135328|2|26|2|8|0|0|21.09|3.2|q231.209.1.13|spi=10,str=3
5615|Woodsman Sword|135352|2|15|2|8|0|0|13.03|3.3|q232.209.1.12|agi=2,sta=5
5626|Skullchipper|132417|2|15|2|1|0|0|13.0|3.5|q233.209.1.15|sta=1,str=6
5813|Emil's Brand|135280|2|27|2|8|0|0|21.61|3.1|q236.12.1.24|sta=3,str=11
5815|Glacial Stone|133484|2|26|2|5|0|0|20.97|3.6|q11.12.1.18|
6093|Orc Crusher|133482|2|22|2|5|0|0|18.19|3.6|q22.18.1.18|sta=4,str=8
6094|Piercing Axe|135419|2|14|2|1|0|0|12.58|3.3|q53.3.1.14|agi=6
6186|Trogg Slicer|135356|2|13|2|8|0|0|11.91|3.4|q80.36.1.13|spi=5
6215|Balanced Fighting Stick|135145|2|8|2|10|0|0|8.86|2.2|q242.243.1.5|agi=2,sta=2
6318|Odo's Ley Staff|135164|3|21|2|10|0|0|21.72|2.9|d25.246.50|spi=12,sta=5,heal=52,sp_arcane=17,sp_fire=17,sp_frost=17,sp_holy=17,sp_nature=17,sp_shadow=17
6505|Crescent Staff|135141|3|19|2|10|0|0|20.34|2.9|q258.196.2.11|agi=7,int=7,sta=7,sp=26
6631|Living Root|135162|3|18|2|10|0|0|19.66|2.9|d196.259.33|r_nature=9,spi=5,sta=2,heal=45,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15
6641|Haunting Blade|135315|3|22|2|8|0|0|22.37|3.8|d25.260.50|heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11
6679|Armor Piercer|135128|2|25|2|6|0|0|19.81|2.6|d62.269.80|agi=11
6687|Corpsemaker|135562|3|29|2|1|0|0|28.95|3.8|d62.271.50|sta=8,str=15
6689|Wind Spirit Staff|135138|3|29|2|10|0|0|28.94|3.3|d62.272.50|spi=16,sta=6,heal=71,sp_arcane=23,sp_fire=23,sp_frost=23,sp_holy=23,sp_nature=23,sp_shadow=23
6830|Bonebiter|132395|3|39|2|1|0|0|38.82|3.4|q302.93.1.34|sta=10,str=20
6905|Reef Axe|135576|3|22|2|1|0|0|22.42|3.3|d5.307.50|heal=24,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,str=8
6909|Strike of the Hydra|135352|3|26|2|8|0|0|25.61|3.3|d5.309.33|
6953|Verigan's Fist|133042|3|26|2|5|2|0|25.62|3.2|q310.0.1.20|int=6,spi=10,sta=5
6975|Whirlwind Axe|132403|3|35|2|1|1|0|35.56|3.6|q317.0.0.30|sta=15,str=16
6976|Whirlwind Warhammer|133045|3|35|2|5|1|0|35.74|3.4|q317.0.0.30|sta=15,str=16
6977|Whirlwind Sword|135313|3|35|2|8|1|0|35.52|2.9|q317.0.0.30|sta=15,str=16
7230|Smite's Mighty Hammer|133046|3|18|2|5|0|0|19.71|3.5|d3.192.20|agi=4,str=11
7689|Morbid Dawn|135302|3|30|2|8|0|0|30.17|2.9|d93.349.33|sta=15,str=10
7710|Loksey's Training Stick|135155|3|31|2|10|0|0|31.29|3.1|d93.94.33|ap=28
7713|Illusionary Rod|135466|3|34|2|10|0|0|34.71|3.4|d93.351.25|crit=1,int=6,spi=7,sta=10,sp=44
7717|Ravager|135575|3|37|2|1|0|0|37.29|3.5|d93.352.25|
7723|Mograine's Might|133488|3|39|2|5|0|0|38.82|3.4|d93.354.25|int=16,sta=14,str=8
9408|Ironshod Bludgeon|135165|3|37|2|10|0|0|37.2|2.5|d173.365.33|sta=20,str=8
9413|The Rockpounder|133049|3|44|2|5|0|0|42.7|3.7|d173.368.33|crit=2,str=5
9416|Grimlok's Charge|135131|3|42|2|6|0|0|40.93|2.7|d173.369.33|agi=15,sta=15,str=10
9418|Stoneslayer|135357|3|44|2|8|0|0|42.69|3.9|d173.368.33|
9425|Pendulum of Doom|135578|3|39|2|1|0|0|38.88|4.0|d173.10.0|
9449|Manual Crowd Pummeler|133489|3|29|2|5|0|0|29.0|2.0|d370.373.50|agi=5,str=16
9452|Hydrocane|135152|3|27|2|10|0|0|26.61|2.8|d370.374.33|r_frost=15,sp=36
9459|Thermaplugg's Left Arm|132394|3|31|2|1|0|0|31.3|2.7|d370.376.25|int=4,sta=5,str=17
9475|Diabolic Skiver|135124|3|44|2|6|0|0|42.76|2.9|d360.378.25|
9477|The Chief's Enforcer|135225|3|45|2|10|0|0|43.53|3.4|d360.379.20|
9513|Ley Staff|135158|2|10|2|10|128|0|7.07|2.9|q336.0.1.10;q337.0.2.10|int=1,spi=1
9514|Arcane Staff|135147|2|10|2|10|128|0|7.07|2.9|q334.0.1.10;q335.0.2.10|int=1,spi=1
9517|Celestial Stave|135151|3|35|2|10|128|0|35.67|3.0|q343.0.0.35|int=8,sp=46
9521|Skullsplitter|132397|2|36|2|1|0|0|30.17|2.9|q381.33.2.30|sta=4,str=15
9527|Spellshifter Rod|135473|2|43|2|10|0|0|37.22|2.7|q383.360.0.40|int=17,sta=6,sp=40
9603|Gritroot Staff|135159|2|5|2|10|0|0|6.92|2.6|q389.226.1.4|sta=1
9604|Mechanic's Pipehammer|133479|2|27|2|5|0|0|21.61|2.8|q390.370.1.25|int=12
9626|Dwarven Charge|132400|2|37|2|1|0|0|31.21|2.9|q395.173.1.35|sta=11,str=12
9678|Tok'kar's Murloc Basher|133480|2|38|2|5|0|0|32.32|2.8|q414.301.2.35|sta=18
9679|Tok'kar's Murloc Chopper|135562|2|38|2|1|0|0|32.5|3.2|q414.301.2.35|sta=6,str=15
9683|Strength of the Treant|135162|2|45|2|10|0|0|38.92|3.7|q416.397.2.40|int=18,sta=7,sp=42
10652|Will of the Mountain Giant|135575|2|46|2|1|0|0|39.46|2.8|q416.397.2.40|sta=14,str=15
10698|Enchanted Azsharite Felbane Staff|135150|2|55|2|10|0|0|46.61|2.8|q432.121.0.45|ap=40
10758|X'caliboar|135355|3|37|2|8|0|0|37.27|3.3|d440.447.33|sta=7,str=20
10799|Headspike|135129|3|46|2|6|0|0|44.17|3.0|d40.456.33|def=7,sta=18,str=15
10826|Staff of Lore|135164|2|43|2|10|0|0|37.26|3.1|q463.400.0.43|int=5,spi=18,sp=40
10844|Spire of Hakkar|135169|3|49|2|10|0|0|46.47|3.4|d40.465.31|spi=16,sta=16,sp=62
11265|Cragwood Maul|133053|3|37|2|5|0|0|37.14|2.8|q303.24.2.37|sta=24
11750|Kindling Stave|135155|3|48|2|10|0|0|45.86|2.9|d471.486.25|crit=1,int=12,r_fire=10,sta=10,sp=60
11786|Stone of the Earth|135357|3|53|2|8|0|0|48.12|3.2|d471.490.25|barmor=120,sta=28
11803|Force of Magma|133046|3|51|2|5|0|0|48.12|3.2|d471.491.25|str=14
11809|Flame Wrath|135124|3|53|2|6|0|0|48.18|3.3|d471.492.25|sta=17,str=10
11816|Angerforge's Battle Axe|135576|3|53|2|1|0|0|48.08|2.6|d471.493.20|sta=11,str=22
11854|Samophlange Screwdriver|135356|2|14|2|8|0|0|12.6|2.5|q496.60.2.10|spi=6
11857|Sanctimonial Rod|135148|2|41|2|10|0|0|35.65|3.1|q497.397.1.40|spi=17,sta=4,sp=38
11864|White Bone Spear|135128|2|48|2|6|0|0|40.37|2.7|q500.287.2.48|int=3,sta=21
11907|Beastslayer|132401|2|50|2|1|0|0|42.58|3.3|q516.512.0.50|ap=36
11921|Impervious Giant|133045|3|52|2|5|0|0|48.89|2.7|d471.521.0|barmor=30,crit=1.5,hit=1,sta=18
11931|Dreadforge Retaliator|132416|3|55|2|1|0|0|50.54|3.7|d471.480.20|ap=42,crit=1,parry=1,sta=8
11932|Guiding Stave of Wisdom|135167|3|55|2|10|0|0|50.45|3.3|d471.480.20|mp5=6,r_frost=20,spi=10,sta=11,heal=127,sp_arcane=42,sp_fire=42,sp_frost=42,sp_holy=42,sp_nature=42,sp_shadow=42
12000|Limb Cleaver|132393|2|50|2|1|0|0|42.71|2.4|q523.471.1.50;q524.471.2.50|sta=6,str=21
12243|Smoldering Claw|135574|3|49|2|6|0|0|46.55|2.9|d40.455.5|r_fire=10
12463|Drakefang Butcher|135317|3|48|2|8|0|0|45.93|2.7|d40.455.5|str=15
12469|Mutilator|135272|3|42|2|8|0|0|41.2|2.5|d360.539.0|parry=1
12583|Blackhand Doomsaw|135574|3|58|2|6|0|0|54.0|3.5|d538.546.8|
12592|Blackblade of Shahram|135330|4|58|2|8|0|0|59.43|3.5|d538.548.1|
12782|Corruption|135277|3|53|2|8|0|0|49.7|3.3|c420.290|sta=30,str=30
12969|Seeping Willow|133054|3|58|2|5|0|0|53.89|3.6|d538.553.19|
13161|Trindlehaven Staff|135166|3|56|2|10|0|0|52.14|2.1|d538.563.14|int=25,mp5=6,sta=12,sp=70
13163|Relentless Scythe|135316|3|57|2|8|0|0|53.03|3.3|d538.563.14|agi=9,exp=10,parry=1,sta=11,str=20
13167|Fist of Omokk|133041|3|55|2|5|0|0|51.36|3.3|d538.564.17|sta=12,str=29
13249|Argent Crusader|135150|3|57|2|10|0|0|53.0|3.0|q575.576.0.55|int=30,spi=10,sta=6,heal=135,sp_arcane=45,sp_fire=45,sp_frost=45,sp_holy=45,sp_nature=45,sp_shadow=45
13285|The Blackrock Slicer|135581|3|54|2|1|0|0|49.75|4.0|d538.579.60|
13348|Demonshear|135312|3|58|2|8|0|0|53.82|3.8|d532.533.19|
13372|Slavedriver's Cane|135145|3|57|2|10|0|0|51.41|3.9|d532.585.14|sta=12,str=29
13393|Malown's Slam|133476|3|56|2|5|0|0|52.11|3.8|d532.590.17|
13505|Runeblade of Baron Rivendare|135315|4|58|2|8|0|0|59.44|3.6|d532.583.1|
13937|Headmaster's Charge|133445|4|57|2|10|0|0|58.45|2.9|d580.593.1|spi=20,sta=30,sp=90
13982|Warblade of Caer Darrow|135349|3|58|2|8|0|0|53.94|3.3|q610.580.0.57|
13983|Gravestone War Axe|135579|3|57|2|1|0|0|53.09|3.4|d580.603.11|
14531|Frightskull Shaft|133050|3|57|2|5|0|0|50.44|3.4|d580.615.14|
14541|Barovian Family Sword|135273|3|57|2|8|0|0|52.14|2.1|d580.616.14|
15105|Staff of Noh'Orahil|135151|2|35|2|10|256|0|28.89|2.7|q620.0.0.35|crit=1,int=4,sp_fire=39,sta=3
15106|Staff of Dar'Orahil|135149|2|35|2|10|256|0|28.89|2.7|q621.0.0.35|hit=1,int=11,sp_shadow=39,sta=3
15109|Staff of Soran'ruk|135146|3|20|2|10|256|0|21.21|2.9|q304.0.0.20|sp_fire=34,sp_shadow=34,sta=14
15397|Oakthrush Staff|135145|2|12|2|10|0|0|9.46|2.8|q624.209.1.12|int=2,sta=2
15418|Shimmering Platinum Warhammer|133044|3|58|2|5|0|0|53.87|3.1|q628.559.0.52|
15424|Axe of Orgrimmar|132395|3|13|2|1|0|0|16.06|3.3|q629.287.2.9|spi=6,sta=6
15444|Staff of Orgrimmar|135225|3|13|2|10|0|0|16.06|3.3|q629.287.2.9|agi=6,int=6,sp=18
15464|Brute Hammer|133053|2|24|2|5|0|0|19.09|3.3|q635.281.2.24|agi=1,sta=8,str=4
15854|Dancing Sliver|135144|3|57|2|10|0|0|51.25|2.4|q661.580.0.57|int=12,spi=29,sp=68
16889|Polished Walking Staff|135157|2|20|2|10|0|0|15.96|2.6|q687.12.2.20|int=7,sta=3
16894|Clear Crystal Rod|135469|2|16|2|10|0|0|13.71|3.1|q688.30.2.15|int=5,sta=4
17004|Sarah's Guide|135147|2|56|2|10|0|0|47.2|2.5|q697.576.2.56|int=15,sta=20,sp=54
17730|Gatorbite Axe|132395|3|48|2|1|0|0|45.78|3.2|d710.713.33|
17743|Resurgence Rod|135225|3|48|2|10|0|0|45.79|3.8|q709.710.2.45;q709.710.1.45|hp5=11,mp5=11,heal=112,sp_arcane=37,sp_fire=37,sp_frost=37,sp_holy=37,sp_nature=37,sp_shadow=37
17766|Princess Theradras' Scepter|133047|3|49|2|5|0|0|46.47|3.4|d710.711.27|
18082|Zum'rah's Vexing Cane|135147|3|43|2|10|0|0|41.85|2.7|d360.731.50|int=10,sta=10,sp=54
18311|Quel'dorai Channeling Rod|135151|3|53|2|10|0|0|49.64|2.8|d737.738.25|int=18,mp5=8,spi=8,sta=8,heal=124,sp_arcane=41,sp_fire=41,sp_frost=41,sp_holy=41,sp_nature=41,sp_shadow=41
18324|Waveslicer|132408|3|53|2|1|0|0|49.68|3.1|d737.740.20|crit=1,str=23
18353|Stoneflower Staff|135145|3|56|2|10|0|0|52.17|3.0|d737.747.25|barmor=110,crit=1,hp5=18,int=24,sp=70
18410|Sprinter's Sword|135329|2|54|2|8|0|0|44.29|2.8|q758.737.0.54|
18420|Bonecrusher|133477|3|58|2|5|0|0|53.83|3.0|q759.737.1.56;q759.737.2.56|crit=1,str=26
18481|Skullcracking Mace|133480|2|55|2|5|0|0|46.56|3.2|d737.772.0|agi=7,str=22
18502|Monstrous Glaive|135579|3|57|2|6|0|0|53.1|2.9|d737.774.25|ap=24,parry=1,sta=23
18520|Barbarous Blade|135291|3|58|2|8|0|0|53.91|3.2|d737.775.23|ap=50,crit=1
18531|Unyielding Maul|133059|3|57|2|5|0|0|52.97|3.2|d737.772.0|barmor=240,def=11,sta=15
18534|Rod of the Ogre Magi|135169|3|58|2|10|0|0|53.89|2.7|d737.772.0|crit=1,int=20,spi=11,sta=14,sp=72
18538|Treant's Bane|132401|4|58|2|1|0|0|59.44|2.7|d737.772.0|crit=2,sta=9,str=10
18717|Hammer of the Grand Crusader|133043|3|58|2|5|0|0|53.89|2.7|d532.533.19|int=26,spi=17,sta=10,heal=135,sp_arcane=45,sp_fire=45,sp_frost=45,sp_holy=45,sp_nature=45,sp_shadow=45
18725|Peacemaker|135130|3|54|2|6|0|0|50.44|3.4|d532.586.17|ap=56,crit=1
18759|Malicious Axe|132409|3|58|2|1|0|0|52.9|3.1|d580.781.25|ap=28,sta=30
19022|Nat Pagle's Extreme Angler FC-5000|132931|2|45|2|20|0|0|38.83|3.0|q785.404.2.44|
19101|Whiteout Staff|135167|3|60|2|10|0|0|55.65|3.1|v791.706.2;v792.117.2|int=25,sta=25,sp=74
19102|Crackling Staff|135157|3|60|2|10|0|0|55.65|3.1|v793.706.1;v794.117.1|int=25,sta=25,sp=74
19106|Ice Barbed Spear|135127|3|58|2|6|0|0|53.89|3.6|q795.706.2.51;q796.706.1.51|agi=21,sta=20,str=13
19323|The Unstoppable Force|133050|4|55|2|5|0|0|56.53|3.6|v793.706.1;v794.117.1|crit=2,sta=17,str=18
19566|Advisor's Gnarled Staff|135162|3|58|2|10|0|0|53.97|2.9|v818.60.2|int=13,mp5=8,sta=21
19567|Advisor's Gnarled Staff|135162|3|48|2|10|0|0|45.86|2.9|v818.60.2|int=11,mp5=7,sta=18
19568|Advisor's Gnarled Staff|135162|3|38|2|10|0|0|38.1|2.9|v818.60.2|int=9,mp5=6,sta=14
19569|Advisor's Gnarled Staff|135162|3|28|2|10|0|0|27.76|2.9|v818.60.2|int=7,mp5=4,sta=11
19570|Lorekeeper's Staff|135165|3|58|2|10|0|0|53.97|2.9|v819.12.1|int=13,mp5=8,sta=21
19571|Lorekeeper's Staff|135165|3|48|2|10|0|0|45.86|2.9|v819.12.1|int=11,mp5=7,sta=18
19572|Lorekeeper's Staff|135165|3|38|2|10|0|0|38.1|2.9|v819.12.1|int=9,mp5=6,sta=14
19573|Lorekeeper's Staff|135165|3|28|2|10|0|0|27.76|2.9|v819.12.1|int=7,mp5=4,sta=11
19970|Arcanite Fishing Pole|132931|3|60|2|20|0|0|17.5|3.0|q821.0.0.60|
20069|Ironbark Staff|135466|4|55|2|10|0|0|56.47|3.4|v828.33.1;r827.8.1|barmor=120,crit=2,int=15,sta=18,sp=88
20083|Hunting Spear|135125|3|50|2|6|0|0|45.0|3.1|q825.0.0.50|crit=1,mp5=6,sta=17
20220|Ironbark Staff|135466|4|55|2|10|0|0|56.47|3.4|v830.33.2;r829.8.2|barmor=120,crit=2,int=15,sta=18,sp=88
20425|Advisor's Gnarled Staff|135162|3|18|2|10|0|0|19.66|2.9|v818.60.2|int=4,mp5=3,sta=8
20434|Lorekeeper's Staff|135165|3|18|2|10|0|0|19.66|2.9|v819.12.1|int=4,mp5=3,sta=8
20504|Lightforged Blade|135349|3|50|2|8|0|0|44.85|3.3|q836.0.1.50|r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5,sp_holy=17,sta=12,str=12
20536|Soul Harvester|135358|3|50|2|10|0|0|44.85|3.3|q837.0.0.50|hit=1,int=16,sp_shadow=73,sta=19
20556|Wildstaff|135225|3|50|2|10|0|0|45.0|2.5|q835.0.2.50|crit=1,hit=1,int=10,sta=10,str=10,sp=60
20724|Corrupted Blackwood Staff|135144|2|58|2|10|0|0|48.24|3.4|q846.841.0.58|int=22,sta=11,sp=54
22208|Lavastone Hammer|133047|3|53|2|5|0|0|49.71|3.4|d471.485.20|int=12,sp=20,sta=14,str=13
22314|Huntsman's Harpoon|135129|3|56|2|6|0|0|52.22|3.6|d737.858.17|agi=30
22333|Hammer of Divine Might|133041|3|57|2|5|0|0|53.1|2.1|d580.857.20|int=26,sta=21,heal=135,sp_arcane=45,sp_fire=45,sp_frost=45,sp_holy=45,sp_nature=45,sp_shadow=45
22335|Lord Valthalak's Staff of Command|135144|3|59|2|10|0|0|53.81|2.1|d538.856.25|hit=1,int=21,sta=21,sp=72
22394|Staff of Metanoia|135166|3|57|2|10|0|0|53.1|2.1|d580.616.14|int=15,spi=22,sta=15,heal=135,sp_arcane=45,sp_fire=45,sp_frost=45,sp_holy=45,sp_nature=45,sp_shadow=45
22406|Redemption|135160|3|56|2|10|0|0|52.14|2.1|d532.588.10|mp5=12,spi=12,heal=131,sp_arcane=43,sp_fire=43,sp_frost=43,sp_holy=43,sp_nature=43,sp_shadow=43
22458|Moonshadow Stave|135165|3|50|2|10|0|0|45.0|3.7|q854.0.0.50|crit=1,mp5=8,sp=60
228166|Key to the Kingdom|237379|4|60|2|10|0|0|67.12|3.3|R701.702.0|crit=1,int=23,spi=18,sta=22,sp=98
249392|Glimmering Staff|135156|3|25|2|10|0|0|24.55|2.2|c494.0|int=11,sta=11,sp=34
249393|Soulstaff|135168|3|25|2|10|0|0|24.44|1.8|c494.0|spi=11,sta=11,sp=34
249453|Radiant Staff|135150|3|45|2|10|0|0|43.33|2.4|c494.0|int=19,sta=19,sp=56
249454|Dreamstaff|135151|3|45|2|10|0|0|43.33|2.4|c494.0|spi=19,sta=19,heal=105,sp_arcane=35,sp_fire=35,sp_frost=35,sp_holy=35,sp_nature=35,sp_shadow=35
250613|Thorium Greatmace|133047|3|50|2|5|0|0|47.36|3.6|c420.0|sp=23,str=21
250619|Legionite Glaive|135128|3|58|2|6|0|0|53.91|3.2|c420.0|agi=16,ap=54,hit=1
251533|Forsaken Greataxe|132409|3|19|2|1|0|0|20.5|3.0|q870.871.2.15|sta=4,str=8
251534|Gnarled Necromancer's Staff|135153|3|19|2|10|0|0|20.36|2.8|q870.871.2.15|spi=10,sp=26
260166|Rageroar's Best Club|1061047|2|47|2|5|0|0|40.3|3.3|q878.753.0.0|spi=15,str=15
260186|Darkblade|135276|2|50|2|8|0|0|42.58|3.3|q883.431.2.0|
260207|Staff of Archmage Selwyn|135144|2|50|2|10|0|0|42.6|2.5|q884.753.1.0|int=16,sta=16,sp=48
260214|Staff of Wild Beasts|135187|2|55|2|10|0|0|46.6|2.5|q887.658.0.45|crit=1,spi=19,sp=52
260215|Wild Malleus|133476|2|55|2|5|0|0|46.47|3.4|q887.658.0.45|agi=11,spi=8,sta=12,str=13
266151|Twisted Bough of the World Tree|7957679|4|60|2|10|1104|0|61.5|3.0|R732.894.0|int=38,spi=15,sta=10,heal=176,sp_arcane=58,sp_fire=58,sp_frost=58,sp_holy=58,sp_nature=58,sp_shadow=58
266153|Taldramir, the Whispering Wood|7957679|5|60|2|10|1104|0|69.33|3.0|u|int=40,spi=16,sta=11,heal=188,sp_arcane=62,sp_fire=62,sp_frost=62,sp_holy=62,sp_nature=62,sp_shadow=62
267369|Wolfsbane|135326|3|26|2|8|2|0|25.59|3.4|q897.0.2.20|int=10,sta=9
270018|Hammerbone|133052|3|19|2|5|0|0|20.44|3.4|q258.196.2.11|spi=10,str=7
270027|Ursine Hammer|133053|2|22|2|5|0|0|18.44|3.2|q31.9.1.22|agi=5,int=5,spi=5
270071|Dark Hearted Hammer|133053|2|35|2|5|0|0|28.95|3.8|q141.121.1.30|sta=8,str=12
270078|Guardian Staff|135145|2|37|2|10|0|0|31.25|2.4|q395.173.1.35|agi=11,sta=11
270085|Master Hunter's Spellsword|135352|2|38|2|8|0|0|32.5|2.4|q703.121.0.28|sp=14,str=12
270108|Bloodied Longmace|133048|2|46|2|5|0|0|38.7|2.7|q801.404.2.46|sta=21
270228|Golemheart Stave|135155|3|13|2|10|0|0|16.09|3.2|d901.903.0|r_fire=9,sp=18
271203|Segmented Spider Leg|135146|3|15|2|10|0|0|17.5|3.6|d871.906.0|agi=9,spi=5
271215|Coldspire Staff|135144|3|19|2|10|0|0|20.28|3.6|d871.911.0|r_frost=13,sp_frost=32
271217|Corpse Chopper|132415|3|16|2|1|0|0|18.19|3.6|d871.909.0|
271667|Ironwood Destroyer|133053|2|28|2|5|0|0|22.21|3.4|q912.20.1.24|sp_nature=19
271766|Heavehammer|133046|3|28|2|5|0|0|27.73|3.3|q916.914.2.24;q913.914.1.24|ap=32,barmor=60
271767|Healer's Staff|135147|3|28|2|10|0|0|27.69|2.6|q916.914.2.24;q913.914.1.24|mp5=5,sta=12,heal=67,sp_arcane=22,sp_fire=22,sp_frost=22,sp_holy=22,sp_nature=22,sp_shadow=22
271800|Scavenged Magram Armament|135128|3|35|2|6|0|0|37.17|3.0|q919.98.0.0|agi=5,ap=12,sta=14
271801|Abandoned Ferocity|132408|3|35|2|1|0|0|37.19|3.2|q919.98.0.0|agi=4,sta=12,str=10
271803|Greatstaff of the Necrokhans|135145|3|35|2|10|0|0|37.17|3.0|q919.98.0.0|int=12,spi=6,sta=16,sp=48
271924|Rebels' Rugged Reaper|132409|3|58|2|1|0|0|53.87|3.1|r922.7.1|sta=8,str=33
271925|Rebels' Rugged Reaper|132409|3|48|2|1|0|0|45.81|3.1|r922.7.1|sta=7,str=27
271926|Rebels' Rugged Reaper|132409|3|38|2|1|0|0|38.06|3.1|r922.7.1|sta=5,str=22
272079|Darkspear Raider's Reaper|132409|3|58|2|1|0|0|53.87|3.1|v924.60.2;r923.7.2|sta=8,str=33
272080|Darkspear Raider's Reaper|132409|3|48|2|1|0|0|45.81|3.1|v924.60.2;r923.7.2|sta=7,str=27
272081|Darkspear Raider's Reaper|132409|3|38|2|1|0|0|38.06|3.1|v924.60.2;r923.7.2|sta=5,str=22
272179|Greatsword of Great Pasts|135324|2|38|2|8|0|0|32.5|2.6|q925.921.0.0|int=9,str=14
272593|Premier High Warlord's Battle Axe|132415|4|60|2|1|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272601|Premier High Warlord's Pulverizer|133047|4|60|2|5|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272602|Premier High Warlord's Pig Sticker|135124|4|60|2|6|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272603|Premier High Warlord's War Staff|133729|4|60|2|10|0|0|64.67|3.0|p0|int=18,sta=37,sp=96
272604|Premier High Warlord's Greatsword|135358|4|60|2|8|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272682|Premier High Warlord's Destroyer|133484|4|60|2|5|0|0|64.61|3.8|p0|int=21,sp=25,sta=26,str=14
272840|Premier Grand Marshal's Sunderer|132401|4|60|2|1|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272848|Premier Grand Marshal's Battle Hammer|133040|4|60|2|5|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272849|Premier Grand Marshal's Glaive|135131|4|60|2|6|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272850|Premier Grand Marshal's Stave|135151|4|60|2|10|0|0|64.67|3.0|p0|int=18,sta=37,sp=96
272851|Premier Grand Marshal's Claymore|135349|4|60|2|8|0|0|64.61|3.8|p0|crit=1,sta=36,str=19
272858|Premier Grand Marshal's Demolisher|133060|4|60|2|5|0|0|64.61|3.8|p0|int=21,sp=25,sta=26,str=14
273037|Felbough Arm|135131|3|29|2|6|0|0|28.83|3.0|d934.937.0|agi=10,hit=1,r_nature=9
273040|Spine of the Devourer|135144|3|28|2|10|0|0|27.78|3.6|d934.938.0|sta=14,sp=36
273046|Guardian's Dualblade|135423|3|28|2|1|0|0|27.86|3.5|d934.940.0|
273817|Graverobber's Shovel|134435|3|23|2|5|0|0|22.97|3.7|d9.946.0|sta=10,ap=12
273819|Boneslicer|135128|3|23|2|6|0|0|22.75|2.0|d9.946.0|
273841|Twilight Maul|133046|3|23|2|5|0|0|22.88|3.3|d5.947.0|sp=12
274158|Death Prophet Spine|135154|3|26|2|10|0|0|25.54|2.8|d62.270.0|mp5=5,sta=11,sp=34
274270|Weed Whacker|135424|2|52|2|1|0|0|44.19|3.1|q950.890.0.0|str=12
274381|Coldbringer Spine|3386335|3|38|2|10|0|0|38.04|2.8|d440.449.0|hit=1,sp_frost=59,spi=20
274419|Bear Poking Stick|135158|3|53|2|6|0|0|49.69|3.2|v898.890.0|agi=24,ap=27,sta=9
274420|Wisepaw Totem|135187|3|53|2|10|0|0|49.69|3.2|v898.890.0|int=23,sta=19,sp=66
274430|Rock Sentinel Slicer|132395|3|39|2|1|0|0|38.93|2.8|d173.952.0|int=12,heal=94,sp_arcane=31,sp_fire=31,sp_frost=31,sp_holy=31,sp_nature=31,sp_shadow=31
274431|Sandstorm Staff|135147|3|41|2|10|0|0|40.5|3.0|d173.366.0|mp5=8,sp_nature=64,sta=13
274432|Stone Keeper Spire|135148|3|44|2|10|0|0|42.66|3.2|d173.368.0|barmor=180,sta=19,heal=105,sp_arcane=35,sp_fire=35,sp_frost=35,sp_holy=35,sp_nature=35,sp_shadow=35
274484|Axe of Inevitable Ruin|132392|3|37|2|1|0|0|37.17|3.0|d173.365.0|
274485|Axe of Lingering Dread|132392|3|39|2|1|0|0|38.83|3.0|d173.952.0|dodge=1,parry=1
274601|Harpoon of Command|135127|3|35|2|6|0|0|35.74|3.4|d915.959.0|dodge=1,hit=0.5,sta=15
274606|Bloodspine Staff|135468|3|36|2|10|0|0|36.52|3.3|d915.961.0|int=11,spi=12,sta=12,sp=46
274654|Sandfury Guillotine|132407|3|43|2|1|0|0|41.18|3.4|d360.968.0|crit=1,heal=47,sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16
274940|Unbalanced Fighting Stick|135128|2|35|2|6|0|0|28.83|3.0|q983.982.1.0|sta=8,str=13
274944|Bloodsnout Striker|135128|2|35|2|6|0|0|28.91|3.2|q983.982.2.0|ap=18,sta=11
274963|Rot-Covered Harpoon|135129|2|37|2|6|0|0|31.2|2.5|q987.982.0.0|
275001|Bloodied Gutslicer|135311|3|40|2|8|0|0|39.58|3.6|d896.990.0|agi=14,spi=10,sta=17
275011|Thud Hammer|133046|2|41|2|5|0|0|35.57|3.5|q993.982.2.0|sta=13,str=13
275291|Staff of the Deeproar|135167|2|53|2|10|0|0|44.85|3.3|q1000.890.0.0|int=12,spi=14,sta=13,heal=94,sp_arcane=31,sp_fire=31,sp_frost=31,sp_holy=31,sp_nature=31,sp_shadow=31
275645|Reforged Spear|135126|2|54|2|6|0|0|45.74|3.4|q1006.890.0.0|sta=13,str=14
275648|Purified Gnarlybark Staff|135139|2|54|2|10|0|0|45.81|3.1|q1006.890.0.0|crit=1,spi=19,sp=52
275701|Copper Plated Pipe|133025|2|53|2|10|0|0|45.0|3.2|q1010.890.0.0|agi=20,int=12
275729|Rusty Propeller Blade|135355|2|52|2|8|0|0|44.17|3.6|q1012.890.1.0|spi=5,str=21
275742|Demonbane Blade|135277|2|54|2|6|0|0|45.74|3.4|q1015.890.2.0|ap=38
276069|Gravetoll Gavel|133489|3|54|2|5|0|0|50.45|3.3|d580.617.0|int=21,spi=13,sta=16,heal=127,sp_arcane=42,sp_fire=42,sp_frost=42,sp_holy=42,sp_nature=42,sp_shadow=42
276102|Bladewind|135277|2|37|2|8|0|0|31.33|3.0|q1023.982.1.0|sta=4,str=10
276203|Primitive Fishing Pole|135129|3|40|2|6|0|0|39.55|3.3|v1026.982.0;r1025.6.0|agi=10,sta=20,str=7
276335|Polished Doomguard Edge|135345|2|55|2|8|0|0|46.47|3.4|q1029.890.0.0|ap=44,sta=5
276397|Hand of the Zealous|133489|3|56|2|5|0|0|51.35|3.7|d532.1034.0|crit=1,int=16,sta=22,sp=68
276403|Scarlet Bonebreaker|133488|3|56|2|5|0|0|51.39|3.6|d532.1035.0|ap=22,spi=15,sta=23
276732|Alcaz Willcrusher|133479|3|47|2|5|0|0|45.0|3.2|d1037.1038.0|crit=1,dodge=1,str=20
277253|Staff of Brutal Cunning|135148|2|38|2|10|0|0|32.42|3.3|q1060.397.1.0|int=6,spi=15
278202|Dreampiercer|7957673|4|60|2|6|0|0|67.03|3.2|R732.733.0|spi=15,sta=19,str=22
278217|Wyr'raendor, the Rotcleaver|7957675|4|60|2|1|0|0|67.03|3.7|R732.928.0|sta=24,str=29
278228|Halberd of Regret|7957673|4|60|2|6|0|0|66.88|2.4|R732.1075.0|agi=10,def=11,r_shadow=13,sta=31,str=17
278229|Soulrip Staff|7957678|4|60|2|10|0|0|67.1|3.1|R732.1076.0|crit=2,int=19,sta=28,sp=98
278427|Worldspine Maul|7957559|4|60|2|5|0|0|67.0|3.5|R732.1078.0|crit=1,sp=20,sta=32,str=22
278477|Sorlandris, Branch of a Thousand Shapes|7957678|4|60|2|10|0|0|67.22|2.7|R732.1078.0|agi=25,int=16,sta=19,str=17
278478|Temerabor, Greatsword of Reckoning|7957677|4|60|2|8|0|0|67.0|3.5|R732.1078.0|agi=9,sta=20,str=31
278614|Strataspike|7816731|4|60|2|6|0|0|67.08|3.6|R735.1082.0|agi=25,crit=1,int=24,sta=14
278661|Hexcalibur|7816780|4|60|2|8|0|0|67.06|3.4|R735.1084.0|int=16,sp_holy=13,sta=20,str=28
278664|Gallowsbough|7816758|4|60|2|10|0|0|67.12|3.3|R735.1083.0|crit=1.5,int=32,sta=24,heal=184,sp_arcane=61,sp_fire=61,sp_frost=61,sp_holy=61,sp_nature=61,sp_shadow=61
278669|Blackmaw Chopper|7816778|4|60|2|1|0|0|67.12|3.3|R735.1086.0|agi=32,hit=1.5,int=15,sta=23
278671|Parallax|135141|4|60|2|10|0|0|67.03|3.2|R735.1085.0|haste=20,int=25,mp5=4,sta=27,sp=98
278678|Drazhuul, Harvester of Empires|135126|4|60|2|6|0|0|67.11|3.8|R735.1081.0|hit=1.6,sta=16,str=25
278991|Ancient Verdict|133047|4|60|2|5|0|0|58.53|3.4|R735.10.0|def=7,r_nature=15,sta=30,str=20
279480|Bigger Rock on Bigger Stick|133479|3|42|2|5|0|0|41.18|3.4|q1091.896.2.40;q1091.896.1.40|str=14
279841|Defender of Dalaran|133041|3|31|2|5|0|0|31.21|3.3|q1096.934.1.30|int=9,sta=13,str=9
279844|Striking Staff|135165|3|31|2|10|0|0|31.29|3.1|q1096.934.2.30|int=14,sta=6,str=9
279853|Stick No Rock|135159|3|42|2|10|0|0|41.06|3.3|q1091.896.2.40;q1091.896.1.40|hp5=22,spi=18,str=10,heal=101,sp_arcane=33,sp_fire=33,sp_frost=33,sp_holy=33,sp_nature=33,sp_shadow=33
279864|Monstrous Cleaver|135324|2|18|2|8|0|0|15.15|3.3|q1102.0.1.16;q1103.0.2.15|ap=4,sta=6
279885|Ceremonial Mallet|133043|3|37|2|5|0|0|37.22|3.6|q1113.121.2.30|ap=22,sta=15
279895|Ironforge Greathammer|133058|3|13|2|5|0|0|15.97|3.1|q1117.901.1.9|
279910|Beastslayer's Trident|135127|3|57|2|6|0|0|53.03|3.3|q1126.1122.1.55|agi=26,hit=1.6
280018|Hammer of Thundering Hooves|133477|3|58|2|5|0|0|53.94|3.3|d1122.1130.0|crit=1,sta=17,str=24
280023|Nanaya's Control Spire|133450|3|58|2|10|0|0|53.91|3.2|d1122.1132.0|int=19,mp5=7,sp=72
280056|Flameslash Crescent|135580|3|54|2|1|0|0|50.56|3.6|d658.1136.0|crit=1,hit=1.5,int=8,str=19
280059|Tuskblade Halberd|135131|3|55|2|6|0|0|51.39|3.6|d658.1137.0|agi=14,exp=20,sta=18
280080|Claymore of Two Moons|135354|3|52|2|8|0|0|48.87|3.1|d658.1144.0|sta=17
280082|Staff of Sorrow|135166|3|52|2|10|0|0|49.03|3.6|d658.1145.0|hit=1.5,int=15,spi=21,sp=66
280206|Abysswalker Greathammer|7816733|4|60|2|5|0|0|67.08|3.6|R732.1075.0|sta=25,str=27
280604|Rage of the Storm|133522|3|35|2|5|0|0|35.56|3.6|q1149.0.2.30;q1149.0.1.30|sta=15,str=16
281308|Jameson's Backup Sword|135355|2|37|2|8|0|0|31.21|2.9|q1160.189.1.0|spi=11,str=11
281312|Fallen Dragon's Scepter|135145|3|27|2|10|0|0|26.62|3.4|q1161.20.1.0|int=11,spi=13,sp=36
281313|Trusty Sword|135274|3|27|2|8|0|0|26.67|3.3|q1161.20.1.0|spi=12,sta=12
281588|Nature's Cull|135572|3|55|2|6|0|0|51.36|3.3|q1164.890.2.0|ap=23,barmor=115,sta=26
281648|Gul'gash's Greathammer|133053|3|44|2|5|0|0|42.78|3.6|o982.1168.0|sp_arcane=21,sp_fire=21,sp_frost=21,sp_holy=21,sp_nature=21,sp_shadow=21,str=19
282003|Lost Chieftain's Greatsword|135324|2|36|2|8|0|0|30.15|3.4|o301.1177.0|sta=9,str=13
282007|Emerald Watcher's Dreamstaff|135154|3|44|2|10|0|0|42.67|3.0|o301.1180.0|int=19,spi=19,sp=56
282014|Twisted Shadow Staff|135145|2|45|2|10|0|0|38.75|2.0|o431.1185.0|sp_shadow=52,sta=21
282070|Gruklash's Basher|133058|2|56|2|5|0|0|47.36|3.6|o504.1194.0|spi=11,sta=13,str=18
282085|Dragonblood Greatsword|135329|3|57|2|8|0|0|53.0|3.5|o504.1198.0|sta=26,str=14
282632|Scalding Staff|135140|2|46|2|10|0|0|39.58|3.6|o442.1210.0|str=14
282702|Molok's Masher|133046|2|36|2|5|0|0|30.14|3.7|o33.1213.0|sta=17
284063|Witherbark Hatecleaver|132395|2|40|2|1|0|0|34.59|3.7|o404.1228.0|sp=15,str=13
284257|Icesworn Decapitator|132456|3|54|2|1|0|0|50.56|3.6|o555.1256.0|r_frost=10,sp=13,sta=18,str=17
284459|Dendweller's Hammer|133046|3|26|2|5|0|0|25.61|3.3|o30.1270.0|barmor=100,sta=12
284850|Naga Caster's Staff|135155|2|43|2|10|0|0|37.26|3.1|o397.1276.0|int=10,sta=15,sp=40
285328|Taurenbane's Family Cleaver|132395|3|23|2|1|0|0|22.94|3.4|o60.1291.0|sta=9
285332|Puncturing Spear|135130|3|19|2|6|0|0|20.32|3.1|o60.1295.0|
285350|Alliance Outrunner Staff|135148|3|21|2|10|0|0|21.6|2.5|o60.1303.0|spi=9,sta=9,sp=28
286408|Sword of Mourning|135326|3|53|2|8|0|0|49.71|3.4|q1304.0.2.50|crit=1,sp=18,str=22
286540|The Skyblade|135321|3|22|2|8|0|0|22.36|3.6|o60.1306.0|sp=6,sta=8,str=10
286641|Cannibal's Cleaver|132395|3|45|2|1|0|0|43.47|3.6|o301.1325.0|ap=17,sta=19
286977|Sword of the Fallen|135312|3|18|2|8|0|0|19.71|3.5|d871.1329.0|int=9,str=6
286983|Ancient Cleaver|135562|3|28|2|1|0|0|27.78|3.6|w|sp=14,str=12
287005|Sword of Dismemberment|135313|3|37|2|8|0|0|37.3|3.7|d915.584.0|
287015|Supreme Smasher|133046|3|42|2|5|0|0|41.18|3.8|d896.584.0|exp=15,sta=6,str=18
287025|Enchantresses' Spire|135140|3|49|2|10|0|0|46.46|2.4|d1037.1334.0|int=21,sta=21,sp=62
287046|Pylon Poker|135157|3|56|2|10|0|0|52.21|3.4|d1122.584.0|hit=1,spi=16,str=25
]==]
ns.LOOT[21] = [==[
1009|Compact Hammer|133045|2|8|2|4|0|0|6.96|2.3|q7.8.1.8|sta=1
1480|Fist of the People's Militia|133057|2|12|2|4|0|0|8.44|1.6|q38.2.1.9|str=2
2044|Crescent of Forlorn Spirits|132397|2|30|2|0|0|0|18.12|1.6|q52.24.1.22|spi=6
2169|Buzzer Blade|135641|3|16|2|15|0|0|14.0|1.5|d3.45.90|sp=22
2263|Phytoblade|135321|2|20|2|7|0|0|12.86|2.8|q19.20.1.20|
2816|Death Speaker Scepter|133482|3|28|2|4|0|0|21.43|2.8|d62.63.33|heal=68,hp5=12,sp_shadow=28
3154|Thelsamar Axe|132402|2|13|2|0|0|0|9.05|2.1|q80.36.1.13|agi=2
3400|Lucine Longsword|135321|2|22|2|7|0|0|14.0|2.5|q31.9.1.22|spi=3,sta=3
3462|Talonstrike|135302|2|19|2|7|0|0|12.19|1.6|q96.66.2.10|agi=3
3570|Bonegrinding Pestle|133481|2|11|2|4|0|0|8.12|2.4|q106.66.2.9|str=2
3755|Fish Gutter|132416|2|27|2|0|0|0|16.67|2.1|q115.55.1.25|spi=5
4122|Bookmaker's Scepter|133476|2|32|2|4|0|0|19.57|2.3|q136.121.1.30|int=6
4126|Guerrilla Cleaver|132415|2|30|2|0|0|0|17.68|2.8|q140.121.1.30|agi=3,sta=4
4511|Black Water Hammer|133044|2|35|2|4|0|0|22.22|2.7|q158.33.0.35|str=7
4948|Stinging Mace|133476|2|6|2|4|0|0|5.87|2.3|q177.178.2.4|str=1
4971|Skorn's Hammer|133046|2|7|2|4|0|0|6.48|2.7|q78.79.2.6|str=1
4977|Sword of Hammerfall|135350|2|36|2|7|0|0|23.04|2.3|q181.33.2.30|sta=5,str=4
4978|Ryedol's Hammer|133041|2|35|2|4|0|0|19.0|2.5|q182.68.1.35|str=6
5324|Engineer's Hammer|133057|2|11|2|4|0|0|8.12|2.4|q214.60.0.10|sta=2
5344|Pointed Axe|135419|2|9|2|0|0|0|7.11|1.9|q219.60.2.9|agi=1
5459|Defender Axe|132392|2|8|2|0|0|0|6.96|2.3|q225.226.1.4|barmor=10
5587|Thornroot Club|133490|2|8|2|4|0|0|6.9|2.1|q225.226.1.4|sta=1
5757|Hardwood Cudgel|133486|2|15|2|4|0|0|10.0|2.6|q232.209.1.12|sta=2,str=2
6194|Barreling Reaper|132408|2|27|2|0|0|0|16.58|1.9|q83.20.1.23|sta=5
6323|Baron's Scepter|133477|3|21|2|4|0|0|16.67|2.4|d25.247.50|sta=3,str=2,hp5=4
6504|Wingblade|135314|3|19|2|7|0|0|15.68|2.2|q258.196.2.11|agi=5,sta=2
6691|Swinetusk Shank|133723|3|30|2|15|0|0|23.0|1.5|d62.273.50|spi=4,sta=6,sp=40
6738|Bleeding Crescent|132403|2|30|2|0|0|0|18.12|2.4|q283.281.2.28|
6804|Windstorm Hammer|133042|2|33|2|4|0|0|20.48|2.1|q299.281.2.25|sta=4,str=3
6966|Elunite Axe|132395|2|10|2|0|1|0|7.78|2.7|q311.0.1.10|sta=1
6967|Elunite Sword|135274|2|10|2|7|1|0|7.62|2.1|q311.0.1.10|sta=1
6968|Elunite Hammer|133057|2|10|2|4|1|0|7.61|2.3|q311.0.1.10|sta=1
6978|Umbral Axe|132408|2|10|2|0|1|0|7.78|2.7|q318.0.1.10|sta=1
6979|Haggard's Axe|132392|2|10|2|0|1|0|7.78|2.7|q319.0.1.10|sta=1
6982|Umbral Mace|133487|2|10|2|4|1|0|7.61|2.3|q318.0.1.10|sta=1
6983|Haggard's Hammer|133045|2|10|2|4|1|0|7.61|2.3|q319.0.1.10|sta=1
6984|Umbral Sword|135274|2|10|2|7|1|0|7.62|2.1|q318.0.1.10|sta=1
6985|Haggard's Sword|135274|2|10|2|7|1|0|7.62|2.1|q319.0.1.10|sta=1
7115|Heirloom Axe|132408|2|10|2|0|1|0|7.78|2.7|q325.0.2.10|sta=1
7117|Heirloom Hammer|133049|2|10|2|4|1|0|7.61|2.3|q325.0.2.10|sta=1
7118|Heirloom Sword|135274|2|10|2|7|1|0|7.62|2.1|q325.0.2.10|sta=1
7326|Thun'grim's Axe|132392|2|10|2|0|1|0|7.78|2.7|q333.0.2.10|sta=1
7328|Thun'grim's Mace|133487|2|10|2|4|1|0|7.61|2.3|q333.0.2.10|sta=1
7329|Thun'grim's Sword|135274|2|10|2|7|1|0|7.62|2.1|q333.0.2.10|sta=1
7714|Hypnotic Blade|135643|3|34|2|15|0|0|26.79|1.4|d93.351.25|int=8,spi=3,sp=44
7721|Hand of Righteousness|133039|3|39|2|4|0|0|29.81|2.7|d93.353.33|spi=8,sta=7,heal=94,sp_arcane=31,sp_fire=31,sp_frost=31,sp_holy=31,sp_nature=31,sp_shadow=31
8708|Hammer of Expertise|133061|4|40|2|4|0|0|36.9|2.1|q359.0.0.0|
9419|Galgann's Firehammer|133054|3|42|2|4|0|0|31.59|2.2|d173.367.25|sp=54
9446|Electrocutioner Leg|135340|3|29|2|7|0|0|22.06|1.7|d370.372.33|
9457|Royal Diplomatic Scepter|133483|3|30|2|4|0|0|23.04|2.3|d370.375.33|spi=7,sta=3,heal=75,sp_arcane=25,sp_fire=25,sp_frost=25,sp_holy=25,sp_nature=25,sp_shadow=25
9478|Ripsaw|132398|3|45|2|0|0|0|33.33|2.7|d360.379.20|ap=10
9639|The Hand of Antu'sul|133486|3|45|2|4|0|0|33.33|2.7|d360.361.25|
9651|Gryphon Rider's Stormhammer|133038|2|48|2|4|0|0|31.48|2.7|q407.404.1.40|
9684|Force of the Hippogryph|132403|2|46|2|0|0|0|30.42|2.4|q416.397.2.40|agi=9
9686|Spirit of the Faerie Dragon|133060|2|46|2|4|0|0|30.38|2.6|q416.397.2.40|sta=9
10696|Enchanted Azsharite Felbane Sword|135662|2|55|2|7|0|0|35.75|2.0|q432.121.0.45|ap=18
10744|Axe of the Ebon Drake|132403|2|46|2|0|0|0|30.26|1.9|q443.442.0.40|str=9
10803|Blade of the Wretched|135348|3|49|2|7|0|0|35.71|2.1|d40.458.33|
10805|Eater of the Dead|132403|3|49|2|0|0|0|35.91|2.2|d40.458.33|ap=16
10828|Dire Nail|135652|3|51|2|15|0|0|36.67|1.5|d40.464.31|r_shadow=5
10837|Tooth of Eranikus|132398|3|51|2|0|0|0|37.08|2.4|d40.464.31|hit=1,str=6
10838|Might of Hakkar|133486|3|49|2|4|0|0|35.83|2.4|d40.465.31|hit=0.5,spi=3,sta=11
11086|Jang'thraze the Protector|135353|3|45|2|7|0|0|33.42|1.9|d360.379.20|
11120|Belgrom's Hammer|133047|2|50|2|4|0|0|32.86|2.8|q438.287.2.44|str=10
11121|Darkwater Talwar|135346|3|22|2|7|0|0|17.05|2.2|d5.6.33|
11684|Ironfoe|135847|4|55|2|4|0|0|43.54|2.4|d471.480.1|
11702|Grizzle's Skinner|132403|3|50|2|0|0|0|36.46|2.4|d471.481.25|agi=6,sta=6,str=8
11784|Arbiter's Blade|135324|3|52|2|7|0|0|35.21|2.4|d471.489.25|hit=0.7,int=5,sta=8,sp=60
11805|Rubidium Hammer|133046|3|51|2|4|0|0|36.75|2.0|d471.491.25|barmor=120,str=5
11817|Lord General's Sword|135326|3|53|2|7|0|0|36.92|2.6|d471.493.20|
11902|Linken's Sword of Mastery|135349|3|51|2|7|0|0|36.94|1.8|q515.512.0.47|
11906|Beastsmasher|133060|2|50|2|4|0|0|32.86|2.1|q516.512.0.50|ap=16
11920|Wraith Scythe|132404|3|51|2|0|0|0|37.05|2.2|d471.521.0|
11922|Blood-Etched Blade|135651|3|52|2|15|0|0|37.67|1.5|d471.521.0|hp5=8,sta=12,sp=66
11923|The Hammer of Grace|133044|3|52|2|4|0|0|37.59|2.7|d471.522.0|heal=124,sp_arcane=41,sp_fire=41,sp_frost=41,sp_holy=41,sp_nature=41,sp_shadow=41
11964|Swiftstrike Cudgel|133483|2|50|2|4|0|0|32.5|1.6|q523.471.1.50;q524.471.2.50|agi=5,hit=0.8
12621|Demonfork|135581|3|55|2|0|0|0|38.93|2.8|d538.551.33|
12709|Pip's Skinner|135343|3|58|2|15|0|0|41.15|1.3|d538.553.19|ap=20
12791|Barman Shanker|132797|3|51|2|15|0|0|36.5|2.0|d471.483.0|
12795|Blood Talon|135663|3|55|2|13|0|0|39.23|1.3|c420.300|
12940|Dal'Rend's Sacred Charge|135353|3|58|2|7|0|0|41.43|2.8|d538.546.8|crit=1,str=4
13349|Scepter of the Unholy|133482|3|58|2|4|0|0|41.25|2.4|d532.583.14|r_shadow=13,sp_shadow=88,sta=5
13360|Gift of the Elven Magi|135651|3|58|2|15|0|0|41.33|1.5|d532.533.19|int=10,spi=7,sta=6,heal=135,sp_arcane=45,sp_fire=45,sp_frost=45,sp_holy=45,sp_nature=45,sp_shadow=45
13408|Soul Breaker|135575|3|53|2|0|0|0|37.5|1.6|d532.595.20|
13952|Iceblade Hacker|132394|3|58|2|0|0|0|40.75|2.0|d580.581.16|
13953|Silent Fang|135351|3|57|2|7|0|0|40.62|1.6|d580.593.14|
13964|Witchblade|135661|3|57|2|15|0|0|40.62|1.6|d580.593.14|int=8,sp=72
14145|Cursed Felblade|135648|3|13|2|7|0|0|12.17|2.3|d612.613.33|
14576|Ebon Hilt of Marduk|135313|3|54|2|7|0|0|38.89|2.7|d580.617.6|
15445|Hammer of Orgrimmar|133060|3|13|2|4|0|0|12.41|2.9|q629.287.2.9|spi=3,str=3
15801|Valiant Shortsword|135326|2|53|2|7|0|0|34.52|2.1|q653.559.1.50;q653.559.2.50|int=11,sp=50
15863|Grave Scepter|133482|2|50|2|4|0|0|32.19|1.6|q666.555.0.50|int=8,spi=5,sp=46
16769|Furbolg Medicine Totem|133486|2|47|2|4|0|0|31.0|2.5|v682.509.0|spi=6,sta=6
17003|Skullstone Hammer|133731|2|56|2|4|0|0|36.3|2.7|q697.576.2.56|int=9,spi=3,sta=4
17039|Skullbreaker|133728|2|33|2|4|0|0|20.42|2.4|q699.440.2.28|int=5,sta=3
17710|Charstone Dirk|135650|3|49|2|15|0|0|35.94|1.6|d710.711.27|int=11,mp5=2,heal=116,sp_arcane=38,sp_fire=38,sp_frost=38,sp_holy=38,sp_nature=38,sp_shadow=38
17719|Inventor's Focal Sword|135312|3|48|2|7|0|0|35.23|2.2|d710.712.33|crit=1,sp=60
17780|Blade of Eternal Darkness|135279|4|49|2|15|0|0|39.33|1.5|d710.711.1|sp=62
17943|Fist of Stone|133054|3|48|2|4|0|0|35.28|1.8|d710.714.25|barmor=40
18044|Hurley's Tankard|132791|3|52|2|4|0|0|37.59|2.7|d471.483.25|agi=5,spi=3,sta=12
18048|Mastersmith's Hammer|133043|3|57|2|4|0|0|39.38|2.4|d538.598.14|hit=1,sta=10,sp=68
18203|Eskhandar's Right Claw|134297|4|60|2|13|0|0|51.67|1.5|R732.734.0|
18321|Energetic Rod|133488|3|54|2|4|0|0|38.7|2.3|d737.742.19|int=5,sp=68
18348|Quel'Serrar|135271|4|60|2|7|3|0|51.5|2.0|q745.701.0.60|sta=13
18372|Blade of the New Moon|135654|3|57|2|15|0|0|40.71|1.4|d737.750.19|sp_shadow=88,sta=15
18396|Mind Carver|135658|3|57|2|7|0|0|40.75|2.0|d737.751.19|sp=72
18491|Lorespinner|135657|3|54|2|15|0|0|37.67|1.5|q773.737.1.54;q773.737.2.54|int=6,mp5=3,spi=5,sta=5,heal=124,sp_arcane=41,sp_fire=41,sp_frost=41,sp_holy=41,sp_nature=41,sp_shadow=41
20035|Glacial Spike|135642|3|50|2|15|0|0|34.62|1.3|q826.0.0.50|int=4,sp=60
20070|Sageclaw|135311|4|55|2|15|0|0|43.24|1.7|v828.33.1;r827.8.1|barmor=30,crit=1,sta=8,sp=88
20214|Mindfang|135311|4|55|2|15|0|0|43.24|1.7|v830.33.2;r829.8.2|barmor=30,crit=1,sta=8,sp=88
20647|Black Crystal Dagger|135656|2|54|2|15|0|0|35.28|1.8|q842.841.0.54|int=3,mp5=4,sp=52
20648|Cold Forged Hammer|133059|3|58|2|4|0|0|41.4|2.5|q797.706.1.51;q798.706.2.51|int=9,mp5=3,sta=5
20723|Brann's Trusty Pick|134709|2|58|2|0|0|0|37.04|2.7|q845.841.0.58|str=11
22266|Flarethorn|135124|3|52|2|15|0|0|37.5|1.8|d471.482.25|int=5,r_fire=12,sp_fire=81
22315|Hammer of Revitalization|133039|3|56|2|4|0|0|40.0|2.7|d737.858.17|mp5=5,sta=5,heal=131,sp_arcane=43,sp_fire=43,sp_frost=43,sp_holy=43,sp_nature=43,sp_shadow=43
22332|Blade of Necromancy|135326|3|57|2|7|0|0|40.67|1.5|d580.857.20|sp=72
22404|Willey's Back Scratcher|135652|3|56|2|13|0|0|40.19|2.6|d532.588.10|ap=16,sta=12
227935|Hammer of the Fallen Thane|133720|3|55|2|4|0|0|38.64|2.2|q867.0.0.55|int=10,mp5=2,sta=5,sp=68
228162|Deceit|135311|4|60|2|15|0|0|51.25|1.6|R701.702.0|dodge=1,sta=9
260209|Truesong's Hammer|133049|2|50|2|4|0|0|32.86|2.8|q885.753.1.0|str=10
270005|Monastic Hammer|133048|2|14|2|4|0|0|9.52|2.1|q53.3.1.14|int=2
270069|Mindslicer|135651|2|36|2|15|0|0|22.89|1.9|q381.33.2.30|int=7,sp=34
270070|Madman's Blade|135651|2|35|2|15|0|0|22.11|1.9|q141.121.1.30|spi=7,sp=32
270088|Thane's Hammer|133043|2|40|2|4|0|0|26.59|2.2|q187.68.1.35|int=8,sp=38
270256|Durgen's Crescent Axe|132409|3|13|2|0|0|0|12.29|2.4|d901.905.0|str=4
271095|Fang of Magmatus|133723|3|13|2|15|0|0|12.06|1.7|d901.904.0|int=4,sp=18
271216|Scepter of the Abandoned|133728|3|17|2|4|0|0|14.62|2.6|d871.908.0|r_shadow=5,sp=24
271804|Soulsplatter Mace|133476|3|35|2|4|0|0|28.61|1.8|q919.98.0.0|int=6,spi=1,sta=3,sp=48
271928|Clever Expeditionary's Spellblade|135654|3|58|2|15|0|0|41.43|1.4|r922.7.1|int=11,spi=5,sta=8,sp=72
271929|Clever Expeditionary's Spellblade|135654|3|48|2|15|0|0|35.0|1.4|r922.7.1|int=10,spi=4,sta=7,sp=60
271930|Clever Expeditionary's Spellblade|135654|3|38|2|15|0|0|28.93|1.4|r922.7.1|int=8,spi=3,sta=5,sp=48
271936|Guerrilla's Jagged Mace|133042|3|58|2|4|0|0|41.43|2.8|r922.7.1|ap=10,sta=13
271937|Guerrilla's Jagged Mace|133042|3|48|2|4|0|0|35.18|2.8|r922.7.1|ap=9,sta=11
271938|Guerrilla's Jagged Mace|133042|3|38|2|4|0|0|29.29|2.8|r922.7.1|ap=7,sta=8
272083|Darkspear Insurgent's Spellblade|135654|3|58|2|15|0|0|41.43|1.4|v924.60.2;r923.7.2|int=11,spi=5,sta=8,sp=72
272084|Darkspear Insurgent's Spellblade|135654|3|48|2|15|0|0|35.0|1.4|v924.60.2;r923.7.2|int=10,spi=4,sta=7,sp=60
272085|Darkspear Insurgent's Spellblade|135654|3|38|2|15|0|0|28.93|1.4|v924.60.2;r923.7.2|int=8,spi=3,sta=5,sp=48
272091|Darkspear Skirmisher's Bludgeon|133053|3|58|2|4|0|0|41.43|2.8|v924.60.2;r923.7.2|ap=11,sta=13
272092|Darkspear Skirmisher's Bludgeon|133053|3|48|2|4|0|0|35.18|2.8|v924.60.2;r923.7.2|ap=9,sta=11
272093|Darkspear Skirmisher's Bludgeon|133053|3|38|2|4|0|0|29.29|2.8|v924.60.2;r923.7.2|ap=7,sta=8
272181|Phantasmal Shiv|135641|2|38|2|15|0|0|25.0|1.8|q925.921.0.0|int=4,sta=5,sp=36
272597|Premier High Warlord's Right Claw|134296|4|60|2|13|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272681|Premier High Warlord's Battle Mace|133039|4|60|2|4|0|0|49.83|2.9|p0|int=7,mp5=4,sta=14,heal=180,sp_arcane=60,sp_fire=60,sp_frost=60,sp_holy=60,sp_nature=60,sp_shadow=60
272683|Premier High Warlord's Spellblade|135662|4|60|2|15|0|0|49.75|2.0|p0|crit=0.5,int=11,sta=14,sp=96
272844|Premier Grand Marshal's Right Hand Blade|135643|4|60|2|13|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272856|Premier Grand Marshal's Mageblade|135662|4|60|2|15|0|0|49.75|2.0|p0|crit=0.5,int=11,sta=14,sp=96
272857|Premier Grand Marshal's Warhammer|133039|4|60|2|4|0|0|49.83|2.9|p0|int=7,mp5=4,sta=14,heal=180,sp_arcane=60,sp_fire=60,sp_frost=60,sp_holy=60,sp_nature=60,sp_shadow=60
272996|Trogg Scepter|133727|3|13|2|4|0|0|12.29|2.4|d612.929.0|spi=4,heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11
272998|Bone Knuckles|132369|3|13|2|13|0|0|12.25|2.0|d612.929.0|ap=6
273003|Searing Dagger|135639|3|13|2|15|0|0|12.19|1.6|d612.930.0|spi=4
273053|Tendonscraper Dagger|133723|3|28|2|15|0|0|21.56|1.6|d934.942.0|hp5=8,sta=5,sp=36
273297|Goblin Hammer|133482|3|18|2|4|0|0|15.25|2.0|d3.14.0|barmor=20,sta=4
273456|Cell Keeper's Claws|134297|3|17|2|13|0|0|14.6|2.5|d25.199.0|agi=2,ap=6
273637|Blade of Silverlaine|135275|3|21|2|7|0|0|16.52|2.3|d25.247.0|r_shadow=6,sp=28
273809|Hamhock's Cleaver|132392|3|25|2|0|0|0|18.86|2.2|d9.945.0|ap=8,str=4
273827|Debt Collector|135325|3|26|2|7|0|0|19.57|2.3|d9.875.0|sp=34
274603|Dreadfrost Saber|135714|3|35|2|7|0|0|27.5|2.4|d915.960.0|sta=8
274647|Farraki Kris|135651|3|42|2|15|0|0|31.56|1.6|d360.966.0|sp=54
274658|Dune Hacker|132404|3|42|2|0|0|0|31.74|2.3|d360.540.0|r_nature=10,sta=10,sp=54
274744|Barrens Basher|133046|3|20|2|4|0|0|15.95|2.1|v974.60.0;r973.6.0|sta=5,str=2
274948|Bottle of Powderfuse Port|132798|2|37|2|15|0|0|23.89|1.8|q984.982.0.0|int=7,heal=63,sp_arcane=21,sp_fire=21,sp_frost=21,sp_holy=21,sp_nature=21,sp_shadow=21
274998|Shadowlight Athame|135656|3|40|2|15|0|0|30.28|1.8|d896.989.0|int=5,sta=9,sp=52
275293|Barkskin Scepter|133482|2|53|2|4|0|0|34.5|2.0|q1000.890.0.0|int=13,sp=50
275647|Cleansed Ritual Kris|135648|2|54|2|15|0|0|35.0|1.6|q1006.890.0.0|spi=4,heal=97,sp_arcane=32,sp_fire=32,sp_frost=32,sp_holy=32,sp_nature=32,sp_shadow=32
275698|Yaely's Mending Tool|134520|2|53|2|4|0|0|34.6|2.5|q1010.890.0.0|int=11,heal=94,sp_arcane=31,sp_fire=31,sp_frost=31,sp_holy=31,sp_nature=31,sp_shadow=31
275836|Acolyte Blade|135661|2|52|2|15|0|0|33.89|1.8|q1020.890.0.0|spi=8,sta=5,sp=50
276404|Masterwork Crimson Hammer|133039|3|56|2|4|0|0|39.38|2.4|d532.1035.0|spi=10,sta=10,heal=127,sp_arcane=42,sp_fire=42,sp_frost=42,sp_holy=42,sp_nature=42,sp_shadow=42
276903|Shimmerwine Shanker|132798|2|47|2|15|0|0|31.18|1.7|q1047.934.1.0|agi=7,sta=4
278221|Eventide Blade|7957676|4|60|2|7|0|0|51.59|2.2|R732.1071.0|crit=1,sp=98
278223|Fang of the Forlorn|135689|4|60|2|15|0|0|51.47|1.7|R732.1072.0|spi=13,sta=14,heal=184,sp_arcane=61,sp_fire=61,sp_frost=61,sp_holy=61,sp_nature=61,sp_shadow=61
278454|Astralthorn Dagger|7957585|4|60|2|15|0|0|51.47|1.7|R732.1077.0|sta=6,sp=98
278551|Matron's Call|133483|4|60|2|4|0|0|51.52|2.3|R701.702.0|int=5,spi=11,sta=9,heal=184,sp_arcane=61,sp_fire=61,sp_frost=61,sp_holy=61,sp_nature=61,sp_shadow=61
278668|The Tangleclaw|134296|4|60|2|13|0|0|51.46|2.4|R735.1086.0|int=8,sta=8,sp=98
278985|Felbrand|135341|4|60|2|7|0|0|51.46|2.4|R735.1081.0|crit=1,haste=18,spi=-10,heal=184,sp_arcane=61,sp_fire=61,sp_frost=61,sp_holy=61,sp_nature=61,sp_shadow=61
279513|Dream's Divide|135430|4|57|2|15|0|0|44.72|1.8|R732.10.0|hit=1,int=7,sta=11,sp=90
279874|The Stitcher|133483|2|19|2|4|0|0|12.29|2.4|q1106.48.2.15|sta=3
279886|Sacrificial Sword|135350|3|37|2|7|0|0|28.68|1.9|q1113.121.2.30|spi=5,sta=8,sp=48
280605|Tidebringer's Claw|135606|3|35|2|13|0|0|27.5|2.4|q1149.0.2.30;q1149.0.1.30|sta=5,heal=86,sp_arcane=28,sp_fire=28,sp_frost=28,sp_holy=28,sp_nature=28,sp_shadow=28
280607|Lightning's Grasp|135600|3|35|2|13|0|0|27.5|2.2|q1149.0.2.30;q1149.0.1.30|int=6,sp=46
281586|Elderwild Construction Hammer|133045|3|55|2|4|0|0|39.38|2.4|q1164.890.2.0|int=10,spi=4,sta=8,sp=68
284042|Eluvi'tor|454050|4|55|2|7|0|0|38.33|1.5|o892.1223.0|spi=8
284101|Blade of Senseless Slaughter|135302|3|57|2|7|0|0|40.74|2.7|o576.1239.0|agi=4,sta=5,str=11
284230|Rage Paw|132941|2|48|2|13|0|0|31.54|2.6|o509.1253.0|str=9
286649|Tidebound Dagger|135656|3|35|2|15|0|0|27.35|1.7|d915.1326.0|int=7,sp_frost=56,spi=6
]==]
ns.LOOT[22] = [==[
9608|Shoni's Disarming Tool|134520|2|27|2|0|0|0|16.58|1.9|q392.370.1.20|spi=4
11863|White Bone Shredder|132369|2|48|2|13|0|0|31.07|1.4|q500.287.2.48|agi=7,str=4
12939|Dal'Rend's Tribal Guardian|135350|3|58|2|7|0|0|41.39|1.8|d538.546.8|barmor=100,def=7
13399|Gargoyle Shredder Talons|132945|3|57|2|13|0|0|40.83|1.8|d532.592.33|
17738|Claw of Celebras|132369|3|47|2|13|0|0|34.44|1.8|d710.715.33|
18202|Eskhandar's Left Claw|134297|4|60|2|13|0|0|51.67|1.5|R732.733.0|agi=9,str=7
18392|Distracting Dagger|135641|3|57|2|15|0|0|40.77|1.3|d737.751.19|agi=3,exp=5
272598|Premier High Warlord's Left Claw|134297|4|60|2|13|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
272845|Premier Grand Marshal's Left Hand Blade|132302|4|60|2|13|0|0|49.66|2.9|p0|ap=21,crit=0.5,sta=14
]==]
ns.LOOT[23] = [==[
1172|Grayson's Torch|135432|2|16|4|0|0|0|0|0|q15.2.0.15|spi=4
2943|Eye of Paleth|134335|2|26|4|0|0|0|0|0|q76.20.1.22|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
3451|Nightglow Concoction|134799|2|13|4|0|0|0|0|0|q91.66.2.9|spi=3
4125|Tranquil Orb|134333|2|41|4|0|0|0|0|0|q139.121.1.30|spi=9,sta=4
4984|Skull of Impending Doom|133729|2|36|4|0|0|0|0|0|q186.68.0.30|int=7
5183|Pulsating Hydra Heart|134336|3|17|4|0|0|0|0|0|o60.190.25|sp_fire=8,sta=2
5323|Everglow Lantern|134249|2|20|4|0|0|0|0|0|q212.60.2.17;q213.12.1.19|spi=3
5611|Tear of Grief|134797|2|11|4|0|0|0|0|0|q230.209.1.11|int=5,spi=-3
6341|Eerie Stable Lantern|134249|3|19|4|0|0|0|0|0|d25.248.0|r_shadow=4,sta=4
6774|Traitor's Finger|135465|2|35|4|0|0|0|0|0|q292.98.0.30|int=5,spi=5,sta=5
6803|Prophetic Cane|135138|3|39|4|0|0|0|0|0|q298.93.2.33|heal=18,int=8,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=5
6898|Orb of Soran'ruk|134335|3|20|4|0|31488|0|0|0|q304.0.0.20|sp_fire=9,sp_shadow=9
7344|Torch of Holy Flame|135142|2|28|4|0|0|0|0|0|q23.24.1.20|spi=5
7507|Arcane Orb|134333|2|10|4|0|128|0|0|0|q334.0.1.10;q335.0.2.10|spi=1
7508|Ley Orb|134333|2|10|4|0|128|0|0|0|q336.0.1.10;q337.0.2.10|spi=1
7515|Celestial Orb|134335|3|35|4|0|31360|0|0|0|q343.0.0.35|int=3,sp=13
7685|Orb of the Forgotten Seer|134334|3|32|4|0|0|0|0|0|d93.347.50|sp=14
7749|Omega Orb|134335|3|35|4|0|0|0|0|0|q357.93.2.28|mp5=3,sp=9
9627|Explorer's League Lodestar|134249|2|37|4|0|0|0|0|0|q395.173.1.35|heal=14,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=7
9644|Thermotastic Egg Timer|133711|2|46|4|0|0|0|0|0|q402.400.0.43|agi=3,spi=11
10708|Skullspell Orb|133729|2|47|4|0|0|0|0|0|q437.161.1.45|int=12
10709|Pyrestone Orb|134337|2|50|4|0|0|0|0|0|q438.287.2.44|spi=13
10770|Mordresh's Lifeless Skull|133729|3|36|4|0|0|0|0|0|d440.450.33|sp_shadow=16,spi=5
11262|Orb of Lorica|134333|3|39|4|0|0|0|0|0|q302.93.1.34|heal=18,int=10,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
11625|Enthralled Sphere|134335|3|48|4|0|0|0|0|0|d471.473.25|int=9,sp=6,spi=3
11855|Tork Wrench|134520|2|14|4|0|0|0|0|0|q496.60.2.10|int=2,str=2
11859|Jademoon Orb|134104|2|40|4|0|0|0|0|0|q498.397.2.37|int=4,spi=8,sta=3
11870|Oblivion Orb|133731|2|50|4|0|0|0|0|0|q506.507.1.50;q506.287.2.50|spi=11,sta=4
11904|Spirit of Aquementas|134564|3|51|4|0|0|0|0|0|q515.512.0.47|sp=21
11928|Thaurissan's Royal Scepter|133488|3|55|4|0|0|0|0|0|d471.480.20|heal=22,int=6,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10,sta=7
11935|Magmus Stone|134337|3|53|4|0|0|0|0|0|d471.485.20|heal=9,r_fire=15,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=7
12471|Desertwalker Cane|135158|3|42|4|0|0|0|0|0|d360.539.19|heal=20,int=7,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=8
13261|Globe of D'sak|135471|3|54|4|0|0|0|0|0|d538.578.33|int=11,r_shadow=4,sp_shadow=14,sta=5
13315|Testament of Hope|133738|2|56|4|0|0|0|0|0|q582.532.0.55|heal=17,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=5
13353|Book of the Dead|133738|4|58|4|0|0|0|0|0|d532.533.1|int=15,sp_shadow=16,spi=10,sta=8
13371|Father Flame|134337|2|54|4|0|0|0|0|0|d538.584.0|r_fire=10
13385|Tome of Knowledge|133737|3|56|4|0|0|0|0|0|d532.589.20|agi=8,int=8,sta=8,str=8
13524|Skull of Burning Shadows|133730|3|57|4|0|0|0|0|0|d532.600.20|hit=1,r_fire=10,r_shadow=10
15107|Orb of Noh'Orahil|134335|3|35|4|0|31488|0|0|0|q620.0.0.35|int=5,sp_fire=14
15108|Orb of Dar'Orahil|134335|3|35|4|0|31488|0|0|0|q621.0.0.35|int=5,sp_shadow=14
15206|Jadefinger Baton|135466|2|17|4|0|0|0|0|0|q623.209.1.17|spi=2,sta=2
15805|Penelope's Rose|133941|3|56|4|0|0|0|0|0|q603.580.0.55|heal=22,int=11,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10
15857|Magebane Scion|135148|3|55|4|0|0|0|0|0|q662.576.0.50|r_arcane=10,r_fire=10,r_frost=10
15866|Veildust Medicine Bag|133639|2|14|4|0|1024|0|0|0|q668.0.1.14;q668.0.2.14|int=1,spi=1
16768|Furbolg Medicine Pouch|133644|2|47|4|0|0|0|0|0|v682.509.0|sta=10
16887|Witch's Finger|135474|3|27|4|0|0|0|0|0|q686.5.2.21|int=8,sta=4
17067|Ancient Cornerstone Grimoire|133739|4|60|4|0|0|0|0|0|R701.702.25|int=14,sp=21,spi=7,sta=8
17737|Cloud Stone|134333|3|48|4|0|0|0|0|0|d710.714.25|hit=0.8,int=8,r_arcane=10
18316|Obsidian Bauble|134336|3|53|4|0|0|0|0|0|d737.739.0|crit=0.5,int=9,sp=15
18425|Kreeg's Mug|132792|3|55|4|0|0|0|0|0|d737.760.40|int=-20,spi=6,sta=10
18523|Brightly Glowing Stone|134333|3|58|4|0|0|0|0|0|d737.775.23|heal=29,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,sta=14
18536|Milli's Lexicon|133738|3|56|4|0|0|0|0|0|q776.755.0.56|mp5=6,sp=11
18602|Tome of Sacrifice|133738|3|60|4|0|256|0|0|0|q778.0.0.60|hp5=12,sp_shadow=13,sta=12
18695|Spellbound Tome|133738|3|58|4|0|0|0|0|0|d580.581.16|int=16,sta=6
18762|Shard of the Green Flame|134430|3|50|4|0|0|0|0|0|q782.0.0.50|sp_fire=16,sta=12
19115|Flask of Forest Mojo|134799|2|46|4|0|0|0|0|0|q799.404.2.46|int=8,sp=9
19308|Tome of Arcane Domination|133733|4|55|4|0|0|0|0|0|v793.706.1;v794.117.1|mp5=3,sp_arcane=31
19309|Tome of Shadow Force|133738|4|55|4|0|0|0|0|0|v793.706.1;v794.117.1|sp_shadow=31,sta=7
19310|Tome of the Ice Lord|133743|4|55|4|0|0|0|0|0|v793.706.1;v794.117.1|int=8,sp_frost=31
19311|Tome of Fiery Arcana|133741|4|55|4|0|0|0|0|0|v793.706.1;v794.117.1|sp_fire=37
19312|Lei of the Lifegiver|133941|4|55|4|0|0|0|0|0|v793.706.1;v794.117.1|heal=37,mp5=5,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,sta=11
19315|Therazane's Touch|133749|4|55|4|0|0|0|0|0|v793.706.1;v794.117.1|sp=29
22253|Tome of the Lost|133738|3|58|4|0|0|0|0|0|d538.548.25|int=7,sp=18,sta=8
22319|Tome of Divine Right|133739|3|56|4|0|0|0|0|0|d538.860.20|heal=26,int=6,mp5=4,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=6
22329|Scepter of Interminable Focus|135469|3|58|4|0|0|0|0|0|d532.855.0|crit=1,hit=0.5,int=8,spi=8
221344|Personal Spellbook|133743|3|50|4|0|128|0|0|0|q864.0.0.42|int=9,sp=16
249394|Orb of Mystic Insight|1769010|3|25|4|0|0|0|0|0|c494.0|int=6,sp=7
249395|Orb of Souls|134336|3|25|4|0|0|0|0|0|c494.0|heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=6
249455|Truesilver Conduit|134922|3|45|4|0|0|0|0|0|c494.0|int=8,sp=10,sta=8
249456|Twisting Essence Jar|4638472|3|45|4|0|0|0|0|0|c494.0|heal=19,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8,sta=8
260201|Highborne Memory Crystal|332402|2|50|4|0|0|0|0|0|q884.753.1.0|heal=19,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=9
260208|Prelate's Orb|1769013|2|50|4|0|0|0|0|0|q885.753.1.0|spi=13
270112|Gryphon Rider's Crop|135150|2|48|4|0|0|0|0|0|q407.404.1.40|int=7,sp=12
271805|Thrice-Damned Effigy|134333|3|35|4|0|0|0|0|0|q919.98.0.0|int=4,spi=7,sta=2
271932|Insurgent's Manifesto|133738|3|58|4|0|0|0|0|0|r922.7.1|int=7,sp=8,sta=17
271933|Insurgent's Manifesto|133738|3|48|4|0|0|0|0|0|r922.7.1|int=6,sp=5,sta=14
271934|Insurgent's Manifesto|133738|3|38|4|0|0|0|0|0|r922.7.1|int=5,sp=4,sta=12
272087|Tome of the Darkspear Prophecy|133738|3|58|4|0|0|0|0|0|v924.60.2;r923.7.2|int=7,sp=8,sta=17
272088|Tome of the Darkspear Prophecy|133738|3|48|4|0|0|0|0|0|v924.60.2;r923.7.2|int=6,sp=5,sta=14
272089|Tome of the Darkspear Prophecy|133738|3|38|4|0|0|0|0|0|v924.60.2;r923.7.2|int=5,sp=4,sta=12
272685|Premier High Warlord's Tome of Destruction|133747|4|60|4|0|0|0|0|0|p0|int=12,sp=15,sta=19
272686|Premier High Warlord's Tome of Mending|133746|4|60|4|0|0|0|0|0|p0|heal=18,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,sta=12
273027|Raptor's Gaze|136017|3|26|4|0|0|0|0|0|d914.932.0|int=4,sp=8,sta=4
273052|Ponderous Orb|134336|3|30|4|0|0|0|0|0|d934.941.0|heal=11,int=2,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=8
273137|Skum's Bucket|1063033|3|17|4|0|0|0|0|0|d196.251.0|heal=10,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,sta=3
274417|Barkskin Baubles|133640|3|53|4|0|0|0|0|0|v898.890.0|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=10,sta=10
274743|Defective Samophlange|133000|3|20|4|0|0|0|0|0|v974.60.0;r973.6.0|int=5,spi=5
275630|Depleted Eye of Influence|134132|2|53|4|0|0|0|0|0|q1005.890.0.0|sp=12
275671|Field Agent Beverage|134743|2|54|4|0|0|0|0|0|q1009.890.1.0|spi=4
276336|Yashiro's Spirit Bead|134337|2|55|4|0|0|0|0|0|q1029.890.0.0|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=12
276898|Salve and Salvation|133733|3|33|4|0|0|0|0|0|q1045.93.1.30|barmor=50,heal=9,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=9
276904|Shimmerwine Spirits|4672181|2|47|4|0|0|0|0|0|q1047.934.1.0|int=6,spi=9
277260|Researcher's Night Light|135432|3|40|4|0|0|0|0|0|q1048.0.0.0|sp_fire=7,sta=12
277980|Ogre Bone|133718|2|39|4|0|0|0|0|0|q1068.121.2.0;q1069.121.1.0|int=4,sta=8
278157|Premier Grand Marshal's Tome of Restoration|133745|4|60|4|0|0|0|0|0|p0|heal=18,int=12,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,sta=12
278158|Premier Grand Marshal's Tome of Power|133744|4|60|4|0|0|0|0|0|p0|int=12,sp=15,sta=19
278405|Despair's End|136017|4|60|4|0|0|0|0|0|R732.894.0|heal=33,int=13,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=15
279838|Arcane Infused Rod|135466|2|31|4|0|0|0|0|0|q1095.66.1.30|sp_arcane=11
279880|Ancient Voodoo Pouch|133642|3|37|4|0|0|0|0|0|q1110.161.1.30|int=9,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5
279898|Dwarven Tome|133739|2|12|4|0|0|0|0|0|q1119.161.0.10|sp=3,spi=1
279912|Faintly Glowing Orb|134333|3|57|4|0|0|0|0|0|q1126.1122.1.55|sp=11,spi=8,sta=13
281291|Mathystra Channeling Orb|134333|3|16|4|0|0|0|0|0|q1157.209.1.0|int=5,sta=3
281292|Onu's Patience|133436|3|16|4|0|0|0|0|0|q1157.209.1.0|spi=5,sta=3
282088|Heart of Smoldar|134337|2|47|4|0|0|0|0|0|o442.1199.0|heal=16,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=8
282706|Rotting Meat|133974|3|39|4|0|0|0|0|0|o33.1217.0|r_nature=-5,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=12
284228|Vial of Vile Liquid|454047|2|51|4|0|0|0|0|0|o509.1252.0|crit=0.5,int=13,sta=-10
285348|Alliance Outrunner Healing Rod|135466|3|21|4|0|0|0|0|0|o60.1302.0|heal=12,hp5=8,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
287016|Shadow-Seer Orb|134336|3|40|4|0|0|0|0|0|w|sp_shadow=13,sta=9
]==]
ns.LOOT[28] = [==[
22345|Totem of Tides|134920|3|57|4|9|0|0|0|0|d737.858.17|
22395|Totem of Rage|134919|3|53|4|9|0|0|0|0|d471.485.20|
22397|Idol of Ferocity|134912|3|52|4|8|0|0|0|0|d471.474.25|
22398|Idol of Rejuvenation|134914|3|57|4|8|0|0|0|0|d538.860.20|
22400|Libram of Truth|134917|3|53|4|7|0|0|0|0|d471.485.20|
22401|Libram of Hope|134916|3|57|4|7|0|0|0|0|d737.858.17|
23197|Idol of the Moon|134914|3|60|4|8|0|0|0|0|w|
23198|Idol of Brutality|134912|3|60|4|8|0|0|0|0|d532.586.17|
23199|Totem of the Storm|134919|3|60|4|9|0|0|0|0|w|
23200|Totem of Sustaining|134918|3|60|4|9|0|0|0|0|d580.619.4|
23201|Libram of Divinity|134916|3|60|4|7|0|0|0|0|d580.619.4|
23203|Libram of Fervor|134917|3|60|4|7|0|0|0|0|w|
220606|Idol of the Dream|134912|3|55|4|8|0|0|0|0|c494.0|
228175|Libram of Holy Alacrity|134916|3|55|4|7|0|0|0|0|v868.121.0;c494.0|
228176|Totem of Thunder|134920|3|60|4|9|0|0|0|0|v868.121.0;c494.0|
249396|Mystic Mushroom|134532|3|20|4|8|1024|0|0|0|c494.0|
249397|Tenets of the Silver Hand|133745|3|20|4|7|2|0|0|0|c494.0|
249398|Polished Driftwood Icon|310733|3|20|4|9|64|0|0|0|c494.0|
249441|Talons of Wrath|136063|3|40|4|8|1024|0|0|0|c494.0|
249442|Libram of Invocation|134916|3|40|4|7|0|0|0|0|c494.0|
249443|Totem of Ancestral Protection|134919|3|40|4|9|0|0|0|0|c494.0|
263411|Idol of Shifting Tides|134914|2|16|4|8|1024|0|0|0|q676.0.2.16;q676.0.1.16|
263412|Totem of Charged Flames|134919|2|5|4|9|64|0|0|0|q893.0.2.0;q891.892.2.0|
272427|Howling Idol|134912|3|60|4|8|0|0|0|0|v868.121.0|
272428|Enraged Idol|611424|3|60|4|8|0|0|0|0|v868.121.0|
272429|Idol of Synthesis|132848|3|60|4|8|0|0|0|0|v868.121.0|
272430|Swarming Idol|463485|3|60|4|8|0|0|0|0|v868.121.0|
272431|Tidal Totem|4667424|3|60|4|9|0|0|0|0|v868.121.0|
272432|Totem of the Maelstrom|1020304|3|60|4|9|0|0|0|0|v868.121.0|
272433|Burning Totem|135829|3|60|4|9|0|0|0|0|v868.121.0|
272434|Sentinel's Libram|133744|3|60|4|7|0|0|0|0|v868.121.0;p0|
272435|Libram of Law|133736|3|60|4|7|0|0|0|0|v868.121.0|
272436|Libram of Economy|133743|3|60|4|7|0|0|0|0|v868.121.0|
278278|Libram of the Wild Sky|133734|4|60|4|7|0|0|0|0|R732.734.0|
278440|Totem of The Undergrove|136019|4|60|4|9|0|0|0|0|R732.1075.0|
278460|Idol of the Wild Court|134914|4|60|4|8|0|0|0|0|R732.1077.0|
278963|Totem of Elders|134920|4|60|4|9|0|0|0|0|R735.1086.0|
278969|Idol of Primal Attraction|134912|4|60|4|8|0|0|0|0|R735.1079.0|
279247|Steadfast Libram|134915|4|60|4|7|0|0|0|0|c494.0|
279248|Libram of Infusion|133745|4|60|4|7|0|0|0|0|c494.0|
279249|Totem of Urgency|5927655|4|60|4|9|0|0|0|0|c494.0|
279250|Idol of Swiftness|236162|4|60|4|8|0|0|0|0|c494.0|
279251|Idol of the Ursine Twins|134233|4|60|4|8|0|0|0|0|c494.0|
]==]
