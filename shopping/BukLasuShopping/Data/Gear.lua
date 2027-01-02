-- Made from the open Zenial Gear Data (GPL-3.0, github.com/ZenialAddons/Zenial-Gear-Data), game build 1.60.1.71619.
-- Bind on equip items only: id|name|icon|quality|level|class|subclass|classes|armor|dps|speed|crafted|stats
local _, ns = ...
ns.GEAR = {}
ns.GEAR[1] = [==[
4368|Flying Tiger Goggles|133149|2|15|4|1|0|27|0|0|c|spi=4,sta=4
4373|Shadow Goggles|133149|2|19|4|1|0|31|0|0|c|int=5,spi=6
4385|Green Tinted Goggles|133149|2|25|4|1|0|35|0|0|c|spi=7,sta=8
4393|Craftsman's Monocle|133146|2|32|4|1|0|40|0|0|c|int=15
10499|Bright-Eye Goggles|133149|2|30|4|1|0|38|0|0|c|spi=9,sta=9
10500|Fire Goggles|133149|2|36|4|1|0|44|0|0|c|r_fire=17
10502|Spellpower Goggles Xtreme|133149|2|38|4|1|0|46|0|0|c|sp=21
10503|Rose Colored Goggles|133149|2|41|4|1|0|49|0|0|c|int=12,spi=13
10504|Green Lens|133146|3|44|4|1|0|57|0|0|c|sta=10
10506|Deepdive Helmet|133151|2|41|4|1|0|49|0|0|c|sta=4
10588|Goblin Rocket Helmet|133151|2|42|4|1|0|50|0|0|c|sta=15
10726|Gnomish Mind Control Cap|133151|2|42|4|1|0|50|0|0|c|spi=14
15999|Spellpower Goggles Xtreme Plus|133149|2|49|4|1|0|57|0|0|c|sp=27
16008|Master Engineer's Goggles|133149|2|53|4|1|0|61|0|0|c|spi=17,sta=16
282049|Deathmaw's Guise|133119|2|50|4|2|0|117|0|0||agi=16,crit=1,sta=6
283545|Moonchaser's Headdress|133119|2|41|4|2|0|101|0|0||int=13,sp=15
284065|Crown of Maldazzar|133101|2|53|4|1|0|61|0|0||sp_shadow=24,sta=17
284199|Death Howl's Guise|133119|2|46|4|2|0|109|0|0||agi=16
287011|Guise of Battle|133121|3|40|4|3|0|222|0|0||agi=17,int=10,sta=12
287017|Chaplain's Mitre|133101|3|48|4|1|0|62|0|0||heal=26,spi=10,sta=22
287019|Defias Enforcer's Mask|133694|3|48|4|2|0|124|0|0||ap=30,exp=10,sta=20
1280|Cloaked Hood|133132|2|33|4|2|0|86|0|0||agi=10,sta=10
1624|Skullsplitter Helm|133071|2|38|4|3|0|196|0|0||agi=11,sta=12
2245|Helm of Narv|133073|4|54|4|3|0|309|0|0||agi=18,ap=22,sta=32
2620|Augural Shroud|133756|2|34|4|1|0|42|0|0||int=10,sp=11,sta=5
2621|Cowl of Necromancy|133132|2|31|4|1|0|39|0|0||int=15,sta=-5
2622|Nimar's Tribal Headdress|133072|2|34|4|1|0|42|0|0||int=7,spi=11,sta=6
2623|Holy Diadem|132767|2|36|4|1|0|44|0|0||spi=11,sta=11
2624|Thinking Cap|133072|2|37|4|1|0|45|0|0||int=17
2721|Holy Shroud|133118|3|27|4|1|0|40|0|0||heal=33,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=6
2955|First Mate Hat|133132|2|35|4|1|0|43|0|0||spi=10,sta=11
3011|Feathered Headdress|133126|2|33|4|2|0|86|0|0||int=11,spi=10
3020|Enduring Cap|133117|3|28|4|2|0|88|0|0||int=16,spi=7
3075|Eye of Flame|133146|4|49|4|1|0|70|0|0||int=10,r_fire=15,sp_fire=43,spi=10
3345|Silk Wizard Hat|133117|2|32|4|1|0|40|0|0||int=10,spi=9
3392|Ringed Helm|133077|2|26|4|2|0|77|0|0||spi=8,sta=9
3836|Green Iron Helm|133071|2|29|4|3|0|171|0|0|c|sta=11,str=5
3837|Golden Scale Coif|133138|2|33|4|3|0|181|0|0|c|sta=10,str=10
4039|Nightsky Cowl|133132|2|30|4|1|0|38|0|0||int=12,spi=5
4041|Aurora Cowl|133135|2|34|4|1|0|42|0|0||int=10,sta=10
4048|Emblazoned Hat|133117|2|26|4|2|0|77|0|0||int=6,spi=6,sta=7
4052|Insignia Cap|133117|2|30|4|2|0|83|0|0||int=11,sta=7
4077|Mail Combat Headguard|132768|2|30|4|3|0|173|0|0||spi=9,sta=9
4078|Chief Brigadier Coif|133131|2|34|4|3|0|184|0|0||agi=10,sta=11
4080|Blackforge Cowl|133118|2|40|4|3|0|202|0|0||int=7,spi=7,sta=12
4322|Enchanter's Cowl|133133|2|28|4|1|0|37|0|0|c|int=10,sp=6
4323|Shadow Hood|133129|2|29|4|1|0|37|0|0|c|int=11,sp_shadow=7
4724|Humbert's Helm|133122|2|25|4|2|0|76|0|0||agi=7,sta=8
5608|Living Cowl|133072|2|39|4|1|0|47|0|0||sp=13,sta=12
5624|Circlet of the Order|132767|2|33|4|1|0|41|0|0||int=3,spi=10,sta=7
5753|Ruffled Chaplet|133072|2|29|4|2|0|81|0|0||int=8,sta=9
5819|Sunblaze Coif|133071|3|28|4|3|0|185|0|0||heal=22,r_fire=10,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=10
6204|Tribal Worg Helm|133119|2|29|4|2|0|81|0|0||agi=8,int=7,spi=7
6389|Glimmering Mail Coif|133141|2|26|4|3|0|163|0|0||agi=6,spi=6,sta=7
6422|Glyphed Helm|133111|2|34|4|2|0|88|0|0||agi=6,int=6,spi=6
6429|Mistscape Wizard Hat|133090|2|39|4|1|0|47|0|0||int=10,spi=6,sta=4
6433|Imperial Leather Helm|133118|2|38|4|2|0|95|0|0||int=12,spi=11
7048|Azure Silk Hood|133131|2|24|4|1|0|34|0|0|c|sp_frost=10,sta=8
7050|Silk Headband|133693|2|27|4|1|0|36|0|0|c|sp=9,sta=8
7357|Elder's Hat|133117|2|29|4|1|0|37|0|0||
7413|Infiltrator Cap|133117|2|28|4|2|0|80|0|0||
7420|Phalanx Headguard|132767|2|28|4|3|0|168|0|0||
7432|Twilight Cowl|133131|2|33|4|1|0|41|0|0||
7441|Sentinel Cap|133117|2|33|4|2|0|86|0|0||
7456|Knight's Headguard|132767|2|33|4|3|0|181|0|0||
7470|Regal Wizard Hat|133090|2|37|4|1|0|45|0|0||
7479|Ranger Helm|133111|2|37|4|2|0|93|0|0||
7488|Captain's Circlet|132767|2|37|4|3|0|193|0|0||
7520|Gossamer Headpiece|133111|2|42|4|1|0|50|0|0||
7529|Cabalist Helm|133120|2|42|4|2|0|103|0|0||
7540|Champion's Helmet|133070|2|42|4|3|0|210|0|0||
7915|Barbaric Iron Helm|133127|2|30|4|3|0|173|0|0|c|agi=9,str=9
7922|Steel Plate Helm|133071|2|40|4|4|0|310|0|0|c|sta=12,str=12
7931|Mithril Coif|133137|2|41|4|3|0|206|0|0|c|spi=13,sta=12
7934|Heavy Mithril Helm|133078|2|42|4|4|0|369|0|0|c|barmor=100,sta=15
7937|Ornate Mithril Helm|133078|2|44|4|4|0|383|0|0|c|crit=1,str=10
8115|Hibernal Cowl|133134|2|43|4|1|0|51|0|0||int=13,spi=14
8122|Heraldic Headpiece|133127|2|43|4|2|0|104|0|0||int=9,spi=8,sta=14
8131|Myrmidon's Helm|133078|2|45|4|3|0|222|0|0||agi=7,int=11,spi=14
8142|Chromite Barbute|133124|2|40|4|4|0|348|0|0||agi=12,str=12
8161|Jouster's Visor|133159|2|40|4|4|0|215|0|0||agi=10,sta=11
8174|Comfortable Leather Hat|133117|2|35|4|2|0|90|0|0|c|sp=10,sta=11
8176|Nightscape Headband|132513|2|36|4|2|0|91|0|0|c|agi=12,sta=11
8191|Turtle Scale Helm|133142|2|41|4|3|0|206|0|0|c|int=10,sp=10,sta=10
8201|Big Voodoo Mask|132482|2|39|4|2|0|97|0|0|c|int=14,sp=9
8208|Tough Scorpid Helm|133122|2|45|4|3|0|222|0|0|c|agi=14,int=14
8214|Wild Leather Helmet|133078|2|40|4|2|0|99|0|0|c|
8254|Imperial Red Circlet|132767|2|48|4|1|0|56|0|0||int=16,spi=15
8261|Serpentskin Helm|133076|2|49|4|2|0|115|0|0||int=16,spi=15
8270|Ebonhold Helmet|133074|2|50|4|3|0|242|0|0||spi=15,sta=16
8279|Valorous Helm|133124|2|43|4|4|0|376|0|0||agi=14,sta=13
8292|Arcane Cover|133090|2|53|4|1|0|61|0|0||int=17,spi=10,sta=10
8299|Traveler's Helm|133076|2|54|4|2|0|124|0|0||int=14,spi=14,sta=13
8308|Hero's Band|132767|2|55|4|3|0|262|0|0||agi=9,spi=17,sta=14
8317|Alabaster Plate Helmet|133118|2|49|4|4|0|419|0|0||spi=15,sta=16
8345|Wolfshead Helm|133072|3|40|4|2|32256|109|0|0|c|spi=10
8348|Helm of Fire|133076|3|45|4|2|0|118|0|0|c|agi=17,r_fire=5,sta=10
9290|Field Plate Helmet|133124|2|40|4|4|0|276|0|0||
9375|Expert Goldminer's Helmet|133120|3|35|4|2|0|99|0|0||agi=7,exp=11,sta=8
9420|Adventurer's Pith Helmet|133117|3|32|4|2|0|94|0|0||agi=9,spi=7,sta=14
9429|Miner's Hat of the Deep|133117|3|39|4|1|0|52|0|0||barmor=40,int=17,sp=12,sta=7
9431|Papal Fez|133130|3|38|4|1|0|51|0|0||heal=22,int=17,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=9
9849|Conjurer's Hood|133134|2|31|4|1|0|39|0|0||
9859|Archer's Cap|133117|2|31|4|2|0|84|0|0||
9870|Renegade Circlet|132768|2|31|4|3|0|176|0|0||
9878|Sorcerer Hat|133153|2|36|4|1|0|44|0|0||
9889|Huntsman's Cap|132514|2|35|4|2|0|90|0|0||
9902|Jazeraint Helm|133139|2|36|4|3|0|190|0|0||
9915|Royal Headband|133693|2|40|4|1|0|48|0|0||
9921|Tracker's Headband|133119|2|40|4|2|0|99|0|0||
9932|Brigade Circlet|133090|2|39|4|3|0|199|0|0||
9940|Abjurer's Hood|133131|2|45|4|1|0|53|0|0||
9953|Chieftain's Headdress|133126|2|45|4|2|0|107|0|0||
9963|Warmonger's Circlet|132767|2|43|4|3|0|214|0|0||
9969|Embossed Plate Helmet|133127|2|40|4|4|0|310|0|0||
10008|White Bandit Mask|133132|2|38|4|1|0|46|0|0|c|agi=11,str=11
10024|Black Mageweave Headband|133693|2|41|4|1|0|49|0|0|c|int=12,sp=13
10025|Shadoweave Mask|133129|2|44|4|1|0|52|0|0|c|int=10,sp_shadow=24
10030|Admiral's Hat|133131|2|43|4|1|0|51|0|0|c|
10032|Stormcloth Headband|133132|2|43|4|1|0|51|0|0|c|heal=24,int=10,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=10
10033|Red Mageweave Headband|133694|2|43|4|1|0|51|0|0|c|int=20,sp=19
10041|Dreamweave Circlet|132767|3|45|4|1|0|58|0|0|c|int=10,sp=21,spi=12
10061|Duskwoven Turban|133134|2|46|4|1|0|54|0|0||
10073|Righteous Helmet|133111|2|47|4|2|0|111|0|0||
10083|Lord's Crown|132767|2|46|4|3|0|226|0|0||
10090|Gothic Plate Helmet|133078|2|41|4|4|0|362|0|0||
10097|Councillor's Circlet|132767|2|52|4|1|0|60|0|0||
10111|Wanderer's Hat|133152|2|52|4|2|0|120|0|0||
10123|Ornate Circlet|132768|2|52|4|3|0|250|0|0||
10132|Revenant Helmet|133071|2|46|4|4|0|397|0|0||
10139|High Councillor's Circlet|132768|2|57|4|1|0|65|0|0||
10150|Mighty Helmet|133156|2|57|4|2|0|129|0|0||
10160|Mercurial Circlet|132767|2|57|4|3|0|270|0|0||
10168|Templar Crown|132767|2|51|4|4|0|434|0|0||
10175|Mystical Headwrap|133163|2|50|4|1|0|58|0|0||
10187|Swashbuckler's Eyepatch|133148|2|50|4|2|0|117|0|0||
10198|Crusader's Helm|133127|2|48|4|3|0|234|0|0||
10207|Overlord's Crown|132767|2|44|4|4|0|383|0|0||
10219|Elegant Circlet|132767|2|55|4|1|0|63|0|0||
10226|Nightshade Helmet|133076|2|56|4|2|0|127|0|0||
10235|Engraved Helm|133076|2|54|4|3|0|258|0|0||
10241|Heavy Lamellar Helm|133123|2|48|4|4|0|411|0|0||
10250|Master's Hat|133153|2|58|4|1|0|66|0|0||
10261|Adventurer's Bandana|133694|2|58|4|2|0|130|0|0||
10272|Masterwork Circlet|133345|2|58|4|3|0|274|0|0||
10279|Emerald Helm|133078|2|53|4|4|0|448|0|0||
10288|Sage's Circlet|133693|2|26|4|1|0|36|0|0||
10289|Durable Hat|133117|2|27|4|1|0|36|0|0||
10372|Imbued Plate Helmet|133074|2|54|4|4|0|456|0|0||agi=17,sta=17
10379|Commander's Helm|133069|2|56|4|4|0|471|0|0||
10388|Hyperion Helm|133101|2|58|4|4|0|485|0|0||
10406|Scaled Leather Headband|133681|2|27|4|2|0|79|0|0||
10408|Banded Helm|133138|2|27|4|3|0|166|0|0||
10574|Corpseshroud|133756|3|35|4|1|0|47|0|0||agi=5,int=19,sp=7
10630|Soulcatcher Halo|132767|3|46|4|1|0|59|0|0||heal=18,int=25,r_shadow=5,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
12410|Thorium Helm|133125|2|51|4|4|0|434|0|0|c|r_arcane=10,r_fire=10,r_frost=10,r_nature=10,r_shadow=10,sta=18
12417|Radiant Circlet|132767|2|54|4|3|0|258|0|0|c|r_frost=18,r_shadow=18,sta=9
12427|Imperial Plate Helm|133124|2|54|4|4|0|456|0|0|c|sta=17,str=18
12549|Braincage|133078|3|47|4|3|0|253|0|0||hit=1,int=20,spi=9,sta=5
12612|Runic Plate Helm|133071|2|56|4|4|0|471|0|0|c|r_fire=14,r_nature=14,sta=19
12620|Enchanted Thorium Helm|133070|3|57|4|4|0|526|0|0|c|def=9,sta=25,str=12
12633|Whitesoul Helm|133111|3|55|4|4|0|509|0|0|c|barmor=120,heal=35,int=15,sp_arcane=12,sp_fire=12,sp_frost=12,sp_holy=12,sp_nature=12,sp_shadow=12,spi=15
12636|Helm of the Great Chief|133126|3|56|4|3|0|292|0|0|c|heal=30,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=12
12640|Lionheart Helm|133138|4|56|4|4|0|565|0|0|c|crit=2,hit=2,str=18
13073|Mugthol's Helm|133127|3|47|4|4|0|445|0|0||spi=17,sta=17,str=10
13102|Cassandra's Grace|133345|3|42|4|1|0|55|0|0||heal=44,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=9,sta=7
13112|Winged Helm|133121|3|43|4|2|0|115|0|0||int=23,spi=10
13113|Feathermoon Headdress|133072|3|58|4|2|0|143|0|0||int=20,spi=21,sta=13
13127|Frostreaver Crown|133126|3|27|4|3|0|182|0|0||spi=4,sta=15,str=4
13128|High Bergg Helm|133120|3|42|4|3|0|231|0|0||int=15,spi=15,sta=10
13866|Runecloth Headband|133694|2|54|4|1|0|62|0|0|c|int=20,sp=15
14111|Felcloth Hood|133136|2|53|4|1|0|61|0|0|c|int=10,sp_shadow=30
14130|Wizardweave Turban|133165|2|56|4|1|0|64|0|0|c|r_arcane=18,r_fire=18,sp=21
14140|Mooncloth Circlet|133693|3|57|4|1|0|71|0|0|c|heal=51,sp_arcane=17,sp_fire=17,sp_frost=17,sp_holy=17,sp_nature=17,sp_shadow=17,spi=15,sta=13
14178|Watcher's Cap|133134|2|26|4|1|0|36|0|0||
14189|Raincaller Cap|133131|2|27|4|1|0|36|0|0||
14200|Thistlefur Cap|133133|2|30|4|1|0|38|0|0||
14208|Vital Headband|132514|2|31|4|1|0|39|0|0||
14220|Geomancer's Cap|132512|2|35|4|1|0|43|0|0||
14228|Embersilk Coronet|132521|2|36|4|1|0|44|0|0||
14246|Darkmist Wizard Hat|133090|2|39|4|1|0|47|0|0||
14252|Lunar Coronet|132511|2|40|4|1|0|48|0|0||
14263|Bloodwoven Mask|133694|2|43|4|1|0|51|0|0||
14271|Gaea's Circlet|132520|2|44|4|1|0|52|0|0||
14281|Opulent Crown|132505|2|48|4|1|0|56|0|0||
14293|Arachnidian Circlet|132767|2|50|4|1|0|58|0|0||
14307|Bonecaster's Crown|132768|2|54|4|1|0|62|0|0||
14312|Celestial Crown|132767|2|56|4|1|0|64|0|0||
14322|Resplendent Circlet|133069|2|57|4|1|0|65|0|0||
14332|Eternal Crown|133074|2|59|4|1|0|67|0|0||
14401|Resilient Cap|133136|2|28|4|1|0|37|0|0||agi=2,int=11,spi=4
14410|Stonecloth Circlet|132515|2|33|4|1|0|41|0|0||int=10,str=3
14421|Silksand Circlet|132500|2|37|4|1|0|45|0|0||int=9,spi=10,sta=6
14436|Windchaser Coronet|133111|2|41|4|1|0|49|0|0||agi=4,int=15,spi=7
14441|Venomshroud Mask|133134|2|45|4|1|0|53|0|0||int=16,r_nature=4,sta=10
14449|Highborne Crown|132767|2|52|4|1|0|60|0|0||int=22,spi=6,str=3
14460|Elunarian Diadem|133123|2|58|4|1|0|66|0|0||int=20,sta=16
14584|Dokebi Hat|133117|2|30|4|2|0|83|0|0||int=11,spi=5,str=4
14591|Hawkeye's Helm|133117|2|35|4|2|0|90|0|0||agi=11,sta=8,str=4
14604|Warden's Wizard Hat|133111|2|40|4|2|0|99|0|0||agi=13,int=3,sta=11
14658|Scorpashi Skullcap|133118|2|44|4|2|0|106|0|0||agi=14,sta=13,str=3
14667|Keeper's Wreath|133127|2|48|4|2|0|113|0|0||int=10,spi=16,sta=10
14676|Pridelord Halo|133076|2|53|4|2|0|122|0|0||agi=17,spi=6,sta=14
14686|Indomitable Headdress|133076|2|58|4|2|0|130|0|0||int=15,spi=18,sta=9
14753|Slayer's Skullcap|133161|2|28|4|3|0|168|0|0||agi=3,sta=7,str=9
14765|Enduring Circlet|132768|2|33|4|3|0|181|0|0||agi=3,sta=12,str=6
14774|Ravager's Crown|133121|2|38|4|3|0|196|0|0||sta=15,str=7
14785|Khan's Helmet|133101|2|43|4|3|0|214|0|0||agi=7,int=16,spi=3
14795|Protector Helm|133078|2|48|4|3|0|234|0|0||spi=7,sta=20
14804|Bloodlust Helm|133076|2|53|4|3|0|254|0|0||int=18,spi=14
14814|Warstrike Helmet|133078|2|58|4|3|0|274|0|0||agi=10,int=3,sta=23
14831|Symbolic Crown|132768|2|40|4|4|0|310|0|0||spi=5,sta=16
14843|Tyrant's Helm|133101|2|41|4|4|0|362|0|0||agi=4,sta=16,str=5
14849|Sunscale Helmet|133124|2|48|4|4|0|411|0|0||agi=6,sta=12,str=16
14858|Vanguard Headdress|133121|2|53|4|4|0|448|0|0||sta=21,str=10
14866|Warleader's Crown|133121|2|57|4|4|0|478|0|0||spi=5,sta=16,str=18
14899|Saltstone Helm|133122|2|40|4|4|0|244|0|0||
14907|Brutish Helmet|133127|2|43|4|4|0|376|0|0||
14919|Jade Circlet|132514|2|47|4|4|0|404|0|0||
14925|Lofty Helm|133078|2|52|4|4|0|441|0|0||
14935|Heroic Skullcap|133122|2|55|4|4|0|463|0|0||
14944|Warbringer's Crown|132517|2|40|4|4|0|355|0|0||
14952|Bloodforged Helmet|133101|2|45|4|4|0|390|0|0||
14961|High Chief's Crown|133125|2|50|4|4|0|426|0|0||
14969|Glorious Headdress|133073|2|54|4|4|0|456|0|0||
14979|Exalted Helmet|133078|2|59|4|4|0|492|0|0||
15080|Heavy Scorpid Helm|133122|2|54|4|3|0|258|0|0|c|agi=13,sta=20
15086|Wicked Leather Headband|133683|2|51|4|2|0|118|0|0|c|agi=16,sta=16
15094|Runic Leather Headband|133681|2|53|4|2|0|122|0|0|c|int=20,sp=12
15129|Robust Helm|133117|2|26|4|2|0|77|0|0||
15134|Cutthroat's Hat|133117|2|32|4|2|0|85|0|0||
15146|Ghostwalker Crown|133117|2|34|4|2|0|88|0|0||
15156|Nocturnal Cap|133111|2|38|4|2|0|95|0|0||
15167|Imposing Bandana|133694|2|43|4|2|0|104|0|0||
15175|Potent Helmet|133111|2|46|4|2|0|109|0|0||
15185|Praetorian Coif|132500|2|52|4|2|0|120|0|0||
15193|Grand Crown|133074|2|57|4|2|0|129|0|0||
15339|Pathfinder Hat|133117|2|29|4|2|0|81|0|0||
15353|Headhunter's Headdress|133117|2|33|4|2|0|86|0|0||
15363|Trickster's Headdress|133121|2|37|4|2|0|93|0|0||
15373|Wolf Rider's Headgear|133119|2|42|4|2|0|103|0|0||
15384|Rageclaw Helm|133126|2|45|4|2|0|107|0|0||
15391|Jadefire Cap|133142|2|51|4|2|0|118|0|0||
15430|Peerless Headband|133689|2|55|4|2|0|125|0|0||
15439|Supreme Crown|132767|2|59|4|2|0|132|0|0||
15533|Sentry's Headdress|132767|2|26|4|3|0|163|0|0||
15540|Wicked Chain Helmet|133077|2|29|4|3|0|171|0|0||
15550|Thick Scale Crown|132767|2|30|4|3|0|173|0|0||
15558|Pillager's Crown|132768|2|32|4|3|0|178|0|0||
15572|Marauder's Circlet|132767|2|34|4|3|0|184|0|0||
15580|Sparkleshell Headwrap|133141|2|35|4|3|0|187|0|0||
15593|Steadfast Coronet|132767|2|37|4|3|0|193|0|0||
15602|Ancient Crown|133090|2|40|4|3|0|202|0|0||
15615|Bonelink Helmet|133070|2|41|4|3|0|206|0|0||
15623|Gryphon Mail Crown|132767|2|45|4|3|0|222|0|0||
15634|Formidable Circlet|132767|2|47|4|3|0|230|0|0||
15645|Ironhide Helmet|133076|2|50|4|3|0|242|0|0||
15651|Merciless Crown|132768|2|51|4|3|0|246|0|0||
15664|Impenetrable Helmet|133111|2|55|4|3|0|262|0|0||
15670|Magnificent Helmet|133101|2|56|4|3|0|266|0|0||
15684|Triumphant Skullcap|133101|2|59|4|3|0|278|0|0||
16983|Molten Helm|133076|4|55|4|2|0|150|0|0|c|dodge=1,r_fire=29,sta=16
18698|Tattered Leather Hood|133143|3|51|4|2|0|130|0|0||agi=10,hit=1,sta=25
19148|Dark Iron Helm|133124|4|60|4|4|0|608|0|0|c|barmor=150,r_fire=35,sta=20
20263|Gurubashi Helm|133127|3|60|4|4|0|549|0|0||agi=21,sta=13,str=22
20551|Darkrune Helm|133078|3|58|4|4|0|534|0|0|c|crit=1,r_shadow=25,sta=13
21803|Helm of the Holy Avenger|133071|3|60|4|4|0|574|0|0||crit=1,int=18,sp=20,sta=17
21804|Coif of Elemental Fury|133126|3|60|4|3|0|323|0|0||int=18,scrit=1,sp=20,sta=17
22757|Sylvan Crown|132767|3|60|4|1|0|80|0|0|c|r_nature=30,sp=18,sta=10
22759|Bramblewood Helm|133160|3|60|4|2|0|156|0|0|c|r_nature=30,sta=20
250537|Hard Gold Coif|133141|2|35|4|3|0|187|0|0|c|sp=7,str=14
250543|Shining Mithril Helm|133137|2|43|4|4|0|376|0|0|c|sp=15,str=14
250593|Blessed Plate Helm|133126|2|55|4|4|0|463|0|0|c|sp=23,sta=7,str=11
250599|Stalwart Helm|133124|4|56|4|4|0|565|0|0|c|hit=2,sp=38,str=12
252482|Blue Suede Hat|5221395|2|56|4|2|0|127|0|0|c|agi=16,sta=7,str=17
252485|Warbear Helm|133133|4|56|4|2|0|152|0|0|c|agi=14,sta=33,str=18
252555|Tooled Leather Crown|133135|2|53|4|2|0|122|0|0|c|int=12,sp=14,spi=15
252561|Living Crown|133134|4|56|4|2|0|152|0|0|c|heal=73,int=18,sp_arcane=25,sp_fire=25,sp_frost=25,sp_holy=25,sp_nature=25,sp_shadow=25,spi=14
252581|Charged Scorpid Helm|133141|2|48|4|3|0|234|0|0|c|int=16,sp=12,spi=10
252597|Supple Scorpid Helm|133136|2|52|4|3|0|250|0|0|c|sp=17,sta=13,str=11
252604|Blue Dragonscale Helm|133077|4|56|4|3|0|319|0|0|c|hit=1,int=18,sp=25
252605|Black Dragonscale Helm|133077|4|56|4|3|0|319|0|0|c|agi=21,crit=1,int=38
254015|Earthen Silk Hood|133131|2|32|4|1|0|40|0|0|c|heal=22,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=10
254135|Ghostweave Hood|133128|2|56|4|1|0|64|0|0|c|sp=21,spi=18
254137|Earthenweave Crown|132768|2|56|4|1|0|64|0|0|c|heal=40,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=18
277040|Cloudy Skyforged Helm|7737717|2|30|4|3|0|173|0|0|c|sta=9,str=9
277042|Cloudy Gustwoven Hood|7734216|2|30|4|2|0|83|0|0|c|sta=9,str=9
277044|Cloudy Windraveled Cover|7731376|2|30|4|2|0|83|0|0|c|int=9,sta=9
277046|Cloudy Stormsewn Cowl|7758824|2|30|4|1|0|38|0|0|c|int=9,sta=9
277048|Azure Skyforged Helm|7737717|2|30|4|3|0|173|0|0|c|sta=9,str=9
277050|Azure Gustwoven Hood|7731376|2|30|4|2|0|83|0|0|c|sta=9,str=9
277052|Azure Windraveled Cover|7734216|2|30|4|2|0|83|0|0|c|int=9,sta=9
277054|Azure Stormsewn Cowl|7758824|2|30|4|1|0|38|0|0|c|int=9,sta=9
279253|Outlaw's Collar|133694|4|60|4|2|0|160|0|0|c|agi=21,crit=1.5,sta=31
]==]
ns.GEAR[2] = [==[
281598|Rusthowl's Worn Collar|132501|2|52|4|0|0|0|0|0||sta=12
282019|Braided Seer Stones|133306|2|51|4|0|0|0|0|0||sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=10
284067|Rusted Family Memento|133290|2|49|4|0|0|0|0|0||crit=0.5,spi=10
284708|Demonstrike Emblem|133292|2|37|4|0|0|0|0|0||agi=6,ap=8
285095|Twitching Eye|133884|2|35|4|0|0|0|0|0||sta=6
286984|Mark of the Marsh|133296|3|28|4|0|0|0|0|0||agi=8,str=5
286995|Guardian's Emblem|135733|3|28|4|0|0|0|0|0||sp=6,sta=8
287024|Mark of Captivity|133438|3|47|4|0|0|0|0|0||ap=15,def=5,sta=11
287035|Demon Worshipper's Necklace|133294|3|54|4|0|0|0|0|0||int=13,sp=11
1315|Lei of Lilies|133938|4|46|4|0|0|0|0|0||spi=15,sta=10
1443|Jeweled Amulet of Cainwyn|133276|4|55|4|0|0|0|0|0||heal=18,int=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=10
1714|Necklace of Calisea|133297|3|38|4|0|0|0|0|0||int=7,spi=7,sta=8
5002|Glowing Green Talisman|133288|2|25|4|0|0|0|0|0||spi=6,sta=1
5003|Crystal Starfire Medallion|133289|2|26|4|0|0|0|0|0||int=4,spi=3,sta=4
5029|Talisman of the Naga Lord|133296|2|42|4|0|0|0|0|0||sta=10,str=2
5180|Necklace of Harmony|133279|2|31|4|0|0|0|0|0||agi=4,int=4,spi=4
5754|Wolfpack Medallion|133278|2|29|4|0|0|0|0|0||agi=4,sta=6
7549|Fairy's Embrace|132520|2|42|4|0|0|0|0|0||int=5,spi=5,sta=2
7551|Entwined Opaline Talisman|133294|2|42|4|0|0|0|0|0||agi=3,sta=10
13002|Lady Alizabeth's Pendant|133278|3|54|4|0|0|0|0|0||spi=15,sta=8
13084|Kaleidoscope Chain|133282|3|30|4|0|0|0|0|0||agi=4,int=4,spi=4,sta=4,str=4
13085|Horizon Choker|133298|3|46|4|0|0|0|0|0||int=14,spi=4,sta=4
13087|River Pride Choker|133296|3|28|4|0|0|0|0|0||sta=9,str=4
13088|Gazlowe's Charm|133276|3|36|4|0|0|0|0|0||spi=3,sta=11,str=4
13089|Skibi's Pendant|133282|3|44|4|0|0|0|0|0||agi=13,spi=3,str=5
13091|Medallion of Grand Marshal Morris|133441|3|52|4|0|0|0|0|0||def=10,sta=7
14558|Lady Maye's Pendant|133295|4|59|4|0|0|0|0|0||int=19,sp=11,sta=10
18289|Barbed Thorn Necklace|133296|3|51|4|0|0|0|0|0||int=6,sp_nature=21,sta=7
18340|Eidolon Talisman|133447|3|54|4|0|0|0|0|0||r_shadow=10
18678|Tempestria's Frozen Necklace|133290|3|57|4|0|0|0|0|0||int=5,r_frost=15,sta=8
20695|Abyssal War Beads|133291|3|58|4|0|0|0|0|0||ap=20,sta=15
]==]
ns.GEAR[3] = [==[
281676|Rog'mar Trainee Shoulderpads|135037|2|36|4|2|0|84|0|0||agi=10,sta=5
282004|Flesheater's Scales|135046|2|40|4|3|0|186|0|0||agi=11,sta=7
282021|Dreadscorn's Spaulders|135054|2|54|4|4|0|421|0|0||r_fire=10,sta=13,str=7
284105|Wildhammer Soldier's Spaulders|135039|2|52|4|2|0|111|0|0||agi=11,str=13
287001|Waterlogged Shoulderpads|135039|3|36|4|2|0|93|0|0||hit=0.5,int=8,sta=12
287008|Ogre Magi's Mantle|135036|3|40|4|1|0|49|0|0||hit=1,int=6,sta=13
287014|Krol'dok Warplate Pauldrons|135053|3|41|4|4|0|368|0|0||barmor=50,hit=1,sta=14
287022|Spaulders of Containment|135053|3|47|4|3|0|233|0|0||exp=10,sta=15,str=10
287042|Pauldrons of the Stone Guardian|135060|3|56|4|4|0|478|0|0||ap=24,def=6,spi=11,sta=12
2264|Mantle of Thieves|135039|3|25|4|2|0|77|0|0||agi=10,spi=3,sta=4
2278|Forest Tracker Epaulets|135049|3|26|4|2|0|78|0|0||agi=11,str=5
3231|Cutthroat Pauldrons|135038|2|24|4|3|0|146|0|0||sta=5,str=5
3480|Rough Bronze Shoulders|135036|2|17|4|3|0|130|0|0|c|sta=4,str=3
3481|Silvered Bronze Shoulders|135040|2|20|4|3|0|137|0|0|c|spi=3,sta=3,str=3
3840|Green Iron Shoulders|135040|2|27|4|3|0|153|0|0|c|sta=7,str=4
3841|Golden Scale Shoulders|135040|2|30|4|3|0|160|0|0|c|sta=6,str=7
4251|Hillman's Shoulders|135039|2|21|4|2|0|65|0|0|c|spi=3,sta=5
4252|Dark Leather Shoulders|135043|2|23|4|2|0|68|0|0|c|agi=7
4314|Double-Stitched Woolen Shoulders|135037|2|17|4|1|0|27|0|0|c|sp=4,sta=4
4315|Reinforced Woolen Shoulders|135040|2|19|4|1|0|28|0|0|c|int=4,sp=5
4661|Bright Mantle|135040|2|21|4|1|0|30|0|0||int=5,spi=4
4705|Lambent Scale Pauldrons|135039|2|22|4|3|0|142|0|0||sta=5,str=5
4709|Forest Leather Mantle|135039|2|20|4|2|0|64|0|0||spi=4,sta=4
4718|Nightsky Mantle|135036|2|30|4|1|0|35|0|0||int=8,spi=5
4721|Insignia Mantle|135038|2|30|4|2|0|76|0|0||agi=7,spi=7
4725|Chief Brigadier Pauldrons|135045|2|35|4|3|0|173|0|0||spi=8,str=8
4729|Aurora Mantle|135033|2|34|4|1|0|39|0|0||spi=8,sta=8
4731|Glyphed Epaulets|135056|2|34|4|2|0|81|0|0||spi=8,str=8
4733|Blackforge Pauldrons|135040|2|41|4|3|0|190|0|0||int=10,spi=9
4734|Mistscape Mantle|135033|2|38|4|1|0|42|0|0||int=11,spi=5
4737|Imperial Leather Spaulders|135036|2|39|4|2|0|90|0|0||spi=9,str=9
4810|Boulder Pads|135039|2|36|4|2|0|84|0|0||spi=8,str=9
4833|Glorious Shoulders|135036|2|23|4|3|0|144|0|0||spi=5,sta=5
4835|Elite Shoulders|135036|2|25|4|3|0|149|0|0||sta=5,str=6
5964|Barbaric Shoulders|135039|2|30|4|2|0|76|0|0|c|agi=5,sta=6,str=5
6388|Glimmering Mail Pauldrons|135051|2|25|4|3|0|149|0|0||spi=5,str=6
6395|Silver-thread Amice|135036|2|24|4|1|0|32|0|0||int=7,sta=2
6399|Emblazoned Shoulders|135039|2|25|4|2|0|70|0|0||int=7,spi=3
6404|Mail Combat Spaulders|135038|2|30|4|3|0|160|0|0||spi=7,str=7
6597|Battleforge Shoulderguards|135038|2|23|4|3|0|144|0|0||
6617|Sage's Mantle|135033|2|25|4|1|0|32|0|0||
7057|Green Silken Shoulders|135049|2|31|4|1|0|36|0|0|c|int=11,sp=8
7059|Crimson Silk Shoulders|135054|2|33|4|1|0|38|0|0|c|int=8,spi=7
7060|Azure Shoulders|135058|2|33|4|1|0|38|0|0|c|sp_frost=13,sta=5
7352|Earthen Leather Shoulders|135037|2|22|4|2|0|67|0|0|c|sta=7
7367|Elder's Mantle|135057|2|28|4|1|0|34|0|0||
7408|Infiltrator Shoulders|135039|2|28|4|2|0|74|0|0||
7415|Dervish Spaulders|135039|2|24|4|2|0|69|0|0||
7424|Phalanx Spaulders|135057|2|28|4|3|0|155|0|0||
7435|Twilight Mantle|135033|2|33|4|1|0|38|0|0||
7445|Sentinel Shoulders|135039|2|33|4|2|0|80|0|0||
7459|Knight's Pauldrons|135058|2|33|4|3|0|167|0|0||
7473|Regal Mantle|135033|2|37|4|1|0|41|0|0||
7482|Ranger Shoulders|135049|2|37|4|2|0|86|0|0||
7491|Captain's Shoulderguards|135049|2|38|4|3|0|181|0|0||
7523|Gossamer Shoulderpads|135033|2|41|4|1|0|45|0|0||
7532|Cabalist Spaulders|135032|2|42|4|2|0|95|0|0||
7543|Champion's Pauldrons|135053|2|42|4|3|0|194|0|0||
7727|Watchman Pauldrons|135054|3|27|4|2|0|80|0|0||spi=4,sta=11,str=3
7755|Flintrock Shoulders|135044|3|33|4|2|0|88|0|0||agi=10,sta=10,str=5
7913|Barbaric Iron Shoulders|135054|2|27|4|3|0|153|0|0|c|agi=6,str=6
7918|Heavy Mithril Shoulder|135053|2|40|4|4|0|225|0|0|c|sta=12
7928|Ornate Mithril Shoulders|135040|2|40|4|4|0|327|0|0|c|dodge=1,str=5
7932|Mithril Plate Shoulders|135043|2|42|4|3|0|194|0|0|c|spi=10,sta=10
8111|Hibernal Mantle|135049|2|43|4|1|0|47|0|0||int=10,spi=10
8124|Heraldic Spaulders|135054|2|43|4|2|0|96|0|0||int=10,spi=10
8133|Myrmidon's Pauldrons|135057|2|45|4|3|0|205|0|0||int=11,spi=10
8144|Chromite Pauldrons|135060|2|40|4|4|0|327|0|0||sta=9,str=10
8163|Jouster's Pauldrons|135043|2|40|4|4|0|225|0|0||spi=8,str=9
8192|Nightscape Shoulders|135038|2|37|4|2|0|86|0|0|c|agi=11,sta=5
8207|Tough Scorpid Shoulders|135035|2|43|4|3|0|197|0|0|c|agi=10,int=10
8210|Wild Leather Shoulders|135049|2|39|4|2|0|90|0|0|c|
8250|Imperial Red Mantle|135054|2|47|4|1|0|51|0|0||agi=4,int=15
8263|Serpentskin Spaulders|135054|2|48|4|2|0|104|0|0||int=12,spi=11
8272|Ebonhold Shoulderpads|135058|2|49|4|3|0|220|0|0||int=12,spi=11
8281|Valorous Pauldrons|135059|2|43|4|4|0|347|0|0||spi=10,str=10
8288|Arcane Pads|135033|2|54|4|1|0|57|0|0||int=18,sta=4
8301|Traveler's Spaulders|135054|2|54|4|2|0|114|0|0||spi=13,str=13
8310|Hero's Pauldrons|135054|2|55|4|3|0|242|0|0||int=13,spi=13
8319|Alabaster Plate Pauldrons|135060|2|50|4|4|0|393|0|0||spi=12,str=12
9292|Field Plate Pauldrons|135040|2|40|4|4|0|255|0|0||
9430|Spaulders of a Lost Age|135049|3|40|4|3|0|205|0|0||hp5=15,sp=12,sta=10
9796|Ivycloth Mantle|135044|2|22|4|1|0|30|0|0||
9807|Superior Shoulders|135039|2|22|4|2|0|67|0|0||
9817|Fortified Spaulders|135038|2|21|4|3|0|139|0|0||
9824|Durable Shoulders|135037|2|27|4|1|0|33|0|0||
9834|Scaled Leather Shoulders|135039|2|27|4|2|0|73|0|0||
9842|Banded Pauldrons|135046|2|27|4|3|0|153|0|0||
9850|Conjurer's Mantle|135036|2|31|4|1|0|36|0|0||
9863|Archer's Shoulderpads|135039|2|32|4|2|0|79|0|0||
9872|Renegade Pauldrons|135040|2|32|4|3|0|164|0|0||
9881|Sorcerer Mantle|135033|2|36|4|1|0|40|0|0||
9894|Huntsman's Shoulders|135039|2|36|4|2|0|84|0|0||
9904|Jazeraint Pauldrons|135057|2|36|4|3|0|176|0|0||
9912|Royal Amice|135033|2|40|4|1|0|44|0|0||
9923|Tracker's Shoulderpads|135049|2|40|4|2|0|91|0|0||
9934|Brigade Pauldrons|135054|2|39|4|3|0|184|0|0||
9941|Abjurer's Mantle|135033|2|44|4|1|0|48|0|0||
9955|Chieftain's Shoulders|135032|2|45|4|2|0|99|0|0||
9965|Warmonger's Pauldrons|135036|2|44|4|3|0|201|0|0||
9971|Embossed Plate Pauldrons|135054|2|40|4|4|0|286|0|0||
10027|Black Mageweave Shoulders|135056|2|41|4|1|0|45|0|0|c|int=9,sp=10
10028|Shadoweave Shoulders|135056|2|42|4|1|0|46|0|0|c|sp_shadow=17,sta=7
10029|Red Mageweave Shoulders|135054|2|42|4|1|0|46|0|0|c|int=15,sp=7
10038|Stormcloth Shoulders|135056|2|44|4|1|0|48|0|0|c|heal=22,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=10
10063|Duskwoven Amice|135049|2|46|4|1|0|50|0|0||
10075|Righteous Spaulders|135044|2|46|4|2|0|101|0|0||
10085|Lord's Pauldrons|135061|2|47|4|3|0|212|0|0||
10092|Gothic Plate Spaulders|135039|2|42|4|4|0|341|0|0||
10100|Councillor's Shoulders|135037|2|52|4|1|0|55|0|0||
10113|Wanderer's Shoulders|135039|2|52|4|2|0|111|0|0||
10125|Ornate Pauldrons|135033|2|51|4|3|0|227|0|0||
10134|Revenant Shoulders|135045|2|46|4|4|0|366|0|0||
10142|High Councillor's Mantle|135033|2|57|4|1|0|60|0|0||
10153|Mighty Spaulders|135055|2|57|4|2|0|119|0|0||
10163|Mercurial Pauldrons|135054|2|57|4|3|0|249|0|0||
10170|Templar Pauldrons|135061|2|51|4|4|0|400|0|0||
10172|Mystical Mantle|135052|2|50|4|1|0|54|0|0||
10189|Swashbuckler's Shoulderpads|135054|2|50|4|2|0|108|0|0||
10200|Crusader's Pauldrons|135059|2|48|4|3|0|216|0|0||
10209|Overlord's Spaulders|135044|2|45|4|4|0|360|0|0||
10210|Elegant Mantle|135041|2|55|4|1|0|58|0|0||
10228|Nightshade Spaulders|135042|2|55|4|2|0|115|0|0||
10237|Engraved Pauldrons|135054|2|53|4|3|0|234|0|0||
10245|Heavy Lamellar Pauldrons|135049|2|48|4|4|0|380|0|0||
10253|Master's Mantle|135040|2|58|4|1|0|61|0|0||
10263|Adventurer's Shoulders|135046|2|58|4|2|0|120|0|0||
10274|Masterwork Pauldrons|135054|2|58|4|3|0|253|0|0||
10281|Emerald Pauldrons|135033|2|53|4|4|0|414|0|0||
10287|Greenweave Mantle|135044|2|21|4|1|0|30|0|0||
10374|Imbued Plate Pauldrons|135033|2|54|4|4|0|421|0|0||spi=13,str=13
10383|Commander's Pauldrons|135032|2|56|4|4|0|434|0|0||
10390|Hyperion Pauldrons|135054|2|58|4|4|0|448|0|0||
11605|Dark Iron Shoulders|135040|2|53|4|4|0|414|0|0|c|barmor=100,r_fire=10,sta=10
12428|Imperial Plate Shoulders|135033|2|47|4|4|0|380|0|0|c|sta=11,str=12
12610|Runic Plate Shoulders|135054|2|55|4|4|0|427|0|0|c|r_fire=10,r_nature=10,sta=14
12625|Dawnbringer Shoulders|135051|3|53|4|4|0|455|0|0|c|heal=44,sp_arcane=15,sp_fire=15,sp_frost=15,sp_holy=15,sp_nature=15,sp_shadow=15,spi=10
12998|Magician's Mantle|135044|3|20|4|1|0|32|0|0||int=9,sp=5
13013|Elder Wizard's Mantle|135045|3|51|4|1|0|60|0|0||int=20,sp=11
13066|Wyrmslayer Spaulders|135055|3|46|4|4|0|403|0|0||agi=8,sta=12,str=12
13103|Pads of the Venom Spider|135049|3|33|4|1|0|41|0|0||r_nature=5,spi=6,sta=12
13115|Sheepshear Mantle|135050|3|40|4|2|0|100|0|0||int=16,spi=6,sta=3
13116|Spaulders of the Unseen|135049|3|56|4|2|0|129|0|0||agi=22,int=4,sta=7
13131|Sparkleshell Mantle|135049|3|24|4|3|0|161|0|0||agi=4,sta=10
13132|Skeletal Shoulders|135042|3|38|4|3|0|199|0|0||sta=15,str=6
13133|Drakesfire Epaulets|135054|3|56|4|3|0|270|0|0||int=14,r_fire=10,spi=15,sta=5
13867|Runecloth Shoulders|135052|2|56|4|1|0|59|0|0|c|int=15,sp=12
14112|Felcloth Shoulders|135054|2|57|4|1|0|60|0|0|c|sp_shadow=26,spi=5
14139|Mooncloth Shoulders|135033|3|56|4|1|0|65|0|0|c|heal=37,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=11,sta=9
14182|Watcher's Mantle|135040|2|23|4|1|0|31|0|0||
14186|Raincaller Mantle|135036|2|24|4|1|0|32|0|0||
14201|Thistlefur Mantle|135036|2|29|4|1|0|34|0|0||
14212|Vital Shoulders|135049|2|30|4|1|0|35|0|0||
14223|Geomancer's Spaulders|135033|2|33|4|1|0|38|0|0||
14232|Embersilk Mantle|135033|2|34|4|1|0|39|0|0||
14243|Darkmist Mantle|135033|2|38|4|1|0|42|0|0||
14247|Lunar Mantle|135043|2|39|4|1|0|43|0|0||
14266|Bloodwoven Pads|135033|2|42|4|1|0|46|0|0||
14273|Gaea's Amice|135048|2|43|4|1|0|47|0|0||
14278|Opulent Mantle|135056|2|45|4|1|0|49|0|0||
14296|Arachnidian Pauldrons|135049|2|47|4|1|0|51|0|0||
14298|Bonecaster's Spaulders|135045|2|51|4|1|0|54|0|0||
14316|Celestial Pauldrons|135056|2|54|4|1|0|57|0|0||
14325|Resplendent Epaulets|135054|2|56|4|1|0|59|0|0||
14335|Eternal Spaulders|135045|2|58|4|1|0|61|0|0||
14378|Sanguine Mantle|135040|2|22|4|1|0|30|0|0||int=6,sta=3
14397|Resilient Mantle|135037|2|27|4|1|0|33|0|0||int=9
14412|Stonecloth Epaulets|135034|2|31|4|1|0|36|0|0||int=9,sta=4
14423|Silksand Shoulder Pads|135033|2|35|4|1|0|40|0|0||int=11,spi=3,str=1
14432|Windchaser Amice|135033|2|40|4|1|0|44|0|0||agi=3,int=13
14443|Venomshroud Mantle|135049|2|44|4|1|0|48|0|0||int=12,r_nature=4,sta=4
14452|Highborne Pauldrons|135055|2|49|4|1|0|53|0|0||spi=12,sta=11
14463|Elunarian Spaulders|135033|2|57|4|1|0|60|0|0||int=10,spi=10,sta=10
14552|Stockade Pauldrons|135051|4|50|4|4|0|472|0|0||def=10,sp=12,sta=20
14566|Prospector's Pads|135039|2|20|4|2|0|64|0|0||spi=4,sta=4
14573|Bristlebark Amice|135037|2|22|4|2|0|67|0|0||agi=6,str=3
14587|Dokebi Mantle|135039|2|27|4|2|0|73|0|0||spi=5,sta=6,str=2
14596|Hawkeye's Epaulets|135038|2|33|4|2|0|80|0|0||agi=9,sta=5
14603|Warden's Mantle|135056|2|36|4|2|0|84|0|0||int=9,spi=4,sta=4
14660|Scorpashi Shoulder Pads|135036|2|42|4|2|0|95|0|0||agi=7,sta=10,str=6
14669|Keeper's Mantle|135049|2|46|4|2|0|101|0|0||int=14,sta=6
14678|Pridelord Pauldrons|135054|2|52|4|2|0|111|0|0||agi=16,spi=4,sta=2
14688|Indomitable Epaulets|135054|2|56|4|2|0|117|0|0||int=18,spi=5
14749|Hulking Spaulders|135038|2|21|4|3|0|139|0|0||spi=2,str=4
14758|Slayer's Shoulder Pads|135054|2|26|4|3|0|151|0|0||sta=5,str=3
14767|Enduring Pauldrons|135052|2|33|4|3|0|167|0|0||sta=7,str=8
14776|Ravager's Mantle|135054|2|38|4|3|0|181|0|0||spi=3,sta=5,str=7
14787|Khan's Mantle|135054|2|42|4|3|0|194|0|0||agi=12,spi=5
14797|Protector Pads|135060|2|46|4|3|0|209|0|0||spi=6,sta=9
14806|Bloodlust Epaulets|135054|2|52|4|3|0|231|0|0||int=14,sta=9
14817|Warstrike Shoulder Pads|135033|2|57|4|3|0|249|0|0||int=16,sta=8
14830|Symbolic Pauldrons|135042|2|40|4|4|0|255|0|0||spi=5,sta=11
14841|Tyrant's Epaulets|135054|2|40|4|4|0|321|0|0||agi=4,sta=12
14851|Sunscale Spaulders|135051|2|46|4|4|0|366|0|0||agi=5,spi=4,sta=13
14860|Vanguard Pauldrons|135058|2|51|4|4|0|400|0|0||agi=8,spi=12,sta=8
14868|Warleader's Shoulders|135033|2|56|4|4|0|434|0|0||sta=17,str=6
14901|Saltstone Shoulder Pads|135036|2|40|4|4|0|225|0|0||
14909|Brutish Shoulders|135042|2|40|4|4|0|327|0|0||
14921|Jade Epaulets|135047|2|44|4|4|0|354|0|0||
14929|Lofty Shoulder Pads|135059|2|49|4|4|0|387|0|0||
14937|Heroic Pauldrons|135047|2|54|4|4|0|421|0|0||
14946|Warbringer's Spaulders|135053|2|40|4|4|0|286|0|0||
14955|Bloodforged Shoulder Pads|135054|2|42|4|4|0|341|0|0||
14963|High Chief's Pauldrons|135036|2|48|4|4|0|380|0|0||
14971|Glorious Shoulder Pads|135051|2|52|4|4|0|407|0|0||
14981|Exalted Epaulets|135044|2|57|4|4|0|441|0|0||
15049|Blue Dragonscale Shoulders|135049|3|54|4|3|0|262|0|0|c|int=21,r_arcane=6,sp=6
15051|Black Dragonscale Shoulders|135032|3|55|4|3|0|266|0|0|c|ap=40,r_fire=6,sta=9
15055|Volcanic Shoulders|135044|2|56|4|2|0|117|0|0|c|r_frost=13,sta=4
15058|Stormshroud Shoulders|135036|3|54|4|2|0|126|0|0|c|crit=1,dodge=1,sta=12
15061|Living Shoulders|135049|3|49|4|2|0|117|0|0|c|heal=31,r_nature=3,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=13,sta=8
15067|Ironfeather Shoulders|135037|3|49|4|2|0|117|0|0|c|int=20,sp=15,spi=8
15081|Heavy Scorpid Shoulders|135038|2|56|4|3|0|245|0|0|c|agi=13,sta=14
15096|Runic Leather Shoulders|135046|2|57|4|2|0|119|0|0|c|int=15,sp=10
15116|Rigid Shoulders|135039|2|21|4|2|0|65|0|0||
15127|Robust Shoulders|135039|2|25|4|2|0|70|0|0||
15140|Cutthroat's Mantle|135042|2|29|4|2|0|75|0|0||
15150|Ghostwalker Pads|135039|2|31|4|2|0|77|0|0||
15158|Nocturnal Shoulder Pads|135053|2|35|4|2|0|83|0|0||
15169|Imposing Shoulders|135054|2|39|4|2|0|90|0|0||
15177|Potent Shoulders|135044|2|44|4|2|0|98|0|0||
15187|Praetorian Pauldrons|135054|2|49|4|2|0|106|0|0||
15338|Wrangler's Mantle|135049|2|23|4|2|0|68|0|0||
15345|Pathfinder Shoulder Pads|135039|2|26|4|2|0|71|0|0||
15357|Headhunter's Spaulders|135039|2|30|4|2|0|76|0|0||
15368|Trickster's Pauldrons|135039|2|34|4|2|0|81|0|0||
15375|Wolf Rider's Shoulder Pads|135054|2|38|4|2|0|88|0|0||
15386|Rageclaw Shoulder Pads|135032|2|43|4|2|0|96|0|0||
15395|Jadefire Epaulets|135049|2|48|4|2|0|104|0|0||
15432|Peerless Shoulders|135039|2|53|4|2|0|113|0|0||
15441|Supreme Shoulders|135052|2|58|4|2|0|120|0|0||
15513|Grunt's Pauldrons|135037|2|20|4|3|0|137|0|0||
15523|Spiked Chain Shoulder Pads|135050|2|22|4|3|0|142|0|0||
15531|Sentry's Shoulderguards|135040|2|25|4|3|0|149|0|0||
15542|Wicked Chain Shoulder Pads|135040|2|27|4|3|0|153|0|0||
15553|Thick Scale Shoulder Pads|135049|2|29|4|3|0|158|0|0||
15562|Pillager's Pauldrons|135046|2|31|4|3|0|162|0|0||
15574|Marauder's Shoulder Pads|135058|2|35|4|3|0|173|0|0||
15583|Sparkleshell Shoulder Pads|135041|2|36|4|3|0|176|0|0||
15597|Steadfast Shoulders|135052|2|37|4|3|0|179|0|0||
15608|Ancient Pauldrons|135040|2|39|4|3|0|184|0|0||
15617|Bonelink Epaulets|135053|2|40|4|3|0|186|0|0||
15628|Gryphon Mail Pauldrons|135032|2|43|4|3|0|197|0|0||
15638|Formidable Shoulder Pads|135061|2|44|4|3|0|201|0|0||
15647|Ironhide Pauldrons|135055|2|48|4|3|0|216|0|0||
15656|Merciless Epaulets|135054|2|49|4|3|0|220|0|0||
15666|Impenetrable Pauldrons|135044|2|54|4|3|0|238|0|0||
15677|Magnificent Shoulders|135054|2|56|4|3|0|245|0|0||
15686|Triumphant Shoulder Pads|135054|2|58|4|3|0|253|0|0||
15693|Grand Shoulders|135055|2|54|4|2|0|114|0|0||
16980|Flarecore Mantle|135054|4|56|4|1|0|71|0|0|c|int=10,r_fire=24,spi=10,sta=9
16988|Fiery Chain Shoulders|135054|4|57|4|3|0|299|0|0|c|int=14,r_fire=25,sta=10
18699|Icy Tomb Spaulders|135058|3|52|4|2|0|122|0|0||agi=11,r_frost=10,r_shadow=10,sta=10
18742|Stratholme Militia Shoulderguard|135045|3|55|4|3|0|266|0|0||agi=22,int=6,sta=9
19050|Mantle of the Timbermaw|135050|3|56|4|1|0|65|0|0|c|crit=1,int=13,sp=17
19058|Golden Mantle of the Dawn|135057|3|56|4|2|0|129|0|0|c|agi=11,sta=20,str=13
19059|Argent Shoulders|135044|3|56|4|1|0|65|0|0|c|r_shadow=5,sp=25,spi=7
19689|Blood Tiger Shoulders|135054|3|60|4|2|0|136|0|0|c|int=12,spi=10,sta=13,str=13
19691|Bloodsoul Shoulders|135046|3|60|4|3|0|286|0|0|c|agi=24,sta=10
19695|Darksoul Shoulders|135032|3|60|4|4|0|507|0|0|c|hit=1,sta=24
21805|Polished Obsidian Pauldrons|135057|3|60|4|4|0|530|0|0||def=7,sta=17,str=16
22758|Sylvan Shoulders|135049|3|60|4|1|0|74|0|0|c|r_nature=20,sp=7,sta=18
215365|Invoker's Mantle|135033|2|25|4|1|0|32|0|0|c|int=5,sp=7
250486|Sterling Silver Shoulders|135040|2|22|4|3|0|142|0|0|c|sp=4,sta=4,str=4
250539|Hard Gold Pauldrons|135059|2|35|4|3|0|173|0|0|c|sp=5,str=11
250541|Shining Mithril Pauldrons|135060|2|40|4|4|0|327|0|0|c|sp=11,str=10
250586|Blessed Plate Pauldrons|135041|2|47|4|4|0|373|0|0|c|sp=15,sta=7,str=5
252554|Blue Suede Shoulders|135056|2|52|4|2|0|111|0|0|c|agi=5,sta=12,str=10
252556|Wicked Leather Shoulders|135040|2|54|4|2|0|114|0|0|c|agi=11,sta=14
252558|Tooled Leather Epaulets|135039|2|55|4|2|0|115|0|0|c|sp=11,spi=10,sta=13
252583|Charged Scorpid Shoulders|135045|2|50|4|3|0|223|0|0|c|int=12,sp=9,spi=8
252592|Supple Scorpid Shoulders|135034|2|51|4|3|0|227|0|0|c|sp=9,sta=12,str=8
254033|Earthen Silk Shoulders|135056|2|36|4|1|0|40|0|0|c|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8
254119|Earthenweave Mantle|135036|2|52|4|1|0|55|0|0|c|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=12
254127|Ghostweave Mantle|135040|2|54|4|1|0|57|0|0|c|sp=15,spi=12
273886|Grovekeeper Shoulderpads|7699585|4|60|4|2|1024|138|0|0|c|int=16,r_nature=7,sp=13,sta=14
273890|Grovekeeper Mantle|7699585|4|60|4|2|1024|138|0|0|c|agi=8,int=12,r_nature=7,sta=18,str=15
273894|Grovekeeper Pauldrons|7699585|4|60|4|2|1024|138|0|0|c|heal=24,int=12,mp5=4,r_nature=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=11,sta=14
273898|Grovekeeper Spaulders|7699585|4|60|4|2|1024|138|0|0|c|agi=8,def=7,r_nature=7,sta=22,str=13
273902|Wildstalker's Spaulders|7699440|4|60|4|3|4|290|0|0|c|agi=22,crit=1,int=6,r_nature=7,sta=10
273906|Manaflare Mantle|7672599|4|60|4|1|128|70|0|0|c|hit=0.9,int=12,r_nature=7,sp=13,sta=14
273910|Justice Spaulders|7699058|4|60|4|4|2|513|0|0|c|hit=0.9,int=11,r_nature=7,sp=10,sta=11,str=15
273914|Justice Epaulets|7699058|4|60|4|4|2|513|0|0|c|crit=1,heal=20,int=10,r_nature=7,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=9,sta=14
273918|Justice Pauldrons|7699058|4|60|4|4|2|513|0|0|c|bv=11,def=5,int=13,r_nature=7,sp=11,sta=19
273922|Mantle of Conviction|7699049|4|60|4|1|16|70|0|0|c|hit=0.9,int=17,r_nature=7,sp=13,sta=14
273926|Pauldrons of Conviction|7699049|4|60|4|1|16|70|0|0|c|heal=32,int=11,r_nature=7,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=13,sta=15
273930|Grimstitch Spaulders|7583594|4|60|4|2|8|138|0|0|c|agi=16,crit=1,r_nature=7,sta=16,str=9
273934|Spiritcaller Spaulders|7672674|4|60|4|3|64|290|0|0|c|exp=10,int=10,r_nature=7,sp=12,sta=15,str=14
273938|Spiritcaller Epaulets|7672674|4|60|4|3|64|290|0|0|c|heal=24,int=14,r_nature=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=12,sta=15
273942|Demonheart Spaulders|7583603|4|60|4|1|256|70|0|0|c|crit=1,hit=0.9,int=11,r_nature=7,sp=13,sta=13
273946|Shoulders of Glory|7699252|4|60|4|4|1|513|0|0|c|agi=11,exp=9,r_nature=7,sta=17,str=17
273950|Pauldrons of Glory|7699252|4|60|4|4|1|513|0|0|c|def=7,exp=9,r_nature=6,sta=21,str=13
276540|Spiritcaller Mantle|7672674|4|60|4|3|64|290|0|0|c|crit=1,int=13,r_nature=7,sp=12,sta=15
277041|Cloudy Skyforged Pauldrons|7737719|2|30|4|3|0|160|0|0|c|agi=7,sta=7
277043|Cloudy Gustwoven Spaulders|7734240|2|30|4|2|0|76|0|0|c|agi=7,sta=7
277045|Cloudy Windraveled Drapes|7731378|2|30|4|2|0|76|0|0|c|spi=7,sta=7
277047|Cloudy Stormsewn Epaulets|7758826|2|30|4|1|0|35|0|0|c|spi=7,sta=7
277049|Azure Skyforged Pauldrons|7737719|2|30|4|3|0|160|0|0|c|agi=7,sta=7
277051|Azure Gustwoven Spaulders|7731378|2|30|4|2|0|76|0|0|c|agi=7,sta=7
277053|Azure Windraveled Drapes|7734240|2|30|4|2|0|76|0|0|c|spi=7,sta=7
277055|Azure Stormsewn Epaulets|7758826|2|30|4|1|0|35|0|0|c|spi=7,sta=7
279255|Eternity Pauldrons|135041|4|60|4|3|0|312|0|0|c|heal=30,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=21
]==]
ns.GEAR[5] = [==[
281666|Robes of the Blind Cultist|132658|2|41|4|1|0|60|0|0||sp_arcane=16,sp_fire=16,sp_frost=16,sp_holy=16,sp_nature=16,sp_shadow=16,spi=11
281891|Fishscale Hauberk|132624|2|41|4|3|0|254|0|0||agi=11,spi=5,sta=13
282094|Blackheart's Vest|132718|2|47|4|2|0|137|0|0||agi=15,spi=-5,str=16
284061|Berserker's Wraps|132719|2|45|4|2|0|132|0|0||agi=5,sta=8,str=16
284162|Mossflayer Witchdoctor's Robe|132642|2|56|4|1|0|79|0|0||hp5=29,int=8,mp5=5
285088|Ooze Dripping Robes|132642|2|39|4|1|0|58|0|0||int=12,r_nature=7,sta=9
286571|Silithid Hauberk|132631|2|47|4|3|0|283|0|0||agi=16,int=12
286978|Rotmender's Garb|135008|3|18|4|1|0|41|0|0||heal=11,int=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
286999|Deathcrawler's Chest|132722|3|35|4|2|0|121|0|0||agi=11,def=5,sta=12,str=7
287020|Defias Enforcer's Chest|132723|3|49|4|2|0|156|0|0||agi=22,sta=11,str=14
287037|Shaper's Robe|132692|3|55|4|1|0|85|0|0||int=15,sp=18,spi=15
821|Riverpaw Leather Vest|135011|2|8|4|2|0|65|0|0||agi=1,sta=2
914|Large Ogre Chain Armor|132624|2|25|4|3|0|198|0|0||sta=1,str=10
940|Robes of Insight|132667|4|42|4|1|0|74|0|0||heal=33,int=24,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11
1211|Gnoll War Harness|132719|2|10|4|2|0|70|0|0||sta=2,str=2
1297|Robes of the Shadowcaster|132658|2|26|4|1|0|44|0|0||int=1,spi=11
1486|Tree Bark Jacket|135006|3|21|4|1|0|44|0|0||barmor=60,sp=13
1488|Avenger's Armor|132624|3|26|4|3|0|221|0|0||sta=6,str=15
1489|Gloomshroud Armor|132723|3|20|4|2|0|94|0|0||spi=8,sta=8,str=5
1677|Drake-scale Vest|132628|2|41|4|3|0|254|0|0||spi=8,str=15
1715|Polished Jazeraint Armor|132631|3|39|4|3|0|270|0|0||spi=17,sta=10,str=9
1716|Robe of the Magi|132658|3|35|4|1|0|58|0|0||int=6,sp=22,spi=5
1717|Double Link Tunic|132624|3|25|4|3|0|218|0|0||barmor=60,def=9
1981|Icemail Jerkin|132741|4|39|4|3|0|294|0|0||agi=24,hit=1,r_frost=5,sta=15
1997|Pressed Felt Robe|132663|2|29|4|1|0|46|0|0||int=3,spi=12
2034|Scholarly Robes|132645|3|20|4|1|0|43|0|0||sp=3,spi=12
2069|Black Bear Hide Vest|132760|2|9|4|2|0|68|0|0||sta=3
2087|Hard Crawler Carapace|132760|2|8|4|2|0|65|0|0||sta=1,str=2
2234|Nightwalker Armor|135020|2|25|4|1|0|43|0|0||sta=4,str=9
2292|Necrology Robes|132677|3|20|4|1|0|43|0|0||int=5,r_shadow=5,sp_shadow=14,sta=3
2300|Embossed Leather Vest|132724|2|7|4|2|0|62|0|0|c|sta=2
2311|White Leather Jerkin|132760|2|8|4|2|0|65|0|0|c|sp=2,str=2
2314|Toughened Leather Armor|132725|2|19|4|2|0|84|0|0|c|spi=7,sta=2
2317|Dark Leather Tunic|132718|2|15|4|2|0|78|0|0|c|agi=6
2566|Sacrificial Robes|132643|2|22|4|1|0|41|0|0||spi=8,sta=3
2572|Red Linen Robe|132659|2|5|4|1|0|19|0|0|c|int=1
2578|Barbaric Linen Vest|132715|2|9|4|1|0|26|0|0|c|sp=2,sta=2
2582|Green Woolen Vest|132680|2|12|4|1|0|30|0|0|c|sp=4,spi=4
2585|Gray Woolen Robe|132654|2|16|4|1|0|35|0|0|c|int=5,sp=4
2800|Black Velvet Robes|132689|3|21|4|1|0|44|0|0||int=12,sta=5
2864|Runed Copper Breastplate|132738|2|13|4|3|0|162|0|0|c|sta=3,str=4
2866|Rough Bronze Cuirass|132630|2|18|4|3|0|177|0|0|c|sta=8
2869|Silvered Bronze Breastplate|132631|2|21|4|3|0|186|0|0|c|spi=4,sta=5,str=5
2870|Shining Silver Breastplate|132750|3|24|4|3|0|214|0|0|c|sta=6,str=14
2957|Journeyman's Vest|132647|2|6|4|1|0|21|0|0||spi=2
2961|Burnt Leather Vest|135013|2|6|4|2|0|58|0|0||spi=2
2965|Warrior's Tunic|132624|2|6|4|3|0|115|0|0||str=2
2969|Spellbinder Vest|132647|2|12|4|1|0|30|0|0||int=5
2973|Hunting Tunic|132760|2|12|4|2|0|73|0|0||agi=2,sta=4
2977|Veteran Armor|132631|2|11|4|3|0|151|0|0||sta=2,str=3
2981|Seer's Robe|132649|2|16|4|1|0|35|0|0||int=6,spi=3
2985|Inscribed Leather Breastplate|132724|2|16|4|2|0|79|0|0||spi=3,sta=5
2989|Burnished Tunic|132628|2|16|4|3|0|171|0|0||sta=3,str=6
3000|Brood Mother Carapace|132724|2|5|4|2|0|55|0|0||sta=1
3019|Noble's Robe|132679|2|15|4|1|0|34|0|0||spi=4,sta=4,str=1
3049|Lambent Scale Breastplate|132628|2|22|4|3|0|189|0|0||spi=3,sta=8
3053|Humbert's Chestpiece|132624|2|23|4|3|0|192|0|0||str=10
3055|Forest Leather Chestpiece|132723|2|21|4|2|0|87|0|0||spi=7,sta=4
3069|Bright Robe|132667|2|22|4|1|0|41|0|0||int=4,spi=8
3072|Smoldering Robe|132659|2|21|4|1|0|40|0|0||spi=6,sta=6
3283|Battle Chain Tunic|132719|2|8|4|3|0|129|0|0||agi=1,str=2
3288|Tribal Vest|132657|2|8|4|2|0|65|0|0||agi=2,sta=1
3292|Ancestral Tunic|135011|2|8|4|1|0|25|0|0||int=2,sta=1
3306|Brackwater Vest|132647|2|13|4|3|0|162|0|0||sta=3,str=4
3310|Barbaric Cloth Vest|135011|2|13|4|1|0|32|0|0||int=2,sta=4
3313|Ceremonial Leather Harness|132719|2|13|4|2|0|74|0|0||agi=4,spi=3
3330|Dargol's Hauberk|132624|2|8|4|3|0|129|0|0||sta=1,str=2
3416|Martyr's Chain|132624|3|23|4|3|0|211|0|0||sta=9,str=9
3471|Copper Chain Vest|132624|2|5|4|3|0|108|0|0|c|str=1
3569|Vicar's Robe|132683|2|21|4|1|0|40|0|0||heal=4,sp_arcane=1,sp_fire=1,sp_frost=1,sp_holy=1,sp_nature=1,sp_shadow=1,spi=7,sta=3
3844|Green Iron Hauberk|132624|3|31|4|3|0|238|0|0|c|barmor=120,sta=11,str=7
3845|Golden Scale Cuirass|132628|2|35|4|3|0|231|0|0|c|sta=6,str=14
4035|Silver-thread Robe|132673|2|26|4|1|0|44|0|0||int=11,spi=4
4038|Nightsky Robe|132669|2|32|4|1|0|49|0|0||int=8,spi=8,sta=8
4057|Insignia Chestguard|132721|2|31|4|2|0|103|0|0||spi=3,sta=13
4058|Glyphed Breastplate|132722|2|36|4|2|0|113|0|0||spi=15,sta=4
4071|Glimmering Mail Breastplate|132751|2|26|4|3|0|201|0|0||sta=11,str=3
4074|Mail Combat Armor|132635|2|31|4|3|0|216|0|0||sta=3,str=13
4082|Blackforge Breastplate|132634|2|42|4|3|0|258|0|0||agi=14,spi=11
4243|Fine Leather Tunic|132724|2|12|4|2|0|73|0|0|c|agi=4,sta=3
4244|Hillman's Leather Vest|132725|2|15|4|2|0|78|0|0|c|sp=4,sta=4
4255|Green Leather Armor|132723|2|26|4|2|0|95|0|0|c|agi=8,int=8
4256|Guardian Armor|132723|2|30|4|2|0|102|0|0|c|int=10,sp=9
4324|Azure Silk Vest|132678|2|25|4|1|0|43|0|0|c|int=9,sp_frost=7
4448|Husk of Naraxis|134321|2|24|4|3|0|195|0|0||sta=8,str=6
4455|Raptor Hide Harness|132719|2|28|4|2|0|98|0|0|c|sta=13
4476|Beastwalker Robe|132680|2|31|4|1|0|48|0|0||agi=3,spi=6,sta=6
4781|Whispering Vest|135014|2|15|4|1|0|34|0|0||spi=6
4782|Solstice Robe|132658|2|13|4|1|0|32|0|0||int=1,spi=5,sta=1
4861|Sleek Feathered Tunic|132715|2|6|4|2|0|58|0|0||agi=2
5739|Barbaric Harness|132719|2|33|4|2|0|106|0|0|c|agi=8,sta=8,str=7
5755|Onyx Shredder Plate|132739|2|30|4|3|0|213|0|0||spi=10,sta=8
5766|Lesser Wizard's Robe|132658|2|22|4|1|0|41|0|0|c|int=8,sp=5
5770|Robes of Arcana|132670|2|25|4|1|0|43|0|0|c|sp=8,spi=7
5781|Murloc Scale Breastplate|132634|2|14|4|2|0|76|0|0|c|agi=3,str=5
5782|Thick Murloc Armor|132634|2|29|4|2|0|100|0|0|c|sta=8,str=9
5957|Handstitched Leather Vest|132760|2|3|4|2|0|55|0|0|c|agi=1
6180|Slarkskin|132634|2|12|4|3|0|159|0|0||agi=3,sta=4
6195|Wax-polished Armor|132624|2|12|4|3|0|159|0|0||sta=4,str=3
6197|Loch Croc Hide Vest|132760|2|19|4|2|0|84|0|0||sta=8
6238|Brown Linen Robe|132662|2|5|4|1|0|19|0|0|c|spi=1
6239|Red Linen Vest|132681|2|7|4|1|0|23|0|0|c|int=2,sp=1
6240|Blue Linen Vest|132678|2|7|4|1|0|23|0|0|c|sp=1,spi=2
6241|White Linen Robe|132645|2|5|4|1|0|19|0|0|c|int=1
6242|Blue Linen Robe|132664|2|9|4|1|0|26|0|0|c|sp=2,spi=3
6243|Green Woolen Robe|132663|2|13|4|1|0|32|0|0|c|int=3,sp=3
6263|Blue Overalls|135017|2|15|4|1|0|34|0|0|c|sta=4,str=4
6264|Greater Adept's Robe|132665|2|18|4|1|0|37|0|0|c|int=2,sp=1,spi=7
6266|Disciple's Vest|135009|2|8|4|1|0|25|0|0||
6268|Pioneer Tunic|135010|2|8|4|2|0|65|0|0||
6336|Infantry Tunic|132624|2|8|4|3|0|129|0|0||
6396|Emblazoned Chestpiece|132723|2|27|4|2|0|97|0|0||agi=7,spi=6,sta=6
6411|Chief Brigadier Armor|132743|2|36|4|3|0|234|0|0||spi=4,sta=15
6415|Aurora Robe|132673|2|36|4|1|0|54|0|0||spi=15,sta=4
6427|Mistscape Robe|132644|2|41|4|1|0|60|0|0||spi=18,sta=3
6430|Imperial Leather Breastplate|132722|2|41|4|2|0|124|0|0||int=7,sta=16
6511|Journeyman's Robe|135012|2|6|4|1|0|21|0|0||int=2
6512|Disciple's Robe|132663|2|8|4|1|0|25|0|0||
6527|Ancestral Robe|132654|2|8|4|1|0|25|0|0||int=2,sta=1
6528|Spellbinder Robe|132663|2|12|4|1|0|30|0|0||int=2,spi=4
6531|Barbaric Cloth Robe|132655|2|13|4|1|0|32|0|0||int=2,sta=4
6536|Willow Vest|135024|2|14|4|1|0|33|0|0||
6538|Willow Robe|132656|2|14|4|1|0|33|0|0||
6545|Soldier's Armor|132638|2|13|4|3|0|162|0|0||
6552|Bard's Tunic|135015|2|14|4|2|0|76|0|0||
6561|Seer's Padded Armor|135006|2|16|4|1|0|35|0|0||spi=6,sta=3
6567|Shimmering Armor|135012|2|20|4|1|0|39|0|0||
6569|Shimmering Robe|132683|2|20|4|1|0|39|0|0||
6580|Defender Tunic|132626|2|18|4|3|0|177|0|0||
6584|Scouting Tunic|132725|2|20|4|2|0|86|0|0||
6592|Battleforge Armor|132629|2|24|4|3|0|195|0|0||
6603|Dervish Tunic|132716|2|25|4|2|0|94|0|0||
6608|Bright Armor|132722|2|22|4|1|0|41|0|0||int=8,spi=4
6609|Sage's Cloth|135012|2|27|4|1|0|44|0|0||
6610|Sage's Robe|132660|2|27|4|1|0|44|0|0||
6709|Moonglow Vest|132724|2|13|4|2|0|74|0|0|c|int=3,sp=4
6730|Ironforge Chain|132624|2|11|4|3|0|151|0|0|c|sta=4
6731|Ironforge Breastplate|132740|2|15|4|3|0|168|0|0|c|barmor=30,sta=3,str=3
6787|White Woolen Dress|135016|2|17|4|1|0|36|0|0|c|spi=4,sta=5
7051|Earthen Vest|135008|2|29|4|1|0|46|0|0|c|spi=10,sta=6
7058|Crimson Silk Vest|135008|2|32|4|1|0|49|0|0|c|int=10,sp=12
7063|Crimson Silk Robe|132666|2|36|4|1|0|54|0|0|c|int=15,sp_fire=9
7065|Green Silk Armor|132647|2|28|4|1|0|45|0|0|c|int=13,sp=9
7110|Silver-thread Armor|135022|2|26|4|1|0|44|0|0||int=4,spi=11
7111|Nightsky Armor|132646|2|32|4|1|0|49|0|0||int=8,spi=8,sta=8
7112|Aurora Armor|135005|2|36|4|1|0|54|0|0||spi=15,sta=4
7113|Mistscape Armor|135021|2|41|4|1|0|60|0|0||spi=18,sta=3
7332|Regal Armor|135007|2|40|4|1|0|59|0|0||
7353|Elder's Padded Armor|135020|2|30|4|1|0|46|0|0||
7369|Elder's Robe|132658|2|30|4|1|0|46|0|0||
7374|Dusky Leather Armor|132718|2|30|4|2|0|102|0|0|c|agi=14
7375|Green Whelp Armor|132631|2|30|4|2|0|102|0|0|c|sta=11
7407|Infiltrator Armor|132718|2|30|4|2|0|102|0|0||
7418|Phalanx Breastplate|132736|2|30|4|3|0|213|0|0||
7429|Twilight Armor|135017|2|35|4|1|0|53|0|0||
7430|Twilight Robe|132666|2|35|4|1|0|53|0|0||
7439|Sentinel Breastplate|132719|2|35|4|2|0|110|0|0||
7454|Knight's Breastplate|132739|2|34|4|3|0|227|0|0||
7468|Regal Robe|132677|2|40|4|1|0|59|0|0||
7477|Ranger Tunic|132723|2|40|4|2|0|121|0|0||
7486|Captain's Breastplate|132742|2|39|4|3|0|245|0|0||
7517|Gossamer Tunic|135007|2|45|4|1|0|65|0|0||
7518|Gossamer Robe|132645|2|45|4|1|0|65|0|0||
7527|Cabalist Chestpiece|132720|2|45|4|2|0|132|0|0||
7538|Champion's Armor|132627|2|43|4|3|0|263|0|0||
7728|Beguiler Robes|132666|3|29|4|1|0|50|0|0||int=12,sp=9,spi=8
7759|Archon Chestpiece|132633|3|33|4|3|0|245|0|0||sp=9,sta=12,str=12
7914|Barbaric Iron Breastplate|132636|2|27|4|3|0|204|0|0|c|str=12
7930|Heavy Mithril Breastplate|132745|2|41|4|4|0|446|0|0|c|barmor=90,sta=15
7935|Ornate Mithril Breastplate|132745|2|43|4|4|0|463|0|0|c|crit=1,dodge=1
7939|Truesilver Breastplate|132739|3|44|4|4|0|519|0|0|c|sta=12
7963|Steel Breastplate|132740|2|35|4|3|0|231|0|0|c|block=2,sta=12
8106|Hibernal Armor|135010|2|45|4|1|0|66|0|0||spi=20,sta=4
8113|Hibernal Robe|132642|2|46|4|1|0|66|0|0||int=20,sta=4
8119|Heraldic Breastplate|132717|2|46|4|2|0|135|0|0||sta=20,str=4
8126|Myrmidon's Breastplate|132628|2|46|4|3|0|278|0|0||spi=6,sta=19
8138|Chromite Chestplate|132749|2|42|4|4|0|454|0|0||spi=10,sta=11,str=11
8157|Jouster's Chestplate|132746|2|40|4|4|0|339|0|0||sta=4,str=15
8175|Nightscape Tunic|132718|2|36|4|2|0|113|0|0|c|agi=15,sta=6
8189|Turtle Scale Breastplate|132634|2|37|4|3|0|238|0|0|c|int=9,sp=9,sta=9
8200|Big Voodoo Robe|132666|2|38|4|2|0|117|0|0|c|int=14,sp=9
8203|Tough Scorpid Breastplate|132717|2|39|4|3|0|245|0|0|c|agi=15,int=7
8211|Wild Leather Vest|132647|2|40|4|2|0|121|0|0|c|
8245|Imperial Red Tunic|135007|2|51|4|1|0|73|0|0||spi=21,sta=6
8252|Imperial Red Robe|132666|2|51|4|1|0|73|0|0||spi=21,sta=6
8258|Serpentskin Armor|132717|2|51|4|2|0|146|0|0||int=10,spi=11,sta=15
8265|Ebonhold Armor|132639|2|51|4|3|0|303|0|0||int=6,sta=22
8274|Valorous Chestguard|132646|2|46|4|4|0|489|0|0||spi=3,str=20
8283|Arcane Armor|135017|2|56|4|1|0|79|0|0||int=23,sta=7
8290|Arcane Robe|132670|2|56|4|1|0|79|0|0||spi=23,sta=7
8296|Traveler's Jerkin|132720|2|56|4|2|0|156|0|0||int=21,spi=10,sta=6
8303|Hero's Breastplate|132749|2|57|4|3|0|332|0|0||spi=24,sta=7
8312|Alabaster Breastplate|132627|2|52|4|4|0|543|0|0||spi=3,sta=3,str=17
8349|Feathered Breastplate|132721|3|45|4|2|0|146|0|0|c|int=10,sp=19,spi=24
8367|Dragonscale Breastplate|132629|3|46|4|3|0|306|0|0|c|r_arcane=13,r_fire=13,r_frost=13,r_nature=13,r_shadow=13,sta=10
9286|Field Plate Armor|132749|2|40|4|4|0|428|0|0||
9406|Spirewind Fetter|132723|3|30|4|2|0|112|0|0||int=12,sta=11,str=7
9434|Elemental Raiment|132718|3|36|4|1|0|59|0|0||r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5,sp=21
9508|Mechbuilder's Overalls|135018|3|26|4|1|0|48|0|0||int=12,r_arcane=5,sp=8,sta=5
9748|Simple Robe|132659|2|10|4|1|0|28|0|0||
9749|Simple Blouse|135009|2|10|4|1|0|28|0|0||
9757|Nomad Tunic|135010|2|10|4|2|0|70|0|0||
9765|Cadet Vest|132627|2|10|4|3|0|144|0|0||
9773|Greenweave Robe|132656|2|22|4|1|0|41|0|0||
9774|Greenweave Vest|132656|2|22|4|1|0|41|0|0||
9782|Bandit Jerkin|135015|2|18|4|2|0|82|0|0||
9783|Raider's Chestpiece|132629|2|15|4|3|0|168|0|0||
9791|Ivycloth Tunic|135010|2|24|4|1|0|42|0|0||
9798|Ivycloth Robe|132683|2|24|4|1|0|42|0|0||
9809|Superior Tunic|132725|2|23|4|2|0|90|0|0||
9818|Fortified Chain|132624|2|20|4|3|0|183|0|0||
9819|Durable Tunic|132646|2|29|4|1|0|46|0|0||
9826|Durable Robe|132661|2|29|4|1|0|46|0|0||
9835|Scaled Leather Tunic|132725|2|28|4|2|0|98|0|0||
9836|Banded Armor|132739|2|28|4|3|0|207|0|0||
9844|Conjurer's Vest|132647|2|33|4|1|0|50|0|0||
9852|Conjurer's Robe|132663|2|33|4|1|0|50|0|0||
9854|Archer's Jerkin|132723|2|33|4|2|0|106|0|0||
9866|Renegade Chestguard|132634|2|33|4|3|0|223|0|0||
9874|Sorcerer Drape|135017|2|38|4|1|0|57|0|0||
9884|Sorcerer Robe|132664|2|38|4|1|0|57|0|0||
9887|Huntsman's Armor|132722|2|38|4|2|0|117|0|0||
9897|Jazeraint Chestguard|132631|2|37|4|3|0|238|0|0||
9905|Royal Blouse|135017|2|43|4|1|0|63|0|0||
9913|Royal Gown|132644|2|43|4|1|0|63|0|0||
9924|Tracker's Tunic|132723|2|43|4|2|0|129|0|0||
9928|Brigade Breastplate|132750|2|40|4|3|0|248|0|0||
9943|Abjurer's Robe|132664|2|48|4|1|0|69|0|0||
9946|Abjurer's Tunic|135021|2|48|4|1|0|69|0|0||
9950|Chieftain's Breastplate|132720|2|48|4|2|0|139|0|0||
9957|Warmonger's Chestpiece|132759|2|45|4|3|0|273|0|0||
9966|Embossed Plate Armor|132722|2|40|4|4|0|437|0|0||
9998|Black Mageweave Vest|132718|2|36|4|1|0|54|0|0|c|sp=11,spi=12
10001|Black Mageweave Robe|132654|2|37|4|1|0|55|0|0|c|int=8,spi=14
10004|Shadoweave Robe|132679|2|38|4|1|0|57|0|0|c|sp_shadow=21,spi=7
10007|Red Mageweave Vest|135013|2|38|4|1|0|57|0|0|c|int=18
10020|Stormcloth Vest|132649|2|40|4|1|0|59|0|0|c|heal=58,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=8,sta=8
10021|Dreamweave Vest|132683|3|40|4|1|0|65|0|0|c|int=9,sp=18,spi=14
10042|Cindercloth Robe|132666|2|40|4|1|0|59|0|0|c|sp_fire=27
10057|Duskwoven Tunic|132724|2|50|4|1|0|71|0|0||
10065|Duskwoven Robe|132687|2|50|4|1|0|71|0|0||
10070|Righteous Armor|132632|2|50|4|2|0|144|0|0||
10077|Lord's Breastplate|132750|2|48|4|3|0|288|0|0||
10086|Gothic Plate Armor|132722|2|44|4|4|0|471|0|0||
10102|Councillor's Robes|132680|2|54|4|1|0|76|0|0||
10104|Councillor's Tunic|132651|2|54|4|1|0|76|0|0||
10105|Wanderer's Armor|132725|2|55|4|2|0|154|0|0||
10118|Ornate Breastplate|132632|2|53|4|3|0|313|0|0||
10128|Revenant Chestplate|132746|2|49|4|4|0|515|0|0||
10135|High Councillor's Tunic|135021|2|59|4|1|0|82|0|0||
10143|High Councillor's Robe|132653|2|59|4|1|0|82|0|0||
10151|Mighty Tunic|132646|2|59|4|2|0|163|0|0||
10157|Mercurial Breastplate|132629|2|59|4|3|0|342|0|0||
10164|Templar Chestplate|132751|2|53|4|4|0|552|0|0||
10178|Mystical Robe|132658|2|53|4|1|0|75|0|0||
10181|Mystical Armor|135021|2|53|4|1|0|75|0|0||
10182|Swashbuckler's Breastplate|132717|2|53|4|2|0|150|0|0||
10193|Crusader's Armor|132628|2|50|4|3|0|298|0|0||
10203|Overlord's Chestplate|132739|2|47|4|4|0|497|0|0||
10215|Elegant Robes|132671|2|57|4|1|0|80|0|0||
10218|Elegant Tunic|132649|2|57|4|1|0|80|0|0||
10220|Nightshade Tunic|132717|2|58|4|2|0|160|0|0||
10230|Engraved Breastplate|132751|2|55|4|3|0|322|0|0||
10240|Heavy Lamellar Chestpiece|132723|2|50|4|4|0|524|0|0||
10246|Master's Vest|135008|2|60|4|1|0|83|0|0||
10254|Master's Robe|132670|2|60|4|1|0|83|0|0||
10264|Adventurer's Tunic|132722|2|60|4|2|0|165|0|0||
10266|Masterwork Breastplate|132751|2|60|4|3|0|347|0|0||
10275|Emerald Breastplate|132647|2|55|4|4|0|570|0|0||
10328|Scarlet Chestpiece|132629|3|34|4|3|0|250|0|0||sta=19,str=8
10368|Imbued Plate Armor|132744|2|57|4|4|0|588|0|0||spi=14,sta=14,str=15
10378|Commander's Armor|132741|2|58|4|4|0|597|0|0||
10384|Hyperion Armor|132751|2|60|4|4|0|615|0|0||
10421|Rough Copper Vest|132624|2|2|4|3|0|108|0|0|c|sta=1
10553|Foreman Vest|135009|2|8|4|1|0|25|0|0||str=3
10581|Death's Head Vestment|132723|3|35|4|1|0|58|0|0||heal=18,int=8,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=13,sta=8
10583|Quillward Harness|132723|3|34|4|2|0|120|0|0||agi=19,str=8
11606|Dark Iron Mail|132638|2|51|4|3|0|303|0|0|c|barmor=130,r_fire=12,sta=13
12405|Thorium Armor|132743|2|45|4|4|0|480|0|0|c|r_arcane=8,r_fire=8,r_frost=8,r_nature=8,r_shadow=8,sta=15
12415|Radiant Breastplate|132751|2|49|4|3|0|293|0|0|c|r_frost=16,r_shadow=16
12422|Imperial Plate Chest|132745|2|55|4|4|0|570|0|0|c|sta=17,str=18
12542|Funeral Pyre Vestment|132681|3|46|4|1|0|73|0|0||heal=26,int=13,r_fire=10,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=13
12613|Runic Breastplate|132746|2|57|4|4|0|588|0|0|c|r_fire=15,r_nature=15,sta=18
12618|Enchanted Thorium Breastplate|132745|3|58|4|4|0|657|0|0|c|def=9,sta=26,str=12
12624|Wildthorn Mail|132634|3|49|4|3|0|322|0|0|c|hit=1,sp=11,sta=5
12628|Demon Forged Breastplate|132741|3|52|4|4|0|597|0|0|c|sta=12
12641|Invulnerable Mail|132629|4|57|4|3|0|404|0|0|c|sta=20
12988|Starsight Tunic|132725|3|17|4|2|0|89|0|0||spi=10,sta=4
13009|Cow King's Hide|132721|3|46|4|2|0|148|0|0||r_arcane=10,r_fire=10,r_frost=10,r_nature=10,r_shadow=10,sta=10
13067|Hydralick Armor|132741|3|49|4|4|0|567|0|0||agi=8,r_fire=10,sta=20,str=13
13110|Wolffear Harness|132719|3|31|4|2|0|113|0|0||agi=17,spi=3,sta=6
13123|Dreamwalker Armor|132628|3|57|4|3|0|365|0|0||int=20,spi=20,sta=17
13857|Runecloth Tunic|132645|2|47|4|1|0|68|0|0|c|int=11,sp=17
13858|Runecloth Robe|132645|2|47|4|1|0|68|0|0|c|int=17,sp=11
13868|Frostweave Robe|132644|2|46|4|1|0|66|0|0|c|sp_frost=24,spi=11
13869|Frostweave Tunic|132649|2|46|4|1|0|66|0|0|c|int=11,sp_frost=24
14042|Cindercloth Vest|132648|2|47|4|1|0|68|0|0|c|sp_fire=24,spi=11
14091|Beaded Robe|132663|2|6|4|1|0|21|0|0||
14094|Beaded Wraps|135009|2|6|4|1|0|21|0|0||
14096|Native Vest|135009|2|11|4|1|0|29|0|0||
14100|Brightcloth Robe|132667|2|49|4|1|0|70|0|0|c|r_frost=16,r_shadow=16,sp=18
14106|Felcloth Robe|132650|2|56|4|1|0|79|0|0|c|sp_shadow=36,sta=7
14109|Native Robe|132662|2|11|4|1|0|29|0|0||
14120|Aboriginal Robe|132657|2|15|4|1|0|34|0|0||
14121|Aboriginal Vest|132716|2|15|4|1|0|34|0|0||
14127|Ritual Shroud|132659|2|19|4|1|0|38|0|0||
14128|Wizardweave Robe|132687|2|55|4|1|0|77|0|0|c|r_arcane=18,r_fire=18,sp=20
14133|Ritual Tunic|135009|2|19|4|1|0|38|0|0||
14136|Robe of Winter Night|132690|3|52|4|1|0|81|0|0|c|int=12,sp_frost=40,sp_shadow=40
14138|Mooncloth Vest|132649|3|55|4|1|0|85|0|0|c|heal=26,int=20,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=19
14141|Ghostweave Vest|135012|2|50|4|1|0|71|0|0|c|mp5=8,sp=9,spi=20
14158|Pagan Vest|135011|2|21|4|1|0|40|0|0||
14163|Pagan Wraps|132661|2|21|4|1|0|40|0|0||
14172|Buccaneer's Robes|132659|2|18|4|1|0|37|0|0||
14175|Buccaneer's Vest|135012|2|18|4|1|0|37|0|0||
14180|Watcher's Jerkin|135010|2|25|4|1|0|43|0|0||
14184|Watcher's Robes|132663|2|25|4|1|0|43|0|0||
14190|Raincaller Vest|135014|2|26|4|1|0|44|0|0||
14192|Raincaller Robes|132660|2|26|4|1|0|44|0|0||
14202|Thistlefur Jerkin|135011|2|31|4|1|0|48|0|0||
14204|Thistlefur Robe|132661|2|31|4|1|0|48|0|0||
14213|Vital Raiment|132647|2|32|4|1|0|49|0|0||
14215|Vital Tunic|135010|2|32|4|1|0|49|0|0||
14216|Geomancer's Jerkin|132646|2|36|4|1|0|54|0|0||
14225|Geomancer's Wraps|132681|2|36|4|1|0|54|0|0||
14230|Embersilk Tunic|135008|2|37|4|1|0|55|0|0||
14234|Embersilk Robes|132666|2|37|4|1|0|55|0|0||
14237|Darkmist Armor|135020|2|41|4|1|0|60|0|0||
14244|Darkmist Wraps|132677|2|41|4|1|0|60|0|0||
14249|Lunar Vest|135017|2|42|4|1|0|61|0|0||
14254|Lunar Raiment|132678|2|42|4|1|0|61|0|0||
14265|Bloodwoven Wraps|132643|2|46|4|1|0|66|0|0||
14267|Bloodwoven Jerkin|135008|2|46|4|1|0|66|0|0||
14275|Gaea's Raiment|132670|2|47|4|1|0|68|0|0||
14277|Gaea's Tunic|132649|2|47|4|1|0|68|0|0||
14284|Opulent Robes|132687|2|51|4|1|0|73|0|0||
14287|Opulent Tunic|132684|2|51|4|1|0|73|0|0||
14288|Arachnidian Armor|135021|2|52|4|1|0|74|0|0||
14297|Arachnidian Robes|132676|2|52|4|1|0|74|0|0||
14303|Bonecaster's Shroud|132679|2|55|4|1|0|77|0|0||
14306|Bonecaster's Vest|132658|2|55|4|1|0|77|0|0||
14308|Celestial Tunic|132633|2|56|4|1|0|79|0|0||
14317|Celestial Silk Robes|132669|2|56|4|1|0|79|0|0||
14318|Resplendent Tunic|132659|2|58|4|1|0|81|0|0||
14326|Resplendent Robes|132666|2|58|4|1|0|81|0|0||
14328|Eternal Chestguard|135021|2|60|4|1|0|83|0|0||
14336|Eternal Wraps|132670|2|60|4|1|0|83|0|0||
14369|Mystic's Wrap|135017|2|18|4|1|0|37|0|0||agi=3,int=7
14371|Mystic's Robe|132655|2|18|4|1|0|37|0|0||agi=3,int=7
14372|Sanguine Armor|135013|2|23|4|1|0|41|0|0||int=6,sta=7
14380|Sanguine Robe|132650|2|23|4|1|0|41|0|0||int=6,sta=7
14398|Resilient Tunic|135013|2|28|4|1|0|45|0|0||agi=4,int=11
14405|Resilient Robe|132681|2|28|4|1|0|45|0|0||agi=4,int=11
14407|Stonecloth Vest|135012|2|34|4|1|0|52|0|0||spi=15,sta=2,str=2
14413|Stonecloth Robe|132646|2|34|4|1|0|52|0|0||spi=15,sta=2,str=2
14417|Silksand Tunic|135007|2|39|4|1|0|58|0|0||int=16,spi=5
14425|Silksand Wraps|132650|2|39|4|1|0|58|0|0||int=16,spi=5
14427|Windchaser Wraps|135007|2|44|4|1|0|64|0|0||spi=17,sta=10
14434|Windchaser Robes|132670|2|44|4|1|0|64|0|0||spi=17,sta=10
14437|Venomshroud Vest|135010|2|49|4|1|0|70|0|0||r_nature=4,spi=9,sta=18
14445|Venomshroud Silk Robes|132642|2|49|4|1|0|70|0|0||r_nature=4,spi=11,sta=20
14453|Highborne Robes|132677|2|54|4|1|0|76|0|0||int=19,spi=15
14455|Highborne Padded Armor|135007|2|54|4|1|0|76|0|0||int=19,spi=15
14456|Elunarian Vest|132642|2|59|4|1|0|82|0|0||spi=21,sta=12,str=5
14464|Elunarian Silk Robes|132680|2|59|4|1|0|82|0|0||spi=21,sta=12,str=5
14536|Bonebrace Hauberk|132636|3|56|4|3|0|360|0|0||ap=56,int=15,spi=4
14562|Prospector's Chestpiece|132724|2|18|4|2|0|82|0|0||agi=6,sta=3,str=2
14570|Bristlebark Blouse|132723|2|23|4|2|0|90|0|0||agi=7,sta=6
14581|Dokebi Chestguard|132716|2|28|4|2|0|98|0|0||spi=6,sta=10
14592|Hawkeye's Tunic|132721|2|35|4|2|0|110|0|0||agi=12,sta=8
14601|Warden's Wraps|132719|2|39|4|2|0|120|0|0||agi=12,sta=12
14655|Scorpashi Breastplate|132722|2|44|4|2|0|131|0|0||agi=17,spi=4,sta=8
14664|Keeper's Armor|132717|2|49|4|2|0|142|0|0||agi=5,spi=18,sta=9
14670|Pridelord Armor|132717|2|54|4|2|0|152|0|0||agi=24,sta=5
14680|Indomitable Vest|132717|2|59|4|2|0|163|0|0||int=9,spi=23,sta=5
14730|War Paint Chestpiece|132624|2|18|4|3|0|177|0|0||sta=4,str=6
14744|Hulking Chestguard|132637|2|23|4|3|0|192|0|0||sta=8,str=5
14751|Slayer's Surcoat|132629|2|28|4|3|0|207|0|0||agi=3,sta=5,str=10
14760|Enduring Breastplate|132637|2|34|4|3|0|227|0|0||spi=3,sta=7,str=12
14768|Ravager's Armor|132629|2|39|4|3|0|245|0|0||agi=4,spi=10,sta=10,str=4
14779|Khan's Chestpiece|132643|2|44|4|3|0|268|0|0||spi=10,sta=17
14789|Protector Breastplate|132723|2|49|4|3|0|293|0|0||spi=4,sta=21,str=4
14798|Bloodlust Breastplate|132629|2|54|4|3|0|317|0|0||agi=8,sta=20,str=9
14811|Warstrike Chestguard|132627|2|59|4|3|0|342|0|0||spi=23,sta=10,str=3
14821|Symbolic Breastplate|132746|2|40|4|4|0|382|0|0||sta=9,str=14
14835|Tyrant's Chestpiece|132743|2|43|4|4|0|463|0|0||agi=3,sta=7,str=16
14844|Sunscale Chestguard|132751|2|49|4|4|0|515|0|0||spi=6,sta=21
14854|Vanguard Breastplate|132744|2|54|4|4|0|561|0|0||agi=6,spi=7,sta=22
14862|Warleader's Breastplate|132744|2|58|4|4|0|597|0|0||sta=25,str=8
14895|Saltstone Surcoat|132743|2|40|4|4|0|300|0|0||
14904|Brutish Breastplate|132626|2|45|4|4|0|480|0|0||
14915|Jade Breastplate|132742|2|48|4|4|0|506|0|0||
14924|Lofty Breastplate|132760|2|52|4|4|0|543|0|0||
14931|Heroic Armor|132632|2|57|4|4|0|588|0|0||
14939|Warbringer's Chestguard|132725|2|41|4|4|0|446|0|0||
14948|Bloodforged Chestpiece|132629|2|46|4|4|0|489|0|0||
14958|High Chief's Armor|132636|2|51|4|4|0|534|0|0||
14966|Glorious Breastplate|132738|2|56|4|4|0|579|0|0||
14975|Exalted Harness|132745|2|60|4|4|0|615|0|0||
15010|Primal Wraps|132719|2|6|4|2|0|58|0|0||
15018|Lupine Vest|132715|2|15|4|2|0|78|0|0||
15045|Green Dragonscale Breastplate|132628|3|47|4|3|0|311|0|0|c|heal=10,r_nature=11,sp_arcane=21,sp_fire=21,sp_frost=21,sp_holy=21,sp_nature=21,sp_shadow=21,sta=10
15047|Red Dragonscale Breastplate|132628|3|56|4|3|0|360|0|0|c|heal=57,r_fire=20,sp_arcane=19,sp_fire=19,sp_frost=19,sp_holy=19,sp_nature=19,sp_shadow=19
15048|Blue Dragonscale Breastplate|132626|3|52|4|3|0|338|0|0|c|int=28,r_arcane=8,sp=8
15050|Black Dragonscale Breastplate|132741|3|53|4|3|0|344|0|0|c|ap=50,r_fire=12,sta=8
15053|Volcanic Breastplate|132722|2|52|4|2|0|148|0|0|c|r_fire=20,sta=11
15056|Stormshroud Armor|132723|3|52|4|2|0|163|0|0|c|crit=2,dodge=1
15059|Living Breastplate|132742|3|55|4|2|0|169|0|0|c|heal=26,r_nature=5,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=25,sta=10
15064|Warbear Harness|132719|3|50|4|2|0|158|0|0|c|agi=18,sta=27,str=11
15066|Ironfeather Breastplate|132721|3|53|4|2|0|165|0|0|c|int=12,sp=21,spi=28
15068|Frostsaber Tunic|132632|2|57|4|2|0|158|0|0|c|r_frost=18,r_shadow=18,sta=12
15075|Chimeric Vest|132722|2|53|4|2|0|150|0|0|c|r_arcane=17,r_nature=17,sta=11
15076|Heavy Scorpid Vest|132637|2|48|4|3|0|288|0|0|c|agi=15,sta=16
15085|Wicked Leather Armor|132741|2|56|4|2|0|156|0|0|c|agi=25,sta=7
15090|Runic Leather Armor|132722|2|57|4|2|0|158|0|0|c|int=21,sp=13
15118|Rigid Tunic|132725|2|21|4|2|0|87|0|0||
15128|Robust Tunic|132646|2|26|4|2|0|95|0|0||
15130|Cutthroat's Vest|132719|2|29|4|2|0|100|0|0||
15141|Onyxia Scale Breastplate|132741|4|57|4|3|0|398|0|0|c|agi=15,barmor=150,crit=1,int=14,r_fire=9,spi=14,sta=15,str=15
15144|Ghostwalker Rags|132736|2|32|4|2|0|105|0|0||
15159|Nocturnal Tunic|132720|2|37|4|2|0|115|0|0||
15164|Imposing Vest|132720|2|42|4|2|0|126|0|0||
15170|Potent Armor|132635|2|47|4|2|0|137|0|0||
15179|Praetorian Padded Armor|132629|2|52|4|2|0|148|0|0||
15195|Grand Breastplate|132720|2|57|4|2|0|158|0|0||
15304|Grizzly Jerkin|132716|2|11|4|2|0|71|0|0||
15311|Feral Harness|132719|2|17|4|2|0|81|0|0||
15337|Wrangler's Wraps|132656|2|24|4|2|0|92|0|0||
15346|Pathfinder Vest|132656|2|27|4|2|0|97|0|0||
15356|Headhunter's Armor|132723|2|31|4|2|0|103|0|0||
15359|Trickster's Vest|132649|2|36|4|2|0|113|0|0||
15376|Wolf Rider's Padded Armor|132722|2|41|4|2|0|124|0|0||
15381|Rageclaw Chestguard|132720|2|46|4|2|0|135|0|0||
15390|Jadefire Chestguard|132742|2|51|4|2|0|146|0|0||
15433|Peerless Armor|132717|2|56|4|2|0|156|0|0||
15442|Supreme Breastplate|132741|2|60|4|2|0|165|0|0||
15479|Charger's Armor|132638|2|6|4|3|0|115|0|0||
15487|War Torn Tunic|132629|2|11|4|3|0|151|0|0||
15488|Bloodspattered Surcoat|132629|2|16|4|3|0|171|0|0||
15500|Outrunner's Chestguard|132626|2|19|4|3|0|180|0|0||
15514|Grunt's Chestpiece|132624|2|21|4|3|0|186|0|0||
15518|Spiked Chain Breastplate|132639|2|25|4|3|0|198|0|0||
15524|Sentry's Surcoat|132719|2|26|4|3|0|201|0|0||
15536|Wicked Chain Chestpiece|132739|2|29|4|3|0|210|0|0||
15546|Thick Scale Breastplate|132647|2|31|4|3|0|216|0|0||
15557|Pillager's Chestguard|132634|2|32|4|3|0|219|0|0||
15567|Marauder's Tunic|132739|2|35|4|3|0|231|0|0||
15578|Sparkleshell Breastplate|132751|2|36|4|3|0|234|0|0||
15591|Steadfast Breastplate|132626|2|38|4|3|0|242|0|0||
15601|Ancient Chestpiece|132632|2|41|4|3|0|254|0|0||
15609|Bonelink Armor|132627|2|42|4|3|0|258|0|0||
15622|Gryphon Mail Breastplate|132741|2|46|4|3|0|278|0|0||
15631|Formidable Chestpiece|132632|2|47|4|3|0|283|0|0||
15640|Ironhide Breastplate|132743|2|51|4|3|0|303|0|0||
15650|Merciless Surcoat|132722|2|52|4|3|0|307|0|0||
15660|Impenetrable Breastplate|132736|2|56|4|3|0|327|0|0||
15669|Magnificent Breastplate|132629|2|57|4|3|0|332|0|0||
15680|Triumphant Chestpiece|132751|2|60|4|3|0|347|0|0||
17050|Chan's Imperial Robes|132645|3|47|4|1|0|75|0|0||int=10,r_nature=5,spi=10,sta=20
17922|Lionfur Armor|132715|2|7|4|2|0|62|0|0||int=2
18486|Mooncloth Robe|132645|3|56|4|1|0|87|0|0|c|heal=26,int=25,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,sta=12
19156|Flarecore Robe|132659|4|60|4|1|0|102|0|0|c|r_fire=15,sp=23,sta=35
19682|Bloodvine Vest|132648|3|60|4|1|0|92|0|0|c|hit=2,int=13,sp=27
19685|Primal Batskin Jerkin|132718|3|60|4|2|0|181|0|0|c|agi=32,hit=1,sta=6
19688|Blood Tiger Breastplate|132722|3|60|4|2|0|181|0|0|c|int=16,spi=13,sta=17,str=17
19690|Bloodsoul Breastplate|132636|3|60|4|3|0|381|0|0|c|agi=9,crit=2,sta=13
19693|Darksoul Breastplate|132743|3|60|4|4|0|676|0|0|c|barmor=60,hit=1,sta=32
20380|Dreamscale Breastplate|132743|4|60|4|3|0|434|0|0|c|agi=15,int=14,mp5=4,r_nature=30,sta=15
20478|Sandstalker Breastplate|132742|3|57|4|3|0|365|0|0|c|r_nature=25,sta=13
20479|Spitfire Breastplate|132717|3|57|4|3|0|365|0|0|c|agi=16,int=16,sp=15,spi=15
20550|Darkrune Breastplate|132741|3|58|4|4|0|657|0|0|c|dodge=1,r_shadow=25,sta=14
20575|Black Whelp Tunic|132686|2|15|4|2|0|78|0|0|c|int=5,sp=3
22191|Obsidian Mail Tunic|132639|4|60|4|3|0|458|0|0|c|ap=76,crit=1
22196|Thick Obsidian Breastplate|132639|4|60|4|4|0|814|0|0|c|sta=16,str=38
22652|Glacial Vest|132649|4|60|4|1|0|121|0|0|c|r_frost=40,sp=21,sta=26
22661|Polar Tunic|132649|4|60|4|2|0|234|0|0|c|agi=18,r_frost=40,sta=26
22664|Icy Scale Breastplate|132744|4|60|4|3|0|506|0|0|c|ap=40,r_frost=40,sta=24
22669|Icebane Breastplate|132633|4|60|4|4|0|899|0|0|c|def=8,r_frost=42,sta=24,str=12
22756|Sylvan Vest|132742|3|60|4|1|0|98|0|0|c|r_nature=30,sp=12,sta=15
22762|Ironvine Breastplate|132742|3|60|4|4|0|726|0|0|c|def=7,r_nature=30,sta=15
250487|Sterling Silver Breastplate|132631|2|25|4|3|0|198|0|0|c|sp=7,sta=6,str=7
250533|Hard Gold Cuirass|132628|2|29|4|3|0|210|0|0|c|sp=6,str=11
250540|Shining Mithril Breastplate|132736|2|40|4|4|0|437|0|0|c|sp=14,str=14
250594|Blessed Plate Chest|132738|2|56|4|4|0|579|0|0|c|sp=13,sta=8,str=20
250601|Breastplate of Salvation|132744|4|56|4|4|0|695|0|0|c|heal=40,int=14,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=33
252480|Blue Suede Armor|132722|2|53|4|2|0|150|0|0|c|agi=8,sta=12,str=16
252483|Dawn Armor|132723|4|56|4|2|0|187|0|0|c|agi=37,crit=1,hit=1
252484|Timbermaw Tunic|132715|4|56|4|2|0|187|0|0|c|agi=18,crit=1,str=33
252552|Tooled Leather Armor|132723|2|51|4|2|0|146|0|0|c|int=16,sp=12,spi=11
252598|Charged Scorpid Vest|132628|2|52|4|3|0|307|0|0|c|int=15,sp=12,spi=14
252599|Supple Scorpid Vest|457826|2|54|4|3|0|317|0|0|c|sp=12,sta=16,str=15
254121|Earthenweave Vest|132661|2|54|4|1|0|76|0|0|c|heal=40,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,spi=17
276992|Cloudy Skyforged Chainmail|7737715|2|7|4|3|0|122|0|0|c|str=2
276998|Cloudy Gustwoven Harness|7731374|2|7|4|2|0|62|0|0|c|str=2
277004|Cloudy Windraveled Jerkin|7734196|2|7|4|2|0|62|0|0|c|int=2
277010|Cloudy Stormsewn Vest|7758822|2|7|4|1|0|23|0|0|c|int=2
277016|Azure Skyforged Chainmail|7737715|2|7|4|3|0|122|0|0|c|str=2
277022|Azure Gustwoven Harness|7731374|2|7|4|2|0|62|0|0|c|str=2
277028|Azure Windraveled Jerkin|7734196|2|7|4|2|0|62|0|0|c|int=2
277034|Azure Stormsewn Vest|7758822|2|7|4|1|0|23|0|0|c|int=2
279266|Robes of Fiery Devastation|132658|4|60|4|1|0|100|0|0|c|int=24,sp_fire=26,sta=27
]==]
ns.GEAR[6] = [==[
282074|Ogre Sorcerer Belt|132499|2|51|4|1|0|41|0|0||int=13,sp=9,str=5
284158|Mossflayer Warlord's Girdle|132500|2|55|4|3|0|181|0|0||agi=9,sp=6,str=14
284268|Furbolg Shaman's Girdle|132511|2|56|4|2|0|88|0|0||mp5=5,str=14
284848|Diamond Studded Belt|132520|2|42|4|4|0|255|0|0||def=4,sta=11,str=5
285103|Marsh Serpent's Scales|132520|2|38|4|3|0|136|0|0||agi=10,int=7
286612|Sand-Covered Silk Sash|132504|2|54|4|1|0|43|0|0||sta=16
286619|Big Basher's Belt|132515|2|49|4|2|0|80|0|0||str=9
286980|Rotmender's Sash|132500|3|17|4|1|0|22|0|0||int=6,sta=6
286993|Suffused Bindings|132504|3|27|4|3|0|126|0|0||int=4,sp=6,sta=9
287032|Den Champion's Binding|132515|3|52|4|4|0|336|0|0||sp=14,spi=8,str=16
287040|Dinosaur Hide Belt|132498|3|56|4|2|0|97|0|0||agi=12,barmor=100,sta=18
832|Silver Defias Belt|132492|2|10|4|3|0|81|0|0||sta=2,str=2
1215|Support Girdle|132498|2|19|4|2|0|47|0|0||sta=4,str=5
1299|Lesser Belt of the Spire|132518|2|17|4|1|0|20|0|0||spi=3,sta=4
2283|Rat Cloth Belt|132494|2|10|4|1|0|16|0|0||spi=2,sta=2
2546|Royal Frostmane Girdle|132498|2|8|4|3|0|73|0|0||int=2
2851|Copper Chain Belt|132491|2|6|4|3|0|65|0|0|c|sta=1
2857|Runed Copper Belt|132492|2|13|4|3|0|91|0|0|c|sta=2,str=3
2899|Wendigo Collar|132490|2|10|4|2|0|39|0|0||str=3
2911|Keller's Girdle|132493|3|18|4|1|0|23|0|0||int=8,sta=3
3229|Tarantula Silk Sash|132496|2|20|4|1|0|22|0|0||int=5,spi=2
3429|Guardsman Belt|132493|2|19|4|2|0|47|0|0||agi=4,sta=4
4237|Handstitched Leather Belt|132493|2|5|4|2|0|31|0|0|c|str=1
4246|Fine Leather Belt|132493|2|11|4|2|0|40|0|0|c|agi=2,sta=2
4249|Dark Leather Belt|132492|2|20|4|2|0|48|0|0|c|agi=4,sta=4
4250|Hillman's Belt|132495|2|20|4|2|0|48|0|0|c|sp=4,sta=4
4257|Green Leather Belt|132506|2|27|4|2|0|54|0|0|c|agi=6,int=6
4258|Guardian Belt|132492|2|29|4|2|0|56|0|0|c|int=7,sp=6
4262|Gem-studded Leather Belt|132490|3|32|4|2|0|65|0|0|c|ap=6,sta=8
4264|Barbaric Belt|132498|2|35|4|2|0|62|0|0|c|str=11
4328|Spider Belt|132514|2|31|4|1|0|27|0|0|c|int=8
4329|Star Belt|132495|2|35|4|1|0|30|0|0|c|sp=13,spi=4
4436|Jewel-encrusted Sash|132493|2|18|4|1|0|21|0|0||int=5,sta=2
4456|Raptor Hide Belt|132491|2|28|4|2|0|55|0|0|c|sta=6,str=6
4463|Beaded Raptor Collar|132500|2|28|4|1|0|25|0|0||sta=6,str=6
4697|Burnished Girdle|132523|2|15|4|3|0|94|0|0||sta=2,str=4
4699|Seer's Belt|132511|2|13|4|1|0|18|0|0||int=4
4707|Lambent Scale Girdle|132493|2|21|4|3|0|105|0|0||sta=4,str=5
4708|Bright Belt|132500|2|19|4|1|0|21|0|0||int=4,sta=4
4712|Glimmering Mail Girdle|132521|2|24|4|3|0|110|0|0||sta=2,str=7
4714|Silver-thread Sash|132492|2|22|4|1|0|23|0|0||int=5,sta=4
4717|Mail Combat Belt|132498|2|29|4|3|0|118|0|0||sta=6,str=7
4720|Nightsky Sash|132492|2|28|4|1|0|25|0|0||int=8,sta=3
4727|Chief Brigadier Girdle|132505|2|33|4|3|0|125|0|0||sta=3,str=10
4736|Mistscape Sash|132493|2|37|4|1|0|31|0|0||int=11,sta=4
4738|Imperial Leather Belt|132501|2|37|4|2|0|65|0|0||sta=4,str=11
4785|Brimstone Belt|132491|2|21|4|1|0|22|0|0||int=6,sta=4
4786|Wise Man's Belt|132491|2|15|4|1|0|19|0|0||int=5
4827|Wizard's Belt|132518|2|23|4|1|0|23|0|0||int=8
4828|Nightwind Belt|132515|2|22|4|1|0|23|0|0||int=6,sta=3
4829|Dreamer's Belt|132493|2|24|4|1|0|24|0|0||int=7,spi=2
5425|Runescale Girdle|132492|2|16|4|3|0|96|0|0||str=5
5750|Warchief's Girdle|132492|2|20|4|3|0|103|0|0||sta=2,str=5
5780|Murloc Scale Belt|132491|2|13|4|2|0|42|0|0|c|agi=3,str=2
5967|Girdle of Nobility|132499|2|15|4|1|0|19|0|0||int=4,sta=3
5975|Ruffian Belt|132492|2|19|4|2|0|47|0|0||str=6
6147|Ratty Old Belt|132493|2|7|4|2|0|35|0|0||str=2
6200|Garneg's War Belt|132498|2|26|4|3|0|113|0|0||sta=2,str=8
6379|Inscribed Leather Belt|132515|2|12|4|2|0|41|0|0||int=2,sta=2
6382|Forest Leather Belt|132492|2|18|4|2|0|46|0|0||sta=4,str=4
6398|Emblazoned Belt|132500|2|24|4|2|0|52|0|0||sta=3,str=7
6409|Insignia Belt|132498|2|29|4|2|0|56|0|0||int=6,sta=7
6418|Aurora Sash|132495|2|32|4|1|0|28|0|0||int=10,sta=2
6421|Glyphed Belt|132504|2|33|4|2|0|60|0|0||agi=6,spi=5,sta=6
6425|Blackforge Girdle|132515|2|39|4|3|0|138|0|0||agi=9,sta=9
6468|Deviate Scale Belt|132498|3|18|4|2|0|51|0|0|c|agi=5,sta=6,str=3
6539|Willow Belt|132494|2|11|4|1|0|16|0|0||
6548|Soldier's Girdle|132514|2|11|4|3|0|85|0|0||
6558|Bard's Belt|132492|2|10|4|2|0|39|0|0||
6570|Shimmering Sash|132514|2|17|4|1|0|20|0|0||
6576|Defender Girdle|132511|2|17|4|3|0|98|0|0||
6581|Scouting Belt|132505|2|16|4|2|0|45|0|0||
6594|Battleforge Girdle|132500|2|23|4|3|0|108|0|0||
6600|Dervish Belt|132514|2|22|4|2|0|50|0|0||
6611|Sage's Sash|133693|2|24|4|1|0|24|0|0||
7052|Azure Silk Belt|132511|2|30|4|1|0|26|0|0|c|sta=5
7055|Crimson Silk Belt|132493|2|30|4|1|0|26|0|0|c|int=7,sp=6
7061|Earthen Silk Belt|132513|2|34|4|1|0|29|0|0|c|heal=8,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8
7370|Elder's Sash|132504|2|26|4|1|0|25|0|0||
7387|Dusky Belt|132495|2|34|4|2|0|61|0|0|c|agi=8,sta=8
7406|Infiltrator Cord|132492|2|27|4|2|0|54|0|0||
7422|Phalanx Girdle|132494|2|27|4|3|0|115|0|0||
7438|Twilight Belt|132499|2|31|4|1|0|27|0|0||
7448|Sentinel Girdle|132493|2|31|4|2|0|58|0|0||
7462|Knight's Girdle|132515|2|32|4|3|0|123|0|0||
7476|Regal Sash|132497|2|35|4|1|0|30|0|0||
7485|Ranger Cord|132506|2|36|4|2|0|63|0|0||
7494|Captain's Waistguard|132514|2|36|4|3|0|132|0|0||
7526|Gossamer Belt|132496|2|41|4|1|0|34|0|0||
7535|Cabalist Belt|132501|2|41|4|2|0|70|0|0||
7546|Champion's Girdle|132493|2|41|4|3|0|143|0|0||
8114|Hibernal Sash|132514|2|42|4|1|0|35|0|0||int=13,sta=4
8116|Heraldic Belt|132501|2|42|4|2|0|71|0|0||sta=10,str=10
8129|Myrmidon's Girdle|132495|2|44|4|3|0|151|0|0||int=11,sta=10
8140|Chromite Girdle|132503|2|40|4|4|0|215|0|0||sta=9,str=9
8159|Jouster's Girdle|132511|2|40|4|4|0|149|0|0||sta=4,str=10
8253|Imperial Red Sash|132518|2|46|4|1|0|37|0|0||int=15,str=4
8255|Serpentskin Girdle|132501|2|45|4|2|0|74|0|0||int=13,sta=7
8268|Ebonhold Girdle|132515|2|49|4|3|0|165|0|0||int=14,sta=7
8277|Valorous Girdle|132508|2|41|4|4|0|251|0|0||sta=3,str=13
8291|Arcane Sash|132493|2|51|4|1|0|41|0|0||int=16,sta=4
8293|Traveler's Belt|132501|2|51|4|2|0|82|0|0||int=16,sta=5
8306|Hero's Belt|132519|2|54|4|3|0|179|0|0||spi=13,sta=13
8315|Alabaster Plate Girdle|132507|2|47|4|4|0|280|0|0||sta=4,str=15
9288|Field Plate Girdle|132492|2|40|4|4|0|169|0|0||
9405|Girdle of Golem Strength|132516|3|28|4|3|0|128|0|0||def=3,str=12
9766|Greenweave Sash|132494|2|17|4|1|0|20|0|0||
9775|Bandit Cinch|132492|2|14|4|2|0|43|0|0||
9788|Raider's Belt|132500|2|13|4|3|0|91|0|0||
9799|Ivycloth Sash|132514|2|21|4|1|0|22|0|0||
9801|Superior Belt|132491|2|20|4|2|0|48|0|0||
9814|Fortified Belt|132493|2|19|4|3|0|101|0|0||
9827|Scaled Leather Belt|132498|2|25|4|2|0|53|0|0||
9840|Banded Girdle|132495|2|26|4|3|0|113|0|0||
9853|Conjurer's Cinch|132504|2|29|4|1|0|26|0|0||
9855|Archer's Belt|132492|2|30|4|2|0|57|0|0||
9869|Renegade Belt|132515|2|30|4|3|0|120|0|0||
9875|Sorcerer Sash|132499|2|34|4|1|0|29|0|0||
9891|Huntsman's Belt|132506|2|34|4|2|0|61|0|0||
9901|Jazeraint Belt|132516|2|35|4|3|0|130|0|0||
9906|Royal Sash|132499|2|39|4|1|0|33|0|0||
9916|Tracker's Belt|132506|2|39|4|2|0|67|0|0||
9931|Brigade Girdle|132500|2|38|4|3|0|136|0|0||
9945|Abjurer's Sash|132511|2|43|4|1|0|35|0|0||
9947|Chieftain's Belt|132501|2|43|4|2|0|72|0|0||
9961|Warmonger's Belt|132497|2|42|4|3|0|145|0|0||
9968|Embossed Plate Girdle|132500|2|40|4|4|0|191|0|0||
10066|Duskwoven Sash|132492|2|44|4|1|0|36|0|0||
10067|Righteous Waistguard|132505|2|44|4|2|0|74|0|0||
10081|Lord's Girdle|132524|2|45|4|3|0|154|0|0||
10088|Gothic Plate Girdle|132502|2|40|4|4|0|246|0|0||
10103|Councillor's Sash|132514|2|49|4|1|0|39|0|0||
10109|Wanderer's Belt|132500|2|49|4|2|0|80|0|0||
10122|Ornate Girdle|132496|2|50|4|3|0|167|0|0||
10130|Revenant Girdle|132519|2|45|4|4|0|270|0|0||
10144|High Councillor's Sash|132493|2|55|4|1|0|44|0|0||
10145|Mighty Girdle|132501|2|54|4|2|0|86|0|0||
10154|Mercurial Girdle|132500|2|56|4|3|0|184|0|0||
10166|Templar Girdle|132521|2|49|4|4|0|290|0|0||
10180|Mystical Belt|132491|2|47|4|1|0|38|0|0||
10190|Swashbuckler's Belt|132502|2|47|4|2|0|77|0|0||
10197|Crusader's Belt|132493|2|47|4|3|0|159|0|0||
10206|Overlord's Girdle|132495|2|43|4|4|0|260|0|0||
10216|Elegant Belt|132518|2|53|4|1|0|42|0|0||
10221|Nightshade Girdle|132501|2|53|4|2|0|84|0|0||
10233|Engraved Girdle|132500|2|52|4|3|0|173|0|0||
10243|Heavy Lamellar Girdle|132499|2|46|4|4|0|275|0|0||
10255|Master's Belt|132493|2|57|4|1|0|45|0|0||
10259|Adventurer's Belt|132495|2|57|4|2|0|89|0|0||
10269|Masterwork Girdle|132500|2|57|4|3|0|187|0|0||
10278|Emerald Girdle|132493|2|50|4|4|0|295|0|0||
10329|Scarlet Belt|132495|3|32|4|3|0|136|0|0||sta=10,str=12
10370|Imbued Plate Girdle|132501|2|52|4|4|0|305|0|0||sta=12,str=13
10381|Commander's Girdle|132502|2|54|4|4|0|315|0|0||
10387|Hyperion Girdle|132517|2|56|4|4|0|326|0|0||
10404|Durable Belt|132492|2|25|4|1|0|24|0|0||
10721|Gnomish Harm Prevention Belt|132495|2|1|4|2|0|66|0|0|c|sta=6
12257|Heavy Notched Belt|132523|2|37|4|3|0|134|0|0||sta=6,str=10
12406|Thorium Belt|132519|2|45|4|4|0|270|0|0|c|r_arcane=6,r_fire=6,r_frost=6,r_nature=6,r_shadow=6,sta=12
12416|Radiant Belt|132500|2|47|4|3|0|159|0|0|c|r_frost=12,r_shadow=12,sta=7
12424|Imperial Plate Belt|132490|2|47|4|4|0|285|0|0|c|sta=11,str=12
12978|Stormbringer Belt|132504|3|15|4|3|0|104|0|0||sta=2,str=5
13011|Silver-lined Belt|132511|3|22|4|2|0|55|0|0||int=9,spi=4
13077|Girdle of Uther|132521|3|52|4|4|0|336|0|0||agi=9,int=9,spi=10,sta=10,str=9
13105|Sutarn's Ring|132500|3|32|4|1|0|30|0|0||int=10,spi=6,sta=6
13117|Ogron's Sash|132504|3|37|4|2|0|71|0|0||agi=9,sta=9,str=9
13118|Serpentine Sash|132514|3|52|4|2|0|92|0|0||agi=14,sta=14,str=9
13134|Belt of the Gladiator|132512|3|44|4|3|0|166|0|0||sta=7,str=18
13144|Serenity Belt|132496|3|48|4|1|0|43|0|0||int=17,sta=7
13145|Enormous Ogre Belt|132516|3|40|4|4|0|164|0|0||spi=5,sta=5,str=12
13856|Runecloth Belt|132504|2|46|4|1|0|37|0|0|c|int=12,sp=8
14025|Mystic's Belt|132515|2|12|4|1|0|17|0|0||agi=2,spi=2
14113|Aboriginal Sash|132494|2|10|4|1|0|16|0|0||
14131|Ritual Belt|132494|2|14|4|1|0|18|0|0||
14143|Ghostweave Belt|132505|2|48|4|1|0|39|0|0|c|sp=8,spi=9
14164|Pagan Belt|132513|2|16|4|1|0|20|0|0||
14173|Buccaneer's Cord|132511|2|15|4|1|0|19|0|0||
14185|Watcher's Cinch|132510|2|22|4|1|0|23|0|0||
14194|Raincaller Cord|133693|2|23|4|1|0|23|0|0||
14205|Thistlefur Belt|132512|2|27|4|1|0|25|0|0||
14209|Vital Sash|132510|2|28|4|1|0|25|0|0||
14217|Geomancer's Cord|132491|2|31|4|1|0|27|0|0||
14235|Embersilk Cord|132500|2|32|4|1|0|28|0|0||
14245|Darkmist Girdle|132499|2|36|4|1|0|30|0|0||
14255|Lunar Belt|132497|2|36|4|1|0|31|0|0||
14258|Bloodwoven Cord|132496|2|40|4|1|0|33|0|0||
14276|Gaea's Belt|132499|2|42|4|1|0|35|0|0||
14286|Opulent Belt|132510|2|45|4|1|0|37|0|0||
14289|Arachnidian Girdle|132499|2|46|4|1|0|37|0|0||
14304|Bonecaster's Belt|132519|2|50|4|1|0|40|0|0||
14309|Celestial Belt|132518|2|51|4|1|0|41|0|0||
14327|Resplendent Belt|132502|2|53|4|1|0|42|0|0||
14337|Eternal Cord|132499|2|56|4|1|0|44|0|0||
14373|Sanguine Belt|132492|2|20|4|1|0|22|0|0||int=5,sta=3
14406|Resilient Cord|132492|2|25|4|1|0|24|0|0||int=6,spi=4,str=1
14414|Stonecloth Belt|132492|2|29|4|1|0|26|0|0||agi=3,spi=6,sta=6
14426|Silksand Girdle|132495|2|34|4|1|0|29|0|0||spi=8,sta=8
14435|Windchaser Cinch|132512|2|38|4|1|0|32|0|0||int=8,spi=9
14446|Venomshroud Belt|132514|2|43|4|1|0|35|0|0||r_nature=5,spi=8,sta=10
14454|Highborne Cord|132519|2|48|4|1|0|39|0|0||agi=5,int=12,sta=9
14465|Elunarian Belt|132506|2|55|4|1|0|44|0|0||int=20,spi=10,str=6
14553|Sash of Mercy|132498|4|56|4|2|0|105|0|0||heal=53,sp_arcane=18,sp_fire=18,sp_frost=18,sp_holy=18,sp_nature=18,sp_shadow=18,spi=12,sta=14
14559|Prospector's Sash|132515|2|13|4|2|0|42|0|0||spi=2,sta=3
14567|Bristlebark Belt|132492|2|18|4|2|0|46|0|0||agi=4,sta=4
14578|Dokebi Cord|132500|2|24|4|2|0|52|0|0||int=4,spi=6,str=1
14588|Hawkeye's Cord|132498|2|31|4|2|0|58|0|0||agi=6,sta=6,str=4
14598|Warden's Waistband|132504|2|35|4|2|0|62|0|0||agi=8,spi=4,sta=6
14652|Scorpashi Sash|132501|2|40|4|2|0|68|0|0||agi=10,sta=7,str=4
14661|Keeper's Cord|132501|2|44|4|2|0|74|0|0||int=7,spi=9,str=6
14674|Pridelord Girdle|132501|2|50|4|2|0|81|0|0||agi=12,sta=8,str=4
14684|Indomitable Belt|132501|2|55|4|2|0|87|0|0||int=17,sta=6
14725|War Paint Waistband|132514|2|12|4|3|0|89|0|0||str=3
14746|Hulking Belt|132511|2|17|4|3|0|98|0|0||str=5
14755|Slayer's Sash|132502|2|23|4|3|0|108|0|0||sta=4,str=6
14761|Enduring Belt|132518|2|29|4|3|0|118|0|0||sta=3,str=6
14773|Ravager's Cord|132498|2|34|4|3|0|128|0|0||agi=4,sta=8,str=6
14783|Khan's Belt|132500|2|41|4|3|0|143|0|0||int=11,sta=7
14793|Protector Waistband|132492|2|45|4|3|0|154|0|0||agi=10,spi=4,sta=10
14803|Bloodlust Belt|132502|2|50|4|3|0|167|0|0||int=14,spi=9
14808|Warstrike Belt|132505|2|54|4|3|0|179|0|0||int=16,spi=5,sta=4
14827|Symbolic Belt|132520|2|40|4|4|0|169|0|0||agi=3,str=8
14838|Tyrant's Belt|132513|2|40|4|4|0|215|0|0||spi=3,str=9
14847|Sunscale Belt|132508|2|44|4|4|0|265|0|0||sta=5,str=10
14856|Vanguard Girdle|132511|2|49|4|4|0|290|0|0||spi=9,sta=8
14864|Warleader's Belt|132511|2|54|4|4|0|315|0|0||spi=6,sta=10,str=6
14898|Saltstone Girdle|132502|2|40|4|4|0|149|0|0||
14906|Brutish Belt|132513|2|40|4|4|0|241|0|0||
14918|Jade Belt|132506|2|42|4|4|0|255|0|0||
14927|Lofty Belt|132521|2|47|4|4|0|280|0|0||
14934|Heroic Girdle|132501|2|52|4|4|0|305|0|0||
14943|Warbringer's Belt|132503|2|40|4|4|0|191|0|0||
14950|Bloodforged Belt|132502|2|41|4|4|0|251|0|0||
14960|High Chief's Belt|132518|2|46|4|4|0|275|0|0||
14968|Glorious Belt|132500|2|50|4|4|0|295|0|0||
14977|Exalted Girdle|132513|2|55|4|4|0|320|0|0||
15011|Lupine Cord|132492|2|10|4|2|0|39|0|0||
15082|Heavy Scorpid Belt|132492|2|51|4|3|0|170|0|0|c|agi=12,sta=12
15088|Wicked Leather Belt|132492|2|55|4|2|0|87|0|0|c|agi=14,sta=13
15093|Runic Leather Belt|132512|2|51|4|2|0|82|0|0|c|int=14,sp=9
15110|Rigid Belt|132494|2|15|4|2|0|44|0|0||
15120|Robust Girdle|132495|2|21|4|2|0|49|0|0||
15136|Cutthroat's Belt|132500|2|26|4|2|0|54|0|0||
15148|Ghostwalker Belt|132493|2|29|4|2|0|56|0|0||
15154|Nocturnal Sash|132504|2|33|4|2|0|60|0|0||
15161|Imposing Belt|132501|2|38|4|2|0|66|0|0||
15178|Potent Belt|132505|2|42|4|2|0|71|0|0||
15180|Praetorian Girdle|132500|2|48|4|2|0|78|0|0||
15191|Grand Belt|132501|2|52|4|2|0|83|0|0||
15308|Feral Cord|132492|2|12|4|2|0|41|0|0||
15329|Wrangler's Belt|132505|2|19|4|2|0|47|0|0||
15347|Pathfinder Belt|132514|2|23|4|2|0|51|0|0||
15349|Headhunter's Belt|132492|2|28|4|2|0|55|0|0||
15361|Trickster's Sash|132498|2|32|4|2|0|59|0|0||
15369|Wolf Rider's Belt|132491|2|37|4|2|0|65|0|0||
15378|Rageclaw Belt|132501|2|41|4|2|0|70|0|0||
15388|Jadefire Belt|132510|2|47|4|2|0|77|0|0||
15428|Peerless Belt|132501|2|51|4|2|0|82|0|0||
15434|Supreme Sash|132501|2|56|4|2|0|88|0|0||
15492|Bloodspattered Sash|132502|2|10|4|3|0|81|0|0||
15497|Outrunner's Cord|132518|2|14|4|3|0|93|0|0||
15510|Grunt's Belt|132504|2|15|4|3|0|94|0|0||
15515|Spiked Chain Belt|132505|2|20|4|3|0|103|0|0||
15528|Sentry's Sash|132516|2|21|4|3|0|105|0|0||
15539|Wicked Chain Waistband|132515|2|25|4|3|0|111|0|0||
15549|Thick Scale Belt|132510|2|26|4|3|0|113|0|0||
15554|Pillager's Girdle|132513|2|28|4|3|0|117|0|0||
15571|Marauder's Belt|132515|2|30|4|3|0|120|0|0||
15575|Sparkleshell Belt|132516|2|31|4|3|0|122|0|0||
15598|Steadfast Girdle|132519|2|33|4|3|0|125|0|0||
15606|Ancient Belt|132499|2|36|4|3|0|132|0|0||
15613|Bonelink Belt|132524|2|37|4|3|0|134|0|0||
15619|Gryphon Mail Belt|132518|2|43|4|3|0|148|0|0||
15636|Formidable Belt|132524|2|44|4|3|0|151|0|0||
15641|Ironhide Belt|132492|2|46|4|3|0|156|0|0||
15654|Merciless Belt|132496|2|49|4|3|0|165|0|0||
15663|Impenetrable Belt|132507|2|51|4|3|0|170|0|0||
15673|Magnificent Belt|132500|2|53|4|3|0|176|0|0||
15683|Triumphant Girdle|132500|2|55|4|3|0|181|0|0||
16673|Cord of Elements|132505|3|53|4|3|0|193|0|0||int=17,spi=7,sta=6,str=9
16680|Beaststalker's Belt|132517|3|53|4|3|0|193|0|0||agi=10,int=9,spi=11,sta=6,str=8
16685|Magister's Belt|132497|3|53|4|1|0|46|0|0||int=21,sp=7,sta=6
16696|Devout Belt|132499|3|53|4|1|0|46|0|0||heal=11,int=20,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=9,sta=4
16702|Dreadmist Belt|132501|3|53|4|1|0|46|0|0||int=14,sp=9,spi=9,sta=10
16713|Shadowcraft Belt|132492|3|53|4|2|0|93|0|0||agi=14,spi=11,sta=10,str=9
16716|Wildheart Belt|132504|3|53|4|2|0|93|0|0||heal=11,int=17,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=10,sta=9
16723|Lightforge Belt|132500|3|53|4|4|0|341|0|0||hit=0.5,int=15,sp=7,sta=9,str=10
16736|Belt of Valor|132523|3|53|4|4|0|341|0|0||agi=7,def=6,spi=4,sta=12,str=14
16802|Arcanist Belt|132519|4|60|4|1|128|57|0|0||int=20,r_fire=10,sp=14,spi=10,sta=11
16806|Felheart Belt|132502|4|60|4|1|256|57|0|0||int=15,r_fire=7,sp=20,spi=8,sta=18
16817|Girdle of Prophecy|132511|4|60|4|1|16|57|0|0||int=22,mp5=4,r_fire=7,sp=9,spi=10,sta=10
16827|Nightslayer Belt|132512|4|60|4|2|8|113|0|0||agi=17,crit=1,r_fire=7,sta=18,str=9
16828|Cenarion Belt|132495|4|60|4|2|1024|113|0|0||int=22,mp5=4,r_fire=7,sp=9,spi=10,sta=10
16838|Earthfury Belt|132503|4|60|4|3|64|237|0|0||heal=18,int=21,mp5=4,r_fire=7,spi=7,sta=12
16851|Giantstalker's Belt|132517|4|60|4|3|4|237|0|0||agi=18,crit=1,int=9,r_fire=7,spi=4,sta=16
16858|Lawbringer Belt|132516|4|60|4|4|2|421|0|0||heal=18,int=20,r_fire=7,spi=8,sta=15,str=13
16864|Belt of Might|132498|4|60|4|4|1|421|0|0||def=5,dodge=1,r_fire=7,sta=15,str=21
16989|Fiery Chain Girdle|132502|4|54|4|3|0|214|0|0|c|int=9,r_fire=24,spi=8,sta=10
18405|Belt of the Archmage|132520|4|57|4|1|0|54|0|0|c|crit=1,int=16,sp=20,sta=10
18504|Girdle of Insight|132515|3|57|4|2|0|98|0|0|c|int=23,sp=15,sta=9
18676|Sash of the Windreaver|132520|3|57|4|3|0|205|0|0||int=7,sp_nature=30,spi=7,sta=6
18702|Belt of the Ordained|132517|3|55|4|4|0|353|0|0||heal=33,int=14,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=11
19043|Heavy Timbermaw Belt|132505|3|53|4|3|0|193|0|0|c|ap=42,sta=9
19044|Might of the Timbermaw|132498|3|53|4|2|0|93|0|0|c|agi=14,sta=9,str=21
19047|Wisdom of the Timbermaw|132498|3|53|4|1|0|46|0|0|c|heal=31,int=14,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=9
19051|Girdle of the Dawn|132500|3|53|4|4|0|341|0|0|c|sta=9,str=21
19149|Lava Belt|132521|4|60|4|2|0|113|0|0|c|barmor=110,r_fire=26,sta=15
19162|Corehound Belt|132513|4|60|4|2|0|118|0|0|c|heal=62,int=16,r_fire=12,sp_arcane=21,sp_fire=21,sp_frost=21,sp_holy=21,sp_nature=21,sp_shadow=21
19163|Molten Belt|132502|4|60|4|2|0|118|0|0|c|agi=28,r_fire=12,sta=16
20261|Shadow Panther Hide Belt|132515|3|60|4|2|0|102|0|0||agi=16,dodge=1,sta=10,str=8
20539|Runed Stygian Belt|132503|3|58|4|1|0|50|0|0|c|r_shadow=20,sp_shadow=11,sta=10
20664|Abyssal Cloth Sash|132495|2|60|4|1|0|47|0|0||
20667|Abyssal Leather Belt|132519|2|60|4|2|0|93|0|0||
20670|Abyssal Mail Clutch|132505|2|60|4|3|0|195|0|0||
20673|Abyssal Plate Girdle|132515|2|60|4|4|0|346|0|0||
22195|Light Obsidian Belt|132505|3|60|4|3|0|224|0|0|c|ap=32,crit=1,r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5
22197|Heavy Obsidian Belt|132505|3|60|4|4|0|397|0|0|c|r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5,str=25
22761|Bramblewood Belt|132506|3|60|4|2|0|108|0|0|c|r_nature=15,sta=14
22764|Ironvine Belt|132510|3|60|4|4|0|408|0|0|c|def=3,r_nature=15,sta=12
215366|Invoker's Cord|132492|2|25|4|1|0|24|0|0|c|int=5,sp=7
250592|Blessed Plate Belt|132500|2|54|4|4|0|315|0|0|c|sp=9,sta=5,str=15
252481|Blue Suede Belt|132492|2|54|4|2|0|86|0|0|c|agi=4,sta=14,str=9
252544|Tooled Leather Belt|132493|2|47|4|2|0|77|0|0|c|int=11,sp=9,spi=8
252575|Charged Scorpid Belt|132511|2|46|4|3|0|156|0|0|c|int=10,sp=8,spi=8
252595|Supple Scorpid Belt|236900|2|51|4|3|0|170|0|0|c|sp=12,sta=12
254073|Ghostweave Cord|132505|2|47|4|1|0|38|0|0|c|sp=14,spi=11
254077|Earthenweave Cord|236905|2|47|4|1|0|38|0|0|c|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=11
260828|SAF-T Nitro Boosts|133031|2|55|4|1|0|44|0|0|c|
260829|EZ-Thro Magnetic Displacer|3694922|2|55|4|1|0|44|0|0|c|
275605|Venomspew Cord|132514|3|53|4|1|0|46|0|0|c|int=14,r_nature=6,sta=17
275608|Swarmtender's Cord|132492|3|53|4|1|0|46|0|0|c|heal=16,r_nature=4,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=21
275611|Bileblister Girdle|132498|3|53|4|2|0|93|0|0|c|int=14,r_nature=6,sta=17
275614|Hivethrasher's Girdle|132504|3|53|4|2|0|93|0|0|c|agi=7,r_nature=4,sta=21
275617|Scalegut Belt|132509|3|53|4|3|0|193|0|0|c|agi=14,r_nature=6,sta=17
275620|Broodwatcher's Belt|132507|3|53|4|3|0|193|0|0|c|heal=16,r_nature=4,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=21
275623|Goregasher Support|132522|3|53|4|4|0|341|0|0|c|r_nature=6,sta=17,str=14
275626|Clutchlord's Support|132523|3|53|4|4|0|341|0|0|c|r_nature=4,sta=21,str=7
276995|Cloudy Skyforged Chain|7737711|2|5|4|3|0|61|0|0|c|sta=1
277001|Cloudy Gustwoven Belt|7731370|2|5|4|2|0|31|0|0|c|sta=1
277007|Cloudy Windraveled Strap|7734168|2|5|4|2|0|31|0|0|c|sta=1
277013|Cloudy Stormsewn Cord|7758818|2|5|4|1|0|11|0|0|c|sta=1
277019|Azure Skyforged Chain|7737711|2|5|4|3|0|61|0|0|c|sta=1
277025|Azure Gustwoven Belt|7731370|2|5|4|2|0|31|0|0|c|sta=1
277031|Azure Windraveled Strap|7734168|2|5|4|2|0|31|0|0|c|sta=1
277037|Azure Stormsewn Cord|7758818|2|5|4|1|0|11|0|0|c|sta=1
279252|Elderwild Waistcord|7699527|4|60|4|2|0|111|0|0|c|heal=30,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=18,sta=21
279267|Mana-infused Cord|132495|4|60|4|1|0|56|0|0|c|sp_arcane=20,spi=18,sta=21
]==]
ns.GEAR[7] = [==[
282009|Ravaged Leather Leggings|134587|2|48|4|2|0|122|0|0||agi=17,sta=12
284043|Dissolved Link Legguards|134583|2|46|4|3|0|243|0|0||int=11,str=17
284272|Chimaera Hide Legs|134586|2|45|4|2|0|116|0|0||r_fire=14,r_nature=14
284843|Sturdy Bearhide Legguards|134592|2|40|4|2|0|106|0|0||exp=5,sta=15
284847|Hippogryph Down Leggings|134593|2|45|4|1|0|57|0|0||heal=23,int=16,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7
286569|Firebird Leggings|134608|2|43|4|1|0|55|0|0||int=14,sp_fire=17
286986|Abandoned Leggings|134589|3|26|4|1|0|42|0|0||spi=6,sta=8
286988|Violet Sorcerer's Leggings|134612|3|29|4|1|0|44|0|0||int=13,sp=12,spi=5
286990|Arcane Remnant Leggings|134630|3|28|4|2|0|95|0|0||int=12,sp_arcane=17
286997|Depth-Risen Leggings|134593|3|35|4|1|0|51|0|0||sp=10,spi=17
287002|Risen Sentry's Links|134583|3|35|4|3|0|222|0|0||def=8,sta=15,str=8
287009|Twilight Enforcer's Legs|134588|3|39|4|2|0|115|0|0||ap=33,r_shadow=10,sta=12
287013|Krol'dok Warplate Legplates|134584|3|41|4|4|0|429|0|0||def=8,sta=19,str=8
287029|Nature Guardian's Legguards|134586|3|52|4|2|0|142|0|0||int=22,mp5=7,sp_nature=24
287031|Spearfisher's Waders|134586|3|53|4|3|0|301|0|0||agi=17,dodge=0.83,int=19
1718|Basilisk Hide Pants|134586|3|38|4|2|0|113|0|0||agi=21,spi=3,sta=8
1929|Silk-threaded Trousers|134582|3|13|4|1|0|31|0|0||agi=5,sp=7
1934|Stonemason Trousers|134582|3|15|4|2|0|75|0|0||agi=7,spi=7
1943|Goblin Mail Leggings|134583|2|14|4|3|0|144|0|0||sta=3,str=4
2166|Foreman's Leggings|134583|2|15|4|3|0|147|0|0||agi=3,spi=3,sta=3
2233|Shadow Weaver Leggings|134592|2|22|4|2|0|78|0|0||agi=6,spi=6
2277|Necromancer Leggings|134581|3|30|4|1|0|45|0|0||int=11,sp_shadow=10,sta=12
2303|Handstitched Leather Pants|134706|2|5|4|2|0|48|0|0|c|agi=1
2852|Copper Chain Pants|134583|2|4|4|3|0|94|0|0|c|sta=1
2865|Rough Bronze Leggings|134583|2|16|4|3|0|149|0|0|c|spi=4,sta=5
2958|Journeyman's Pants|134590|2|5|4|1|0|17|0|0||spi=1
2962|Burnt Leather Breeches|134586|2|5|4|2|0|48|0|0||agi=1
2966|Warrior's Pants|134583|2|5|4|3|0|94|0|0||sta=1
2970|Spellbinder Pants|134590|2|11|4|1|0|25|0|0||int=3,sta=2
2974|Hunting Pants|134706|2|11|4|2|0|62|0|0||agi=3,spi=2
2978|Veteran Leggings|134589|2|10|4|3|0|126|0|0||agi=2,str=2
2982|Seer's Pants|134581|2|15|4|1|0|29|0|0||spi=5,sta=3
2986|Inscribed Leather Pants|134582|2|15|4|2|0|68|0|0||int=4,sta=4
2990|Burnished Leggings|134582|2|16|4|3|0|149|0|0||spi=4,str=4
3022|Bluegill Breeches|134582|2|18|4|2|0|72|0|0||agi=8
3048|Lambent Scale Legguards|134583|2|21|4|3|0|163|0|0||agi=4,str=7
3056|Forest Leather Pants|134587|2|21|4|2|0|76|0|0||agi=6,spi=6
3067|Bright Pants|134582|2|21|4|1|0|35|0|0||spi=6,sta=6
3073|Smoldering Pants|134586|2|21|4|1|0|35|0|0||sp_fire=13
3282|Battle Chain Pants|134583|2|7|4|3|0|107|0|0||sta=1,str=1
3287|Tribal Pants|134586|2|7|4|2|0|54|0|0||agi=1,str=1
3291|Ancestral Woollies|134706|2|8|4|1|0|22|0|0||spi=3
3305|Brackwater Leggings|134583|2|11|4|3|0|132|0|0||agi=2,sta=3
3309|Barbaric Loincloth|134706|2|11|4|1|0|25|0|0||int=2,str=3
3315|Ceremonial Leather Loincloth|134706|2|12|4|2|0|64|0|0||spi=3,str=3
3473|Runed Copper Pants|134583|2|8|4|3|0|113|0|0|c|sta=2,str=2
3563|Seafarer's Pantaloons|134582|2|19|4|1|0|33|0|0||spi=5,sta=5
3842|Green Iron Leggings|134585|2|26|4|3|0|176|0|0|c|sta=8,str=8
3843|Golden Scale Leggings|134584|2|29|4|3|0|184|0|0|c|sta=5,str=11
4037|Silver-thread Pants|134588|2|25|4|1|0|38|0|0||int=8,spi=4,sta=4
4044|Aurora Pants|134581|2|35|4|1|0|46|0|0||int=11,spi=10
4046|Mistscape Pants|134593|2|40|4|1|0|52|0|0||spi=12,sta=12
4050|Emblazoned Leggings|134586|2|26|4|2|0|83|0|0||spi=7,sta=8
4054|Insignia Leggings|134589|2|30|4|2|0|89|0|0||agi=9,spi=9
4060|Glyphed Leggings|134593|2|35|4|2|0|96|0|0||int=10,sta=11
4062|Imperial Leather Pants|134587|2|40|4|2|0|106|0|0||spi=12,sta=12
4079|Chief Brigadier Leggings|134583|2|35|4|3|0|202|0|0||spi=10,str=11
4084|Blackforge Leggings|134583|2|41|4|3|0|222|0|0||agi=12,int=13
4242|Embossed Leather Pants|134582|2|10|4|2|0|61|0|0|c|sp=3,sta=2
4261|Solliden's Trousers|134582|2|5|4|1|0|17|0|0||str=1
4309|Handstitched Linen Britches|134587|2|9|4|1|0|23|0|0|c|int=2,sp=2
4316|Heavy Woolen Pants|134581|2|17|4|1|0|31|0|0|c|sp=3,spi=6
4317|Phoenix Pants|134586|2|20|4|1|0|34|0|0|c|int=4,sp_fire=10
4343|Brown Linen Pants|134586|2|5|4|1|0|17|0|0|c|sp=1
4434|Scarecrow Trousers|134582|2|17|4|1|0|31|0|0||int=5,spi=5
4478|Iridescent Scale Leggings|134583|2|42|4|3|0|226|0|0||r_fire=14,r_frost=14
4723|Humbert's Pants|134582|2|24|4|1|0|37|0|0||spi=7,sta=7
4800|Mighty Chain Pants|134583|2|18|4|3|0|155|0|0||sta=5,str=5
4816|Legionnaire's Leggings|134583|2|19|4|3|0|157|0|0||spi=5,str=5
4830|Saber Leggings|134586|2|23|4|2|0|79|0|0||agi=7,spi=6
4831|Stalking Pants|134590|2|21|4|2|0|76|0|0||agi=6,sta=6
4832|Mystic Sarong|134587|2|24|4|2|0|80|0|0||spi=7,sta=7
5422|Brambleweed Leggings|134582|2|17|4|2|0|71|0|0||agi=5,spi=5
5958|Fine Leather Pants|134582|2|16|4|2|0|69|0|0|c|int=5,spi=4
5961|Dark Leather Pants|134589|2|18|4|2|0|72|0|0|c|agi=8
5962|Guardian Pants|134582|2|27|4|2|0|85|0|0|c|int=8,sp=8
5963|Barbaric Leggings|134592|2|29|4|2|0|87|0|0|c|agi=7,sta=7,str=7
6267|Disciple's Pants|134586|2|7|4|1|0|20|0|0||
6269|Pioneer Trousers|134585|2|7|4|2|0|54|0|0||
6337|Infantry Leggings|134583|2|7|4|3|0|107|0|0||
6386|Glimmering Mail Legguards|134586|2|25|4|3|0|173|0|0||agi=7,str=8
6402|Mail Combat Leggings|134589|2|31|4|3|0|189|0|0||spi=9,str=9
6405|Nightsky Trousers|134588|2|31|4|1|0|42|0|0||agi=5,spi=10,sta=5
6540|Willow Pants|134590|2|13|4|1|0|28|0|0||
6546|Soldier's Leggings|134590|2|12|4|3|0|139|0|0||
6553|Bard's Trousers|134586|2|13|4|2|0|65|0|0||
6568|Shimmering Trousers|134581|2|19|4|1|0|33|0|0||
6578|Defender Leggings|134583|2|18|4|3|0|155|0|0||
6587|Scouting Trousers|134582|2|19|4|2|0|73|0|0||
6596|Battleforge Legguards|134586|2|23|4|3|0|168|0|0||
6607|Dervish Leggings|134587|2|25|4|2|0|82|0|0||
6616|Sage's Pants|134581|2|27|4|1|0|39|0|0||
7046|Azure Silk Pants|134588|2|23|4|1|0|36|0|0|c|int=6,sp_frost=10
7062|Crimson Silk Pantaloons|134586|2|34|4|1|0|45|0|0|c|int=13,sp=8
7280|Rugged Leather Pants|134582|2|6|4|2|0|51|0|0|c|sta=1
7282|Light Leather Pants|134582|2|14|4|2|0|66|0|0|c|agi=5,sta=3
7368|Elder's Pants|134588|2|29|4|1|0|40|0|0||
7373|Dusky Leather Leggings|134587|2|28|4|2|0|86|0|0|c|agi=13
7414|Infiltrator Pants|134587|2|29|4|2|0|87|0|0||
7423|Phalanx Leggings|134584|2|29|4|3|0|184|0|0||
7431|Twilight Pants|134588|2|34|4|1|0|45|0|0||
7440|Sentinel Trousers|134706|2|34|4|2|0|95|0|0||
7455|Knight's Legguards|134584|2|34|4|3|0|199|0|0||
7469|Regal Leggings|134593|2|39|4|1|0|51|0|0||
7478|Ranger Leggings|134594|2|38|4|2|0|103|0|0||
7487|Captain's Leggings|134590|2|38|4|3|0|211|0|0||
7519|Gossamer Pants|134592|2|42|4|1|0|54|0|0||
7528|Cabalist Leggings|134706|2|43|4|2|0|112|0|0||
7539|Champion's Leggings|134583|2|43|4|3|0|230|0|0||
7760|Warchief Kilt|134586|3|34|4|2|0|105|0|0||heal=24,int=6,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=14,str=5
7920|Mithril Plate Pants|134584|2|40|4|3|0|208|0|0|c|dodge=1,spi=11
7921|Heavy Mithril Pants|134583|2|40|4|4|0|297|0|0|c|barmor=120,sta=11
7926|Ornate Mithril Pants|134584|2|40|4|4|0|375|0|0|c|dodge=1,str=12
7929|Orcish War Leggings|134583|2|40|4|3|0|208|0|0|c|str=17
8112|Hibernal Pants|134594|2|44|4|1|0|56|0|0||agi=11,int=11,spi=11
8123|Heraldic Leggings|134586|2|44|4|2|0|114|0|0||agi=14,spi=13
8132|Myrmidon's Leggings|134592|2|46|4|3|0|243|0|0||agi=14,spi=14
8143|Chromite Legplates|134583|2|41|4|4|0|390|0|0||spi=12,str=13
8162|Jouster's Legplates|134583|2|40|4|4|0|263|0|0||spi=11,str=11
8185|Turtle Scale Leggings|134582|2|42|4|3|0|226|0|0|c|int=10,sp=11,sta=11
8193|Nightscape Pants|134591|2|41|4|2|0|108|0|0|c|agi=16,sta=7
8202|Big Voodoo Pants|134582|2|42|4|2|0|110|0|0|c|int=10,sp=15
8206|Tough Scorpid Leggings|134592|2|44|4|3|0|235|0|0|c|agi=17,int=10
8212|Wild Leather Leggings|134594|2|45|4|2|0|116|0|0|c|
8251|Imperial Red Pants|134586|2|49|4|1|0|61|0|0||agi=15,int=15
8262|Serpentskin Leggings|134586|2|49|4|2|0|124|0|0||agi=16,sta=5,str=13
8271|Ebonhold Leggings|134583|2|51|4|3|0|265|0|0||agi=5,spi=14,sta=14
8280|Valorous Legguards|134592|2|44|4|4|0|413|0|0||spi=13,str=14
8289|Arcane Leggings|134593|2|55|4|1|0|68|0|0||int=17,sta=17
8300|Traveler's Leggings|134586|2|55|4|2|0|135|0|0||agi=17,str=17
8309|Hero's Leggings|134583|2|56|4|3|0|286|0|0||agi=18,spi=17
8318|Alabaster Plate Leggings|134581|2|51|4|4|0|467|0|0||spi=16,sta=3,str=15
9291|Field Plate Leggings|134583|2|40|4|4|0|334|0|0||
9396|Legguards of the Vault|134590|3|34|4|3|0|218|0|0||agi=5,spi=5,sta=13,str=13
9402|Earthborn Kilt|134592|3|55|4|2|0|148|0|0||spi=29,sta=12
9484|Spellshock Leggings|134588|3|45|4|1|0|63|0|0||int=10,sp=23,sta=9
9509|Petrolspill Leggings|134588|3|25|4|2|0|90|0|0||agi=14,sta=6
9747|Simple Britches|134586|2|9|4|1|0|23|0|0||
9756|Nomad Trousers|134585|2|9|4|2|0|60|0|0||
9763|Cadet Leggings|134590|2|9|4|3|0|119|0|0||
9772|Greenweave Leggings|134590|2|22|4|1|0|36|0|0||
9781|Bandit Pants|134586|2|17|4|2|0|71|0|0||
9789|Raider's Legguards|134583|2|14|4|3|0|144|0|0||
9797|Ivycloth Pants|134594|2|23|4|1|0|36|0|0||
9808|Superior Leggings|134582|2|23|4|2|0|79|0|0||
9815|Fortified Leggings|134583|2|20|4|3|0|160|0|0||
9825|Durable Pants|134589|2|28|4|1|0|39|0|0||
9833|Scaled Leather Leggings|134582|2|28|4|2|0|86|0|0||
9841|Banded Leggings|134583|2|27|4|3|0|179|0|0||
9851|Conjurer's Breeches|134587|2|32|4|1|0|43|0|0||
9862|Archer's Trousers|134587|2|32|4|2|0|92|0|0||
9871|Renegade Leggings|134583|2|32|4|3|0|192|0|0||
9883|Sorcerer Pants|134588|2|37|4|1|0|48|0|0||
9893|Huntsman's Leggings|134594|2|37|4|2|0|101|0|0||
9903|Jazeraint Leggings|134583|2|37|4|3|0|208|0|0||
9911|Royal Trousers|134593|2|41|4|1|0|53|0|0||
9922|Tracker's Leggings|134594|2|41|4|2|0|108|0|0||
9933|Brigade Leggings|134584|2|40|4|3|0|217|0|0||
9942|Abjurer's Pants|134588|2|45|4|1|0|57|0|0||
9954|Chieftain's Leggings|134592|2|46|4|2|0|118|0|0||
9964|Warmonger's Leggings|134586|2|44|4|3|0|235|0|0||
9970|Embossed Plate Leggings|134586|2|40|4|4|0|375|0|0||
9999|Black Mageweave Leggings|134589|2|36|4|1|0|47|0|0|c|sp=8,spi=14
10002|Shadoweave Pants|134591|2|37|4|1|0|48|0|0|c|sp_shadow=21,sta=6
10009|Red Mageweave Pants|134586|2|38|4|1|0|49|0|0|c|int=12,sp=14
10010|Stormcloth Pants|134593|2|39|4|1|0|51|0|0|c|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=15
10047|Simple Kilt|134591|2|10|4|1|0|24|0|0|c|sp=2,sta=3
10048|Colorful Kilt|134582|2|14|4|1|0|29|0|0|c|sp=5,spi=5
10064|Duskwoven Pants|134589|2|48|4|1|0|60|0|0||
10074|Righteous Leggings|134591|2|48|4|2|0|122|0|0||
10084|Lord's Legguards|134584|2|47|4|3|0|248|0|0||
10091|Gothic Plate Leggings|134589|2|42|4|4|0|397|0|0||
10101|Councillor's Pants|134590|2|53|4|1|0|66|0|0||
10112|Wanderer's Leggings|134586|2|53|4|2|0|131|0|0||
10124|Ornate Legguards|134584|2|52|4|3|0|269|0|0||
10133|Revenant Leggings|134583|2|47|4|4|0|435|0|0||
10141|High Councillor's Pants|134593|2|58|4|1|0|71|0|0||
10152|Mighty Leggings|134586|2|58|4|2|0|140|0|0||
10162|Mercurial Legguards|134586|2|58|4|3|0|295|0|0||
10169|Templar Legplates|134586|2|52|4|4|0|475|0|0||
10177|Mystical Leggings|134586|2|51|4|1|0|63|0|0||
10188|Swashbuckler's Leggings|134586|2|51|4|2|0|127|0|0||
10199|Crusader's Leggings|134583|2|49|4|3|0|256|0|0||
10208|Overlord's Legplates|134581|2|45|4|4|0|420|0|0||
10217|Elegant Leggings|134586|2|56|4|1|0|69|0|0||
10227|Nightshade Leggings|134586|2|57|4|2|0|138|0|0||
10236|Engraved Leggings|134586|2|54|4|3|0|278|0|0||
10244|Heavy Lamellar Leggings|134583|2|49|4|4|0|451|0|0||
10252|Master's Leggings|134589|2|59|4|1|0|72|0|0||
10262|Adventurer's Legguards|134586|2|59|4|2|0|142|0|0||
10273|Masterwork Legplates|134586|2|59|4|3|0|299|0|0||
10280|Emerald Legplates|134583|2|54|4|4|0|491|0|0||
10373|Imbued Plate Leggings|134588|2|56|4|4|0|507|0|0||spi=17,str=18
10382|Commander's Leggings|134583|2|57|4|4|0|515|0|0||
10389|Hyperion Legplates|134584|2|59|4|4|0|530|0|0||
10423|Silvered Bronze Leggings|134584|2|26|4|3|0|176|0|0|c|spi=6,sta=6,str=7
10554|Foreman Pants|134587|2|8|4|1|0|22|0|0||sta=2,str=2
10633|Silvershell Leggings|134584|3|46|4|4|0|470|0|0||spi=10,sta=15,str=20
12255|Pale Leggings|134581|2|41|4|1|0|53|0|0||int=13,spi=12
12256|Cindercloth Leggings|134586|2|44|4|1|0|56|0|0||sp_fire=19,spi=15
12414|Thorium Leggings|134584|2|55|4|4|0|499|0|0|c|r_arcane=10,r_fire=10,r_frost=10,r_nature=10,r_shadow=10,sta=19
12420|Radiant Leggings|134583|2|56|4|3|0|286|0|0|c|r_frost=18,r_shadow=18,sta=12
12429|Imperial Plate Leggings|134584|2|56|4|4|0|507|0|0|c|sta=18,str=18
12614|Runic Plate Leggings|134584|2|57|4|4|0|515|0|0|c|r_fire=14,r_nature=14,sta=19
12619|Enchanted Thorium Leggings|134584|3|58|4|4|0|575|0|0|c|def=8,sta=21,str=20
12987|Darkweave Breeches|134586|3|17|4|1|0|35|0|0||int=7,spi=6,sta=4
13008|Dalewind Trousers|134586|3|47|4|1|0|65|0|0||int=9,spi=25,sta=5
13010|Dreamsinger Legguards|134583|3|21|4|3|0|179|0|0||spi=5,sta=8,str=8
13074|Golem Shard Leggings|134584|3|41|4|4|0|429|0|0||def=6,str=22
13075|Direwing Legguards|134584|3|58|4|4|0|575|0|0||agi=15,spi=16,sta=16,str=15
13114|Troll's Bane Leggings|134586|3|25|4|2|0|90|0|0||agi=14,spi=4,sta=4
13129|Firemane Leggings|134583|3|34|4|3|0|218|0|0||r_fire=10,sta=5,str=19
13130|Windrunner Legguards|134583|3|51|4|3|0|291|0|0||agi=27,spi=11
13865|Runecloth Pants|134589|2|52|4|1|0|65|0|0|c|sp=14,spi=20
13871|Frostweave Pants|134588|2|51|4|1|0|63|0|0|c|sp_frost=26,spi=12
14045|Cindercloth Pants|134586|2|51|4|1|0|63|0|0|c|int=12,sp_fire=26
14090|Beaded Britches|134582|2|6|4|1|0|18|0|0||
14097|Native Pants|134582|2|9|4|1|0|23|0|0||
14104|Brightcloth Pants|134589|2|53|4|1|0|66|0|0|c|r_frost=17,r_shadow=17,sp=19
14107|Felcloth Pants|134586|2|50|4|1|0|62|0|0|c|int=12,sp_shadow=26
14119|Aboriginal Loincloth|134706|2|12|4|1|0|27|0|0||
14125|Ritual Leggings|134589|2|16|4|1|0|30|0|0||
14132|Wizardweave Leggings|134589|2|50|4|1|0|62|0|0|c|r_arcane=16,r_fire=16,sp=19
14137|Mooncloth Leggings|134593|3|53|4|1|0|72|0|0|c|heal=31,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=21,sta=12
14144|Ghostweave Pants|134581|2|53|4|1|0|66|0|0|c|sp=26,spi=20
14165|Pagan Britches|134582|2|20|4|1|0|34|0|0||
14171|Buccaneer's Pants|134586|2|17|4|1|0|31|0|0||
14183|Watcher's Leggings|134581|2|25|4|1|0|38|0|0||
14193|Raincaller Pants|134593|2|26|4|1|0|38|0|0||
14203|Thistlefur Pants|134592|2|30|4|1|0|41|0|0||
14207|Vital Leggings|134587|2|31|4|1|0|42|0|0||
14224|Geomancer's Trousers|134589|2|34|4|1|0|45|0|0||
14233|Embersilk Leggings|134592|2|35|4|1|0|46|0|0||
14242|Darkmist Pants|134588|2|38|4|1|0|49|0|0||
14257|Lunar Leggings|134593|2|40|4|1|0|52|0|0||
14264|Bloodwoven Pants|134592|2|43|4|1|0|55|0|0||
14274|Gaea's Leggings|134591|2|46|4|1|0|58|0|0||
14283|Opulent Leggings|134592|2|49|4|1|0|61|0|0||
14295|Arachnidian Legguards|134594|2|50|4|1|0|62|0|0||
14305|Bonecaster's Sarong|134593|2|52|4|1|0|65|0|0||
14315|Celestial Kilt|134593|2|54|4|1|0|67|0|0||
14324|Resplendent Sarong|134592|2|55|4|1|0|68|0|0||
14334|Eternal Sarong|134593|2|58|4|1|0|71|0|0||
14370|Mystic's Woolies|134582|2|14|4|1|0|29|0|0||spi=6
14379|Sanguine Trousers|134582|2|24|4|1|0|37|0|0||spi=9,str=4
14404|Resilient Leggings|134586|2|28|4|1|0|39|0|0||agi=5,spi=11
14415|Stonecloth Britches|134581|2|32|4|1|0|43|0|0||int=5,spi=12,sta=3
14424|Silksand Legwraps|134589|2|37|4|1|0|48|0|0||spi=13,sta=9
14433|Windchaser Woolies|134592|2|41|4|1|0|53|0|0||int=12,spi=10,str=5
14444|Venomshroud Leggings|134594|2|47|4|1|0|59|0|0||int=15,r_nature=6,spi=12
14462|Elunarian Sarong|134590|2|57|4|1|0|70|0|0||int=14,spi=14,sta=11
14554|Cloudkeeper Legplates|134584|4|57|4|4|0|617|0|0||agi=20,sta=20,str=20
14565|Prospector's Woolies|134582|2|16|4|2|0|69|0|0||agi=6,str=1
14574|Bristlebark Britches|134587|2|21|4|2|0|76|0|0||agi=8,spi=3
14585|Dokebi Leggings|134586|2|27|4|2|0|85|0|0||int=7,spi=8,str=3
14595|Hawkeye's Breeches|134589|2|33|4|2|0|93|0|0||agi=14,sta=3
14605|Warden's Woolies|134586|2|38|4|2|0|103|0|0||int=12,sta=12
14659|Scorpashi Leggings|134587|2|42|4|2|0|110|0|0||agi=15,sta=10
14668|Keeper's Woolies|134586|2|47|4|2|0|120|0|0||agi=19,spi=3,sta=7
14677|Pridelord Pants|134586|2|53|4|2|0|131|0|0||agi=23,sta=4,str=3
14687|Indomitable Leggings|134586|2|57|4|2|0|138|0|0||int=18,spi=7,sta=15
14727|War Paint Legguards|134585|2|14|4|3|0|144|0|0||agi=1,sta=4,str=3
14748|Hulking Leggings|134583|2|20|4|3|0|160|0|0||agi=3,str=8
14757|Slayer's Pants|134583|2|27|4|3|0|179|0|0||spi=1,sta=3,str=11
14766|Enduring Breeches|134583|2|32|4|3|0|192|0|0||agi=8,sta=6,str=8
14775|Ravager's Woolies|134586|2|38|4|3|0|211|0|0||spi=9,sta=10,str=9
14786|Khan's Legguards|134586|2|42|4|3|0|226|0|0||agi=11,spi=5,sta=14
14796|Protector Legguards|134583|2|48|4|3|0|252|0|0||spi=21,sta=6
14805|Bloodlust Britches|134583|2|52|4|3|0|269|0|0||int=7,spi=14,sta=15
14816|Warstrike Legguards|134583|2|57|4|3|0|290|0|0||int=3,spi=22,sta=10
14829|Symbolic Legplates|134593|2|40|4|4|0|297|0|0||agi=6,str=15
14840|Tyrant's Legplates|134586|2|42|4|4|0|397|0|0||spi=4,str=19
14850|Sunscale Legplates|134582|2|47|4|4|0|435|0|0||agi=3,sta=7,str=19
14859|Vanguard Legplates|134583|2|52|4|4|0|475|0|0||spi=21,sta=10
14867|Warleader's Leggings|134583|2|57|4|4|0|515|0|0||agi=7,sta=18,str=15
14900|Saltstone Legplates|134587|2|40|4|4|0|232|0|0||
14908|Brutish Legguards|134584|2|43|4|4|0|405|0|0||
14920|Jade Legplates|134585|2|46|4|4|0|427|0|0||
14928|Lofty Legguards|134584|2|50|4|4|0|459|0|0||
14936|Heroic Legplates|134584|2|56|4|4|0|507|0|0||
14945|Warbringer's Legguards|134584|2|40|4|4|0|382|0|0||
14953|Bloodforged Legplates|134586|2|44|4|4|0|413|0|0||
14962|High Chief's Legguards|134588|2|49|4|4|0|451|0|0||
14970|Glorious Legplates|134582|2|53|4|4|0|483|0|0||
14980|Exalted Legplates|134592|2|58|4|4|0|522|0|0||
15009|Primal Leggings|134585|2|6|4|2|0|51|0|0||
15017|Lupine Leggings|134586|2|14|4|2|0|66|0|0||
15046|Green Dragonscale Leggings|134585|3|49|4|3|0|282|0|0|c|heal=22,r_nature=11,sp_arcane=17,sp_fire=17,sp_frost=17,sp_holy=17,sp_nature=17,sp_shadow=17,sta=10
15052|Black Dragonscale Leggings|134583|3|57|4|3|0|320|0|0|c|ap=54,r_fire=13,sta=8
15054|Volcanic Leggings|134586|2|49|4|2|0|124|0|0|c|r_fire=20,sta=10
15057|Stormshroud Pants|134589|3|50|4|2|0|138|0|0|c|crit=2,dodge=1
15060|Living Leggings|134585|3|52|4|2|0|142|0|0|c|heal=26,r_nature=5,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=25,sta=8
15062|Devilsaur Leggings|134706|3|55|4|2|0|148|0|0|c|ap=46,crit=1,sta=12
15065|Warbear Woolies|134706|3|52|4|2|0|142|0|0|c|agi=18,sta=12,str=28
15069|Frostsaber Leggings|134581|2|52|4|2|0|129|0|0|c|r_fire=17,r_shadow=17,sta=11
15072|Chimeric Leggings|134582|2|51|4|2|0|127|0|0|c|r_arcane=16,r_nature=16,sta=11
15079|Heavy Scorpid Leggings|134592|2|52|4|3|0|269|0|0|c|agi=20,sta=12
15087|Wicked Leather Pants|134592|2|53|4|2|0|131|0|0|c|agi=20,sta=12
15095|Runic Leather Pants|134582|2|55|4|2|0|135|0|0|c|int=13,sp=20
15117|Rigid Leggings|134582|2|19|4|2|0|73|0|0||
15119|Highborne Pants|134588|2|51|4|1|0|63|0|0||agi=9,int=15,spi=10
15126|Robust Leggings|134587|2|24|4|2|0|80|0|0||
15139|Cutthroat's Pants|134587|2|28|4|2|0|86|0|0||
15151|Ghostwalker Legguards|134706|2|31|4|2|0|90|0|0||
15157|Nocturnal Leggings|134583|2|36|4|2|0|99|0|0||
15168|Imposing Pants|134586|2|40|4|2|0|106|0|0||
15176|Potent Pants|134586|2|45|4|2|0|116|0|0||
15186|Praetorian Leggings|134586|2|50|4|2|0|126|0|0||
15194|Grand Legguards|134586|2|56|4|2|0|136|0|0||
15303|Grizzly Pants|134589|2|9|4|2|0|60|0|0||
15312|Feral Leggings|134586|2|15|4|2|0|68|0|0||
15336|Wrangler's Leggings|134582|2|22|4|2|0|78|0|0||
15344|Pathfinder Pants|134587|2|26|4|2|0|83|0|0||
15358|Headhunter's Woolies|134587|2|30|4|2|0|89|0|0||
15366|Trickster's Leggings|134593|2|35|4|2|0|96|0|0||
15374|Wolf Rider's Leggings|134586|2|39|4|2|0|105|0|0||
15385|Rageclaw Leggings|134592|2|44|4|2|0|114|0|0||
15394|Jadefire Pants|134586|2|49|4|2|0|124|0|0||
15431|Peerless Leggings|134586|2|54|4|2|0|133|0|0||
15440|Supreme Leggings|134586|2|58|4|2|0|140|0|0||
15477|Charger's Pants|134592|2|6|4|3|0|101|0|0||
15485|War Torn Pants|134586|2|9|4|3|0|119|0|0||
15493|Bloodspattered Loincloth|134586|2|13|4|3|0|141|0|0||
15503|Outrunner's Legguards|134583|2|17|4|3|0|152|0|0||
15511|Grunt's Legguards|134583|2|19|4|3|0|157|0|0||
15521|Spiked Chain Leggings|134583|2|22|4|3|0|165|0|0||
15529|Sentry's Leggings|134706|2|24|4|3|0|171|0|0||
15541|Wicked Chain Legguards|134583|2|28|4|3|0|181|0|0||
15551|Thick Scale Legguards|134584|2|30|4|3|0|187|0|0||
15561|Pillager's Leggings|134583|2|31|4|3|0|189|0|0||
15573|Marauder's Leggings|134589|2|33|4|3|0|195|0|0||
15582|Sparkleshell Legguards|134589|2|35|4|3|0|202|0|0||
15596|Steadfast Legplates|134588|2|36|4|3|0|205|0|0||
15607|Ancient Legguards|134584|2|39|4|3|0|214|0|0||
15616|Bonelink Legplates|134581|2|41|4|3|0|222|0|0||
15627|Gryphon Mail Legguards|134586|2|45|4|3|0|239|0|0||
15637|Formidable Legguards|134584|2|46|4|3|0|243|0|0||
15646|Ironhide Legguards|134583|2|50|4|3|0|260|0|0||
15655|Merciless Legguards|134586|2|51|4|3|0|265|0|0||
15665|Impenetrable Legguards|134581|2|55|4|3|0|282|0|0||
15676|Magnificent Leggings|134586|2|56|4|3|0|286|0|0||
15685|Triumphant Legplates|134586|2|58|4|3|0|295|0|0||
17013|Dark Iron Leggings|134584|4|55|4|4|0|598|0|0|c|barmor=180,r_fire=30,sta=14
18298|Unbridled Leggings|134591|3|51|4|2|0|140|0|0||def=9,hp5=15,sta=18,str=11
18611|Gnarlpine Leggings|134582|2|4|4|2|0|45|0|0||spi=1
18736|Plaguehound Leggings|134592|3|57|4|2|0|152|0|0||agi=30,hit=1,sta=9
18745|Sacred Cloth Leggings|134581|3|52|4|1|0|71|0|0||int=19,sp=14,spi=12,sta=12
19165|Flarecore Leggings|134586|4|60|4|1|0|94|0|0|c|r_fire=16,sp=43,sta=21
19683|Bloodvine Leggings|134608|3|60|4|1|0|80|0|0|c|hit=1,int=6,sp=37
19694|Darksoul Leggings|134697|3|60|4|4|0|592|0|0|c|barmor=130,hit=2,sta=22
20295|Blue Dragonscale Leggings|134667|3|55|4|3|0|310|0|0|c|int=20,r_arcane=12,sp=19
20538|Runed Stygian Leggings|134599|3|58|4|1|0|78|0|0|c|r_shadow=25,sp_shadow=20,sta=13
20665|Abyssal Leather Leggings|134630|3|57|4|2|0|152|0|0||crit=1
20668|Abyssal Mail Legguards|134668|3|57|4|3|0|320|0|0||crit=1
20671|Abyssal Plate Legplates|134688|3|57|4|4|0|566|0|0||crit=1
20674|Abyssal Cloth Pants|134598|3|57|4|1|0|77|0|0||scrit=1
22385|Titanic Leggings|134584|4|55|4|4|0|598|0|0|c|crit=1,hit=2,str=30
250484|Sterling Silver Leggings|134583|2|21|4|3|0|163|0|0|c|sp=4,sta=3,str=3
250536|Hard Gold Leggings|134665|2|33|4|3|0|195|0|0|c|sp=12,str=10
250544|Shining Mithril Pants|134692|2|44|4|4|0|413|0|0|c|sp=16,str=14
250591|Blessed Plate Leggings|134680|2|54|4|4|0|491|0|0|c|sp=13,sta=20,str=7
250598|Champion's Legplates|134678|4|56|4|4|0|608|0|0|c|crit=1,sp=38,str=18
250600|Martyr's Legplates|134697|4|56|4|4|0|608|0|0|c|heal=73,int=14,sp_arcane=25,sp_fire=25,sp_frost=25,sp_holy=25,sp_nature=25,sp_shadow=25,spi=18
252478|Blue Suede Pants|134646|2|51|4|2|0|127|0|0|c|agi=6,sta=16,str=14
252486|Ironfeather Leggings|134651|4|56|4|2|0|164|0|0|c|crit=1,int=18,sp=38
252560|Tooled Leather Pants|134590|2|56|4|2|0|136|0|0|c|sp=19,spi=17,sta=7
252580|Supple Scorpid Leggings|134661|2|48|4|3|0|252|0|0|c|sp=12,sta=16,str=10
252600|Charged Scorpid Leggings|134667|2|54|4|3|0|278|0|0|c|int=9,sp=20,spi=9
252603|Red Dragonscale Leggings|134661|4|56|4|3|0|344|0|0|c|heal=20,int=32,sp_arcane=20,sp_fire=20,sp_frost=20,sp_holy=20,sp_nature=20,sp_shadow=20
252606|Pristine Scorpid Leggings|367075|4|56|4|3|0|344|0|0|c|crit=1,sp=38,str=18
253999|Earthen Leggings|134589|2|30|4|1|0|41|0|0|c|heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=11
254125|Earthenweave Leggings|134586|2|53|4|1|0|66|0|0|c|heal=37,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=16
273884|Grovekeeper Trousers|7699562|4|60|4|2|1024|162|0|0|c|int=19,r_nature=9,sp=21,spi=13,sta=20
273888|Grovekeeper Kilt|7699562|4|60|4|2|1024|162|0|0|c|agi=14,int=16,r_nature=10,sta=21,str=18
273892|Grovekeeper Legguards|7699562|4|60|4|2|1024|162|0|0|c|heal=33,int=19,r_nature=9,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=16,sta=20
273896|Grovekeeper Leggings|7699562|4|60|4|2|1024|162|0|0|c|agi=15,def=7,r_nature=9,sta=22,str=19
273900|Wildstalker's Legguards|7699439|4|60|4|3|4|338|0|0|c|agi=20,crit=1,int=18,r_nature=9,sta=18
273904|Manaflare Pants|7672598|4|60|4|1|128|81|0|0|c|int=19,r_nature=9,sp=20,spi=9,sta=16
273908|Justice Leggings|7699057|4|60|4|4|2|598|0|0|c|crit=1,int=17,r_nature=9,sp=8,sta=19,str=18
273912|Justice Legplates|7699057|4|60|4|4|2|598|0|0|c|crit=1,heal=31,int=16,r_nature=9,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,spi=13,sta=19
273916|Justice Legguards|7699057|4|60|4|4|2|598|0|0|c|def=7,hit=1.2,int=21,r_nature=9,sp=11,sta=23
273920|Pants of Conviction|7699046|4|60|4|1|16|81|0|0|c|crit=1,int=18,r_nature=9,sp=15,spi=10,sta=20
273924|Leggings of Conviction|7699046|4|60|4|1|16|81|0|0|c|heal=33,int=16,r_nature=9,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=20,sta=19
273928|Grimstitch Pants|7583592|4|60|4|2|8|162|0|0|c|agi=19,hit=1.5,r_nature=9,sta=19,str=16
273932|Spiritcaller Leggings|7672673|4|60|4|3|64|338|0|0|c|crit=1,int=12,r_nature=10,sp=11,sta=19,str=18
273936|Spiritcaller Pants|7672673|4|60|4|3|64|338|0|0|c|crit=1,heal=22,int=19,r_nature=9,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=12,sta=20
273940|Demonheart Leggings|7583602|4|60|4|1|256|81|0|0|c|hit=1.1,int=19,r_nature=9,sp=20,spi=10,sta=16
273944|Legplates of Glory|7699251|4|60|4|4|1|598|0|0|c|agi=15,hit=0.9,r_nature=9,sta=23,str=22
273948|Legguards of Glory|7699251|4|60|4|4|1|598|0|0|c|def=10,parry=1,r_nature=9,sta=20,str=19
276538|Spiritcaller Kilt|7672673|4|60|4|3|64|338|0|0|c|int=19,r_nature=9,sp=27,sta=20
276996|Cloudy Skyforged Legguards|7737718|2|7|4|3|0|107|0|0|c|sta=2
277002|Cloudy Gustwoven Trousers|7731377|2|7|4|2|0|54|0|0|c|sta=2
277008|Cloudy Windraveled Pants|7734217|2|7|4|2|0|54|0|0|c|sta=2
277014|Cloudy Stormsewn Leggings|7758825|2|7|4|1|0|20|0|0|c|sta=2
277020|Azure Skyforged Legguards|7737718|2|7|4|3|0|107|0|0|c|sta=2
277026|Azure Gustwoven Trousers|7731377|2|7|4|2|0|54|0|0|c|sta=2
277032|Azure Windraveled Pants|7734217|2|7|4|2|0|54|0|0|c|sta=2
277038|Azure Stormsewn Leggings|7758825|2|7|4|1|0|20|0|0|c|sta=2
279254|Elderwild Pants|134602|4|60|4|2|0|173|0|0|c|heal=40,sp_arcane=13,sp_fire=13,sp_frost=13,sp_holy=13,sp_nature=13,sp_shadow=13,spi=24,sta=27
279265|Azerothium Legplates|134691|4|60|4|4|0|646|0|0|c|agi=18,sta=27,str=24
]==]
ns.GEAR[8] = [==[
282071|Shin Slicers|132587|2|51|4|4|0|367|0|0||agi=7,crit=1,sta=5
282631|Xorothian Footwraps|132539|2|44|4|1|0|44|0|0||int=8,sta=5
284040|Cliff Jumpers|132539|2|39|4|2|0|82|0|0||agi=12
284154|Unmovable Sabatons|132586|2|53|4|4|0|379|0|0||barmor=106,sta=14
284161|Treads of Rotting Flesh|132541|2|54|4|1|0|52|0|0||int=14,r_nature=5,sta=7
285047|Yeti Hide Stompers|132540|2|45|4|2|0|91|0|0||sta=4,str=15
285101|Rot-Fused Greaves|132535|2|40|4|3|0|171|0|0||agi=5,sta=10,str=6
286616|Matriarch's Prowlers|132538|2|47|4|2|0|94|0|0||agi=11
286987|Violet Sorcerer's Sandals|132539|3|28|4|1|0|34|0|0||int=11,sta=7
286991|Roused Nature Footwraps|132543|3|27|4|2|0|73|0|0||heal=13,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=9,sta=6
287000|Skin-Flayed Footguards|132543|3|34|4|2|0|82|0|0||agi=9,ap=13,sta=6
287007|Stretched Footpads|132539|3|39|4|1|0|44|0|0||heal=14,mp5=4,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=13
287021|Defias Enforcer's Prowlers|132539|3|48|4|2|0|105|0|0||ap=28,sta=16
287033|Furbolg Berserker's Boots|132551|3|53|4|4|0|417|0|0||exp=10,spi=9,str=18
287038|Naturopathy Footpads|132539|3|54|4|1|0|58|0|0||heal=22,hp5=18,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=17
1121|Feet of the Lynx|132592|3|19|4|2|0|63|0|0||agi=8,str=3
1446|Blackrock Boots|132535|2|14|4|3|0|113|0|0||sta=3,str=3
1560|Bluegill Sandals|132579|2|16|4|1|0|24|0|0||int=2,spi=4
1678|Black Ogre Kickers|132535|3|36|4|3|0|177|0|0||sta=14,str=6
1955|Dragonmaw Chain Boots|132535|2|22|4|3|0|130|0|0||agi=3,sta=6
2168|Foreman's Boots|132537|2|16|4|1|0|24|0|0||int=2,sta=4
2232|Dark Runner Boots|132539|2|20|4|1|0|27|0|0||spi=3,sta=5
2276|Swampwalker Boots|132543|3|32|4|2|0|79|0|0||agi=13,sta=6
2307|Fine Leather Boots|132540|2|13|4|2|0|51|0|0|c|agi=3,sta=2
2309|Embossed Leather Boots|132539|2|10|4|2|0|48|0|0|c|sp=2,sta=2
2315|Gray Leather Boots|132539|2|15|4|2|0|53|0|0|c|agi=5
2569|Linen Boots|132543|2|8|4|1|0|17|0|0|c|sta=2
2583|Woolen Boots|132543|2|14|4|1|0|22|0|0|c|int=2,sp=2,spi=2
2983|Seer's Boots|132539|2|12|4|1|0|21|0|0||int=1,sta=3
2987|Inscribed Leather Boots|132539|2|13|4|2|0|51|0|0||agi=2,sta=3
2991|Burnished Boots|132588|2|16|4|3|0|117|0|0||sta=4,str=2
3045|Lambent Scale Boots|132588|2|22|4|3|0|130|0|0||spi=3,sta=6
3057|Forest Leather Boots|132542|2|19|4|2|0|58|0|0||sta=4,str=4
3065|Bright Boots|132541|2|18|4|1|0|25|0|0||spi=2,sta=5
3076|Smoldering Boots|132543|2|18|4|1|0|25|0|0||spi=6
3302|Brackwater Boots|132537|2|10|4|3|0|99|0|0||sta=3
3307|Barbaric Cloth Boots|132539|2|10|4|1|0|19|0|0||int=2,sta=1
3469|Copper Chain Boots|132535|2|4|4|3|0|74|0|0|c|sta=1
3482|Silvered Bronze Boots|132535|2|21|4|3|0|128|0|0|c|spi=3,sta=4,str=4
3484|Green Iron Boots|132535|2|24|4|3|0|134|0|0|c|sta=7,str=3
3846|Polished Steel Boots|132535|2|32|4|3|0|151|0|0|c|sta=11
3847|Golden Scale Boots|132535|2|35|4|3|0|159|0|0|c|sta=8,str=8
4047|Mistscape Boots|132543|2|38|4|1|0|39|0|0||int=2,spi=4,sta=11
4051|Emblazoned Boots|132543|2|25|4|2|0|64|0|0||agi=3,sta=7
4055|Insignia Boots|132541|2|29|4|2|0|69|0|0||agi=8,sta=4
4073|Glimmering Mail Greaves|132584|2|26|4|3|0|138|0|0||sta=6,str=6
4076|Mail Combat Boots|132541|2|30|4|3|0|147|0|0||sta=9,str=3
4312|Soft-soled Linen Boots|132543|2|11|4|1|0|20|0|0|c|sp=2,sta=2
4313|Red Woolen Boots|132543|2|15|4|1|0|23|0|0|c|sp=4,spi=5
4320|Spidersilk Boots|132539|3|20|4|1|0|29|0|0|c|int=4,sp=7,sta=4
4321|Spider Silk Slippers|132537|2|23|4|1|0|29|0|0|c|sp=3,spi=7
4325|Boots of the Enchanter|132539|2|30|4|1|0|32|0|0|c|sp=5,spi=8
4464|Trouncing Boots|132535|2|29|4|3|0|144|0|0||agi=7,str=7
4660|Walking Boots|132540|2|15|4|1|0|23|0|0||agi=3,int=4
4788|Agile Boots|132539|2|15|4|2|0|53|0|0||agi=5
4789|Stable Boots|132537|2|13|4|2|0|51|0|0||sta=4
6201|Lithe Boots|132539|2|7|4|2|0|42|0|0||sta=2
6350|Rough Bronze Boots|132535|2|13|4|3|0|111|0|0|c|sta=3,str=2
6394|Silver-thread Boots|132539|2|22|4|1|0|28|0|0||int=5,sta=4
6406|Nightsky Boots|132539|2|29|4|1|0|32|0|0||int=4,sta=8
6412|Chief Brigadier Boots|132539|2|34|4|3|0|156|0|0||sta=8,str=8
6416|Aurora Boots|132539|2|33|4|1|0|35|0|0||spi=10,sta=3
6420|Glyphed Boots|132542|2|34|4|2|0|75|0|0||agi=10,sta=4
6423|Blackforge Greaves|132539|2|40|4|3|0|171|0|0||agi=10,str=9
6431|Imperial Leather Boots|132535|2|38|4|2|0|81|0|0||agi=11,str=5
6537|Willow Boots|132537|2|10|4|1|0|19|0|0||
6551|Soldier's Boots|132535|2|12|4|3|0|109|0|0||
6557|Bard's Boots|132539|2|11|4|2|0|49|0|0||
6562|Shimmering Boots|132539|2|16|4|1|0|24|0|0||
6573|Defender Boots|132582|2|18|4|3|0|122|0|0||
6582|Scouting Boots|132539|2|17|4|2|0|56|0|0||
6590|Battleforge Boots|132589|2|24|4|3|0|134|0|0||
6601|Dervish Boots|132537|2|23|4|2|0|62|0|0||
6612|Sage's Boots|132539|2|23|4|1|0|29|0|0||
7027|Boots of Darkness|132539|2|23|4|1|0|29|0|0|c|sp_shadow=7,sta=5
7189|Goblin Rocket Boots|133029|2|1|4|1|0|41|0|0|c|
7354|Elder's Boots|132539|2|28|4|1|0|31|0|0||
7390|Dusky Boots|132541|2|35|4|2|0|76|0|0|c|agi=11,sta=3
7391|Swift Boots|132542|2|35|4|2|0|76|0|0|c|sta=10
7409|Infiltrator Boots|132539|2|28|4|2|0|68|0|0||
7417|Phalanx Boots|132535|2|29|4|3|0|144|0|0||
7434|Twilight Boots|132539|2|32|4|1|0|34|0|0||
7444|Sentinel Boots|132592|2|32|4|2|0|72|0|0||
7458|Knight's Boots|132535|2|32|4|3|0|151|0|0||
7472|Regal Boots|132539|2|36|4|1|0|37|0|0||
7481|Ranger Boots|132542|2|37|4|2|0|79|0|0||
7490|Captain's Boots|132590|2|37|4|3|0|164|0|0||
7522|Gossamer Boots|132543|2|40|4|1|0|41|0|0||
7531|Cabalist Boots|132535|2|41|4|2|0|85|0|0||
7542|Champion's Greaves|132590|2|41|4|3|0|174|0|0||
7754|Harbinger Boots|132539|3|25|4|2|0|71|0|0||spi=3,sta=11,str=2
7916|Barbaric Iron Boots|132582|2|31|4|3|0|149|0|0|c|agi=7,str=7
7933|Heavy Mithril Boots|132582|2|42|4|4|0|312|0|0|c|barmor=70,sta=12
7936|Ornate Mithril Boots|132535|2|44|4|4|0|324|0|0|c|dodge=1
8107|Hibernal Boots|132543|2|42|4|1|0|42|0|0||int=7,sta=11
8117|Heraldic Boots|132535|2|42|4|2|0|87|0|0||agi=13,sta=4
8130|Myrmidon's Greaves|132535|2|44|4|3|0|184|0|0||agi=14,int=4
8141|Chromite Greaves|132539|2|40|4|4|0|294|0|0||sta=12,str=4
8160|Jouster's Greaves|132583|2|40|4|4|0|182|0|0||sta=8,str=8
8197|Nightscape Boots|132539|2|42|4|2|0|87|0|0|c|agi=12
8209|Tough Scorpid Boots|132539|2|42|4|3|0|178|0|0|c|agi=12,int=7
8213|Wild Leather Boots|132541|2|44|4|2|0|90|0|0|c|
8246|Imperial Red Boots|132536|2|47|4|1|0|47|0|0||agi=4,spi=15
8256|Serpentskin Boots|132535|2|47|4|2|0|94|0|0||agi=10,sta=8,str=7
8269|Ebonhold Boots|132539|2|50|4|3|0|205|0|0||spi=4,sta=16
8278|Valorous Greaves|132589|2|42|4|4|0|312|0|0||agi=4,spi=7,sta=10
8284|Arcane Boots|132539|2|52|4|1|0|51|0|0||int=4,spi=16,sta=3
8294|Traveler's Boots|132535|2|52|4|2|0|102|0|0||agi=17,spi=4
8307|Hero's Boots|132589|2|55|4|3|0|221|0|0||spi=2,sta=19
8316|Alabaster Plate Greaves|132587|2|48|4|4|0|348|0|0||sta=11,str=12
9289|Field Plate Boots|132535|2|40|4|4|0|206|0|0||
9382|Tromping Miner's Boots|132542|2|35|4|2|0|76|0|0||sta=8,str=9
9510|Caverndeep Trudgers|132535|3|27|4|3|0|154|0|0||barmor=40,sta=10,str=4
9767|Greenweave Sandals|132537|2|18|4|1|0|25|0|0||
9776|Bandit Boots|132539|2|15|4|2|0|53|0|0||
9784|Raider's Boots|132535|2|14|4|3|0|113|0|0||
9792|Ivycloth Boots|132539|2|20|4|1|0|27|0|0||
9802|Superior Boots|132537|2|21|4|2|0|60|0|0||
9810|Fortified Boots|132535|2|20|4|3|0|126|0|0||
9820|Durable Boots|132537|2|26|4|1|0|30|0|0||
9828|Scaled Leather Boots|132537|2|26|4|2|0|65|0|0||
9845|Conjurer's Shoes|132539|2|30|4|1|0|32|0|0||
9856|Archer's Boots|132542|2|31|4|2|0|71|0|0||
9864|Renegade Boots|132539|2|31|4|3|0|149|0|0||
9876|Sorcerer Slippers|132539|2|35|4|1|0|36|0|0||
9885|Huntsman's Boots|132541|2|35|4|2|0|76|0|0||
9895|Jazeraint Boots|132589|2|35|4|3|0|159|0|0||
9907|Royal Boots|132539|2|39|4|1|0|40|0|0||
9917|Tracker's Boots|132542|2|39|4|2|0|82|0|0||
9926|Brigade Boots|132589|2|38|4|3|0|166|0|0||
9936|Abjurer's Boots|132543|2|44|4|1|0|44|0|0||
9948|Chieftain's Boots|132535|2|44|4|2|0|90|0|0||
9962|Warmonger's Greaves|132589|2|43|4|3|0|181|0|0||
9973|Embossed Plate Boots|132588|2|40|4|4|0|233|0|0||
10026|Black Mageweave Boots|132539|2|41|4|1|0|41|0|0|c|int=7,sp=11
10031|Shadoweave Boots|132539|2|43|4|1|0|43|0|0|c|sp_shadow=14,spi=10
10039|Stormcloth Boots|132539|2|45|4|1|0|45|0|0|c|heal=24,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=24,sp_shadow=8,sta=10
10044|Cindercloth Boots|132539|2|44|4|1|0|44|0|0|c|sp_fire=21
10058|Duskwoven Sandals|132543|2|45|4|1|0|45|0|0||
10068|Righteous Boots|132535|2|46|4|2|0|93|0|0||
10082|Lord's Boots|132587|2|46|4|3|0|191|0|0||
10089|Gothic Sabatons|132542|2|40|4|4|0|300|0|0||
10095|Councillor's Boots|132543|2|51|4|1|0|50|0|0||
10106|Wanderer's Boots|132541|2|51|4|2|0|100|0|0||
10119|Ornate Greaves|132586|2|52|4|3|0|211|0|0||
10131|Revenant Boots|132583|2|45|4|4|0|330|0|0||
10137|High Councillor's Boots|132542|2|56|4|1|0|54|0|0||
10146|Mighty Boots|132541|2|56|4|2|0|107|0|0||
10155|Mercurial Greaves|132536|2|56|4|3|0|225|0|0||
10167|Templar Boots|132584|2|50|4|4|0|361|0|0||
10179|Mystical Boots|132543|2|49|4|1|0|48|0|0||
10183|Swashbuckler's Boots|132542|2|49|4|2|0|97|0|0||
10192|Crusader's Boots|132588|2|48|4|3|0|198|0|0||
10201|Overlord's Greaves|132535|2|43|4|4|0|318|0|0||
10211|Elegant Boots|132536|2|54|4|1|0|52|0|0||
10222|Nightshade Boots|132535|2|54|4|2|0|105|0|0||
10234|Engraved Boots|132589|2|53|4|3|0|215|0|0||
10238|Heavy Lamellar Boots|132535|2|47|4|4|0|342|0|0||
10247|Master's Boots|132539|2|58|4|1|0|56|0|0||
10257|Adventurer's Boots|132541|2|57|4|2|0|109|0|0||
10270|Masterwork Boots|132584|2|58|4|3|0|231|0|0||
10276|Emerald Sabatons|132535|2|51|4|4|0|367|0|0||
10332|Scarlet Boots|132536|3|30|4|3|0|161|0|0||agi=5,sta=12
10371|Imbued Plate Greaves|132586|2|53|4|4|0|379|0|0||spi=12,str=13
10376|Commander's Boots|132589|2|55|4|4|0|392|0|0||
10385|Hyperion Greaves|132589|2|57|4|4|0|404|0|0||
10409|Banded Boots|132535|2|27|4|3|0|140|0|0||
10578|Thoughtcast Boots|132535|3|33|4|1|0|38|0|0||heal=13,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=13,sta=3
10582|Briar Tredders|132542|3|31|4|2|0|78|0|0||agi=5,int=9,spi=8
10629|Mistwalker Boots|132539|3|45|4|1|0|49|0|0||sp=9,spi=18
10724|Gnomish Rocket Boots|132536|2|1|4|1|0|41|0|0|c|
12409|Thorium Boots|132589|2|51|4|4|0|367|0|0|c|r_arcane=7,r_fire=7,r_frost=7,r_nature=7,r_shadow=7
12419|Radiant Boots|132584|2|53|4|3|0|215|0|0|c|r_frost=15,r_shadow=15,sta=9
12426|Imperial Plate Boots|132582|2|54|4|4|0|386|0|0|c|sta=12,str=13
12555|Battlechaser's Greaves|132587|3|50|4|4|0|397|0|0||agi=13,sta=8,str=14
12611|Runic Plate Boots|132582|2|55|4|4|0|392|0|0|c|r_fire=10,r_nature=10,sta=14
12982|Silver-linked Footguards|132535|3|16|4|3|0|129|0|0||sta=7,str=3
13068|Obsidian Greaves|132590|3|40|4|4|0|257|0|0||agi=6,sta=10,str=10
13070|Sapphiron's Scale Boots|132586|3|53|4|4|0|417|0|0||agi=9,sta=14,str=14
13099|Moccasins of the White Hare|132539|3|24|4|1|0|32|0|0||agi=3,spi=8
13100|Furen's Boots|132537|3|39|4|1|0|44|0|0||int=7,spi=16
13101|Wolfrunner Shoes|132539|3|54|4|1|0|58|0|0||int=11,sp=13,spi=11,sta=11
13111|Sandals of the Insurgent|132579|3|49|4|2|0|107|0|0||int=8,spi=20
13124|Ravasaur Scale Boots|132535|3|30|4|3|0|161|0|0||spi=5,sta=11,str=3
13125|Elven Chain Boots|132535|3|45|4|3|0|206|0|0||agi=18,spi=7,sta=3
13260|Wind Dancer Boots|132535|3|56|4|3|0|247|0|0||agi=12,dodge=1,spi=16
13864|Runecloth Boots|132539|2|51|4|1|0|50|0|0|c|sp=11,spi=14
14108|Felcloth Boots|132539|2|52|4|1|0|51|0|0|c|sp_fire=17,spi=12
14114|Aboriginal Footwraps|132592|2|11|4|1|0|20|0|0||
14129|Ritual Sandals|132537|2|15|4|1|0|23|0|0||
14159|Pagan Shoes|132539|2|17|4|1|0|25|0|0||
14174|Buccaneer's Boots|132539|2|14|4|1|0|22|0|0||
14176|Watcher's Boots|132539|2|21|4|1|0|27|0|0||
14195|Raincaller Boots|132539|2|24|4|1|0|29|0|0||
14196|Thistlefur Sandals|132538|2|27|4|1|0|31|0|0||
14214|Vital Boots|132539|2|29|4|1|0|32|0|0||
14218|Geomancer's Boots|132541|2|32|4|1|0|34|0|0||
14236|Embersilk Boots|132542|2|33|4|1|0|35|0|0||
14238|Darkmist Boots|132541|2|36|4|1|0|37|0|0||
14250|Lunar Slippers|132541|2|37|4|1|0|38|0|0||
14259|Bloodwoven Boots|132542|2|41|4|1|0|41|0|0||
14269|Gaea's Slippers|132541|2|42|4|1|0|42|0|0||
14285|Opulent Boots|132541|2|45|4|1|0|45|0|0||
14290|Arachnidian Footpads|132539|2|46|4|1|0|46|0|0||
14299|Bonecaster's Boots|132541|2|49|4|1|0|48|0|0||
14310|Celestial Slippers|132539|2|53|4|1|0|52|0|0||
14319|Resplendent Boots|132542|2|54|4|1|0|52|0|0||
14329|Eternal Boots|132541|2|57|4|1|0|55|0|0||
14364|Mystic's Slippers|132539|2|13|4|1|0|22|0|0||int=2,sta=2
14374|Sanguine Sandals|132540|2|19|4|1|0|26|0|0||int=4,sta=4
14399|Resilient Boots|132539|2|26|4|1|0|30|0|0||agi=2,spi=8
14408|Stonecloth Boots|132539|2|30|4|1|0|32|0|0||spi=8,sta=5
14418|Silksand Boots|132542|2|34|4|1|0|35|0|0||spi=11,sta=3
14428|Windchaser Footpads|132542|2|39|4|1|0|40|0|0||agi=3,spi=12,sta=2
14438|Venomshroud Boots|132543|2|43|4|1|0|43|0|0||int=5,sta=13
14447|Highborne Footpads|132541|2|48|4|1|0|47|0|0||agi=4,int=12,sta=9
14458|Elunarian Boots|132542|2|55|4|1|0|53|0|0||int=6,spi=17
14549|Boots of Avoidance|132586|4|40|4|4|0|360|0|0||dodge=1.5,sta=11,str=6
14560|Prospector's Boots|132539|2|14|4|2|0|52|0|0||spi=3,sta=2
14568|Bristlebark Boots|132542|2|18|4|2|0|57|0|0||agi=5,sta=3
14579|Dokebi Boots|132543|2|26|4|2|0|65|0|0||spi=4,sta=7
14589|Hawkeye's Shoes|132541|2|32|4|2|0|72|0|0||agi=10,sta=3
14599|Warden's Footpads|132542|2|37|4|2|0|79|0|0||int=7,spi=9,str=3
14653|Scorpashi Slippers|132535|2|41|4|2|0|85|0|0||agi=13,sta=3
14662|Keeper's Hooves|132535|2|46|4|2|0|93|0|0||agi=12,sta=6,str=3
14671|Pridelord Boots|132535|2|51|4|2|0|100|0|0||spi=7,sta=14,str=4
14681|Indomitable Boots|132535|2|57|4|2|0|109|0|0||agi=16,spi=5,sta=6
14722|War Paint Anklewraps|132540|2|12|4|3|0|109|0|0||sta=2,str=2
14742|Hulking Boots|132541|2|19|4|3|0|124|0|0||sta=4,str=4
14756|Slayer's Slippers|132535|2|24|4|3|0|134|0|0||spi=4,str=6
14762|Enduring Boots|132539|2|32|4|3|0|151|0|0||spi=1,sta=8,str=4
14769|Ravager's Sandals|132579|2|37|4|3|0|164|0|0||spi=4,sta=10,str=4
14784|Khan's Greaves|132535|2|41|4|3|0|174|0|0||int=5,sta=12
14794|Protector Ankleguards|132543|2|45|4|3|0|188|0|0||int=8,spi=8,sta=8
14799|Bloodlust Boots|132535|2|53|4|3|0|215|0|0||spi=14,sta=9,str=4
14809|Warstrike Sabatons|132541|2|57|4|3|0|228|0|0||agi=6,spi=4,sta=16
14828|Symbolic Greaves|132539|2|40|4|4|0|233|0|0||spi=4,sta=6,str=9
14839|Tyrant's Greaves|132587|2|40|4|4|0|294|0|0||agi=4,sta=8,str=8
14848|Sunscale Sabatons|132541|2|45|4|4|0|330|0|0||agi=3,spi=5,sta=14
14857|Vanguard Sabatons|132586|2|49|4|4|0|354|0|0||agi=3,sta=13,str=8
14865|Warleader's Greaves|132539|2|55|4|4|0|392|0|0||spi=8,sta=16
14896|Saltstone Sabatons|132589|2|40|4|4|0|182|0|0||
14911|Brutish Boots|132587|2|41|4|4|0|306|0|0||
14913|Jade Greaves|132586|2|44|4|4|0|324|0|0||
14922|Lofty Sabatons|132592|2|48|4|4|0|348|0|0||
14932|Heroic Greaves|132587|2|53|4|4|0|379|0|0||
14940|Warbringer's Sabatons|132590|2|40|4|4|0|262|0|0||
14951|Bloodforged Sabatons|132536|2|42|4|4|0|312|0|0||
14957|High Chief's Sabatons|132539|2|46|4|4|0|336|0|0||
14972|Glorious Sabatons|132584|2|51|4|4|0|367|0|0||
14978|Exalted Sabatons|132592|2|58|4|4|0|410|0|0||
15012|Lupine Slippers|132539|2|11|4|2|0|49|0|0||
15071|Frostsaber Boots|132539|2|50|4|2|0|99|0|0|c|r_fire=12,r_shadow=12,sta=9
15073|Chimeric Boots|132541|2|50|4|2|0|99|0|0|c|r_arcane=12,r_nature=12,sta=9
15111|Rigid Moccasins|132537|2|16|4|2|0|54|0|0||
15121|Robust Boots|132537|2|23|4|2|0|62|0|0||
15131|Cutthroat's Boots|132539|2|27|4|2|0|67|0|0||
15142|Ghostwalker Boots|132592|2|30|4|2|0|70|0|0||
15152|Nocturnal Shoes|132542|2|36|4|2|0|77|0|0||
15162|Imposing Boots|132536|2|40|4|2|0|84|0|0||
15171|Potent Boots|132535|2|45|4|2|0|91|0|0||
15181|Praetorian Boots|132588|2|50|4|2|0|99|0|0||
15189|Grand Boots|132541|2|55|4|2|0|106|0|0||
15305|Feral Shoes|132539|2|13|4|2|0|51|0|0||
15330|Wrangler's Boots|132539|2|20|4|2|0|59|0|0||
15341|Pathfinder Footpads|132539|2|25|4|2|0|64|0|0||
15350|Headhunter's Slippers|132539|2|29|4|2|0|69|0|0||
15362|Trickster's Boots|132541|2|34|4|2|0|75|0|0||
15370|Wolf Rider's Boots|132542|2|39|4|2|0|82|0|0||
15379|Rageclaw Boots|132535|2|43|4|2|0|88|0|0||
15389|Jadefire Sabatons|132542|2|48|4|2|0|96|0|0||
15426|Peerless Boots|132542|2|53|4|2|0|103|0|0||
15435|Supreme Shoes|132589|2|58|4|2|0|110|0|0||
15489|Bloodspattered Sabatons|132537|2|11|4|3|0|104|0|0||
15498|Outrunner's Slippers|132539|2|15|4|3|0|115|0|0||
15506|Grunt's AnkleWraps|132542|2|16|4|3|0|117|0|0||
15516|Spiked Chain Slippers|132579|2|22|4|3|0|130|0|0||
15525|Sentry's Slippers|132589|2|23|4|3|0|132|0|0||
15534|Wicked Chain Boots|132541|2|26|4|3|0|138|0|0||
15544|Thick Scale Sabatons|132539|2|27|4|3|0|140|0|0||
15555|Pillager's Boots|132592|2|28|4|3|0|142|0|0||
15565|Marauder's Boots|132535|2|33|4|3|0|153|0|0||
15576|Sparkleshell Sabatons|132584|2|34|4|3|0|156|0|0||
15589|Steadfast Stompers|132535|2|36|4|3|0|161|0|0||
15599|Ancient Greaves|132585|2|39|4|3|0|168|0|0||
15614|Bonelink Sabatons|132590|2|40|4|3|0|171|0|0||
15626|Gryphon Mail Greaves|132542|2|42|4|3|0|178|0|0||
15630|Formidable Sabatons|132587|2|44|4|3|0|184|0|0||
15642|Ironhide Greaves|132536|2|47|4|3|0|195|0|0||
15658|Impenetrable Sabatons|132589|2|54|4|3|0|218|0|0||
15674|Magnificent Greaves|132536|2|55|4|3|0|221|0|0||
15678|Triumphant Sabatons|132584|2|58|4|3|0|231|0|0||
15694|Merciless Greaves|132589|2|49|4|3|0|201|0|0||
15802|Mooncloth Boots|132539|3|51|4|1|0|55|0|0|c|heal=24,int=14,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=13
16982|Corehound Boots|132541|4|54|4|2|0|126|0|0|c|agi=13,r_fire=24,sta=10
16984|Black Dragonscale Boots|132590|4|56|4|3|0|270|0|0|c|ap=28,r_fire=24,sta=10
18295|Phasing Boots|132540|3|50|4|1|0|54|0|0||int=6,sta=6
18506|Mongoose Boots|132542|3|57|4|2|0|120|0|0|c|agi=23,sta=9
18612|Bloody Chain Boots|132535|2|5|4|3|0|74|0|0||sta=1
18697|Coldstone Slippers|132579|3|50|4|1|0|54|0|0||int=14,mp5=4,sp_frost=11,sta=9
19048|Heavy Timbermaw Boots|132553|3|56|4|3|0|247|0|0|c|ap=20,sta=21
19052|Dawn Treaders|132565|3|53|4|2|0|114|0|0|c|agi=14,sta=18,str=9
19056|Argent Boots|132560|3|53|4|1|0|57|0|0|c|r_shadow=4,sp=8,sta=21
19684|Bloodvine Boots|132559|3|60|4|1|0|63|0|0|c|hit=1,int=16,sp=19
20039|Dark Iron Boots|132551|4|60|4|4|0|544|0|0|c|barmor=120,r_fire=28
20537|Runed Stygian Boots|132539|3|58|4|1|0|61|0|0|c|r_shadow=20,sp_shadow=14,sta=8
20652|Abyssal Cloth Slippers|132567|2|55|4|1|0|53|0|0||
20656|Abyssal Mail Sabatons|132552|2|55|4|3|0|221|0|0||
20658|Abyssal Leather Boots|132541|2|55|4|2|0|106|0|0||
20662|Abyssal Plate Greaves|132586|2|55|4|4|0|392|0|0||
22760|Bramblewood Boots|132561|3|60|4|2|0|132|0|0|c|r_nature=25,sta=12
250483|Sterling Silver Boots|132535|2|20|4|3|0|126|0|0|c|sp=4,sta=3,str=3
250534|Hard Gold Boots|132546|2|30|4|3|0|147|0|0|c|sp=7,str=7
250542|Shining Mithril Boots|132583|2|40|4|4|0|300|0|0|c|sp=12,str=9
250587|Blessed Plate Boots|132584|2|47|4|4|0|342|0|0|c|sp=6,sta=7,str=13
252449|Hillman's Leather Boots|346946|2|22|4|2|0|61|0|0|c|sp=6,sta=4
252467|Blue Suede Shoes|360286|2|47|4|2|0|94|0|0|c|agi=5,sta=11,str=10
252479|Wicked Leather Boots|132548|2|52|4|2|0|102|0|0|c|agi=12,sta=12
252545|Tooled Leather Boots|132549|2|48|4|2|0|96|0|0|c|int=5,sp=8,spi=8
252574|Supple Scorpid Boots|132550|2|46|4|3|0|191|0|0|c|sp=8,sta=10,str=8
252594|Heavy Scorpid Boots|132578|2|51|4|3|0|208|0|0|c|agi=10,sta=9
252601|Supple Scorpid Sabatons|132547|2|56|4|3|0|225|0|0|c|sp=15,sta=7,str=7
252602|Charged Scorpid Boots|132549|2|56|4|3|0|225|0|0|c|int=9,sp=14,spi=9
254013|Earthen Silk Slippers|307700|2|31|4|1|0|33|0|0|c|heal=17,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=7
254093|Earthenweave Boots|132541|2|49|4|1|0|48|0|0|c|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=11
254129|Ghostweave Boots|132574|2|55|4|1|0|53|0|0|c|sp=16,spi=13
273887|Grovekeeper Stompers|7699542|4|60|4|2|1024|127|0|0|c|hit=0.9,int=12,r_nature=7,sp=13,spi=11,sta=14
273891|Grovekeeper Sandals|7699542|4|60|4|2|1024|127|0|0|c|agi=18,int=7,r_nature=7,sta=14,str=11
273895|Grovekeeper Boots|7699542|4|60|4|2|1024|127|0|0|c|heal=24,int=21,r_nature=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=14
273899|Grovekeeper Treads|7699542|4|60|4|2|1024|127|0|0|c|def=7,hit=0.7,r_nature=7,sta=18,str=15
273903|Wildstalker's Greaves|7699433|4|60|4|3|4|266|0|0|c|agi=15,hit=0.9,int=10,r_nature=7,spi=12,sta=11
273907|Manaflare Boots|7672592|4|60|4|1|128|64|0|0|c|int=11,r_nature=7,sp=25,sta=14
273911|Justice Greaves|7699051|4|60|4|4|2|470|0|0|c|crit=1,int=9,sp=11,sta=10,str=14
273915|Justice Treads|7699051|4|60|4|4|2|470|0|0|c|crit=1,heal=18,int=11,mp5=5,r_nature=7,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,sta=13
273919|Justice Sabatons|7699051|4|60|4|4|2|470|0|0|c|def=5,exp=7,int=13,r_nature=7,sp=11,sta=19
273923|Treads of Conviction|7699041|4|60|4|1|16|64|0|0|c|hit=0.9,int=12,r_nature=7,sp=13,spi=11,sta=14
273927|Boots of Conviction|7699041|4|60|4|1|16|64|0|0|c|heal=24,int=21,r_nature=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=14
273931|Grimstitch Boots|7583587|4|60|4|2|8|127|0|0|c|agi=21,hit=1.1,r_nature=7,sta=14
273935|Spiritcaller Treads|7672667|4|60|4|3|64|266|0|0|c|crit=1,int=9,r_nature=7,sp=13,sta=10,str=13
273939|Spiritcaller Greaves|7672667|4|60|4|3|64|266|0|0|c|heal=34,int=12,r_nature=7,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,spi=11,sta=14
273943|Demonheart Boots|7583596|4|60|4|1|256|64|0|0|c|int=15,r_nature=7,sp=17,sta=19
273947|Greaves of Glory|7699245|4|60|4|4|1|470|0|0|c|crit=1,r_nature=7,sta=13,str=21
273951|Sabatons of Glory|7699245|4|60|4|4|1|470|0|0|c|def=8,exp=7,r_nature=7,sta=20,str=13
274490|Centaur Hoofwarmers|132539|2|35|4|2|0|76|0|0|c|agi=4,sta=10
275606|Venomspew Footpads|132561|3|53|4|1|0|57|0|0|c|r_nature=8,sp=22,spi=8
275609|Swarmtender's Footpads|132558|3|53|4|1|0|57|0|0|c|heal=43,r_nature=4,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,sta=10
275612|Bileblister Boots|132540|3|53|4|2|0|114|0|0|c|r_nature=8,sp=22,spi=8
275615|Hivethrasher's Boots|132541|3|53|4|2|0|114|0|0|c|agi=19,r_nature=4,sta=10
275618|Scalegut Treaders|132554|3|53|4|3|0|236|0|0|c|agi=8,ap=38,r_nature=8
275621|Broodwatcher's Treaders|132555|3|53|4|3|0|236|0|0|c|heal=43,r_nature=4,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,sta=10
275624|Goregasher Stompers|132589|3|53|4|4|0|417|0|0|c|ap=38,r_nature=8,sta=8
275627|Clutchlord's Stompers|132588|3|53|4|4|0|417|0|0|c|r_nature=4,sta=10,str=19
276541|Spiritcaller Boots|7672667|4|60|4|3|64|266|0|0|c|int=11,r_nature=7,sp=25,sta=14
276997|Cloudy Skyforged Greaves|7737712|2|6|4|3|0|79|0|0|c|agi=1
277003|Cloudy Gustwoven Boots|7731371|2|6|4|2|0|40|0|0|c|agi=1
277009|Cloudy Windraveled Footwraps|7734169|2|6|4|2|0|40|0|0|c|spi=1
277015|Cloudy Stormsewn Shoes|7758819|2|6|4|1|0|14|0|0|c|spi=1
277021|Azure Skyforged Greaves|7737712|2|6|4|3|0|79|0|0|c|agi=1
277027|Azure Gustwoven Boots|7731371|2|6|4|2|0|40|0|0|c|agi=1
277033|Azure Windraveled Footwraps|7734169|2|6|4|2|0|40|0|0|c|spi=1
277039|Azure Stormsewn Shoes|7758819|2|6|4|1|0|14|0|0|c|spi=1
277672|Rough Copper Chain Boots|132535|2|4|4|3|0|74|0|0|c|str=1
279263|Depleted Thorium Sabatons|132583|4|60|4|4|0|507|0|0|c|sp_arcane=21,sp_fire=21,sp_frost=21,sp_holy=21,sp_nature=21,sp_shadow=21,sta=21,str=14
279268|Rime-encrusted Boots|132576|4|60|4|1|0|69|0|0|c|sp_frost=20,spi=18,sta=21
]==]
ns.GEAR[9] = [==[
18709|Arena Wristguards|132609|3|45|4|1|0|31|0|0||crit=1,spi=6
18710|Arena Bracers|132607|3|45|4|2|0|64|0|0||agi=6,sta=14
18711|Arena Bands|132602|3|45|4|3|0|131|0|0||ap=28,sta=6
18712|Arena Vambraces|132618|3|45|4|4|0|231|0|0||barmor=140,sta=6
282048|Ragged Dark Iron Cuffs|132603|2|54|4|2|0|67|0|0||agi=9,r_fire=5,sta=7
282556|Groundshaker's Bindings|132612|2|42|4|4|0|199|0|0||sta=2,str=10
284104|Cultist's Cuffs|132606|2|53|4|1|0|33|0|0||sp=12,spi=8
286570|Silithid Flesh Bindings|132603|2|47|4|2|0|60|0|0||sta=8,str=8
286981|Death Bindings|132605|3|16|4|3|0|82|0|0||spi=2,str=5
286985|Thicket Bindings|132611|3|26|4|2|0|46|0|0||hit=0.5,sta=8
286998|Deep Flora Bindings|132605|3|34|4|1|0|25|0|0||heal=20,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,sta=4
287023|Iron-Wrought Cuffs|132615|3|48|4|4|0|244|0|0||def=8,spi=7,sta=8
287028|Tormented Cuffs|132612|3|53|4|1|0|36|0|0||hp5=14,sp=9,sta=13
287030|Blackmaw Bindings|132609|3|54|4|3|0|153|0|0||agi=14,sp=10,spi=6
287039|Tattered Explorer's Cuffs|132615|3|55|4|2|0|74|0|0||heal=15,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=13,str=8
287041|Time-Forgotten Bindings|132606|3|55|4|3|0|155|0|0||hit=1,spi=5,sta=13
763|Ice-covered Bracers|132607|2|7|4|2|0|27|0|0||agi=1
897|Madwolf Bracers|132604|2|24|4|2|0|40|0|0||agi=5,sta=2
1351|Fingerbone Bracers|132615|2|23|4|1|0|18|0|0||int=5,sta=2
1974|Mindthrust Bracers|132606|3|17|4|1|0|17|0|0||int=5,mp5=3,sta=1
2017|Glowing Leather Bracers|132602|2|23|4|2|0|40|0|0||agi=2,sta=5
2854|Runed Copper Bracers|132602|2|14|4|3|0|72|0|0|c|sta=2,str=2
2867|Rough Bronze Bracers|132604|2|18|4|3|0|77|0|0|c|sta=4
2868|Patterned Bronze Bracers|132606|2|20|4|3|0|80|0|0|c|str=5
3202|Forest Leather Bracers|132605|2|19|4|2|0|37|0|0||agi=5
3204|Deepwood Bracers|132605|2|21|4|2|0|38|0|0||spi=1,sta=5
3205|Inscribed Leather Bracers|132606|2|12|4|2|0|32|0|0||int=3
3211|Burnished Bracers|132600|2|14|4|3|0|72|0|0||sta=2,str=2
3212|Lambent Scale Bracers|132600|2|21|4|3|0|81|0|0||sta=4,str=2
3224|Silver-lined Bracers|132607|2|7|4|1|0|10|0|0||sta=1
3323|Ghostly Bracers|132606|2|5|4|1|0|8|0|0||int=1
3645|Seer's Cuffs|132606|2|12|4|1|0|13|0|0||int=1,spi=2
3647|Bright Bracers|132601|2|18|4|1|0|16|0|0||int=4
3835|Green Iron Bracers|132605|2|28|4|3|0|91|0|0|c|sta=5,str=4
4036|Silver-thread Cuffs|132606|2|22|4|1|0|18|0|0||int=5,sta=2
4043|Aurora Bracers|132606|2|33|4|1|0|22|0|0||int=8,sta=2
4045|Mistscape Bracers|132608|2|37|4|1|0|24|0|0||int=8,sta=3
4049|Emblazoned Bracers|132612|2|23|4|2|0|40|0|0||int=2,sta=5
4059|Glyphed Bracers|132608|2|32|4|2|0|46|0|0||agi=6,sta=4
4061|Imperial Leather Bracers|132602|2|37|4|2|0|50|0|0||agi=8,sta=4
4259|Green Leather Bracers|132611|2|31|4|2|0|45|0|0|c|agi=6,int=5
4260|Guardian Leather Bracers|132609|2|34|4|2|0|48|0|0|c|int=6,sp=6
4308|Green Linen Bracers|132611|2|7|4|1|0|10|0|0|c|spi=1
4438|Pugilist Bracers|132602|3|25|4|3|0|95|0|0||sta=3,str=8
4794|Wolf Bracers|132603|2|20|4|2|0|37|0|0||agi=4,sta=2
4795|Bear Bracers|132606|2|20|4|2|0|37|0|0||sta=5
4796|Owl Bracers|132603|2|20|4|2|0|37|0|0||int=5
5783|Murloc Scale Bracers|132604|2|33|4|2|0|47|0|0|c|sta=6,str=5
6040|Golden Scale Bracers|132609|2|32|4|3|0|96|0|0|c|sta=5,str=6
6198|Jurassic Wristguards|132600|2|28|4|2|0|43|0|0||agi=6,str=2
6387|Glimmering Mail Bracers|132618|2|24|4|3|0|85|0|0||agi=2,sta=5
6403|Mail Combat Armguards|132603|2|28|4|3|0|91|0|0||agi=2,sta=6
6407|Nightsky Wristbands|132606|2|28|4|1|0|20|0|0||int=6,spi=3
6410|Insignia Bracers|132603|2|28|4|2|0|43|0|0||agi=6,sta=2
6413|Chief Brigadier Bracers|132617|2|32|4|3|0|96|0|0||sta=7,str=3
6426|Blackforge Bracers|132606|2|38|4|3|0|106|0|0||spi=3,sta=8
6543|Willow Bracers|132611|2|10|4|1|0|12|0|0||
6550|Soldier's Wristguards|132611|2|10|4|3|0|63|0|0||
6556|Bard's Bracers|132604|2|10|4|2|0|30|0|0||
6563|Shimmering Bracers|132611|2|15|4|1|0|15|0|0||
6574|Defender Bracers|132613|2|17|4|3|0|76|0|0||
6583|Scouting Bracers|132606|2|16|4|2|0|35|0|0||
6591|Battleforge Wristguards|132609|2|22|4|3|0|83|0|0||
6602|Dervish Bracers|132611|2|22|4|2|0|39|0|0||
6613|Sage's Bracers|132610|2|23|4|1|0|18|0|0||
7281|Light Leather Bracers|132603|2|9|4|2|0|30|0|0|c|agi=1,str=1
7355|Elder's Bracers|132612|2|26|4|1|0|19|0|0||
7378|Dusky Bracers|132606|2|32|4|2|0|46|0|0|c|agi=8
7386|Green Whelp Bracers|132605|2|33|4|2|0|47|0|0|c|int=8,sp_nature=9
7410|Infiltrator Bracers|132606|2|26|4|2|0|42|0|0||
7416|Phalanx Bracers|132613|2|26|4|3|0|88|0|0||
7437|Twilight Cuffs|132608|2|31|4|1|0|21|0|0||
7447|Sentinel Bracers|132607|2|31|4|2|0|45|0|0||
7461|Knight's Bracers|132606|2|31|4|3|0|95|0|0||
7475|Regal Cuffs|132608|2|36|4|1|0|24|0|0||
7484|Ranger Wristguards|132608|2|36|4|2|0|49|0|0||
7493|Captain's Bracers|132611|2|35|4|3|0|101|0|0||
7525|Gossamer Bracers|132608|2|40|4|1|0|26|0|0||
7534|Cabalist Bracers|132615|2|40|4|2|0|53|0|0||
7545|Champion's Bracers|132615|2|40|4|3|0|109|0|0||
7924|Mithril Plate Bracers|132606|2|40|4|3|0|106|0|0|c|spi=7,sta=6
8108|Hibernal Bracers|132605|2|42|4|1|0|27|0|0||int=10,sta=3
8118|Heraldic Bracers|132602|2|41|4|2|0|54|0|0||agi=8,sta=5
8125|Myrmidon's Bracers|132602|2|43|4|3|0|115|0|0||agi=5,int=5,spi=5
8137|Chromite Bracers|132613|2|40|4|4|0|167|0|0||agi=4,sta=8
8156|Jouster's Wristguards|132606|2|40|4|4|0|116|0|0||agi=2,sta=8
8198|Turtle Scale Bracers|132605|2|37|4|3|0|104|0|0|c|int=5,sp=6,sta=5
8205|Tough Scorpid Bracers|132608|2|39|4|3|0|107|0|0|c|agi=7,int=6
8247|Imperial Red Bracers|132612|2|46|4|1|0|29|0|0||int=11,sta=3
8257|Serpentskin Bracers|132602|2|45|4|2|0|58|0|0||agi=3,int=2,sta=11
8264|Ebonhold Wristguards|132602|2|47|4|3|0|124|0|0||int=3,sta=11
8273|Valorous Wristguards|132615|2|41|4|4|0|195|0|0||sta=4,str=9
8285|Arcane Bands|132608|2|51|4|1|0|32|0|0||int=11,sta=6
8295|Traveler's Bracers|132602|2|51|4|2|0|64|0|0||agi=11,sta=6
8302|Hero's Bracers|132616|2|53|4|3|0|137|0|0||agi=4,int=12
8311|Alabaster Plate Vambraces|132615|2|48|4|4|0|222|0|0||agi=2,sta=12,str=3
9285|Field Plate Vambraces|132616|2|40|4|4|0|131|0|0||
9428|Unearthed Bands|132605|3|30|4|2|0|49|0|0||ap=8
9432|Skullplate Bracers|132613|3|40|4|4|0|163|0|0||spi=5,sta=9,str=5
9433|Forgotten Wraps|132611|3|41|4|1|0|29|0|0||agi=3,int=12,sta=4
9768|Greenweave Bracers|132611|2|16|4|1|0|15|0|0||
9777|Bandit Bracers|132604|2|14|4|2|0|33|0|0||
9785|Raider's Bracers|132612|2|12|4|3|0|69|0|0||
9793|Ivycloth Bracelets|132611|2|20|4|1|0|17|0|0||
9803|Superior Bracers|132601|2|21|4|2|0|38|0|0||
9811|Fortified Bracers|132602|2|19|4|3|0|79|0|0||
9821|Durable Bracers|132610|2|25|4|1|0|19|0|0||
9829|Scaled Leather Bracers|132602|2|24|4|2|0|40|0|0||
9837|Banded Bracers|132602|2|25|4|3|0|87|0|0||
9846|Conjurer's Bracers|132612|2|30|4|1|0|20|0|0||
9857|Archer's Bracers|132611|2|29|4|2|0|44|0|0||
9865|Renegade Bracers|132606|2|29|4|3|0|92|0|0||
9879|Sorcerer Bracelets|132608|2|34|4|1|0|23|0|0||
9886|Huntsman's Bands|132605|2|34|4|2|0|48|0|0||
9896|Jazeraint Bracers|132616|2|34|4|3|0|99|0|0||
9909|Royal Bands|132608|2|38|4|1|0|25|0|0||
9925|Tracker's Wristguards|132608|2|39|4|2|0|52|0|0||
9927|Brigade Bracers|132612|2|37|4|3|0|104|0|0||
9937|Abjurer's Bands|132610|2|43|4|1|0|27|0|0||
9949|Chieftain's Bracers|132615|2|43|4|2|0|56|0|0||
9956|Warmonger's Bracers|132600|2|41|4|3|0|111|0|0||
9972|Embossed Plate Bracers|132602|2|40|4|4|0|148|0|0||
10059|Duskwoven Bracers|132606|2|45|4|1|0|29|0|0||
10069|Righteous Bracers|132613|2|44|4|2|0|57|0|0||
10076|Lord's Armguards|132613|2|44|4|3|0|117|0|0||
10094|Gothic Plate Vambraces|132607|2|40|4|4|0|191|0|0||
10096|Councillor's Cuffs|132611|2|49|4|1|0|31|0|0||
10107|Wanderer's Bracers|132604|2|49|4|2|0|62|0|0||
10126|Ornate Bracers|132613|2|49|4|3|0|128|0|0||
10127|Revenant Bracers|132615|2|44|4|4|0|206|0|0||
10136|High Councillor's Bracers|132604|2|55|4|1|0|34|0|0||
10147|Mighty Armsplints|132617|2|55|4|2|0|67|0|0||
10156|Mercurial Bracers|132617|2|55|4|3|0|141|0|0||
10171|Templar Bracers|132613|2|49|4|4|0|225|0|0||
10173|Mystical Bracers|132609|2|48|4|1|0|30|0|0||
10184|Swashbuckler's Bracers|132602|2|47|4|2|0|60|0|0||
10191|Crusader's Armguards|132613|2|46|4|3|0|122|0|0||
10202|Overlord's Vambraces|132602|2|43|4|4|0|202|0|0||
10213|Elegant Bracers|132612|2|53|4|1|0|33|0|0||
10223|Nightshade Armguards|132615|2|53|4|2|0|66|0|0||
10229|Engraved Bracers|132602|2|51|4|3|0|132|0|0||
10239|Heavy Lamellar Vambraces|132602|2|46|4|4|0|214|0|0||
10248|Master's Bracers|132606|2|57|4|1|0|35|0|0||
10256|Adventurer's Bracers|132612|2|56|4|2|0|68|0|0||
10265|Masterwork Bracers|132602|2|57|4|3|0|145|0|0||
10282|Emerald Vambraces|132602|2|51|4|4|0|234|0|0||
10333|Scarlet Wristguards|132602|3|31|4|3|0|104|0|0||sta=11
10375|Imbued Plate Vambraces|132606|2|52|4|4|0|237|0|0||int=4,sta=12
10377|Commander's Vambraces|132612|2|54|4|4|0|245|0|0||
10391|Hyperion Vambraces|132616|2|55|4|4|0|249|0|0||
10632|Slimescale Bracers|133345|3|44|4|3|0|129|0|0||heal=9,int=4,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,spi=13
12408|Thorium Bracers|132612|2|46|4|4|0|214|0|0|c|r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5,sta=8
12425|Imperial Plate Bracers|132618|2|49|4|4|0|225|0|0|c|sta=8,str=9
12546|Aristocratic Cuffs|132604|3|49|4|1|0|34|0|0||heal=11,int=15,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
12550|Runed Golem Shackles|132616|3|48|4|4|0|244|0|0||def=5,str=14
12999|Drakewing Bands|132608|3|20|4|2|0|41|0|0||spi=6,sta=3
13012|Yorgen Bracers|132601|3|22|4|3|0|91|0|0||agi=3,sta=3,str=6
13076|Giantslayer Bracers|132616|3|43|4|4|0|223|0|0||agi=5,sta=6,str=10
13106|Glowing Magical Bracelets|132618|3|26|4|1|0|21|0|0||int=8,str=3
13107|Magiskull Cuffs|132612|3|57|4|1|0|38|0|0||int=17,sta=7
13119|Enchanted Kodo Bracers|132608|3|34|4|2|0|52|0|0||int=4,spi=10
13120|Deepfury Bracers|132606|3|50|4|2|0|69|0|0||agi=15,sta=4,str=4
13135|Lordly Armguards|132616|3|54|4|3|0|153|0|0||agi=7,int=7,spi=8,sta=8,str=7
13199|Crushridge Bindings|132618|3|36|4|3|0|113|0|0||sta=11,str=5
14122|Ritual Bands|132609|2|13|4|1|0|14|0|0||
14160|Pagan Bands|132610|2|14|4|1|0|14|0|0||
14166|Buccaneer's Bracers|132611|2|14|4|1|0|14|0|0||
14177|Watcher's Cuffs|132605|2|21|4|1|0|17|0|0||
14187|Raincaller Cuffs|132606|2|23|4|1|0|18|0|0||
14197|Thistlefur Bands|132612|2|25|4|1|0|19|0|0||
14206|Vital Bracelets|132605|2|27|4|1|0|19|0|0||
14221|Geomancer's Bracers|132601|2|30|4|1|0|20|0|0||
14226|Embersilk Bracelets|132608|2|32|4|1|0|21|0|0||
14240|Darkmist Bands|132612|2|35|4|1|0|23|0|0||
14248|Lunar Bindings|132608|2|36|4|1|0|24|0|0||
14260|Bloodwoven Bracers|132608|2|39|4|1|0|25|0|0||
14268|Gaea's Cuffs|132608|2|41|4|1|0|26|0|0||
14279|Opulent Bracers|132606|2|44|4|1|0|28|0|0||
14291|Arachnidian Bracelets|132606|2|45|4|1|0|29|0|0||
14301|Bonecaster's Bindings|132616|2|48|4|1|0|30|0|0||
14311|Celestial Bindings|132616|2|50|4|1|0|31|0|0||
14320|Resplendent Bracelets|132608|2|52|4|1|0|32|0|0||
14330|Eternal Bindings|132615|2|56|4|1|0|34|0|0||
14366|Mystic's Bracelets|132606|2|12|4|1|0|13|0|0||int=2,sta=1
14375|Sanguine Cuffs|132601|2|20|4|1|0|17|0|0||spi=2,sta=4
14402|Resilient Bands|132600|2|24|4|1|0|18|0|0||spi=4,sta=4
14416|Stonecloth Bindings|132606|2|29|4|1|0|20|0|0||int=5,sta=4
14419|Silksand Bracers|132601|2|33|4|1|0|22|0|0||spi=5,sta=6
14429|Windchaser Cuffs|132606|2|38|4|1|0|25|0|0||agi=2,int=9
14439|Venomshroud Armguards|132605|2|42|4|1|0|27|0|0||int=4,r_nature=3,spi=8
14448|Highborne Bracelets|132612|2|47|4|1|0|30|0|0||int=9,sta=6
14457|Elunarian Cuffs|132608|2|53|4|1|0|33|0|0||spi=10,sta=9
14561|Prospector's Cuffs|132606|2|12|4|2|0|32|0|0||agi=2,sta=1
14569|Bristlebark Bindings|132607|2|17|4|2|0|35|0|0||agi=3,str=2
14580|Dokebi Bracers|132612|2|22|4|2|0|39|0|0||int=3,spi=4
14590|Hawkeye's Bracers|132603|2|30|4|2|0|44|0|0||agi=6,str=4
14600|Warden's Wristbands|132608|2|35|4|2|0|48|0|0||agi=3,int=8
14654|Scorpashi Wristbands|132602|2|39|4|2|0|52|0|0||agi=6,int=1,sta=7
14663|Keeper's Bindings|132602|2|43|4|2|0|56|0|0||spi=5,sta=9
14672|Pridelord Bands|132602|2|48|4|2|0|61|0|0||agi=10,sta=3,str=5
14682|Indomitable Armguards|132602|2|54|4|2|0|67|0|0||int=12,spi=5
14723|War Paint Bindings|132605|2|12|4|3|0|69|0|0||sta=3
14743|Hulking Bands|132608|2|17|4|3|0|76|0|0||spi=2,sta=3
14750|Slayer's Cuffs|132610|2|23|4|3|0|84|0|0||sta=4,str=4
14759|Enduring Bracers|132606|2|29|4|3|0|92|0|0||agi=2,sta=5,str=3
14770|Ravager's Armguards|132601|2|35|4|3|0|101|0|0||agi=4,str=7
14778|Khan's Bindings|132602|2|40|4|3|0|109|0|0||spi=5,sta=5,str=6
14788|Protector Armguards|132602|2|44|4|3|0|117|0|0||spi=3,sta=11
14807|Bloodlust Bracelets|132602|2|48|4|3|0|126|0|0||agi=11,spi=5
14810|Warstrike Armsplints|132603|2|54|4|3|0|139|0|0||int=3,spi=13
14832|Symbolic Vambraces|132606|2|40|4|4|0|131|0|0||spi=4,sta=7
14834|Tyrant's Armguards|132612|2|40|4|4|0|167|0|0||spi=4,sta=7,str=4
14853|Sunscale Wristguards|132608|2|43|4|4|0|202|0|0||int=2,sta=8,str=6
14861|Vanguard Vambraces|132615|2|47|4|4|0|218|0|0||spi=4,sta=11
14869|Warleader's Bracers|132606|2|53|4|4|0|241|0|0||sta=13,str=2
14903|Saltstone Armsplints|132603|2|40|4|4|0|116|0|0||
14910|Brutish Armguards|132612|2|40|4|4|0|187|0|0||
14914|Jade Bracers|132611|2|41|4|4|0|195|0|0||
14923|Lofty Armguards|132613|2|45|4|4|0|210|0|0||
14938|Heroic Bracers|132613|2|51|4|4|0|234|0|0||
14941|Warbringer's Armsplints|132618|2|40|4|4|0|148|0|0||
14956|Bloodforged Bindings|132608|2|40|4|4|0|191|0|0||
14965|High Chief's Bindings|132612|2|44|4|4|0|206|0|0||
14974|Glorious Bindings|132618|2|50|4|4|0|229|0|0||
14983|Exalted Armsplints|132608|2|54|4|4|0|245|0|0||
15077|Heavy Scorpid Bracers|132608|2|46|4|3|0|122|0|0|c|agi=8,sta=8
15084|Wicked Leather Bracers|132606|2|48|4|2|0|61|0|0|c|agi=11,sta=5
15092|Runic Leather Bracers|132610|2|50|4|2|0|63|0|0|c|int=10,sp=10
15112|Rigid Bracelets|132600|2|15|4|2|0|34|0|0||
15122|Robust Bracers|132611|2|20|4|2|0|37|0|0||
15132|Cutthroat's Armguards|132609|2|24|4|2|0|40|0|0||
15143|Ghostwalker Bindings|132607|2|28|4|2|0|43|0|0||
15160|Nocturnal Wristbands|132608|2|34|4|2|0|48|0|0||
15163|Imposing Bracers|132615|2|38|4|2|0|51|0|0||
15172|Potent Bands|132613|2|42|4|2|0|55|0|0||
15182|Praetorian Wristbands|132613|2|46|4|2|0|59|0|0||
15188|Grand Armguards|132617|2|52|4|2|0|65|0|0||
15306|Feral Bindings|132604|2|11|4|2|0|31|0|0||
15331|Wrangler's Wristbands|132605|2|18|4|2|0|36|0|0||
15348|Pathfinder Bracers|132611|2|21|4|2|0|38|0|0||
15351|Headhunter's Bands|132612|2|25|4|2|0|41|0|0||
15360|Trickster's Bindings|132606|2|33|4|2|0|47|0|0||
15377|Wolf Rider's Wristbands|132608|2|37|4|2|0|50|0|0||
15380|Rageclaw Bracers|132615|2|41|4|2|0|54|0|0||
15387|Jadefire Bracelets|132605|2|45|4|2|0|58|0|0||
15425|Peerless Bracers|132601|2|50|4|2|0|63|0|0||
15436|Supreme Bracers|132614|2|55|4|2|0|67|0|0||
15495|Bloodspattered Wristbands|132609|2|10|4|3|0|63|0|0||
15499|Outrunner's Cuffs|132612|2|13|4|3|0|71|0|0||
15507|Grunt's Bracers|132608|2|14|4|3|0|72|0|0||
15517|Spiked Chain Wristbands|132615|2|20|4|3|0|80|0|0||
15532|Sentry's Armsplints|132615|2|21|4|3|0|81|0|0||
15535|Wicked Chain Bracers|132606|2|24|4|3|0|85|0|0||
15545|Thick Scale Bracelets|132605|2|25|4|3|0|87|0|0||
15556|Pillager's Bracers|132606|2|27|4|3|0|89|0|0||
15566|Marauder's Bracers|132615|2|30|4|3|0|93|0|0||
15577|Sparkleshell Bracers|132609|2|31|4|3|0|95|0|0||
15590|Steadfast Bracelets|132612|2|32|4|3|0|96|0|0||
15600|Ancient Vambraces|132614|2|37|4|3|0|104|0|0||
15610|Bonelink Bracers|132615|2|38|4|3|0|106|0|0||
15620|Gryphon Mail Bracelets|132612|2|42|4|3|0|113|0|0||
15629|Formidable Bracers|132606|2|43|4|3|0|115|0|0||
15639|Ironhide Bracers|132608|2|45|4|3|0|119|0|0||
15649|Merciless Bracers|132609|2|46|4|3|0|122|0|0||
15659|Impenetrable Bindings|132614|2|50|4|3|0|130|0|0||
15668|Magnificent Bracers|132609|2|53|4|3|0|137|0|0||
15679|Triumphant Bracers|132602|2|56|4|3|0|143|0|0||
16671|Bindings of Elements|132601|3|52|4|3|0|148|0|0||hit=0.3,int=8,sp=5,spi=10,sta=7
16681|Beaststalker's Bindings|132616|3|52|4|3|0|148|0|0||agi=15,sta=8
16683|Magister's Bindings|133365|3|52|4|1|0|35|0|0||int=13,spi=6,sta=6
16697|Devout Bracers|132520|3|52|4|1|0|35|0|0||heal=11,int=8,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=10,sta=7
16703|Dreadmist Bracers|132612|3|52|4|1|0|35|0|0||int=11,sp=5,spi=5,sta=10
16710|Shadowcraft Bracers|132606|3|52|4|2|0|71|0|0||agi=15,sta=7
16714|Wildheart Bracers|132608|3|52|4|2|0|71|0|0||heal=9,int=15,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3,str=5
16722|Lightforge Bracers|132613|3|52|4|4|0|261|0|0||agi=5,int=7,sta=10,str=8
16735|Bracers of Valor|132617|3|52|4|4|0|261|0|0||agi=3,def=2,spi=2,sta=14,str=7
16799|Arcanist Bindings|132518|4|60|4|1|128|44|0|0||int=15,mp5=3,sp=12,spi=6,sta=8
16804|Felheart Bracers|132606|4|60|4|1|256|44|0|0||int=11,sp=13,spi=8,sta=18
16819|Vambraces of Prophecy|132608|4|60|4|1|16|44|0|0||heal=24,int=14,mp5=2,spi=10,sta=8
16825|Nightslayer Bracelets|132601|4|60|4|2|8|88|0|0||agi=20,sta=15
16830|Cenarion Bracers|132602|4|60|4|2|1024|88|0|0||int=14,sp=6,spi=13,sta=13
16840|Earthfury Bracers|132615|4|60|4|3|64|185|0|0||int=17,sp=6,spi=11,sta=10
16850|Giantstalker's Bracers|132616|4|60|4|3|4|185|0|0||agi=20,int=6,spi=5,sta=11
16857|Lawbringer Bracers|132617|4|60|4|4|2|328|0|0||int=8,mp5=4,spi=11,sta=11,str=10
16861|Bracers of Might|132618|4|60|4|4|1|328|0|0||sta=23,str=11
17014|Dark Iron Bracers|132606|4|54|4|4|0|294|0|0|c|barmor=100,r_fire=18,sta=7
18263|Flarecore Wraps|132608|4|60|4|1|0|43|0|0|c|int=8,mp5=9,r_fire=7
18296|Marksman Bands|132605|3|51|4|3|0|146|0|0||agi=12,hit=1,sta=8
18337|Orphic Bracers|132608|2|54|4|1|0|33|0|0||int=7,sp_arcane=11,spi=7
18508|Swift Flight Bracers|132604|3|57|4|3|0|160|0|0|c|rap=41,sta=7
18700|Malefic Bracers|132606|3|53|4|2|0|72|0|0||agi=6,def=2,sta=16
18741|Morlune's Bracer|132616|3|56|4|4|0|279|0|0||heal=15,int=12,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=11
18948|Barbaric Bracers|132614|3|27|4|2|0|47|0|0|c|agi=4,sta=6,str=4
19687|Primal Batskin Bracers|132606|3|60|4|2|0|79|0|0|c|agi=14,hit=1,sta=7
20476|Sandstalker Bracers|132611|3|57|4|3|0|160|0|0|c|r_nature=15,sta=7
20481|Spitfire Bracers|132604|3|57|4|3|0|160|0|0|c|agi=9,int=9,sp=8,spi=9
22655|Glacial Wrists|132606|4|60|4|1|0|53|0|0|c|r_frost=20,sp=12,sta=20
22663|Polar Bracers|132606|4|60|4|2|0|102|0|0|c|agi=12,r_frost=20,sta=20
22665|Icy Scale Bracers|132606|4|60|4|3|0|221|0|0|c|ap=32,r_frost=20,sta=17
22671|Icebane Bracers|132606|4|60|4|4|0|393|0|0|c|def=5,r_frost=24,sta=13,str=6
23090|Bracers of Undead Slaying|132613|3|58|4|4|0|287|0|0||sta=10
23091|Bracers of Undead Cleansing|132611|3|58|4|1|0|39|0|0||int=7,sta=6
23092|Wristguards of Undead Slaying|132615|3|58|4|3|0|162|0|0||sta=10
23093|Wristwraps of Undead Slaying|132607|3|58|4|2|0|77|0|0||sta=10
210781|Phoenix Bindings|236968|3|25|4|1|0|21|0|0|c|sp_fire=13
250535|Hard Gold Bracers|236977|2|32|4|3|0|96|0|0|c|sp=6,str=6
250590|Blessed Plate Bracers|132618|2|52|4|4|0|237|0|0|c|sp=4,sta=6,str=11
252557|Tooled Leather Bracers|236963|2|54|4|2|0|67|0|0|c|int=11,sp=5,spi=4
252559|Blue Suede Bracers|236958|2|55|4|2|0|67|0|0|c|agi=3,sta=6,str=12
252582|Supple Scorpid Bracers|236962|2|50|4|3|0|130|0|0|c|sp=7,sta=8,str=6
252593|Charged Scorpid Bracers|236982|2|51|4|3|0|132|0|0|c|int=7,sp=9,spi=6
254019|Earthen Silk Cuffs|132608|2|35|4|1|0|23|0|0|c|heal=10,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=5
254123|Runecloth Cuffs|132612|2|52|4|1|0|32|0|0|c|int=10,sp=11
254131|Earthenweave Cuffs|132612|2|55|4|1|0|34|0|0|c|heal=22,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=10
276993|Cloudy Skyforged Wristguards|7737713|2|5|4|3|0|47|0|0|c|str=1
276999|Cloudy Gustwoven Bracers|7731372|2|5|4|2|0|24|0|0|c|str=1
277005|Cloudy Windraveled Armguards|7734194|2|5|4|2|0|24|0|0|c|int=1
277011|Cloudy Stormsewn Cuffs|7758820|2|5|4|1|0|8|0|0|c|int=1
277017|Azure Skyforged Wristguards|7737713|2|5|4|3|0|47|0|0|c|str=1
277023|Azure Gustwoven Bracers|7731372|2|5|4|2|0|24|0|0|c|str=1
277029|Azure Windraveled Armguards|7734194|2|5|4|2|0|24|0|0|c|int=1
277035|Azure Stormsewn Cuffs|7758820|2|5|4|1|0|8|0|0|c|int=1
279256|Tranquil Wristguards|132601|4|60|4|3|0|182|0|0|c|int=10,sta=14,str=16
]==]
ns.GEAR[10] = [==[
281896|Surveyor's Gloves|132961|2|39|4|2|0|75|0|0||sp=12,sta=8
282012|Corsepickers|132957|2|49|4|1|0|44|0|0||sp=11,spi=12
282097|Unbreakable Golem Grips|132963|2|43|4|4|0|289|0|0||barmor=100,sta=10
282568|Fireflare Handwraps|132953|2|45|4|1|0|41|0|0||sp_fire=15,spi=11
284218|Slime-Coated Gloves|132951|2|48|4|1|0|43|0|0||int=13,r_nature=5,sp=6
284266|Wintersaber Hide Lined Gloves|132961|2|54|4|1|0|48|0|0||sta=7
284285|Feardred's Gauntlets|132963|2|49|4|3|0|183|0|0||sp=13,str=11
286618|Clutchmother's Guards|132963|2|51|4|4|0|334|0|0||hit=1,sta=13
286979|Rotmender's Gloves|132956|3|17|4|1|0|25|0|0||int=3,spi=8
286989|Violet Sorcerer's Wraps|132949|3|28|4|1|0|31|0|0||hit=1,int=9
286992|Construct's Grips|132938|3|28|4|3|0|142|0|0||sta=4,str=12
287003|Corroded Handguards|132945|3|34|4|3|0|156|0|0||crit=1,sta=5
287010|Outrider's Gloves|132953|3|39|4|2|0|82|0|0||agi=13,str=9
287012|Krol'dok Warplate Gauntlets|132956|3|40|4|4|0|300|0|0||parry=1,sta=9
287018|Compound Gloves|132951|3|47|4|1|0|47|0|0||hit=1,sp=11,sta=15
720|Brawler Gloves|132939|3|23|4|2|0|62|0|0||sta=7,str=8
867|Gloves of Holy Might|132940|4|37|4|2|0|86|0|0||ap=10,crit=1
892|Gnoll Casting Gloves|132938|2|17|4|1|0|22|0|0||sp=6
1314|Ghoul Fingers|132947|2|16|4|2|0|49|0|0||agi=3,str=3
1448|Blackrock Gauntlets|132938|2|15|4|3|0|105|0|0||agi=3,str=3
1659|Engineering Gloves|132938|2|35|4|1|0|33|0|0||int=8,str=8
1944|Metalworking Gloves|132938|2|13|4|2|0|46|0|0||sta=1,str=3
1945|Woodworking Gloves|132955|2|13|4|2|0|46|0|0||int=3,spi=2
1965|White Wolf Gloves|132939|2|7|4|2|0|39|0|0||agi=2
1978|Wolfclaw Gloves|132938|3|22|4|2|0|61|0|0||agi=6,sta=6,str=5
1988|Chief Brigadier Gauntlets|132956|2|33|4|3|0|139|0|0||spi=5,sta=6,str=6
2167|Foreman's Gloves|132955|2|15|4|2|0|48|0|0||str=5
2274|Sapper's Gloves|132937|2|12|4|3|0|99|0|0||agi=2,str=3
2312|Fine Leather Gloves|132939|2|10|4|2|0|43|0|0|c|int=2,sp=2
2564|Elven Spirit Claws|132941|3|45|4|2|0|91|0|0||int=5,sp_nature=21,spi=9
2976|Hunting Gloves|132939|2|10|4|2|0|43|0|0||agi=2,sta=1
2980|Veteran Gloves|132939|2|10|4|3|0|90|0|0||str=3
2984|Seer's Gloves|132952|2|13|4|1|0|20|0|0||spi=4
2988|Inscribed Leather Gloves|132952|2|14|4|2|0|47|0|0||agi=2,spi=3
2992|Burnished Gloves|132944|2|15|4|3|0|105|0|0||agi=2,str=4
3047|Lambent Scale Gloves|132945|2|22|4|3|0|118|0|0||agi=3,str=6
3058|Forest Leather Gloves|132955|2|20|4|2|0|53|0|0||agi=4,sta=4
3066|Bright Gloves|132957|2|19|4|1|0|24|0|0||int=4,spi=4
3074|Smoldering Gloves|132939|2|19|4|1|0|24|0|0||spi=5,sta=3
3308|Barbaric Cloth Gloves|132952|2|10|4|1|0|17|0|0||spi=2,sta=1,str=1
3314|Ceremonial Leather Gloves|132952|2|10|4|2|0|43|0|0||agi=2,str=2
3341|Gauntlets of Ogre Strength|132938|2|27|4|3|0|128|0|0||ap=16,str=3
3472|Runed Copper Gauntlets|132938|2|7|4|3|0|77|0|0|c|sta=1,str=1
3474|Gemmed Copper Gauntlets|132939|2|10|4|3|0|90|0|0|c|
3483|Silvered Bronze Gauntlets|132939|2|22|4|3|0|118|0|0|c|spi=3,sta=4,str=4
3485|Green Iron Gauntlets|132939|2|25|4|3|0|124|0|0|c|sta=6,str=5
4040|Nightsky Gloves|132955|2|29|4|1|0|29|0|0||int=6,sta=7
4042|Aurora Gloves|132961|2|34|4|1|0|32|0|0||agi=8,int=8
4063|Imperial Leather Gloves|132959|2|38|4|2|0|73|0|0||agi=9,str=9
4072|Glimmering Mail Gauntlets|132937|2|25|4|3|0|124|0|0||agi=3,str=7
4075|Mail Combat Gauntlets|132959|2|29|4|3|0|131|0|0||agi=4,str=8
4083|Blackforge Gauntlets|132966|2|39|4|3|0|153|0|0||agi=4,spi=12
4239|Embossed Leather Gloves|132939|2|8|4|2|0|41|0|0|c|agi=1,sta=1
4247|Hillman's Leather Gloves|132939|2|24|4|2|0|57|0|0|c|sp=5,sta=6
4248|Dark Leather Gloves|132939|2|21|4|2|0|54|0|0|c|
4253|Toughened Leather Gloves|132958|3|22|4|2|0|61|0|0|c|agi=6,sta=3,str=6
4254|Barbaric Gloves|132939|2|25|4|2|0|58|0|0|c|agi=4,sta=5,str=4
4307|Heavy Linen Gloves|132939|2|5|4|1|0|12|0|0|c|sp=1
4310|Heavy Woolen Gloves|132939|2|12|4|1|0|19|0|0|c|int=2,sp=2
4318|Gloves of Meditation|132939|2|21|4|1|0|25|0|0|c|sp=5,spi=7
4319|Azure Silk Gloves|132951|2|24|4|1|0|26|0|0|c|sp_frost=10,spi=3
4331|Phoenix Gloves|132953|2|20|4|1|0|24|0|0|c|sp_fire=9
4465|Bonefist Gauntlets|132943|2|29|4|3|0|131|0|0||sta=3,str=9
4676|Skeletal Gauntlets|132937|2|12|4|3|0|99|0|0||str=3
4767|Coppercloth Gloves|132939|2|10|4|1|0|17|0|0||str=3
5966|Guardian Gloves|132939|2|33|4|2|0|66|0|0|c|int=8,sp=8
6202|Fingerless Gloves|132939|2|8|4|1|0|15|0|0||agi=2
6393|Silver-thread Gloves|132961|2|23|4|1|0|26|0|0||int=5,spi=5
6397|Emblazoned Gloves|132958|2|24|4|2|0|57|0|0||agi=5,sta=6
6408|Insignia Gloves|132955|2|29|4|2|0|62|0|0||agi=6,str=7
6419|Glyphed Mitts|132948|2|33|4|2|0|66|0|0||agi=7,str=8
6428|Mistscape Gloves|132957|2|38|4|1|0|35|0|0||agi=4,int=9,sta=4
6467|Deviate Scale Gloves|132939|2|16|4|2|0|49|0|0|c|agi=3,sta=3
6541|Willow Gloves|132957|2|11|4|1|0|18|0|0||
6547|Soldier's Gauntlets|132946|2|12|4|3|0|99|0|0||
6554|Bard's Gloves|132949|2|12|4|2|0|45|0|0||
6565|Shimmering Gloves|132950|2|17|4|1|0|22|0|0||
6577|Defender Gauntlets|132945|2|18|4|3|0|110|0|0||
6586|Scouting Gloves|132961|2|18|4|2|0|51|0|0||
6595|Battleforge Gauntlets|132960|2|23|4|3|0|120|0|0||
6605|Dervish Gloves|132958|2|23|4|2|0|56|0|0||
6615|Sage's Gloves|132950|2|24|4|1|0|26|0|0||
6628|Raven's Claws|136076|2|19|4|1|0|24|0|0||int=4,sta=5
6733|Ironforge Gauntlets|132939|2|23|4|3|0|120|0|0|c|ap=12,barmor=50
7047|Hands of Darkness|132956|2|24|4|1|0|26|0|0|c|sp_shadow=9,spi=5
7049|Truefaith Gloves|132950|2|25|4|1|0|27|0|0|c|heal=15,int=3,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5
7064|Crimson Silk Gloves|132939|2|37|4|1|0|35|0|0|c|int=6,sp_fire=14
7284|Red Whelp Gloves|132939|2|19|4|2|0|52|0|0|c|
7285|Nimble Leather Gloves|132939|2|19|4|2|0|52|0|0|c|agi=4,sta=4
7348|Fletcher's Gloves|132939|2|20|4|2|0|53|0|0|c|crit=1,parry=-1
7349|Herbalist's Gloves|132952|2|22|4|2|0|55|0|0|c|
7358|Pilferer's Gloves|132939|2|23|4|2|0|56|0|0|c|agi=8
7359|Heavy Earthen Gloves|132957|2|24|4|2|0|57|0|0|c|ap=16
7366|Elder's Gloves|132951|2|27|4|1|0|28|0|0||
7412|Infiltrator Gloves|132956|2|27|4|2|0|60|0|0||
7421|Phalanx Gauntlets|132945|2|28|4|3|0|129|0|0||
7433|Twilight Gloves|132955|2|32|4|1|0|31|0|0||
7443|Sentinel Gloves|132939|2|32|4|2|0|65|0|0||
7457|Knight's Gauntlets|132962|2|32|4|3|0|137|0|0||
7471|Regal Gloves|132966|2|37|4|1|0|35|0|0||
7480|Ranger Gloves|132959|2|36|4|2|0|70|0|0||
7489|Captain's Gauntlets|132938|2|36|4|3|0|146|0|0||
7521|Gossamer Gloves|132966|2|41|4|1|0|38|0|0||
7530|Cabalist Gloves|132956|2|41|4|2|0|77|0|0||
7541|Champion's Gauntlets|132963|2|41|4|3|0|158|0|0||
7917|Barbaric Iron Gloves|132965|2|32|4|3|0|137|0|0|c|str=11
7919|Heavy Mithril Gauntlet|132961|2|40|4|4|0|188|0|0|c|barmor=80,sta=8
7925|Mithril Plate Gloves|132965|2|40|4|3|0|153|0|0|c|spi=10,sta=9
7927|Ornate Mithril Gloves|132965|2|40|4|4|0|268|0|0|c|crit=1
7938|Truesilver Gauntlets|132963|3|40|4|4|0|300|0|0|c|sta=7,str=16
8110|Hibernal Gloves|132957|2|42|4|1|0|38|0|0||agi=10,int=10
8121|Heraldic Gloves|132949|2|42|4|2|0|79|0|0||agi=10,str=10
8128|Myrmidon's Gauntlets|132938|2|44|4|3|0|168|0|0||int=10,sta=11
8139|Chromite Gauntlets|132962|2|40|4|4|0|268|0|0||agi=4,str=12
8158|Jouster's Gauntlets|132951|2|40|4|4|0|166|0|0||agi=3,str=11
8187|Turtle Scale Gloves|132939|2|36|4|3|0|146|0|0|c|int=6,sp=6,sta=7
8204|Tough Scorpid Gloves|132958|2|40|4|3|0|155|0|0|c|agi=10,int=9
8249|Imperial Red Gloves|132953|2|47|4|1|0|42|0|0||int=11,sta=11
8260|Serpentskin Gloves|132949|2|47|4|2|0|86|0|0||agi=11,str=11
8267|Ebonhold Gauntlets|132949|2|49|4|3|0|183|0|0||int=7,spi=14
8276|Valorous Gauntlets|132963|2|42|4|4|0|284|0|0||sta=2,str=14
8287|Arcane Gloves|132940|2|52|4|1|0|46|0|0||int=12,sta=13
8298|Traveler's Gloves|132949|2|52|4|2|0|92|0|0||int=12,str=13
8305|Hero's Gauntlets|132943|2|54|4|3|0|198|0|0||agi=13,int=13
8314|Alabaster Plate Gauntlets|132960|2|48|4|4|0|317|0|0||agi=7,str=14
8346|Gauntlets of the Sea|132964|3|41|4|2|0|85|0|0|c|agi=7,heal=6,sp_arcane=18,sp_fire=18,sp_frost=18,sp_holy=18,sp_nature=18,sp_shadow=18
8347|Dragonscale Gauntlets|132944|3|40|4|3|0|171|0|0|c|agi=6,crit=1,sta=7
9287|Field Plate Gauntlets|132938|2|40|4|4|0|188|0|0||
9366|Golden Scale Gauntlets|132963|2|36|4|3|0|146|0|0|c|sta=4,str=11
9395|Gloves of Old|132958|3|29|4|1|0|32|0|0||int=5,spi=12
9435|Reticulated Bone Gauntlets|132945|3|31|4|3|0|149|0|0||sta=5,str=13
9491|Hotshot Pilot's Gloves|132950|3|27|4|1|0|31|0|0||agi=4,int=8,spi=5,sta=5
9771|Greenweave Gloves|132952|2|20|4|1|0|24|0|0||
9780|Bandit Gloves|132949|2|15|4|2|0|48|0|0||
9787|Raider's Gauntlets|132938|2|14|4|3|0|103|0|0||
9795|Ivycloth Gloves|132961|2|21|4|1|0|25|0|0||
9806|Superior Gloves|132939|2|22|4|2|0|55|0|0||
9813|Fortified Gauntlets|132955|2|20|4|3|0|114|0|0||
9823|Durable Gloves|132939|2|26|4|1|0|27|0|0||
9832|Scaled Leather Gloves|132958|2|26|4|2|0|59|0|0||
9839|Banded Gauntlets|132945|2|26|4|3|0|126|0|0||
9848|Conjurer's Gloves|132956|2|31|4|1|0|30|0|0||
9861|Archer's Gloves|132956|2|30|4|2|0|63|0|0||
9868|Renegade Gauntlets|132962|2|30|4|3|0|133|0|0||
9880|Sorcerer Gloves|132955|2|35|4|1|0|33|0|0||
9892|Huntsman's Gloves|132949|2|35|4|2|0|69|0|0||
9900|Jazeraint Gauntlets|132946|2|35|4|3|0|144|0|0||
9910|Royal Gloves|132951|2|39|4|1|0|36|0|0||
9920|Tracker's Gloves|132959|2|39|4|2|0|75|0|0||
9930|Brigade Gauntlets|132960|2|38|4|3|0|151|0|0||
9939|Abjurer's Gloves|132951|2|44|4|1|0|40|0|0||
9952|Chieftain's Gloves|132956|2|44|4|2|0|82|0|0||
9960|Warmonger's Gauntlets|132960|2|42|4|3|0|162|0|0||
9967|Embossed Plate Gauntlets|132957|2|40|4|4|0|239|0|0||
10003|Black Mageweave Gloves|132939|2|38|4|1|0|35|0|0|c|sp=15
10011|Stormcloth Gloves|132951|2|39|4|1|0|36|0|0|c|heal=11,int=12,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
10018|Red Mageweave Gloves|132953|2|40|4|1|0|37|0|0|c|int=10,sp=11
10019|Dreamweave Gloves|132952|3|40|4|1|0|41|0|0|c|int=4,sp=18,spi=7
10023|Shadoweave Gloves|132943|2|40|4|1|0|37|0|0|c|int=5,sp_shadow=17
10062|Duskwoven Gloves|132957|2|46|4|1|0|41|0|0||
10072|Righteous Gloves|132946|2|46|4|2|0|84|0|0||
10080|Lord's Gauntlets|132963|2|45|4|3|0|171|0|0||
10087|Gothic Plate Gauntlets|132955|2|41|4|4|0|278|0|0||
10099|Councillor's Gloves|132955|2|50|4|1|0|45|0|0||
10110|Wanderer's Gloves|132958|2|50|4|2|0|90|0|0||
10121|Ornate Gauntlets|132944|2|51|4|3|0|189|0|0||
10129|Revenant Gauntlets|132965|2|45|4|4|0|300|0|0||
10140|High Councillor's Gloves|132940|2|56|4|1|0|49|0|0||
10149|Mighty Gauntlets|132957|2|56|4|2|0|97|0|0||
10161|Mercurial Gauntlets|132960|2|56|4|3|0|204|0|0||
10165|Templar Gauntlets|132963|2|50|4|4|0|328|0|0||
10176|Mystical Gloves|132957|2|49|4|1|0|44|0|0||
10186|Swashbuckler's Gloves|132937|2|48|4|2|0|87|0|0||
10196|Crusader's Gauntlets|132957|2|47|4|3|0|177|0|0||
10205|Overlord's Gauntlets|132938|2|44|4|4|0|295|0|0||
10214|Elegant Gloves|132939|2|54|4|1|0|48|0|0||
10225|Nightshade Gloves|132949|2|54|4|2|0|95|0|0||
10232|Engraved Gauntlets|132937|2|53|4|3|0|195|0|0||
10242|Heavy Lamellar Gauntlets|132938|2|47|4|4|0|311|0|0||
10251|Master's Gloves|132961|2|58|4|1|0|51|0|0||
10260|Adventurer's Gloves|132959|2|58|4|2|0|100|0|0||
10268|Masterwork Gauntlets|132938|2|58|4|3|0|210|0|0||
10277|Emerald Gauntlets|132938|2|52|4|4|0|339|0|0||
10331|Scarlet Gauntlets|132953|3|33|4|3|0|153|0|0||agi=10,str=12
10369|Imbued Plate Gauntlets|132940|2|53|4|4|0|345|0|0||agi=3,sta=3,str=18
10380|Commander's Gauntlets|132966|2|55|4|4|0|356|0|0||
10386|Hyperion Gauntlets|132937|2|57|4|4|0|368|0|0||
10401|Blackened Defias Gloves|132952|3|14|4|2|0|52|0|0||sta=2,str=6
10413|Gloves of the Fang|132952|3|14|4|2|0|52|0|0||agi=6,str=4
10584|Stormgale Fists|132945|3|31|4|3|0|149|0|0||spi=7,sta=3,str=10
10631|Murkwater Gauntlets|132945|3|41|4|3|0|174|0|0||int=5,sta=12,str=13
12418|Radiant Gloves|132960|2|52|4|3|0|192|0|0|c|r_frost=12,r_shadow=12,sta=9
12547|Mar Alom's Grip|132957|3|51|4|2|0|100|0|0||heal=22,int=10,sp_arcane=7,sp_fire=7,sp_frost=7,sp_holy=7,sp_nature=7,sp_shadow=7,spi=8,sta=12
12631|Fiery Plate Gauntlets|132937|3|53|4|4|0|379|0|0|c|r_fire=10
12632|Storm Gauntlets|132964|3|54|4|3|0|218|0|0|c|hit=1,sp=18,sta=7
12639|Stronghold Gauntlets|132964|4|57|4|4|0|441|0|0|c|crit=1,parry=1,sta=18
12977|Magefist Gloves|132961|3|15|4|1|0|23|0|0||int=5,spi=4,sta=3
12994|Thorbia's Gauntlets|132945|3|18|4|3|0|122|0|0||sta=3,str=8
13071|Plated Fist of Hakoo|132944|3|40|4|4|0|300|0|0||agi=10,sta=10,str=10
13072|Stonegrip Gauntlets|132937|3|55|4|4|0|392|0|0||def=10,sta=14,str=9
13126|Battlecaller Gauntlets|132944|3|48|4|3|0|198|0|0||spi=15,sta=9,str=8
13863|Runecloth Gloves|132959|2|50|4|1|0|45|0|0|c|int=9,sp=12,spi=9
13870|Frostweave Gloves|132939|2|47|4|1|0|43|0|0|c|int=6,sp_frost=21
14043|Cindercloth Gloves|132939|2|49|4|1|0|44|0|0|c|sp_fire=17,spi=11
14101|Brightcloth Gloves|132955|2|49|4|1|0|44|0|0|c|r_frost=12,r_shadow=12,sp=13
14117|Aboriginal Gloves|132952|2|11|4|1|0|18|0|0||
14124|Ritual Gloves|132952|2|15|4|1|0|21|0|0||
14142|Ghostweave Gloves|132939|2|49|4|1|0|44|0|0|c|sp=9,spi=15
14146|Gloves of Spell Mastery|132940|4|57|4|1|31632|60|0|0|c|crit=2,int=10,sp=9
14162|Pagan Mitts|132939|2|18|4|1|0|23|0|0||
14168|Buccaneer's Gloves|132950|2|15|4|1|0|21|0|0||
14181|Watcher's Handwraps|132939|2|23|4|1|0|26|0|0||
14191|Raincaller Mitts|132954|2|25|4|1|0|27|0|0||
14199|Thistlefur Gloves|132940|2|28|4|1|0|28|0|0||
14211|Vital Handwraps|132957|2|29|4|1|0|29|0|0||
14222|Geomancer's Gloves|132955|2|32|4|1|0|31|0|0||
14231|Embersilk Mitts|132955|2|33|4|1|0|31|0|0||
14241|Darkmist Handguards|132966|2|36|4|1|0|34|0|0||
14253|Lunar Handwraps|132954|2|38|4|1|0|35|0|0||
14262|Bloodwoven Mitts|132953|2|40|4|1|0|37|0|0||
14272|Gaea's Handwraps|132949|2|42|4|1|0|38|0|0||
14282|Opulent Gloves|132957|2|45|4|1|0|41|0|0||
14294|Arachnidian Gloves|132949|2|46|4|1|0|41|0|0||
14302|Bonecaster's Gloves|132943|2|51|4|1|0|45|0|0||
14314|Celestial Handwraps|132954|2|53|4|1|0|47|0|0||
14323|Resplendent Gauntlets|132937|2|55|4|1|0|48|0|0||
14333|Eternal Gloves|132940|2|58|4|1|0|51|0|0||
14367|Mystic's Gloves|132952|2|14|4|1|0|20|0|0||spi=4
14377|Sanguine Handwraps|132955|2|21|4|1|0|25|0|0||int=4,sta=5
14403|Resilient Handgrips|132955|2|26|4|1|0|27|0|0||agi=3,int=6,sta=4
14411|Stonecloth Gloves|132955|2|30|4|1|0|29|0|0||spi=8,sta=5
14422|Silksand Gloves|132961|2|35|4|1|0|33|0|0||spi=10,sta=5
14431|Windchaser Handguards|132957|2|39|4|1|0|36|0|0||agi=3,spi=13
14442|Venomshroud Mitts|132957|2|44|4|1|0|40|0|0||int=6,r_nature=3,spi=12
14451|Highborne Gloves|132951|2|48|4|1|0|43|0|0||agi=5,int=10,spi=10,str=3
14461|Elunarian Handgrips|132944|2|57|4|1|0|50|0|0||int=8,spi=12,sta=8
14551|Edgemaster's Handguards|132964|4|44|4|3|0|201|0|0||exp=10
14564|Prospector's Mitts|132952|2|14|4|2|0|47|0|0||agi=2,str=3
14572|Bristlebark Gloves|132955|2|19|4|2|0|52|0|0||agi=4,str=4
14583|Dokebi Gloves|132958|2|27|4|2|0|60|0|0||int=6,sta=6
14594|Hawkeye's Gloves|132955|2|32|4|2|0|65|0|0||agi=8,sta=7
14606|Warden's Gloves|132939|2|36|4|2|0|70|0|0||int=4,spi=11
14657|Scorpashi Gloves|132959|2|41|4|2|0|77|0|0||agi=4,spi=12
14666|Keeper's Gloves|132949|2|46|4|2|0|84|0|0||int=11,spi=10
14675|Pridelord Gloves|132949|2|51|4|2|0|91|0|0||agi=12,sta=8,str=7
14685|Indomitable Gauntlets|132949|2|57|4|2|0|99|0|0||int=14,sta=13
14726|War Paint Gloves|132946|2|13|4|3|0|101|0|0||sta=1,str=3
14747|Hulking Gauntlets|132939|2|18|4|3|0|110|0|0||agi=2,sta=1,str=5
14754|Slayer's Gloves|132938|2|24|4|3|0|122|0|0||spi=5,sta=6
14764|Enduring Gauntlets|132943|2|30|4|3|0|133|0|0||agi=3,sta=5,str=7
14772|Ravager's Handwraps|132938|2|35|4|3|0|144|0|0||sta=6,str=9
14782|Khan's Gloves|132953|2|40|4|3|0|155|0|0||int=4,spi=7,sta=10
14792|Protector Gauntlets|132938|2|45|4|3|0|171|0|0||agi=4,spi=15
14802|Bloodlust Gauntlets|132953|2|50|4|3|0|186|0|0||agi=7,sta=12,str=7
14815|Warstrike Gauntlets|132938|2|57|4|3|0|207|0|0||int=10,spi=10,sta=11
14826|Symbolic Gauntlets|132949|2|40|4|4|0|188|0|0||sta=6,str=9
14833|Tyrant's Gauntlets|132953|2|40|4|4|0|268|0|0||spi=4,str=12
14846|Sunscale Gauntlets|132938|2|45|4|4|0|300|0|0||agi=3,sta=7,str=12
14855|Vanguard Gauntlets|132951|2|50|4|4|0|328|0|0||agi=9,spi=6,sta=12
14863|Warleader's Gauntlets|132962|2|55|4|4|0|356|0|0||sta=6,str=17
14897|Saltstone Gauntlets|132956|2|40|4|4|0|166|0|0||
14905|Brutish Gauntlets|132962|2|40|4|4|0|273|0|0||
14917|Jade Gauntlets|132964|2|43|4|4|0|289|0|0||
14926|Lofty Gauntlets|132963|2|48|4|4|0|317|0|0||
14933|Heroic Gauntlets|132965|2|53|4|4|0|345|0|0||
14942|Warbringer's Gauntlets|132961|2|40|4|4|0|212|0|0||
14949|Bloodforged Gauntlets|132953|2|42|4|4|0|284|0|0||
14959|High Chief's Gauntlets|132940|2|47|4|4|0|311|0|0||
14967|Glorious Gauntlets|132944|2|51|4|4|0|334|0|0||
14976|Exalted Gauntlets|132938|2|56|4|4|0|362|0|0||
15016|Lupine Handwraps|132949|2|11|4|2|0|44|0|0||
15063|Devilsaur Gauntlets|132960|3|53|4|2|0|103|0|0|c|ap=28,crit=1,sta=9
15070|Frostsaber Gloves|132950|2|54|4|2|0|95|0|0|c|r_frost=13,r_shadow=13,sta=7
15074|Chimeric Gloves|132957|2|48|4|2|0|87|0|0|c|r_arcane=12,r_nature=12,sta=8
15078|Heavy Scorpid Gauntlet|132958|2|50|4|3|0|186|0|0|c|agi=12,sta=12
15083|Wicked Leather Gauntlets|132965|2|47|4|2|0|86|0|0|c|agi=12,sta=11
15091|Runic Leather Gauntlets|132965|2|49|4|2|0|88|0|0|c|int=8,sp=14
15115|Rigid Gloves|132958|2|17|4|2|0|50|0|0||
15125|Robust Gloves|132958|2|24|4|2|0|57|0|0||
15137|Cutthroat's Mitts|132956|2|28|4|2|0|61|0|0||
15149|Ghostwalker Gloves|132939|2|31|4|2|0|64|0|0||
15155|Nocturnal Gloves|132959|2|34|4|2|0|68|0|0||
15166|Imposing Gloves|132956|2|40|4|2|0|76|0|0||
15174|Potent Gloves|132946|2|45|4|2|0|83|0|0||
15184|Praetorian Gloves|132963|2|49|4|2|0|88|0|0||
15192|Grand Gauntlets|132965|2|55|4|2|0|96|0|0||
15310|Feral Gloves|132939|2|13|4|2|0|46|0|0||
15334|Wrangler's Gloves|132961|2|22|4|2|0|55|0|0||
15343|Pathfinder Gloves|132958|2|25|4|2|0|58|0|0||
15355|Headhunter's Mitts|132956|2|29|4|2|0|62|0|0||
15365|Trickster's Handwraps|132949|2|33|4|2|0|66|0|0||
15372|Wolf Rider's Gloves|132959|2|38|4|2|0|73|0|0||
15383|Rageclaw Gloves|132956|2|43|4|2|0|80|0|0||
15393|Jadefire Gloves|132945|2|47|4|2|0|86|0|0||
15429|Peerless Gloves|132949|2|53|4|2|0|94|0|0||
15438|Supreme Gloves|132960|2|58|4|2|0|100|0|0||
15491|Bloodspattered Gloves|132949|2|10|4|3|0|90|0|0||
15502|Outrunner's Gloves|132951|2|15|4|3|0|105|0|0||
15509|Grunt's Handwraps|132953|2|16|4|3|0|107|0|0||
15520|Spiked Chain Gauntlets|132956|2|21|4|3|0|116|0|0||
15527|Sentry's Gloves|132956|2|22|4|3|0|118|0|0||
15538|Wicked Chain Gauntlets|132949|2|25|4|3|0|124|0|0||
15548|Thick Scale Gauntlets|132945|2|27|4|3|0|128|0|0||
15560|Pillager's Gloves|132945|2|29|4|3|0|131|0|0||
15570|Marauder's Gauntlets|132958|2|31|4|3|0|135|0|0||
15581|Sparkleshell Gauntlets|132945|2|33|4|3|0|139|0|0||
15595|Steadfast Gloves|132938|2|34|4|3|0|142|0|0||
15605|Ancient Gauntlets|132950|2|37|4|3|0|149|0|0||
15612|Bonelink Gauntlets|132963|2|39|4|3|0|153|0|0||
15625|Gryphon Mail Gauntlets|132944|2|42|4|3|0|162|0|0||
15635|Formidable Gauntlets|132963|2|43|4|3|0|164|0|0||
15644|Ironhide Gauntlets|132956|2|47|4|3|0|177|0|0||
15653|Merciless Gauntlets|132938|2|48|4|3|0|180|0|0||
15662|Impenetrable Gauntlets|132963|2|52|4|3|0|192|0|0||
15672|Magnificent Gauntlets|132953|2|55|4|3|0|201|0|0||
15682|Triumphant Gauntlets|132938|2|58|4|3|0|210|0|0||
16672|Gauntlets of Elements|132945|3|54|4|3|0|218|0|0||hit=0.9,int=10,sp=6,spi=16,sta=4
16676|Beaststalker's Gloves|132944|3|54|4|3|0|218|0|0||agi=14,int=10,spi=10,sta=10
16684|Magister's Gloves|132951|3|54|4|1|0|52|0|0||int=14,sp=7,spi=14,sta=8
16692|Devout Gloves|132948|3|54|4|1|0|52|0|0||heal=15,int=10,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=17,sta=8
16705|Dreadmist Wraps|132966|3|54|4|1|0|52|0|0||hit=1,int=9,spi=14,sta=13
16712|Shadowcraft Gloves|132958|3|54|4|2|0|105|0|0||agi=14,spi=11,sta=10,str=9
16717|Wildheart Gloves|132951|3|54|4|2|0|105|0|0||heal=11,int=9,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4,spi=21
16724|Lightforge Gauntlets|132953|3|54|4|4|0|386|0|0||int=5,spi=14,sta=9,str=14
16737|Gauntlets of Valor|132960|3|54|4|4|0|386|0|0||agi=3,def=4,spi=8,sta=10,str=17
16979|Flarecore Gloves|132960|4|57|4|1|31632|60|0|0|c|int=14,r_fire=25,sta=10
17007|Stonerender Gauntlets|132949|4|46|4|3|0|209|0|0||int=7,sp=9,sta=11,str=20
17721|Gloves of the Greatfather|132955|2|33|4|2|0|66|0|0|c|heal=26,sp_arcane=24,sp_fire=24,sp_frost=24,sp_holy=24,sp_nature=34,sp_shadow=24
18238|Shadowskin Gloves|132966|3|35|4|2|0|76|0|0|c|crit=1,sta=6
18344|Stonebark Gauntlets|132957|3|54|4|2|0|105|0|0||agi=14,r_nature=15,sta=10
18407|Felcloth Gloves|132953|3|57|4|1|0|55|0|0|c|sp_shadow=33,sta=9
18408|Inferno Gloves|132953|3|57|4|1|0|55|0|0|c|int=9,sp_fire=33
18409|Mooncloth Gloves|132951|3|57|4|1|0|55|0|0|c|heal=33,int=16,sp_arcane=11,sp_fire=11,sp_frost=11,sp_holy=11,sp_nature=11,sp_shadow=11,sta=9
18744|Plaguebat Fur Gloves|132952|3|53|4|2|0|103|0|0||agi=13,def=4,r_shadow=10,sta=14
19049|Timbermaw Brawlers|132960|3|56|4|2|0|107|0|0|c|agi=14,sta=9,str=21
19057|Gloves of the Dawn|132963|3|56|4|4|0|398|0|0|c|sta=9,str=21
19157|Chromatic Gauntlets|132956|4|60|4|3|0|279|0|0|c|ap=44,crit=1,r_fire=5,r_frost=5,r_nature=5,r_shadow=5
19164|Dark Iron Gauntlets|132956|4|60|4|4|0|495|0|0|c|agi=12,r_fire=28,sta=16
19686|Primal Batskin Gloves|132965|3|60|4|2|0|113|0|0|c|agi=10,hit=2,sta=9
19692|Bloodsoul Gauntlets|132965|3|60|4|3|0|238|0|0|c|agi=10,crit=1,sta=17
20259|Shadow Panther Hide Gloves|132959|3|60|4|2|0|173|0|0||crit=1,sta=10,str=15
20296|Green Dragonscale Gauntlets|132946|3|51|4|3|0|208|0|0|c|heal=40,r_nature=18,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,sta=5
20477|Sandstalker Gauntlets|132945|3|57|4|3|0|228|0|0|c|r_nature=20,sta=9
20480|Spitfire Gauntlets|132945|3|57|4|3|0|228|0|0|c|agi=12,int=12,sp=11,spi=12
20549|Darkrune Gauntlets|132961|3|58|4|4|0|410|0|0|c|block=2,r_shadow=20,sta=8
20653|Abyssal Plate Gauntlets|132963|2|55|4|4|0|356|0|0||
20655|Abyssal Cloth Handwraps|132966|2|55|4|1|0|48|0|0||
20659|Abyssal Mail Handguards|132966|2|55|4|3|0|201|0|0||
20661|Abyssal Leather Gloves|132939|2|55|4|2|0|96|0|0||
21278|Stormshroud Gloves|132939|3|57|4|2|0|109|0|0|c|crit=1,hit=1
22194|Black Grasp of the Destroyer|132965|4|60|4|3|0|279|0|0|c|ap=28,crit=1
22654|Glacial Gloves|132940|4|60|4|1|0|76|0|0|c|r_frost=30,sp=15,sta=22
22662|Polar Gloves|132940|4|60|4|2|0|146|0|0|c|agi=18,r_frost=30,sta=18
22666|Icy Scale Gauntlets|132962|4|60|4|3|0|316|0|0|c|ap=22,r_frost=30,sta=22
22670|Icebane Gauntlets|132962|4|60|4|4|0|562|0|0|c|def=5,r_frost=32,sta=18,str=9
22763|Ironvine Gloves|132963|3|60|4|4|0|454|0|0|c|def=10,r_nature=20,sta=10
217270|Turtle Scale Gloves|132939|2|36|4|3|0|146|0|0|c|int=6,sp=7,sta=7
217273|Golden Scale Gauntlets|132963|2|36|4|3|0|146|0|0|c|sp=5,str=11
250485|Sterling Silver Gauntlet|132939|2|21|4|3|0|116|0|0|c|sp=4,sta=4,str=4
250538|Hard Gold Gauntlet|132963|2|35|4|3|0|144|0|0|c|sp=9,str=8
250545|Shining Mithril Gauntlet|132962|2|44|4|4|0|295|0|0|c|sp=9,str=12
250588|Blessed Plate Gauntlet|132963|2|49|4|4|0|322|0|0|c|sp=8,sta=13,str=5
250589|Imperial Plate Gauntlets|132964|2|52|4|4|0|339|0|0|c|sta=12,str=12
252546|Blue Suede Gloves|132951|2|48|4|2|0|87|0|0|c|agi=4,sta=5,str=9
252553|Tooled Leather Gauntlets|132961|2|52|4|2|0|92|0|0|c|int=12,sp=9,spi=8
252596|Charged Scorpid Gauntlets|132964|2|51|4|3|0|189|0|0|c|int=9,sp=12,spi=8
254017|Earthen Silk Gloves|132958|2|34|4|1|0|32|0|0|c|heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=8
254021|Gilded Handwraps|132963|3|35|4|1|0|36|0|0|c|heal=22,int=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=9
254075|Earthenweave Gloves|132955|2|47|4|1|0|42|0|0|c|heal=26,sp_arcane=9,sp_fire=9,sp_frost=9,sp_holy=9,sp_nature=9,sp_shadow=9,spi=11
273885|Grovekeeper Grips|7699545|4|60|4|2|1024|115|0|0|c|int=14,r_nature=7,sp=20,sta=15
273889|Grovekeeper Mitts|7699545|4|60|4|2|1024|115|0|0|c|agi=14,int=11,r_nature=7,sta=15,str=12
273893|Grovekeeper Handguards|7699545|4|60|4|2|1024|115|0|0|c|crit=1,heal=14,int=13,r_nature=7,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=7,sta=15
273897|Grovekeeper Gauntlets|7699545|4|60|4|2|1024|115|0|0|c|def=7,exp=9,r_nature=7,sta=18,str=15
273901|Wildstalker's Gauntlets|7699437|4|60|4|3|4|242|0|0|c|agi=13,crit=1,int=12,r_nature=7,spi=7,sta=11
273905|Manaflare Gloves|7672596|4|60|4|1|128|58|0|0|c|hit=0.9,int=14,r_nature=7,sp=13,spi=10,sta=12
273909|Justice Gauntlets|7699055|4|60|4|4|2|427|0|0|c|hit=0.9,int=11,r_nature=7,sp=13,sta=14,str=12
273913|Justice Gloves|7699055|4|60|4|4|2|427|0|0|c|heal=24,int=21,r_nature=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=14
273917|Justice Handguards|7699055|4|60|4|4|2|427|0|0|c|def=5,int=13,r_nature=7,sp=18,sta=18
273921|Gloves of Conviction|7699044|4|60|4|1|16|58|0|0|c|int=11,r_nature=7,sp=11,sta=15
273925|Handguards of Conviction|7699044|4|60|4|1|16|58|0|0|c|heal=20,int=12,mp5=5,r_nature=7,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11,sta=14
273929|Grimstitch Gloves|7583590|4|60|4|2|8|115|0|0|c|agi=13,crit=1,r_nature=7,sta=15,str=10
273933|Spiritcaller Grips|7672671|4|60|4|3|64|242|0|0|c|hit=0.9,int=10,r_nature=7,sp=12,sta=13,str=14
273937|Spiritcaller Gauntlets|7672671|4|60|4|3|64|242|0|0|c|heal=24,int=21,r_nature=7,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=14
273941|Demonheart Gloves|7583600|4|60|4|1|256|58|0|0|c|crit=1,int=13,r_nature=7,sp=13,sta=15
273945|Gauntlets of Glory|7699249|4|60|4|4|1|427|0|0|c|agi=12,exp=11,r_nature=7,sta=14,str=15
273949|Handguards of Glory|7699249|4|60|4|4|1|427|0|0|c|agi=6,def=8,r_nature=7,sta=20,str=14
275604|Venomspew Gloves|132952|3|53|4|1|0|52|0|0|c|int=11,r_nature=5,sta=19
275607|Swarmtender's Gloves|132951|3|53|4|1|0|52|0|0|c|heal=16,r_nature=7,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=20
275610|Bileblister Claws|132959|3|53|4|2|0|103|0|0|c|int=11,r_nature=5,sta=19
275613|Hivethrasher's Claws|132958|3|53|4|2|0|103|0|0|c|agi=7,r_nature=7,sta=20
275616|Scalegut Clenchers|132946|3|53|4|3|0|215|0|0|c|agi=11,r_nature=5,sta=19
275619|Broodwatcher's Clenchers|132947|3|53|4|3|0|215|0|0|c|heal=16,r_nature=7,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,spi=20
275622|Goregasher Grips|132965|3|53|4|4|0|379|0|0|c|r_nature=5,sta=19,str=11
275625|Clutchlord's Grips|132963|3|53|4|4|0|379|0|0|c|r_nature=7,sta=20,str=7
276539|Spiritcaller Gloves|7672671|4|60|4|3|64|242|0|0|c|hit=0.9,int=12,r_nature=7,sp=13,spi=11,sta=14
276994|Cloudy Skyforged Gauntlets|7737716|2|6|4|3|0|72|0|0|c|agi=1
277000|Cloudy Gustwoven Gloves|7731375|2|6|4|2|0|36|0|0|c|agi=1
277006|Cloudy Windraveled Mitts|7734215|2|6|4|2|0|36|0|0|c|spi=1
277012|Cloudy Stormsewn Handwraps|7758823|2|6|4|1|0|13|0|0|c|spi=1
277018|Azure Skyforged Gauntlets|7737716|2|6|4|3|0|72|0|0|c|agi=1
277024|Azure Gustwoven Gloves|7731375|2|6|4|2|0|36|0|0|c|agi=1
277030|Azure Windraveled Mitts|7734215|2|6|4|2|0|36|0|0|c|spi=1
277036|Azure Stormsewn Handwraps|7758823|2|6|4|1|0|13|0|0|c|spi=1
279257|Mourning Handguards|132945|4|60|4|3|0|260|0|0|c|agi=21,int=14,sta=18
279264|Heavy Thorium Gauntlets|132962|4|60|4|4|0|461|0|0|c|def=12,sta=14,str=21
]==]
ns.GEAR[11] = [==[
5743|Prismstone Ring|133353|2|35|4|0|0|0|0|0||int=9
282026|Unyielding Battle Signet|133358|2|53|4|0|0|0|0|0||spi=3,sta=12,str=3
282080|Flame Seared Signet|133346|2|52|4|0|0|0|0|0||sp=6,sta=8
284041|Ironback Signet|133359|2|48|4|0|0|0|0|0||def=4,sta=10
284282|Queen Guard's Royal Seal|133351|3|45|4|0|0|0|0|0||agi=8,sta=6,str=11
286597|Calm Air Band|133370|2|55|4|0|0|0|0|0||heal=19,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11
287043|Predaceous Band|133356|3|55|4|0|0|0|0|0||sta=14
862|Runed Ring|132523|3|45|4|0|0|0|0|0||sp=7
942|Freezing Band|133349|4|47|4|0|0|0|0|0||sp_frost=13
1077|Defias Mage Ring|133356|2|21|4|0|0|0|0|0||int=4,spi=3
1189|Overseer's Ring|133345|2|15|4|0|0|0|0|0||str=3
1447|Ring of Saviors|132516|4|41|4|0|0|0|0|0||hp5=12,sta=15
1462|Ring of the Shadow|133357|2|20|4|0|0|0|0|0||r_shadow=5
1491|Ring of Precision|133356|3|22|4|0|0|0|0|0||agi=6,spi=3
1980|Underworld Band|133357|4|38|4|0|0|0|0|0||int=5,sp_shadow=14,sta=12
1993|Ogremind Ring|132524|2|31|4|0|0|0|0|0||int=7,spi=3
1996|Voodoo Band|133357|2|32|4|0|0|0|0|0||int=7,spi=3
2039|Plains Ring|133344|3|24|4|0|0|0|0|0||int=3,sta=8
2246|Myrmidon's Signet|133347|4|53|4|0|0|0|0|0||agi=7,sta=17,str=11
2262|Mark of Kern|133357|3|31|4|0|0|0|0|0||ap=20,sta=4
2951|Ring of the Underwood|133354|3|31|4|0|0|0|0|0||agi=10,sta=3,str=2
4998|Blood Ring|133346|2|19|4|0|0|0|0|0||sta=5
4999|Azora's Will|132518|2|22|4|0|0|0|0|0||int=5
5001|Heart Ring|133346|2|22|4|0|0|0|0|0||sta=5
5007|Band of Thorns|134412|2|26|4|0|0|0|0|0||spi=6
5009|Mindbender Loop|133357|2|31|4|0|0|0|0|0||int=7,spi=2
5011|Welken Ring|133354|2|35|4|0|0|0|0|0||int=5,spi=7
5266|Eye of Adaegus|133347|3|48|4|0|0|0|0|0||int=6,spi=12,sta=5
6199|Black Widow Band|134321|2|21|4|0|0|0|0|0||int=7,sta=-5
6332|Black Pearl Ring|133347|3|19|4|0|0|0|0|0||int=2,spi=6,sta=2
6440|Brainlash|132519|3|43|4|0|0|0|0|0||int=10,sp=11,spi=5,sta=-10
7552|Falcon's Hook|133352|2|39|4|0|0|0|0|0||agi=9,str=3
7553|Band of the Unicorn|133353|2|43|4|0|0|0|0|0||sp=13
10634|Mindseye Circle|133352|3|41|4|0|0|0|0|0||hit=0.5,int=12,sta=4
12052|Ring of the Moon|133347|2|16|4|0|0|0|0|0||sta=3,str=1
12053|Volcanic Rock Ring|133343|2|16|4|0|0|0|0|0||int=3,sta=1
12054|Demon Band|133346|2|19|4|0|0|0|0|0||spi=2,sta=2,str=4
12055|Stardust Band|133357|2|47|4|0|0|0|0|0||int=5,spi=3,sta=5
12056|Ring of the Heavens|133352|2|51|4|0|0|0|0|0||spi=3,sta=13
12057|Dragonscale Band|133356|2|55|4|0|0|0|0|0||spi=4,sta=13
12058|Demonic Bone Ring|133343|2|59|4|0|0|0|0|0||spi=5,sta=5,str=8
12985|Ring of Defense|133370|3|17|4|0|0|0|0|0||def=4
12996|Band of Purification|133373|3|18|4|0|0|0|0|0||spi=6,sta=2
13001|Maiden's Circle|133354|3|55|4|0|0|0|0|0||int=7,sp=18,spi=6
13093|Blush Ember Ring|133367|3|32|4|0|0|0|0|0||agi=5,spi=8,str=4
13094|The Queen's Jewel|133368|3|25|4|0|0|0|0|0||int=2,spi=8,sta=1
13095|Assault Band|133346|3|39|4|0|0|0|0|0||ap=20,spi=5,sta=7
13096|Band of the Hierophant|133359|3|55|4|0|0|0|0|0||int=10,spi=11,sta=7
13097|Thunderbrow Ring|133351|3|24|4|0|0|0|0|0||agi=3,str=8
16999|Royal Seal of Alexis|133372|3|54|4|0|0|0|0|0||int=10,spi=8,sta=10
18343|Petrified Band|133356|2|59|4|0|0|0|0|0||r_nature=10,sta=9
18674|Hardened Stone Band|133356|2|55|4|0|0|0|0|0||def=3,sta=9,str=9
18679|Frigid Ring|133371|2|57|4|0|0|0|0|0||int=10,sp_frost=14
18701|Innervating Band|133366|3|54|4|0|0|0|0|0||agi=15,hp5=6,sta=9
20692|Multicolored Band|133345|2|55|4|0|0|0|0|0||sta=10
20721|Band of the Cultist|133369|3|60|4|0|0|0|0|0||agi=12,sta=12,str=7
]==]
ns.GEAR[12] = [==[
4381|Minor Recombobulator|133001|2|23|4|0|0|0|0|0|c|
7506|Gnomish Universal Remote|134376|2|20|4|0|0|0|0|0|c|
7734|Six Demon Bag|133622|3|46|4|0|0|0|0|0||
16022|Arcanite Dragonling|134153|3|50|4|0|0|0|0|0|c|
18637|Major Recombobulator|133867|2|50|4|0|0|0|0|0|c|
260819|EZ-Thro Field Transporter: Gadgetzan|133860|2|55|4|0|0|0|0|0|c|
260820|SAF-T Emergency Ripper: Everlook|133859|2|55|4|0|0|0|0|0|c|
260821|EZ and SAF Field Transporter: Mt. Hyjal|133868|2|60|4|0|0|0|0|0|c|
833|Lifestone|134580|4|51|4|0|0|0|0|0||hp5=15
1713|Ankh of Life|135943|3|40|4|0|0|0|0|0||spi=12
2802|Blazing Emblem|133434|3|38|4|0|0|0|0|0||r_fire=15
5079|Cold Basilisk Eye|133884|2|35|4|0|0|0|0|0||r_frost=9
11302|Uther's Strength|133439|3|47|4|0|0|0|0|0||heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6
14557|The Lion Horn of Stormwind|134229|4|58|4|0|0|0|0|0||def=8
18634|Gyrofreeze Ice Reflector|133860|3|47|4|0|0|0|0|0|c|r_frost=15
18638|Hyper-Radiant Flame Reflector|133862|3|53|4|0|0|0|0|0|c|r_fire=18
18639|Ultra-Flash Shadow Reflector|133874|3|55|4|0|0|0|0|0|c|r_shadow=20
]==]
ns.GEAR[13] = [==[
9718|Reforged Blade of Heroes|135280|3|33|2|7|0|0|25.68|2.2|c|sta=8,str=3
274517|Unerring Purpose|135321|2|56|2|7|0|0|33.39|2.8||ap=16,str=5
282010|Tusk of Grunter|133723|2|47|2|15|0|0|31.18|1.7||agi=4,str=7
282023|Clack's Claw|135663|2|50|2|13|0|0|32.8|2.5||spi=4,str=8
282550|Combat Tuning Wrench|134520|2|38|2|4|0|0|25.0|2.3||agi=5,str=5
282703|Needletooth's Needletooth|134298|2|32|2|15|0|0|19.71|1.7||
284046|Witherheart's Stabber|135637|2|42|2|15|0|0|28.08|1.3||agi=7,spi=2
284157|Ranger Lord's Longsword|135327|2|57|2|7|0|0|37.0|2.5||agi=9,sta=5
284283|Horn of Antilos|135650|2|47|2|15|0|0|30.96|2.6||int=6,sta=5,sp=44
284667|Flame Seared Sword|135312|3|23|2|7|0|0|17.69|2.6||
285043|Snarling Fang|134298|2|42|2|15|0|0|28.06|1.8||ap=9,sta=6
285102|Darkmist Dirk|134298|2|37|2|15|0|0|24.06|1.6||ap=8,sta=5
286996|City Guard's Tarnished Blade|135324|3|29|2|7|0|0|22.4|2.5||sp=5,sta=6
287006|Resurged Axe|132416|3|35|2|0|0|0|27.31|2.6||int=7,sp_arcane=4,sp_fire=4,sp_frost=4,sp_holy=4,sp_nature=4,sp_shadow=4
287034|Grove Subjugator's Blade|135661|3|55|2|15|0|0|39.44|1.8||crit=1,spi=-10,sta=6,sp=68
287045|Ancient Mattock|7816730|3|56|2|0|0|0|40.19|2.6||spi=8,sta=8
727|Notched Shortsword|135274|2|5|2|7|0|0|5.48|2.1||
753|Dragonmaw Shortsword|135346|2|23|2|7|0|0|14.55|2.2||sta=4
754|Shortsword of Vengeance|135312|3|42|2|7|0|0|31.67|2.4||
776|Vendetta|135638|3|26|2|15|0|0|19.23|1.3||agi=7
816|Small Hand Blade|135637|2|6|2|15|0|0|6.0|1.5||agi=1
820|Slicer Blade|135637|2|12|2|15|0|0|8.67|1.5||agi=2
863|Gloom Reaper|132399|2|32|2|0|0|0|19.63|2.7||
864|Knightly Longsword|135328|2|33|2|7|0|0|20.33|1.5||
865|Leaden Mace|133478|2|26|2|4|0|0|16.03|2.9||
871|Flurry Axe|132408|4|42|2|0|0|0|35.33|1.5||
899|Venom Web Fang|134298|2|14|2|15|0|0|9.67|1.5||
934|Stalvan's Reaper|132405|3|32|2|0|0|0|24.83|2.9||
935|Night Watch Shortsword|135327|3|15|2|7|0|0|13.46|2.6||sta=4
936|Midnight Mace|133729|3|33|2|4|0|0|25.8|2.5||r_shadow=10
1207|Murphstar|133490|2|34|2|4|0|0|21.43|2.1||
1265|Scorpion Sting|135302|3|34|2|7|0|0|26.46|2.4||
1287|Giant Tarantula Fang|134298|2|10|2|15|0|0|7.5|1.4||sta=1
1454|Axe of the Enforcer|132415|3|24|2|0|0|0|18.27|2.6||sta=4,str=5
1465|Tigerbane|135651|2|33|2|15|0|0|20.53|1.9||ap=10
1481|Grimclaw|132404|3|22|2|0|0|0|17.25|2.0||
1483|Face Smasher|133045|3|16|2|4|0|0|14.04|2.6||sta=3,str=3
1602|Sickle Axe|132397|3|34|2|0|0|0|26.54|2.6||agi=5,sta=3,str=6
1608|Skullcrusher Mace|133729|2|42|2|4|0|0|28.15|2.7||
1917|Jeweled Dagger|135651|2|7|2|15|0|0|6.56|1.6||sta=1
1935|Assassin's Blade|135660|3|19|2|15|0|0|15.53|1.9||agi=4,str=3
1936|Goblin Screwdriver|135641|3|13|2|15|0|0|12.14|1.4||agi=4
1951|Blackwater Cutlass|135325|3|14|2|7|0|0|12.89|1.9||agi=4
1994|Ebonclaw Reaver|132407|2|41|2|0|0|0|27.22|1.8||
2020|Hollowfang Blade|135652|2|13|2|15|0|0|8.93|1.4||str=2
2078|Northern Shortsword|135321|2|13|2|7|0|0|9.09|2.2||
2079|Sergeant's Warhammer|133048|2|12|2|4|0|0|8.57|2.1||
2080|Hillborne Axe|132402|2|29|2|0|0|0|17.73|2.2||
2088|Long Crawler Limb|133723|2|10|2|15|0|0|7.5|1.6||sta=1
2140|Carving Knife|135637|2|6|2|15|0|0|5.94|1.6||
2163|Shadowblade|135302|4|48|2|15|0|0|38.89|1.8||agi=5,hit=1
2164|Gut Ripper|135311|4|40|2|15|0|0|33.89|1.8||
2194|Diamond Hammer|133043|3|20|2|4|0|0|16.2|2.5||sta=4,str=3
2235|Brackclaw|135651|2|16|2|15|0|0|10.31|1.6||agi=2,str=2
2236|Blackfang|135638|3|20|2|15|0|0|16.33|1.5||r_shadow=5,spi=2
2243|Hand of Edward the Odd|133489|4|57|2|4|0|0|45.0|1.6||int=13,spi=10,sp=90
2266|Stonesplinter Dagger|135644|2|8|2|15|0|0|7.0|1.5||agi=1
2632|Curved Dagger|135637|2|9|2|15|0|0|7.19|1.6||
2819|Cross Dagger|135641|2|23|2|15|0|0|14.62|1.3||
2847|Copper Shortsword|135327|2|4|2|7|0|0|5.4|2.5|c|str=1
2848|Bronze Mace|133483|2|17|2|4|0|0|11.15|2.6|c|sta=3
2849|Bronze Axe|132408|2|18|2|0|0|0|11.6|2.5|c|str=3
2850|Bronze Shortsword|135274|2|19|2|7|0|0|12.2|2.5|c|agi=3
2912|Claw of the Shadowmancer|135652|3|27|2|15|0|0|20.53|1.9||int=2
3184|Hook Dagger|135637|2|15|2|15|0|0|10.0|1.5||
3187|Sacrificial Kris|135639|2|39|2|15|0|0|25.71|1.4||
3225|Bloodstained Knife|135637|2|6|2|15|0|0|5.88|1.7||agi=1
3336|Flesh Piercer|135646|2|24|2|15|0|0|15.25|2.0||
3413|Doomspike|135330|3|22|2|15|0|0|17.33|1.5||sta=3,str=3
3489|Thick War Axe|135419|2|12|2|0|0|0|8.6|2.5|c|sta=1,str=1
3490|Deadly Bronze Poniard|135641|2|20|2|15|0|0|12.78|1.8|c|agi=4
3491|Heavy Bronze Mace|133483|2|20|2|4|0|0|12.86|2.8|c|str=4
3492|Mighty Iron Hammer|133041|2|25|2|4|0|0|15.54|2.8|c|str=5
3848|Big Bronze Knife|135640|2|15|2|15|0|0|10.0|1.9|c|sta=3
3849|Hardened Iron Shortsword|135321|2|27|2|7|0|0|16.67|1.8|c|sta=5
3850|Jade Serpentblade|135346|2|30|2|7|0|0|18.21|2.8|c|agi=4,ap=4
4088|Dreadblade|135351|2|42|2|15|0|0|28.0|1.5||
4090|Mug O' Hurt|132790|3|41|2|4|0|0|31.18|1.7||
4091|Widowmaker|135639|3|42|2|15|0|0|31.58|1.9||agi=8,str=7
4302|Small Green Dagger|135641|2|7|2|15|0|0|6.33|1.5||sta=1
4446|Blackvenom Blade|135638|3|23|2|15|0|0|17.78|1.8||agi=1
4449|Naraxis' Fang|134298|2|24|2|15|0|0|15.31|1.6||
4454|Talon of Vultros|135652|3|23|2|15|0|0|17.5|2.0||agi=6,spi=3
4568|Grunt Axe|132403|2|16|2|0|0|0|10.65|2.3||
4571|War Knife|135651|2|12|2|15|0|0|8.53|1.7||
4825|Callous Axe|132415|2|24|2|0|0|0|15.0|2.8||ap=8
5112|Ritual Blade|135638|2|12|2|15|0|0|8.57|1.4||agi=2
5256|Kovork's Rattle|133491|2|33|2|4|0|0|20.5|3.0||agi=5,str=2
5267|Scarlet Kris|135639|3|58|2|15|0|0|41.33|1.5||agi=10,sta=10
5426|Serpent's Kiss|132417|3|16|2|0|0|0|14.0|2.5||
5540|Pearl-handled Dagger|135641|2|18|2|15|0|0|11.47|1.7|c|agi=2,sta=2
5541|Iridescent Hammer|133042|2|23|2|4|0|0|14.58|2.4|c|sta=3,str=3
5616|Gutwrencher|135341|3|42|2|15|0|0|31.56|1.6||
5752|Wyvern Tailspike|135652|2|22|2|15|0|0|13.89|1.8||
5756|Sliverblade|135660|3|32|2|15|0|0|25.0|1.4||
6331|Howling Blade|135651|3|33|2|15|0|0|25.83|1.8||agi=4
6333|Spikelash Dagger|135646|2|19|2|15|0|0|12.11|1.9||agi=2,sta=2
6660|Julie's Dagger|135643|3|50|2|15|0|0|36.54|1.3||
7166|Copper Dagger|135650|2|6|2|15|0|0|5.88|1.7|c|agi=1
7736|Fight Club|133486|3|34|2|4|0|0|26.59|2.2||sta=4,str=5
7786|Headsplitter|132405|3|25|2|0|0|0|18.91|2.3||sta=5,str=3
7941|Heavy Mithril Axe|132405|2|37|2|0|0|0|24.07|2.7|c|sta=7
7942|Blue Glittering Axe|132394|2|39|2|0|0|0|25.83|2.4|c|agi=8
7943|Wicked Mithril Blade|135280|2|40|2|7|0|0|26.6|2.5|c|agi=4,str=6
7944|Dazzling Mithril Rapier|135340|2|43|2|7|0|0|28.53|1.7|c|agi=8
7945|Big Black Mace|133490|2|41|2|4|0|0|27.31|2.6|c|str=8
7946|Runed Mithril Hammer|133054|2|44|2|4|0|0|29.06|1.6|c|def=4,sta=7
7947|Ebon Shiv|135650|2|46|2|15|0|0|30.29|1.7|c|agi=9
7954|The Shatterer|133055|3|42|2|4|0|0|31.67|2.4|c|
7961|Phantom Blade|135350|3|44|2|7|0|0|32.5|1.6|c|
8006|The Ziggler|135661|3|34|2|15|0|0|26.47|1.7||
8190|Hanzo Sword|135280|3|50|2|7|0|0|36.33|1.5||
8194|Goblin Nutcracker|133043|2|38|2|4|0|0|25.0|2.2||
8196|Ebon Scimitar|135346|2|38|2|7|0|0|25.0|1.9||
8223|Blade of the Basilisk|135353|3|34|2|7|0|0|26.58|1.9||
8225|Tainted Pierce|135340|3|31|2|7|0|0|24.21|1.9||
9359|Southsea Lamp|133942|3|40|2|4|0|0|30.43|2.3||agi=9,sta=4
9378|Shovelphlange's Mining Axe|134708|3|35|2|0|0|0|27.32|2.8||ap=11,str=7
9384|Stonevault Shiv|135654|3|31|2|15|0|0|24.0|1.5||agi=7,sta=3
9386|Excavator's Brand|135432|3|31|2|4|0|0|24.04|2.6||
9392|Annealed Blade|135327|3|35|2|7|0|0|27.22|1.8||sta=6,str=6
9424|Ginn-su Sword|135352|3|36|2|7|0|0|27.94|1.7||agi=8,str=4
9427|Stonevault Bonebreaker|133718|3|37|2|4|0|0|28.7|2.7||agi=4,str=8
9465|Digmaster 5000|134707|3|40|2|0|0|0|30.28|1.8||agi=4
9485|Vibroblade|132405|3|25|2|0|0|0|19.06|1.6||
9488|Oscillating Power Hammer|133045|3|23|2|4|0|0|17.5|2.0||sta=1,str=5
9511|Bloodletter Scalpel|135350|3|41|2|7|0|0|31.11|1.8||
10571|Ebony Boneclub|133727|3|32|2|4|0|0|25.0|1.8||r_shadow=6,str=6
12247|Broad Bladed Knife|135640|2|27|2|15|0|0|16.75|2.0||sta=5
12248|Daring Dirk|135651|2|29|2|15|0|0|17.5|1.6||agi=5
12259|Glinting Steel Dagger|135641|2|31|2|15|0|0|18.82|1.7|c|ap=12
12260|Searing Golden Blade|135641|2|34|2|15|0|0|21.43|1.4|c|int=7,sp_fire=39
12531|Searing Needle|135639|3|46|2|15|0|0|33.89|1.8||
12535|Doomforged Straightedge|135351|3|49|2|7|0|0|35.79|1.9||ap=14,str=10
12774|Dawn's Edge|132396|3|50|2|0|0|0|36.43|2.1|c|crit=1
12777|Blazing Rapier|135340|3|51|2|7|0|0|37.08|2.4|c|
12781|Serenity|133477|3|52|2|4|0|0|37.6|2.5|c|
12783|Heartseeker|135315|3|58|2|15|0|0|41.32|1.9|c|agi=4,crit=1
12792|Volcanic Hammer|133043|2|53|2|4|0|0|34.6|2.5|c|
12794|Masterwork Stormhammer|133041|3|57|2|4|0|0|41.25|1.6|c|
12797|Frostguard|135291|3|58|2|7|0|0|41.43|2.8|c|
12798|Annihilator|132403|3|58|2|0|0|0|41.25|2.4|c|ap=14
12976|Ironpatch Blade|135327|3|15|2|7|0|0|13.46|2.6||sta=2,str=4
12990|Razor's Edge|135578|3|18|2|0|0|0|15.21|2.4||spi=2,str=4
13014|Axe of Rin'ji|132415|3|48|2|0|0|0|35.0|1.9||agi=5,sta=11
13015|Serathil|132399|3|56|2|0|0|0|40.0|1.9||barmor=100,str=9
13032|Sword of Corruption|135327|3|22|2|7|0|0|17.14|2.1||
13033|Zealot Blade|135313|3|29|2|7|0|0|22.14|2.8||int=5,spi=6
13034|Speedsteel Rapier|135340|3|36|2|7|0|0|28.06|1.8||agi=8,sta=3
13035|Serpent Slicer|135343|3|44|2|7|0|0|32.8|2.5||
13036|Assassination Blade|135352|3|52|2|7|0|0|37.59|2.7||crit=1,str=3
14555|Alcor's Sunrazor|135344|4|58|2|15|0|0|45.38|1.3||r_fire=10
15210|Raider Shortsword|135274|2|11|2|7|0|0|8.16|1.9||
15211|Militant Shortsword|135321|2|17|2|7|0|0|11.0|2.5||
15213|Mercenary Blade|135346|2|31|2|7|0|0|18.75|2.4||
15214|Nobles Brand|135321|2|35|2|7|0|0|22.14|2.1||
15216|Rune Sword|135351|2|46|2|7|0|0|30.31|1.6||
15217|Widow Blade|135351|2|49|2|7|0|0|32.25|2.0||
15218|Crystal Sword|135349|2|52|2|7|0|0|33.91|2.3||
15219|Dimensional Blade|135324|2|54|2|7|0|0|35.0|1.6||
15221|Holy War Sword|135276|2|60|2|7|0|0|38.64|2.2||
15224|Battlesmasher|133045|2|20|2|4|0|0|12.78|2.7||
15227|Diamond-Tip Bludgeon|133490|2|44|2|4|0|0|29.17|2.4||
15228|Smashing Star|133729|2|48|2|4|0|0|31.61|2.8||
15229|Blesswind Hammer|133039|2|50|2|4|0|0|32.86|2.1||
15231|Splitting Hatchet|132405|2|26|2|0|0|0|16.11|1.8||
15232|Hacking Cleaver|135649|2|28|2|0|0|0|17.11|1.9||
15235|Crescent Edge|132407|2|43|2|0|0|0|28.57|2.1||
15236|Moon Cleaver|132407|2|47|2|0|0|0|30.91|2.2||
15237|Corpse Harvester|132407|2|50|2|0|0|0|32.69|2.6||
15238|Warlord's Axe|132407|2|53|2|0|0|0|34.57|2.3||
15239|Felstone Reaver|132401|2|56|2|0|0|0|36.5|2.0||
15240|Demon's Claw|132407|2|59|2|0|0|0|38.26|2.3||
15241|Battle Knife|135637|2|21|2|15|0|0|13.44|1.6||
15242|Honed Stiletto|135637|2|25|2|15|0|0|15.71|1.4||
15243|Deadly Kris|135637|2|31|2|15|0|0|18.93|1.4||
15244|Razor Blade|135637|2|37|2|15|0|0|23.82|1.7||
15245|Vorpal Dagger|135639|2|45|2|15|0|0|29.69|1.6||
15246|Demon Blade|135639|2|57|2|15|0|0|36.94|1.8||
15247|Bloodstrike Dagger|135639|2|59|2|15|0|0|38.24|1.7||
17015|Dark Iron Reaver|135358|3|60|2|7|0|0|42.71|2.4|c|r_fire=6,sta=10
17016|Dark Iron Destroyer|132403|3|60|2|0|0|0|42.71|2.4|c|r_fire=6,str=10
17054|Joonho's Mercy|135351|3|45|2|7|0|0|33.33|2.1||
17055|Changuk Smasher|133054|3|47|2|4|0|0|34.74|1.9||int=7,spi=5,sta=7
17704|Edge of Winter|132397|2|33|2|0|0|0|20.54|2.8|c|sta=3
19166|Black Amnesty|135648|4|60|2|15|0|0|47.81|1.6|c|
19168|Blackguard|135349|4|60|2|7|0|0|51.67|1.8|c|parry=1,sta=12
19170|Ebon Hand|133056|4|60|2|4|0|0|51.6|2.5|c|r_fire=7,sta=9
19808|Rockhide Strongfish|133913|2|40|2|4|0|0|26.6|2.5||sta=8
19921|Zulian Hacker|132399|3|60|2|0|0|0|42.71|2.4||
22384|Persuader|133045|4|58|2|4|0|0|45.71|2.8|c|crit=1,hit=1
24222|The Shadowfoot Stabber|135654|3|52|2|15|0|0|37.5|1.8||ap=18,sta=8
250602|Brass Knuckles|132938|2|16|2|13|0|0|10.42|2.4|c|agi=2,sta=2
250604|Iron Fists|132945|2|26|2|13|0|0|16.25|2.4|c|agi=5
250607|Mithril Shortsword|135641|2|36|2|15|0|0|22.94|1.7|c|ap=14
250609|Mithril Claws|134295|2|40|2|13|0|0|26.54|2.6|c|agi=5,str=6
250611|Mithril Stiletto|135641|2|42|2|15|0|0|28.06|1.8|c|agi=8
250616|Bold Dirk|135637|2|52|2|15|0|0|33.89|1.8|c|agi=6,ap=16
250618|Bagh Nakh|134296|3|58|2|13|0|0|41.48|2.7|c|agi=13,sta=5
279259|Ironwood Blade|135277|4|60|2|7|0|0|47.29|2.4|c|hit=1,sta=12,str=8
279261|Greenhammer|7957558|4|60|2|4|0|0|47.39|2.3|c|agi=8,hit=1,sta=12
]==]
ns.GEAR[14] = [==[
282555|Shadowforge Shield|134949|2|37|4|6|0|1148|0|0||sp=8,sta=7,bv=18
284066|Husk of the Husk|134970|2|59|4|6|0|1946|0|0||heal=18,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=12,bv=37
286609|Krellack's Carapace|134967|2|53|4|6|0|1776|0|0||def=7,spi=6,bv=32
286982|Unearthed Barrier|134948|3|27|4|6|0|699|0|0||sta=8,bv=15
1168|Skullflame Shield|134947|4|54|4|6|0|2256|0|0||r_fire=10,r_shadow=10,bv=40
1169|Blackskull Shield|136162|4|41|4|6|0|1795|0|0||barmor=100,exp=10,hp5=15,sta=5,bv=30
1203|Aegis of Stormwind|134952|3|49|4|6|0|1867|0|0||sta=15,str=6,bv=33
1204|The Green Tower|134952|4|36|4|6|0|1308|0|0||sta=7,str=7,bv=25
1979|Wall of the Dead|134948|4|45|4|6|0|1937|0|0||sta=15,str=11,bv=34
2021|Green Carapace Shield|134321|2|16|4|6|0|428|0|0||r_nature=4
2040|Troll Protector|134962|3|43|4|6|0|1676|0|0||block=2,sta=10,bv=27
3651|Veteran Shield|134955|2|10|4|6|0|328|0|0||str=2
3652|Hunting Buckler|134955|2|9|4|6|0|311|0|0||int=1,sta=1
3653|Ceremonial Buckler|134955|2|10|4|6|0|328|0|0||spi=2
3654|Brackwater Shield|134955|2|9|4|6|0|311|0|0||agi=1,sta=1
3655|Burnished Shield|134949|2|16|4|6|0|428|0|0||sta=3,str=2
3656|Lambent Scale Shield|134949|2|22|4|6|0|528|0|0||sta=2,str=4
4064|Emblazoned Buckler|134955|2|25|4|6|0|578|0|0||spi=5,sta=2
4065|Combat Shield|134951|2|31|4|6|0|678|0|0||sta=2,str=7
4066|Insignia Buckler|134956|2|30|4|6|0|661|0|0||spi=7,sta=3
4067|Glyphed Buckler|134956|2|34|4|6|0|728|0|0||spi=7,sta=4
4068|Chief Brigadier Shield|134952|2|35|4|6|0|963|0|0||sta=9,bv=17
4069|Blackforge Buckler|134956|2|42|4|6|0|1465|0|0||spi=10,sta=3,bv=22
4070|Jouster's Crest|134948|2|36|4|6|0|1051|0|0||barmor=50,sta=9,bv=17
4290|Dust Bowl|134955|2|13|4|6|0|378|0|0||spi=2,str=2
4444|Black Husk Shield|134321|2|21|4|6|0|511|0|0||spi=4,sta=3
4477|Nefarious Buckler|134948|2|31|4|6|0|678|0|0||sta=7,str=3
4820|Guardian Buckler|134956|2|20|4|6|0|495|0|0||spi=3,sta=3
4821|Bear Buckler|134955|2|18|4|6|0|461|0|0||sta=3,str=3
4822|Owl's Disk|134955|2|18|4|6|0|461|0|0||int=4
6203|Thuggish Shield|134955|2|8|4|6|0|274|0|0||str=1
6380|Inscribed Buckler|134955|2|13|4|6|0|378|0|0||int=2,spi=2
6383|Forest Buckler|134955|2|19|4|6|0|478|0|0||int=4,sta=2
6400|Glimmering Shield|134951|2|26|4|6|0|595|0|0||sta=3,str=4
6559|Bard's Buckler|134955|2|11|4|6|0|345|0|0||
6560|Soldier's Shield|134956|2|12|4|6|0|361|0|0||
6571|Scouting Buckler|134948|2|17|4|6|0|445|0|0||
6572|Defender Shield|134952|2|18|4|6|0|461|0|0||
6598|Dervish Buckler|134956|2|23|4|6|0|545|0|0||
6599|Battleforge Shield|134951|2|24|4|6|0|561|0|0||
7108|Infantry Shield|134955|2|6|4|6|0|207|0|0||
7330|Infiltrator Buckler|134955|2|28|4|6|0|628|0|0||
7331|Phalanx Shield|134953|2|29|4|6|0|645|0|0||
7463|Sentinel Buckler|134956|2|33|4|6|0|711|0|0||
7465|Knight's Crest|134952|2|34|4|6|0|728|0|0||
7495|Captain's Buckler|134956|2|39|4|6|0|1380|0|0||bv=20
7496|Field Plate Shield|134951|2|38|4|6|0|1257|0|0||bv=19
7536|Champion's Wall Shield|134949|2|43|4|6|0|1493|0|0||bv=23
7537|Gothic Shield|134953|2|44|4|6|0|1521|0|0||bv=23
7787|Resplendent Guardian|134948|3|26|4|6|0|680|0|0||block=1,sta=7,bv=14
8134|Myrmidon's Defender|134948|2|46|4|6|0|1578|0|0||agi=2,spi=11,sta=2,bv=25
8135|Chromite Shield|134950|2|41|4|6|0|1436|0|0||sta=10,str=3,bv=21
8275|Ebonhold Buckler|134950|2|51|4|6|0|1720|0|0||spi=12,sta=4,bv=30
8282|Valorous Shield|134948|2|46|4|6|0|1578|0|0||sta=9,str=6,bv=25
8313|Hero's Buckler|134953|2|57|4|6|0|1890|0|0||int=12,str=7,bv=36
8320|Alabaster Shield|134950|2|52|4|6|0|1748|0|0||sta=13,str=3,bv=31
9753|Nomad Buckler|134956|2|7|4|6|0|239|0|0||
9764|Cadet Shield|134955|2|8|4|6|0|274|0|0||
9778|Bandit Buckler|134955|2|15|4|6|0|411|0|0||
9790|Raider's Shield|134955|2|14|4|6|0|395|0|0||
9804|Superior Buckler|134955|2|21|4|6|0|511|0|0||
9816|Fortified Shield|134953|2|20|4|6|0|495|0|0||
9830|Scaled Shield|134956|2|27|4|6|0|611|0|0||
9843|Banded Shield|134955|2|28|4|6|0|628|0|0||
9858|Archer's Buckler|134955|2|31|4|6|0|678|0|0||
9873|Renegade Shield|134953|2|32|4|6|0|695|0|0||
9899|Jazeraint Shield|134951|2|37|4|6|0|1148|0|0||bv=18
9918|Brigade Defender|134949|2|40|4|6|0|1408|0|0||bv=20
9935|Embossed Plate Shield|134951|2|40|4|6|0|1408|0|0||bv=20
9958|Warmonger's Buckler|134948|2|45|4|6|0|1550|0|0||bv=24
9974|Overlord's Shield|135971|2|47|4|6|0|1606|0|0||bv=26
10078|Lord's Crest|135964|2|48|4|6|0|1635|0|0||bv=27
10093|Revenant Deflector|134952|2|49|4|6|0|1663|0|0||bv=28
10158|Mercurial Guard|134951|2|59|4|6|0|1946|0|0||bv=37
10195|Crusader's Shield|134956|2|50|4|6|0|1691|0|0||bv=29
10204|Heavy Lamellar Shield|134955|2|50|4|6|0|1691|0|0||bv=29
10271|Masterwork Shield|134948|2|60|4|6|0|1975|0|0||bv=38
10362|Ornate Shield|135940|2|53|4|6|0|1776|0|0||bv=32
10363|Engraved Wall|134949|2|55|4|6|0|1833|0|0||bv=34
10364|Templar Shield|134951|2|53|4|6|0|1776|0|0||bv=32
10365|Emerald Shield|134950|2|54|4|6|0|1805|0|0||bv=33
10366|Demon Guard|136185|2|58|4|6|0|1918|0|0||bv=36
10367|Hyperion Shield|135940|2|60|4|6|0|1975|0|0||bv=38
12997|Redbeard Crest|134948|3|19|4|6|0|547|0|0||sta=3,str=6,bv=11
13079|Shield of Thorsen|134956|3|25|4|6|0|661|0|0||barmor=50,str=7,bv=14
13081|Skullance Shield|134948|3|33|4|6|0|814|0|0||agi=4,sta=5,str=8,bv=19
13082|Mountainside Buckler|134961|3|41|4|6|0|1612|0|0||int=5,spi=12,bv=25
13083|Garrett Family Crest|134951|3|57|4|6|0|2121|0|0||agi=5,int=4,spi=17,bv=39
14607|Hawkeye's Buckler|134956|2|32|4|6|0|695|0|0||int=6,str=5
14608|Dokebi Buckler|134955|2|26|4|6|0|595|0|0||int=5,sta=3
14729|War Paint Shield|134964|2|15|4|6|0|411|0|0||spi=2,str=2
14777|Ravager's Shield|134948|2|39|4|6|0|1380|0|0||int=7,spi=6,str=3,bv=20
14780|Khan's Buckler|134951|2|44|4|6|0|1521|0|0||agi=3,int=9,sta=5,bv=23
14790|Protector Buckler|134948|2|49|4|6|0|1663|0|0||agi=3,int=10,spi=5,bv=28
14800|Bloodlust Buckler|134955|2|54|4|6|0|1805|0|0||int=7,spi=11,bv=33
14812|Warstrike Buckler|134966|2|59|4|6|0|1946|0|0||spi=15,sta=3,bv=37
14825|Symbolic Crest|134961|2|38|4|6|0|1257|0|0||spi=4,sta=7,str=4,bv=19
14842|Tyrant's Shield|134963|2|43|4|6|0|1493|0|0||sta=5,str=9,bv=23
14852|Sunscale Shield|134948|2|49|4|6|0|1663|0|0||spi=3,sta=10,str=5,bv=28
14902|Saltstone Shield|134958|2|36|4|6|0|1051|0|0||bv=17
14912|Brutish Shield|134948|2|45|4|6|0|1550|0|0||bv=24
14916|Jade Deflector|134967|2|48|4|6|0|1635|0|0||bv=27
14930|Lofty Shield|134963|2|52|4|6|0|1748|0|0||bv=31
14947|Warbringer's Shield|134965|2|41|4|6|0|1436|0|0||bv=21
14954|Bloodforged Shield|134951|2|46|4|6|0|1578|0|0||bv=25
14964|High Chief's Shield|134966|2|51|4|6|0|1720|0|0||bv=30
14973|Glorious Shield|134961|2|55|4|6|0|1833|0|0||bv=34
14982|Exalted Shield|134948|2|60|4|6|0|1975|0|0||bv=38
15014|Lupine Buckler|134955|2|12|4|6|0|361|0|0||
15113|Rigid Buckler|134955|2|18|4|6|0|461|0|0||
15123|Robust Buckler|134956|2|23|4|6|0|545|0|0||
15133|Cutthroat's Buckler|134955|2|28|4|6|0|628|0|0||
15145|Ghostwalker Buckler|134956|2|31|4|6|0|678|0|0||
15298|Grizzly Buckler|134956|2|8|4|6|0|274|0|0||
15307|Feral Buckler|134955|2|14|4|6|0|395|0|0||
15332|Wrangler's Buckler|134948|2|22|4|6|0|528|0|0||
15342|Pathfinder Guard|134967|2|25|4|6|0|578|0|0||
15352|Headhunter's Buckler|134967|2|29|4|6|0|645|0|0||
15367|Trickster's Protector|134962|2|34|4|6|0|728|0|0||
15486|War Torn Shield|134954|2|7|4|6|0|239|0|0||
15494|Bloodspattered Shield|134960|2|13|4|6|0|378|0|0||
15504|Outrunner's Shield|134956|2|17|4|6|0|445|0|0||
15512|Grunt's Shield|134957|2|19|4|6|0|478|0|0||
15522|Spiked Chain Shield|134953|2|24|4|6|0|561|0|0||
15530|Sentry's Shield|134955|2|26|4|6|0|595|0|0||
15543|Wicked Chain Shield|134955|2|29|4|6|0|645|0|0||
15552|Thick Scale Shield|134953|2|31|4|6|0|678|0|0||
15563|Pillager's Shield|134953|2|32|4|6|0|695|0|0||
15569|Marauder's Crest|134952|2|35|4|6|0|963|0|0||bv=17
15584|Sparkleshell Shield|134951|2|36|4|6|0|1051|0|0||bv=17
15592|Steadfast Buckler|134957|2|38|4|6|0|1257|0|0||bv=19
15604|Ancient Defender|134949|2|41|4|6|0|1436|0|0||bv=21
15618|Bonelink Wall Shield|134949|2|42|4|6|0|1465|0|0||bv=22
15621|Gryphon Mail Buckler|134948|2|46|4|6|0|1578|0|0||bv=25
15633|Formidable Crest|134950|2|47|4|6|0|1606|0|0||bv=26
15648|Ironhide Shield|134965|2|51|4|6|0|1720|0|0||bv=30
15657|Merciless Shield|134948|2|52|4|6|0|1748|0|0||bv=31
15667|Impenetrable Wall|134949|2|56|4|6|0|1861|0|0||bv=35
15675|Magnificent Guard|134951|2|57|4|6|0|1890|0|0||bv=36
15687|Triumphant Shield|134948|2|60|4|6|0|1975|0|0||bv=38
15887|Heroic Guard|134950|2|57|4|6|0|1890|0|0||bv=36
15890|Vanguard Shield|134956|2|54|4|6|0|1805|0|0||spi=5,sta=12,bv=33
15891|Hulking Shield|134965|2|21|4|6|0|511|0|0||sta=5
15892|Slayer's Shield|134961|2|27|4|6|0|611|0|0||agi=3,str=6
15893|Prospector's Buckler|134955|2|16|4|6|0|428|0|0||int=3,sta=1
15894|Bristlebark Buckler|134955|2|20|4|6|0|495|0|0||agi=2,int=4
15943|Imbued Shield|134956|2|56|4|6|0|1861|0|0||sta=14,str=3,bv=35
15990|Enduring Shield|134951|2|34|4|6|0|728|0|0||agi=3,sta=4,str=6
15991|Warleader's Shield|134953|2|58|4|6|0|1918|0|0||agi=4,sta=14,bv=36
18168|Force Reactive Disk|135741|4|60|4|6|0|2468|0|0|c|barmor=80,sta=11,bv=44
18673|Avalanchion's Stony Hide|134949|3|55|4|6|0|2057|0|0||bv=50,sta=16
22198|Jagged Obsidian Shield|134968|4|60|4|6|0|2645|0|0|c|block=2,r_arcane=5,r_fire=5,r_frost=5,r_nature=5,r_shadow=5,bv=48
279262|Evergreen Shield|7956963|4|60|4|6|0|2468|0|0|c|crit=1,heal=23,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,sta=16,bv=44
]==]
ns.GEAR[15] = [==[
281600|Wail of Death|135474|2|56|2|19|0|0|54.17|1.8||spi=4,sta=6
282020|Stonegaze Wand|135465|2|46|2|19|0|0|42.33|1.5||heal=7,sta=6
282029|Reaver's Repeater|135616|2|53|2|3|0|0|27.04|2.7||rap=13,sta=5
284050|High Elf's Recurve|135493|2|46|2|2|0|0|23.6|2.5||agi=3
284070|Dreadwhisper's Touch|135645|2|55|2|19|0|0|53.12|1.6||sta=11
284587|Ankle Slicers|135431|4|58|2|16|0|0|40.83|1.8||ap=12,sta=9
284859|Silithid Sinew Crossbow|135533|2|44|2|18|0|0|22.78|2.7||agi=3,sta=5
285100|Serrated Raptor Teeth|133724|2|35|2|16|0|0|19.71|1.7||agi=4
285284|Balanced Knives|135662|2|51|2|16|0|0|30.0|1.7||
287004|Touch of the Depths|135467|3|35|2|19|0|0|37.11|1.9||int=5,sp_frost=5
287026|Escape Plan|134536|3|49|2|3|0|0|27.86|2.8||agi=11
287036|Satyr's Touch|135469|3|54|2|19|0|0|58.42|1.9||hit=0.5,sta=9
287068|Excavated Dagger|135655|3|28|2|16|0|0|19.17|1.8||agi=4,str=4
287070|Skypierce Javelin|135128|3|40|2|16|0|0|27.41|2.9||crit=0.5,str=3
2098|Double-barreled Shotgun|135617|3|22|2|3|0|0|13.26|2.3||agi=3,str=3
2099|Dwarven Hand Cannon|135618|4|53|2|3|0|0|32.76|2.9||
2100|Precisely Calibrated Boomstick|135615|4|43|2|3|0|0|27.78|2.7||agi=7,crit=0.5
2824|Hurricane|135500|4|48|2|2|0|0|30.37|2.7||
2825|Bow of Searing Arrows|135497|4|37|2|2|0|0|25.0|2.7||
3021|Ranger Bow|135499|3|20|2|2|0|0|12.59|2.7||agi=1
3036|Heavy Shortbow|135500|2|10|2|2|0|0|6.0|2.5||str=1
3037|Whipwood Recurve Bow|135500|2|29|2|2|0|0|13.61|1.8||sta=4
3039|Short Ash Bow|135491|2|18|2|2|0|0|9.21|1.9||spi=2
3040|Hunter's Muzzle Loader|135610|2|14|2|3|0|0|7.5|1.8||rap=5
3041|"Mage-Eye" Blunderbuss|135614|2|26|2|3|0|0|12.5|2.8||agi=4
3042|BKP "Sparrow" Smallbore|135610|2|28|2|3|0|0|13.24|1.7||agi=4
3430|Sniper Rifle|135614|2|39|2|3|0|0|20.17|3.0||
4087|Trueshot Bow|135498|2|36|2|2|0|0|18.16|1.9||
4089|Ricochet Blunderbuss|135612|2|43|2|3|0|0|22.39|2.3||
4362|Rough Boomstick|135612|2|5|2|3|0|0|4.13|2.3|c|sta=1
4369|Deadly Blunderbuss|135616|2|16|2|3|0|0|8.27|2.6|c|agi=2
4372|Lovingly Crafted Boomstick|135616|2|19|2|3|0|0|9.72|1.8|c|spi=3
4379|Silver-plated Shotgun|135616|2|21|2|3|0|0|10.37|2.7|c|sta=3
4383|Moonsight Rifle|135615|2|24|2|3|0|0|11.76|1.7|c|hit=0.3
4474|Ravenwood Bow|135498|2|29|2|2|0|0|13.86|2.2||agi=3,int=3
4576|Light Bow|135495|2|16|2|2|0|0|7.94|1.7||agi=2
4577|Compact Shotgun|135612|2|8|2|3|0|0|5.25|2.0||sta=1
5069|Fire Wand|135139|2|7|2|19|0|0|8.67|1.5||sp_fire=1
5071|Shadow Wand|135645|2|9|2|19|0|0|10.36|1.4||sp_shadow=1
5207|Opaque Wand|135469|2|15|2|19|0|0|15.0|1.4||sp_holy=3
5212|Blazing Wand|135139|2|12|2|19|0|0|12.67|1.5||sp_fire=1
5213|Scorching Wand|135468|2|30|2|19|0|0|28.85|1.3||sp_fire=6
5214|Wand of Eventide|135463|2|27|2|19|0|0|25.77|1.3||sp=5
5215|Ember Wand|135473|2|36|2|19|0|0|33.67|1.5||
5216|Umbral Wand|135468|2|40|2|19|0|0|35.67|1.5||
5245|Summoner's Wand|135144|2|29|2|19|0|0|28.06|1.8||int=4
6315|Steelarrow Crossbow|135530|2|22|2|18|0|0|10.88|3.4||agi=3
7729|Chesterfall Musket|135615|3|28|2|3|0|0|16.52|2.3||sta=6
8180|Hunting Bow|135491|2|6|2|2|0|0|4.62|2.6||
8183|Precision Bow|135492|2|22|2|2|0|0|10.96|2.6||hit=0.3
8184|Firestarter|135473|2|24|2|19|0|0|23.33|1.5||sp_fire=4
8186|Dire Wand|135468|2|21|2|19|0|0|20.29|1.7||sta=3
8188|Explosive Shotgun|135617|2|32|2|3|0|0|15.24|2.1||str=5
9381|Earthen Rod|135154|3|33|2|19|0|0|35.59|1.7||heal=9,r_nature=5,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
9422|Shadowforge Bushmaster|134536|3|38|2|3|0|0|22.76|2.9||r_shadow=8
9426|Monolithic Bow|135489|3|36|2|2|0|0|21.85|2.7||agi=3,str=6
9483|Flaming Incinerator|135432|3|44|2|19|0|0|47.22|1.8||r_fire=6
9487|Hi-Tech Supergun|135615|3|24|2|3|0|0|14.35|2.3||def=3
10508|Mithril Blunderbuss|135616|2|36|2|3|0|0|17.93|2.9|c|agi=5
10510|Mithril Heavy-bore Rifle|135616|2|39|2|3|0|0|20.17|2.9|c|rap=14
10567|Quillshooter|135489|3|33|2|2|0|0|20.18|2.8||
10572|Freezing Shard|135463|3|34|2|19|128|0|35.77|1.3||sp_frost=10
10624|Stinging Bow|135496|3|42|2|2|0|0|24.52|2.1||ap=14,str=3
11287|Lesser Magic Wand|135139|2|5|2|19|0|0|11.33|1.5|c|sp=1
11288|Greater Magic Wand|135144|2|13|2|19|0|0|17.5|1.8|c|sp=2
11289|Lesser Mystic Wand|135139|2|26|2|19|0|0|25.38|1.3|c|int=4
11303|Fine Shortbow|135495|2|11|2|2|0|0|6.18|1.7||agi=1
11304|Fine Longbow|135490|2|14|2|2|0|0|7.41|2.7||ap=4
11305|Dense Shortbow|135495|2|30|2|2|0|0|14.21|1.9||def=3
11306|Sturdy Recurve|135495|2|27|2|2|0|0|12.95|2.2||sta=4
11307|Massive Longbow|135489|2|42|2|2|0|0|21.96|2.8||bv=9
11308|Sylvan Shortbow|135495|2|44|2|2|0|0|22.75|2.0||r_nature=6
12984|Skycaller|135464|3|16|2|19|0|0|21.56|1.6||sp_arcane=6
13004|Torch of Austen|135473|3|53|2|19|0|0|56.79|1.4||r_fire=10
13019|Harpyclaw Short Bow|135499|3|27|2|2|0|0|16.11|1.8||int=4
13020|Skystriker Bow|135499|3|34|2|2|0|0|20.71|2.1||agi=5,int=5
13021|Needle Threader|135496|3|42|2|2|0|0|24.5|2.0||spi=4,sta=6
13022|Gryphonwing Long Bow|135499|3|50|2|2|0|0|28.33|2.7||agi=8,sta=4
13023|Eaglehorn Long Bow|135499|3|58|2|2|0|0|32.22|1.8||agi=10,sta=4
13037|Crystalpine Stinger|135533|3|27|2|18|0|0|15.89|2.8||agi=4,int=4
13038|Swiftwind|135533|3|35|2|18|0|0|21.25|2.0||agi=7
13039|Skull Splitting Crossbow|135533|3|43|2|18|0|0|25.19|2.6||ap=14,str=3
13040|Heartseeking Crossbow|135533|3|51|2|18|0|0|28.87|3.1||agi=9,sta=4
13062|Thunderwood|135139|3|22|2|19|0|0|27.11|1.9||sp=6
13063|Starfaller|135139|3|29|2|19|0|0|32.86|1.4||int=4,sp_arcane=6
13064|Jaina's Firestarter|135471|3|37|2|19|0|0|39.38|1.6||int=6,spi=3
13065|Wand of Allistarj|135471|3|45|2|19|0|0|48.42|1.9||r_arcane=9
13136|Lil Timmy's Peashooter|135617|3|16|2|3|0|0|10.96|2.6||agi=4
13137|Ironweaver|135617|3|29|2|3|0|0|17.31|2.6||def=3,sta=4
13138|The Silencer|135617|3|37|2|3|0|0|22.32|2.8||ap=14
13139|Guttbuster|135617|3|45|2|3|0|0|26.11|2.7||agi=8,str=3
13146|Shell Launcher Shotgun|135617|3|53|2|3|0|0|29.78|2.3||
15279|Ivory Wand|135469|2|46|2|19|0|0|42.14|1.4||
15280|Wizard's Hand|135468|2|48|2|19|0|0|44.44|1.8||
15281|Glowstar Rod|135147|2|52|2|19|0|0|50.0|1.5||
15282|Dragon Finger|135468|2|55|2|19|0|0|53.21|1.4||
15283|Lunar Wand|135143|2|59|2|19|0|0|56.76|1.7||
15284|Long Battle Bow|135489|2|24|2|2|0|0|11.82|2.2||str=3
15285|Archer's Longbow|135491|2|27|2|2|0|0|12.88|2.6||rap=9
15286|Long Redwood Bow|135498|2|30|2|2|0|0|14.29|2.8||sta=4
15287|Crusader Bow|135490|2|40|2|2|0|0|20.91|2.2||
15288|Blasthorn Bow|135495|2|56|2|2|0|0|28.27|2.6||
15289|Archstrike Bow|135494|2|60|2|2|0|0|30.22|2.3||
15291|Harpy Needler|135496|2|46|2|2|0|0|23.7|2.7||
15294|Siege Bow|135495|2|48|2|2|0|0|24.64|2.8||
15295|Quillfire Bow|135498|2|50|2|2|0|0|25.65|2.3||
15296|Hawkeye Bow|135500|2|58|2|2|0|0|29.41|1.7||
15322|Smoothbore Gun|135610|2|34|2|3|0|0|16.6|2.5||spi=5
15323|Percussion Shotgun|135610|2|45|2|3|0|0|23.26|2.3||
15324|Burnside Rifle|135610|2|51|2|3|0|0|26.0|2.5||
15325|Sharpshooter Harquebus|135615|2|55|2|3|0|0|27.95|2.2||
15995|Thorium Rifle|135616|2|47|2|3|0|0|24.2|2.5|c|rap=17
16004|Dark Iron Rifle|135617|3|50|2|3|0|0|28.33|2.7|c|
16007|Flawless Arcanite Rifle|135612|3|56|2|3|0|0|31.17|3.0|c|rap=10,sta=9
18282|Core Marksman Rifle|135614|4|60|2|3|0|0|36.8|2.5|c|hit=1,rap=22
18338|Wand of Arcane Potency|135464|3|54|2|19|0|0|58.44|1.6||sp_arcane=16
20722|Crystal Slugthrower|135612|3|60|2|3|0|0|33.39|2.8||ap=20,sta=4
21800|Silithid Husked Launcher|135619|3|60|2|3|0|0|35.0|2.8||agi=4,sta=10
21801|Antenna of Invigoration|135466|3|60|2|19|0|0|71.56|1.6||heal=13,int=4,mp5=3
217287|Greater Mystic Wand|135469|2|30|2|19|0|0|29.0|2.0|c|sp=5
249144|Twisted Nether Wand|135465|2|37|2|19|0|0|34.0|1.5|c|sp=6
249232|Lesser Eternal Wand|135467|2|49|2|19|0|0|45.75|2.0|c|sp=8
249234|Dreambough Wand|135466|2|43|2|19|0|0|39.17|1.8|c|sp=7
249237|Greater Eternal Wand|135475|2|55|2|19|0|0|53.33|1.5|c|sp=9
279246|Torch of Light|135432|4|60|2|19|0|0|76.76|1.7|c|heal=17,sp_arcane=6,sp_fire=6,sp_frost=6,sp_holy=6,sp_nature=6,sp_shadow=6,spi=11
279273|Hyper Deluxe Sniper Rifle Mk XVII|135614|4|60|2|3|0|0|36.8|2.5|c|rap=21,spi=6,sta=8
]==]
ns.GEAR[16] = [==[
281599|Ragged Colors|133757|2|55|4|1|0|39|0|0||ap=25,spi=5
282005|Saltwater Shawl|133757|2|40|4|1|0|30|0|0||int=7,spi=7
284197|Hide of Mongress|133755|2|47|4|1|0|34|0|0||def=5,sta=8
284262|Howling Hide|133770|2|52|4|1|0|37|0|0||str=12
284866|Windserpent Scaled Cloak|133769|2|46|4|1|0|33|0|0||agi=10,hit=0.5
286572|Ogre Casting Cloak|133764|2|46|4|1|0|33|0|0||sp=5,str=10
286994|Tattered Kirin Tor Cloak|133757|3|28|4|1|0|25|0|0||hit=0.5,int=8
287044|Predator's Shroud|133769|3|55|4|1|0|43|0|0||agi=9,ap=11,sta=14
1190|Overseer's Cloak|133760|2|15|4|1|0|17|0|0||sta=3
1355|Buckskin Cape|134354|2|12|4|1|0|15|0|0||agi=3
1930|Stonemason Cloak|133763|2|13|4|1|0|16|0|0||sta=3
2059|Sentry Cloak|133756|3|19|4|1|0|21|0|0||agi=4,sta=5
2241|Desperado Cape|133756|2|18|4|1|0|18|0|0||sta=4
2284|Rat Cloth Cloak|133762|2|12|4|1|0|15|0|0||sta=3
2308|Fine Leather Cloak|133762|2|10|4|1|0|14|0|0|c|sta=2
2310|Embossed Leather Cloak|133150|2|8|4|1|0|12|0|0|c|agi=1
2316|Dark Leather Cloak|133762|2|17|4|1|0|18|0|0|c|agi=3,str=2
2580|Reinforced Linen Cape|133759|2|7|4|1|0|11|0|0|c|sp=1
2584|Woolen Cape|133762|2|11|4|1|0|15|0|0|c|sp=1,spi=1
3008|Wendigo Fur Cloak|133756|2|6|4|1|0|10|0|0||str=1
3018|Hide of Lupos|134367|2|20|4|1|0|19|0|0||agi=4,sta=3
3322|Wispy Cloak|133763|2|5|4|1|0|10|0|0||spi=1
3475|Cloak of Flames|133760|4|60|4|1|0|50|0|0||hit=1,r_fire=7
3719|Hillman's Cloak|133759|2|25|4|1|0|21|0|0|c|sp=5,sta=4
4311|Heavy Woolen Cloak|133766|2|16|4|1|0|17|0|0|c|sp=4,spi=4
4326|Long Silken Cloak|133754|2|32|4|1|0|24|0|0|c|int=5,sp=6
4327|Icy Cloak|133756|3|35|4|1|0|29|0|0|c|r_frost=8,sp=7,spi=6
4447|Cloak of Night|133756|2|23|4|1|0|21|0|0||agi=6
4462|Cloak of Rot|133754|2|28|4|1|0|23|0|0||int=8,sta=-6
4695|Burnished Cloak|133758|2|13|4|1|0|16|0|0||sta=3
4701|Inscribed Cloak|133763|2|11|4|1|0|15|0|0||sta=2
4706|Lambent Scale Cloak|133758|2|19|4|1|0|19|0|0||spi=2,str=4
4710|Forest Cloak|133761|2|17|4|1|0|18|0|0||int=2,sta=3
4711|Glimmering Cloak|133762|2|23|4|1|0|21|0|0||spi=5,sta=2
4713|Silver-thread Cloak|133754|2|21|4|1|0|20|0|0||int=4,spi=2
4715|Emblazoned Cloak|133760|2|22|4|1|0|20|0|0||spi=2,sta=5
4716|Combat Cloak|133766|2|27|4|1|0|22|0|0||spi=2,sta=6
4719|Nightsky Cloak|132682|2|27|4|1|0|22|0|0||spi=6,sta=2
4722|Insignia Cloak|133767|2|27|4|1|0|22|0|0||spi=6,sta=2
4726|Chief Brigadier Cloak|133754|2|31|4|1|0|24|0|0||agi=3,sta=7
4732|Glyphed Cloak|132655|2|32|4|1|0|24|0|0||int=7,sta=2
4735|Mistscape Cloak|133765|2|36|4|1|0|27|0|0||spi=8,sta=3
4771|Harvest Cloak|133762|2|12|4|1|0|15|0|0||spi=2
4790|Inferno Cloak|133770|2|20|4|1|0|19|0|0||r_fire=5
4792|Spirit Cloak|133763|2|18|4|1|0|18|0|0||spi=4
4793|Sylvan Cloak|133753|2|19|4|1|0|19|0|0||spi=4,sta=2
4797|Fiery Cloak|133760|2|20|4|1|0|19|0|0||r_fire=5
4798|Heavy Runed Cloak|133754|2|20|4|1|0|19|0|0||spi=3,sta=3
4799|Antiquated Cloak|133754|2|18|4|1|0|18|0|0||spi=4
5111|Rathorian's Cape|133150|2|12|4|1|0|15|0|0||sta=3
5181|Vibrant Silk Cape|133754|2|31|4|1|0|24|0|0||int=1,spi=8
5257|Dark Hooded Cape|133756|3|34|4|1|0|28|0|0||agi=10,str=4
5542|Pearl-clasped Cloak|133763|2|14|4|1|0|16|0|0|c|int=3,sp=2
5751|Webwing Cloak|133762|2|22|4|1|0|20|0|0||agi=5
5965|Guardian Cloak|133755|2|32|4|1|0|24|0|0|c|int=5,sp=6
5969|Regent's Cloak|133766|2|19|4|1|0|19|0|0||spi=5
5971|Feathered Cape|133756|2|23|4|1|0|21|0|0||agi=2,sta=5
6179|Privateer's Cape|133754|2|16|4|1|0|17|0|0||agi=3,sta=3
6378|Seer's Cape|133757|2|12|4|1|0|15|0|0||int=2,spi=2
6381|Bright Cloak|133762|2|18|4|1|0|18|0|0||spi=3,sta=2
6417|Aurora Cloak|133756|2|32|4|1|0|24|0|0||spi=7,sta=2
6424|Blackforge Cape|133772|2|37|4|1|0|28|0|0||int=8,spi=4
6432|Imperial Cloak|133770|2|36|4|1|0|27|0|0||agi=8,sta=3
6466|Deviate Scale Cloak|134305|2|13|4|1|0|16|0|0|c|agi=2,sta=2
6542|Willow Cape|133769|2|10|4|1|0|14|0|0||
6564|Shimmering Cloak|133767|2|16|4|1|0|17|0|0||
6575|Defender Cloak|133757|2|15|4|1|0|17|0|0||
6585|Scouting Cloak|133754|2|15|4|1|0|17|0|0||
6593|Battleforge Cloak|133770|2|21|4|1|0|20|0|0||
6604|Dervish Cape|133759|2|21|4|1|0|20|0|0||
6614|Sage's Cloak|133768|2|23|4|1|0|21|0|0||
7053|Azure Silk Cloak|132655|2|30|4|1|0|23|0|0|c|sp_frost=10,spi=3
7056|Crimson Silk Cloak|132657|2|31|4|1|0|24|0|0|c|r_fire=6,sp=5,sta=3
7283|Black Whelp Cloak|134305|2|15|4|1|0|17|0|0|c|sp=3
7356|Elder's Cloak|133754|2|25|4|1|0|21|0|0||
7377|Frost Leather Cloak|133756|2|31|4|1|0|24|0|0|c|sp_frost=11
7411|Infiltrator Cloak|133754|2|26|4|1|0|22|0|0||
7419|Phalanx Cloak|133767|2|25|4|1|0|21|0|0||
7436|Twilight Cape|133765|2|30|4|1|0|23|0|0||
7446|Sentinel Cloak|133758|2|31|4|1|0|24|0|0||
7460|Knight's Cloak|133768|2|29|4|1|0|23|0|0||
7474|Regal Cloak|133754|2|35|4|1|0|26|0|0||
7483|Ranger Cloak|133753|2|35|4|1|0|26|0|0||
7492|Captain's Cloak|133753|2|34|4|1|0|26|0|0||
7524|Gossamer Cape|133766|2|39|4|1|0|29|0|0||
7533|Cabalist Cloak|133770|2|39|4|1|0|29|0|0||
7544|Champion's Cape|133763|2|39|4|1|0|29|0|0||
8109|Hibernal Cloak|133767|2|41|4|1|0|30|0|0||spi=9,sta=4
8120|Heraldic Cloak|133770|2|40|4|1|0|30|0|0||agi=4,sta=9
8127|Myrmidon's Cape|133766|2|42|4|1|0|31|0|0||spi=3,sta=10
8195|Nightscape Cloak|133755|2|41|4|1|0|30|0|0|c|agi=10,sta=3
8215|Wild Leather Cloak|133755|2|45|4|1|0|33|0|0|c|
8216|Big Voodoo Cloak|133754|2|43|4|1|0|31|0|0|c|int=9,sp=5
8248|Imperial Red Cloak|133770|2|45|4|1|0|33|0|0||int=11,spi=4
8259|Serpentskin Cloak|133769|2|45|4|1|0|33|0|0||agi=11,sta=2
8266|Ebonhold Cloak|133757|2|46|4|1|0|33|0|0||agi=7,spi=9,sta=4
8286|Arcane Cloak|133768|2|50|4|1|0|36|0|0||spi=12,sta=3
8297|Traveler's Cloak|133770|2|50|4|1|0|36|0|0||spi=11,sta=4
8304|Hero's Cape|133754|2|52|4|1|0|37|0|0||int=6,sta=11
9397|Energy Cloak|133770|3|34|4|1|0|28|0|0||spi=10
9512|Blackmetal Cape|133757|3|41|4|1|0|33|0|0||agi=12,sta=5
9770|Greenweave Cloak|133769|2|15|4|1|0|17|0|0||
9779|Bandit Cloak|133771|2|13|4|1|0|16|0|0||
9786|Raider's Cloak|133770|2|11|4|1|0|15|0|0||
9794|Ivycloth Cloak|133767|2|20|4|1|0|19|0|0||
9805|Superior Cloak|133762|2|19|4|1|0|19|0|0||
9812|Fortified Cloak|133766|2|17|4|1|0|18|0|0||
9822|Durable Cape|133762|2|24|4|1|0|21|0|0||
9831|Scaled Cloak|133759|2|24|4|1|0|21|0|0||
9838|Banded Cloak|133758|2|24|4|1|0|21|0|0||
9847|Conjurer's Cloak|133769|2|28|4|1|0|23|0|0||
9860|Archer's Cloak|133755|2|29|4|1|0|23|0|0||
9867|Renegade Cloak|133757|2|28|4|1|0|23|0|0||
9877|Sorcerer Cloak|133765|2|33|4|1|0|25|0|0||
9890|Huntsman's Cape|133761|2|33|4|1|0|25|0|0||
9898|Jazeraint Cloak|133759|2|33|4|1|0|25|0|0||
9908|Royal Cape|133754|2|38|4|1|0|28|0|0||
9919|Tracker's Cloak|133753|2|38|4|1|0|28|0|0||
9929|Brigade Cloak|133770|2|36|4|1|0|27|0|0||
9938|Abjurer's Cloak|133768|2|43|4|1|0|31|0|0||
9951|Chieftain's Cloak|133770|2|42|4|1|0|31|0|0||
9959|Warmonger's Cloak|133772|2|40|4|1|0|30|0|0||
10060|Duskwoven Cape|133772|2|44|4|1|0|32|0|0||
10071|Righteous Cloak|133758|2|44|4|1|0|32|0|0||
10079|Lord's Cape|133754|2|43|4|1|0|31|0|0||
10098|Councillor's Cloak|133769|2|48|4|1|0|34|0|0||
10108|Wanderer's Cloak|133762|2|48|4|1|0|34|0|0||
10120|Ornate Cloak|133758|2|48|4|1|0|34|0|0||
10138|High Councillor's Cloak|133768|2|54|4|1|0|38|0|0||
10148|Mighty Cloak|133762|2|53|4|1|0|38|0|0||
10159|Mercurial Cloak|133770|2|54|4|1|0|38|0|0||
10174|Mystical Cape|133754|2|47|4|1|0|34|0|0||
10185|Swashbuckler's Cape|133770|2|46|4|1|0|33|0|0||
10194|Crusader's Cloak|133766|2|45|4|1|0|33|0|0||
10212|Elegant Cloak|133758|2|52|4|1|0|37|0|0||
10224|Nightshade Cloak|133754|2|52|4|1|0|37|0|0||
10231|Engraved Cape|133770|2|50|4|1|0|36|0|0||
10249|Master's Cloak|133772|2|56|4|1|0|39|0|0||
10258|Adventurer's Cape|133760|2|55|4|1|0|39|0|0||
10267|Masterwork Cape|133766|2|56|4|1|0|39|0|0||
10518|Parachute Cloak|133763|2|1|4|1|0|30|0|0|c|agi=8
12253|Brilliant Red Cloak|133770|2|36|4|1|0|27|0|0||sta=9
12254|Well Oiled Cloak|133756|2|39|4|1|0|29|0|0||sta=10
12551|Stoneshield Cloak|133773|3|51|4|1|0|40|0|0||barmor=150,sta=6
12552|Blisterbane Wrap|133770|3|50|4|1|0|39|0|0||agi=15,r_shadow=6,sta=3
12979|Firebane Cloak|133760|3|16|4|1|0|19|0|0||r_fire=5,sta=5
13005|Amy's Blanket|133768|3|23|4|1|0|23|0|0||spi=7,sta=3
13007|Mageflame Cloak|133770|3|53|4|1|0|41|0|0||r_fire=10,sp_fire=21
13108|Tigerstrike Mantle|134348|3|29|4|1|0|25|0|0||agi=8,sta=7
13109|Blackflame Cape|133772|3|44|4|1|0|35|0|0||agi=12,r_fire=5,r_shadow=5
13121|Wing of the Whelpling|133756|3|33|4|1|0|28|0|0||agi=4,sta=10
13122|Dark Phantom Cape|133773|3|50|4|1|0|39|0|0||agi=15,spi=6
13860|Runecloth Cloak|133762|2|48|4|1|0|34|0|0|c|int=8,sp=9
14044|Cindercloth Cloak|133770|2|50|4|1|0|36|0|0|c|int=8,sp_fire=13
14103|Brightcloth Cloak|133763|2|50|4|1|0|36|0|0|c|r_frost=7,r_shadow=7,sp_frost=10
14123|Ritual Cape|133766|2|12|4|1|0|15|0|0||
14134|Cloak of Fire|133770|3|50|4|1|0|39|0|0|c|r_fire=6,sp_fire=14
14161|Pagan Cape|133762|2|13|4|1|0|16|0|0||
14167|Buccaneer's Cape|133770|2|14|4|1|0|16|0|0||
14179|Watcher's Cape|133767|2|19|4|1|0|19|0|0||
14188|Raincaller Cloak|133768|2|22|4|1|0|20|0|0||
14198|Thistlefur Cloak|133754|2|26|4|1|0|22|0|0||
14210|Vital Cape|133767|2|27|4|1|0|22|0|0||
14219|Geomancer's Cloak|133759|2|29|4|1|0|23|0|0||
14229|Embersilk Cloak|133760|2|31|4|1|0|24|0|0||
14239|Darkmist Cape|133756|2|34|4|1|0|26|0|0||
14251|Lunar Cloak|133754|2|35|4|1|0|26|0|0||
14261|Bloodwoven Cloak|133760|2|38|4|1|0|28|0|0||
14270|Gaea's Cloak|132655|2|40|4|1|0|30|0|0||
14280|Opulent Cape|133772|2|43|4|1|0|31|0|0||
14292|Arachnidian Cape|132656|2|44|4|1|0|32|0|0||
14300|Bonecaster's Cape|133754|2|47|4|1|0|34|0|0||
14313|Celestial Cape|133757|2|49|4|1|0|35|0|0||
14321|Resplendent Cloak|133760|2|50|4|1|0|36|0|0||
14331|Eternal Cloak|133756|2|53|4|1|0|38|0|0||
14365|Mystic's Cape|133768|2|10|4|1|0|14|0|0||agi=1,spi=1
14376|Sanguine Cape|133770|2|17|4|1|0|18|0|0||int=4
14400|Resilient Cape|133766|2|24|4|1|0|21|0|0||int=6
14409|Stonecloth Cape|133763|2|28|4|1|0|23|0|0||spi=3,sta=5,str=1
14420|Silksand Cape|133756|2|33|4|1|0|25|0|0||int=5,sta=6
14430|Windchaser Cloak|133765|2|37|4|1|0|28|0|0||int=6,spi=4,sta=4
14440|Venomshroud Cape|133761|2|41|4|1|0|30|0|0||r_nature=4,spi=6,sta=6
14450|Highborne Cloak|132655|2|46|4|1|0|33|0|0||int=9,spi=4,sta=4
14459|Elunarian Cloak|133761|2|52|4|1|0|37|0|0||spi=11,sta=6,str=2
14563|Prospector's Cloak|133763|2|12|4|1|0|15|0|0||sta=2,str=1
14571|Bristlebark Cape|133761|2|16|4|1|0|17|0|0||agi=4
14582|Dokebi Cape|133762|2|23|4|1|0|21|0|0||int=2,sta=5
14593|Hawkeye's Cloak|133755|2|30|4|1|0|23|0|0||agi=7,str=3
14602|Warden's Cloak|133774|2|34|4|1|0|26|0|0||spi=4,sta=5,str=4
14656|Scorpashi Cape|133762|2|39|4|1|0|29|0|0||agi=5,sta=7,str=2
14665|Keeper's Cloak|133769|2|43|4|1|0|31|0|0||int=10,sta=3
14673|Pridelord Cape|133762|2|47|4|1|0|34|0|0||agi=9,sta=5,str=3
14683|Indomitable Cloak|133769|2|54|4|1|0|38|0|0||spi=13,sta=3
14724|War Paint Cloak|133770|2|11|4|1|0|15|0|0||agi=1,sta=1,str=1
14745|Hulking Cloak|133772|2|15|4|1|0|17|0|0||sta=3,str=1
14752|Slayer's Cape|133760|2|22|4|1|0|20|0|0||sta=3,str=4
14763|Enduring Cape|133754|2|27|4|1|0|22|0|0||agi=2,sta=7,str=2
14771|Ravager's Cloak|133770|2|34|4|1|0|26|0|0||spi=2,sta=8,str=2
14781|Khan's Cloak|133760|2|39|4|1|0|29|0|0||spi=1,sta=8,str=4
14791|Protector Cape|133757|2|43|4|1|0|31|0|0||agi=2,sta=9,str=4
14801|Bloodlust Cape|133770|2|47|4|1|0|34|0|0||sta=6,str=9
14813|Warstrike Cape|133753|2|52|4|1|0|37|0|0||agi=3,sta=10,str=7
15114|Rigid Cape|133762|2|14|4|1|0|16|0|0||
15124|Robust Cloak|133755|2|20|4|1|0|19|0|0||
15135|Cutthroat's Cape|133760|2|25|4|1|0|21|0|0||
15138|Onyxia Scale Cloak|133757|3|55|4|1|0|43|0|0|c|r_fire=16,sta=7
15147|Ghostwalker Cloak|133758|2|28|4|1|0|23|0|0||
15153|Nocturnal Cloak|133754|2|32|4|1|0|24|0|0||
15165|Imposing Cape|133770|2|37|4|1|0|28|0|0||
15173|Potent Cape|133758|2|41|4|1|0|30|0|0||
15183|Praetorian Cloak|133770|2|45|4|1|0|33|0|0||
15190|Grand Cloak|133754|2|50|4|1|0|36|0|0||
15309|Feral Cloak|133770|2|10|4|1|0|14|0|0||
15333|Wrangler's Cloak|133753|2|17|4|1|0|18|0|0||
15340|Pathfinder Cloak|133753|2|22|4|1|0|20|0|0||
15354|Headhunter's Cloak|133755|2|27|4|1|0|22|0|0||
15364|Trickster's Cloak|133768|2|31|4|1|0|24|0|0||
15371|Wolf Rider's Cloak|133774|2|36|4|1|0|27|0|0||
15382|Rageclaw Cloak|133770|2|40|4|1|0|30|0|0||
15392|Jadefire Cloak|133769|2|44|4|1|0|32|0|0||
15427|Peerless Cloak|133754|2|49|4|1|0|35|0|0||
15437|Supreme Cape|133754|2|56|4|1|0|39|0|0||
15501|Outrunner's Cloak|133765|2|12|4|1|0|15|0|0||
15508|Grunt's Cape|133766|2|14|4|1|0|16|0|0||
15519|Spiked Chain Cloak|133772|2|18|4|1|0|18|0|0||
15526|Sentry's Cape|133763|2|19|4|1|0|19|0|0||
15537|Wicked Chain Cloak|133754|2|23|4|1|0|21|0|0||
15547|Thick Scale Cloak|133769|2|24|4|1|0|21|0|0||
15559|Pillager's Cloak|133757|2|26|4|1|0|22|0|0||
15568|Marauder's Cloak|133759|2|28|4|1|0|23|0|0||
15579|Sparkleshell Cloak|133759|2|30|4|1|0|23|0|0||
15594|Steadfast Cloak|133754|2|32|4|1|0|24|0|0||
15603|Ancient Cloak|133763|2|36|4|1|0|27|0|0||
15611|Bonelink Cape|133763|2|38|4|1|0|28|0|0||
15624|Gryphon Cloak|133771|2|40|4|1|0|30|0|0||
15632|Formidable Cape|133754|2|41|4|1|0|30|0|0||
15643|Ironhide Cloak|133774|2|44|4|1|0|32|0|0||
15652|Merciless Cloak|133760|2|46|4|1|0|33|0|0||
15661|Impenetrable Cloak|133763|2|49|4|1|0|35|0|0||
15671|Magnificent Cloak|133770|2|51|4|1|0|36|0|0||
15681|Triumphant Cloak|133766|2|53|4|1|0|38|0|0||
17061|Juno's Shadow|133772|3|53|4|1|0|41|0|0||int=5,r_shadow=15,sta=8
18339|Eidolon Cloak|133773|2|54|4|1|0|38|0|0||r_shadow=12,sta=5
18413|Cloak of Warding|133758|3|57|4|1|0|44|0|0|c|barmor=170,def=5
18509|Chromatic Cloak|133754|4|57|4|1|0|48|0|0|c|crit=1,r_fire=12,r_shadow=12,sta=10
18510|Hide of the Wild|133753|4|57|4|1|0|48|0|0|c|heal=42,int=10,sp_arcane=14,sp_fire=14,sp_frost=14,sp_holy=14,sp_nature=14,sp_shadow=14,sta=8
18511|Shifting Cloak|133772|4|57|4|1|0|48|0|0|c|agi=17,dodge=1,sta=8
18677|Zephyr Cloak|133765|2|57|4|1|0|40|0|0||r_nature=15
18743|Gracious Cape|133770|3|54|4|1|0|42|0|0||heal=7,int=7,mp5=6,sp_arcane=3,sp_fire=3,sp_frost=3,sp_holy=3,sp_nature=3,sp_shadow=3
20693|Weighted Cloak|133754|2|55|4|1|0|99|0|0||sta=8,str=8
20697|Crystalline Threaded Cape|133771|3|58|4|1|0|45|0|0||int=4,sp=20,sta=5
22658|Glacial Cloak|133768|4|60|4|1|0|61|0|0|c|r_frost=24,sta=18
22660|Gaea's Embrace|133769|3|60|4|1|0|49|0|0|c|r_nature=20,sta=6
279269|Fel Cape|133753|4|60|4|1|0|50|0|0|c|crit=1,sp_shadow=15,sta=16
279270|Cloak of Earth and Sky|133765|4|60|4|1|1088|50|0|0|c|sp_arcane=15,sp_fire=15,sp_nature=15,spi=14,sta=16
]==]
ns.GEAR[17] = [==[
278991|Ancient Verdict|133047|4|60|2|5|0|0|58.53|3.4||def=7,r_nature=15,sta=30,str=20
282003|Lost Chieftain's Greatsword|135324|2|36|2|8|0|0|30.15|3.4||sta=9,str=13
282014|Twisted Shadow Staff|135145|2|45|2|10|0|0|38.75|2.0||sp_shadow=52,sta=21
282070|Gruklash's Basher|133058|2|56|2|5|0|0|47.36|3.6||spi=11,sta=13,str=18
282632|Scalding Staff|135140|2|46|2|10|0|0|39.58|3.6||str=14
282702|Molok's Masher|133046|2|36|2|5|0|0|30.14|3.7||sta=17
284063|Witherbark Hatecleaver|132395|2|40|2|1|0|0|34.59|3.7||sp=15,str=13
284850|Naga Caster's Staff|135155|2|43|2|10|0|0|37.26|3.1||int=10,sta=15,sp=40
286540|The Skyblade|135321|3|22|2|8|0|0|22.36|3.6||sp=6,sta=8,str=10
286977|Sword of the Fallen|135312|3|18|2|8|0|0|19.71|3.5||int=9,str=6
286983|Ancient Cleaver|135562|3|28|2|1|0|0|27.78|3.6||sp=14,str=12
287005|Sword of Dismemberment|135313|3|37|2|8|0|0|37.3|3.7||
287015|Supreme Smasher|133046|3|42|2|5|0|0|41.18|3.8||exp=15,sta=6,str=18
287025|Enchantresses' Spire|135140|3|49|2|10|0|0|46.46|2.4||int=21,sta=21,sp=62
287046|Pylon Poker|135157|3|56|2|10|0|0|52.21|3.4||hit=1,spi=16,str=25
647|Destiny|135317|4|52|2|8|0|0|53.89|3.6||str=10
756|Tunnel Pick|134708|2|24|2|1|0|0|19.84|3.1||agi=7,sta=7
791|Gnarled Ash Staff|135139|3|26|2|10|0|0|25.62|3.2||spi=15,sta=6
812|Glowing Brightwood Staff|135166|4|49|2|10|0|0|51.29|3.1||int=29,r_nature=15,spi=9,sta=15,heal=150,sp_arcane=50,sp_fire=50,sp_frost=50,sp_holy=50,sp_nature=50,sp_shadow=50
866|Monk's Staff|135145|2|37|2|10|0|0|31.25|2.4||
870|Fiery War Axe|132393|4|35|2|1|0|0|40.42|3.6||str=15
873|Staff of Jordan|135150|4|35|2|10|0|0|40.41|3.7||hit=1.5,int=20,spi=10,sp=60
880|Staff of Horrors|135162|2|18|2|10|0|0|15.15|3.4||
890|Twisted Chanter's Staff|135141|3|19|2|10|0|0|20.44|3.4||int=10,sta=6
911|Ironwood Treebranch|133476|2|20|2|5|0|0|16.76|3.4||sta=2,str=8
937|Black Duskwood Staff|135150|3|33|2|10|0|0|33.57|2.8||
943|Warden Staff|135166|4|43|2|10|0|0|46.46|2.4||barmor=260,def=10,sta=11
944|Elemental Mage Staff|135144|4|56|2|10|0|0|57.5|3.2||int=26,r_fire=10,r_frost=10,sp_fire=100,sp_frost=100
1218|Heavy Gnoll War Club|133489|2|16|2|5|0|0|13.65|3.7||agi=-10,str=10
1220|Lupine Axe|132405|2|15|2|1|0|0|13.04|2.3||agi=6
1263|Brain Hacker|135580|4|55|2|1|0|0|56.57|3.5||crit=1,sta=16
1300|Lesser Staff of the Spire|135469|2|15|2|10|0|0|13.09|3.4||int=6
1318|Night Reaver|135424|3|18|2|1|0|0|19.7|3.3||
1387|Ghoulfang|135277|2|16|2|8|0|0|13.75|3.6||
1391|Riverpaw Mystic Staff|135473|2|13|2|10|0|0|11.83|3.0||int=2,spi=4
1405|Foamspittle Staff|135143|2|12|2|10|0|0|11.41|3.2||spi=5
1406|Pearl-encrusted Spear|135129|2|20|2|6|0|0|13.75|3.2||agi=6,sta=3
1455|Blackrock Champion's Axe|135562|2|19|2|1|0|0|16.09|3.2||str=8
1458|Shadowhide Maul|133053|2|18|2|5|0|0|15.17|3.0||sta=3,str=6
1460|Shadowhide Two-handed Sword|135356|2|15|2|8|0|0|13.1|2.9||sta=4,str=4
1461|Slayer's Battle Axe|135424|2|20|2|1|0|0|16.9|2.9||agi=5,str=6
1473|Riverside Staff|135145|2|14|2|10|0|0|12.58|3.1||spi=6
1484|Witching Stave|135466|3|17|2|10|0|0|19.17|3.6||int=5,r_shadow=8,sp_shadow=27,sta=6
1521|Lumbering Ogre Axe|132409|2|39|2|1|0|0|33.72|3.9||sta=7,str=15
1522|Headhunting Spear|135128|2|31|2|6|0|0|24.69|3.2||agi=11,spi=6
1523|Huge Stone Club|133489|2|31|2|5|0|0|24.72|3.6||sta=14
1539|Gnarled Hermit's Staff|135154|2|16|2|10|0|0|13.57|2.8||spi=7
1604|Chromatic Sword|135323|3|42|2|8|0|0|41.11|3.6||r_arcane=10,r_fire=10,r_frost=10,r_nature=10,r_shadow=10
1607|Soulkeeper|136163|3|49|2|10|0|0|46.58|3.8||int=11,spi=26
1613|Spiritchaser Staff|135140|2|39|2|10|0|0|33.57|2.8||
1625|Exquisite Flamberge|135356|2|36|2|8|0|0|30.17|3.0||
1639|Grinning Axe|132395|2|44|2|1|0|0|38.04|2.8||
1640|Monstrous War Axe|132409|2|37|2|1|0|0|31.22|3.7||
1664|Spellforce Rod|135165|2|36|2|10|0|0|30.16|3.2||sp=20
1679|Korg Bat|133476|2|31|2|5|0|0|24.72|3.6||sta=5,str=12
1680|Headchopper|132408|2|41|2|1|0|0|35.74|3.4||crit=1.07,str=10
1720|Tanglewood Staff|135162|3|41|2|10|0|0|40.29|3.4||sp_nature=14,spi=18,str=9
1722|Thornstone Sledgehammer|133041|3|37|2|5|0|0|37.19|3.2||r_nature=10,str=20
1726|Poison-tipped Bone Spear|135125|3|31|2|6|0|0|31.3|2.3||
1928|Defias Mage Staff|135155|2|11|2|10|0|0|10.71|2.8||int=4
1933|Staff of Conjuring|135150|2|10|2|10|0|0|10.17|3.0||
1959|Cold Iron Pick|134707|2|12|2|1|0|0|11.33|3.0||spi=4,sta=2
1975|Pysan's Old Greatsword|135326|3|23|2|8|0|0|22.88|3.3||heal=29,sp_arcane=10,sp_fire=10,sp_frost=10,sp_holy=10,sp_nature=10,sp_shadow=10,str=5
1976|Slaghammer|133053|3|24|2|5|0|0|23.75|2.8||sta=10,str=11
1982|Nightblade|135272|4|39|2|8|0|0|43.43|3.5||
1986|Gutrender|135313|2|36|2|8|0|0|30.0|2.6||
1990|Ballast Maul|133481|2|31|2|5|0|0|24.71|3.4||
1991|Goblin Power Shovel|134436|2|29|2|5|0|0|22.88|3.3||agi=10,str=6
1998|Bloodscalp Channeling Staff|135155|2|28|2|10|0|0|22.32|2.8||sp_nature=19
2013|Cryptbone Staff|135163|2|21|2|10|0|0|17.41|2.9||int=6,spi=4,str=4
2014|Black Metal Greatsword|135313|2|24|2|8|0|0|19.7|3.3||sta=7,str=7
2015|Black Metal War Axe|132408|2|23|2|1|0|0|18.97|2.9||str=10
2058|Kazon's Maul|133053|2|24|2|5|0|0|19.71|3.5||sta=4,str=9
2072|Dwarven Magestaff|135141|2|22|2|10|0|0|18.39|2.8||
2077|Magician Staff|135468|2|24|2|10|0|0|19.67|3.0||
2084|Darksteel Bastard Sword|135311|2|25|2|8|0|0|20.47|3.2||spi=7,str=8
2175|Shadowhide Battle Axe|135424|2|18|2|1|0|0|15.31|3.2||sta=3,str=6
2203|Brashclaw's Chopper|132417|2|15|2|1|0|0|13.0|3.5||str=6
2204|Brashclaw's Skewer|135321|2|15|2|8|0|0|13.09|3.4||sta=6
2205|Duskbringer|135351|3|20|2|8|0|0|21.03|3.4||
2226|Ogremage Staff|135468|2|22|2|10|0|0|18.24|3.4||int=-5,str=11
2227|Heavy Ogre War Axe|135562|2|22|2|1|0|0|18.29|3.8||sta=5,str=7
2254|Icepane Warhammer|133041|2|7|2|5|0|0|8.48|3.3||str=2
2271|Staff of the Blessed Seer|135168|3|20|2|10|0|0|21.0|3.0||spi=10,sta=9,sp=28
2291|Kang the Decapitator|132406|4|44|2|1|0|0|47.36|3.6||
2299|Burning War Axe|132393|3|28|2|1|0|0|27.73|3.3||
2549|Staff of the Shade|135162|3|22|2|10|0|0|22.31|2.6||sp_shadow=37,sta=15
2801|Blade of Hanna|135280|4|59|2|8|0|0|60.25|2.0||
2822|Mo'grosh Toothpick|135355|2|13|2|8|0|0|11.79|2.8||sta=5
2823|Mo'grosh Can Opener|132397|2|14|2|1|0|0|12.5|3.2||str=6
2877|Combatant Claymore|135324|3|28|2|8|0|0|27.76|2.9||spi=15,sta=10
2915|Taran Icebreaker|133039|4|47|2|5|0|0|49.74|3.8||sta=14
3185|Acrobatic Staff|135147|2|29|2|10|0|0|22.95|2.2||
3188|Coral Claymore|135348|2|12|2|8|0|0|11.29|3.1||sta=3,str=3
3192|Short Bastard Sword|135350|2|7|2|8|0|0|8.33|3.0||
3193|Oak Mallet|133052|2|16|2|5|0|0|13.71|3.5||
3194|Black Malice|133476|3|16|2|5|0|0|18.33|3.3||r_shadow=2
3195|Barbaric Battle Axe|132401|2|13|2|1|0|0|11.94|3.6||
3196|Edged Bastard Sword|135324|2|13|2|8|0|0|11.77|3.1||
3197|Stonecutter Claymore|135357|2|30|2|8|0|0|23.87|3.1||
3198|Battering Hammer|133053|2|18|2|5|0|0|15.16|3.1||
3199|Battle Slayer|135424|2|17|2|1|0|0|14.55|3.3||
3201|Barbarian War Axe|132408|2|23|2|1|0|0|19.03|3.1||
3203|Dense Triangle Mace|133488|3|23|2|5|0|0|22.92|2.4||sta=10,str=10
3206|Cavalier Two-hander|135321|2|23|2|8|0|0|18.97|2.9||
3208|Conk Hammer|133479|2|43|2|5|0|0|37.29|3.5||
3210|Brutal War Axe|132408|2|25|2|1|0|0|20.28|3.6||
3227|Nightbane Staff|135149|2|20|2|10|0|0|16.67|2.7||r_shadow=8
3334|Farmer's Shovel|134435|2|5|2|5|0|0|7.16|3.7||str=1
3415|Staff of the Friar|135169|3|21|2|10|0|0|21.73|2.6||int=3,spi=12,sta=4,heal=52,sp_arcane=17,sp_fire=17,sp_frost=17,sp_holy=17,sp_nature=17,sp_shadow=17
3417|Onyx Claymore|135311|3|23|2|8|0|0|23.04|2.8||spi=6,sta=5,str=10
3487|Heavy Copper Broadsword|135312|2|14|2|8|0|0|12.58|3.3|c|sta=6
3488|Copper Battle Axe|135420|2|8|2|1|0|0|9.0|3.5|c|sta=3
3571|Trogg Beater|133052|2|18|2|5|0|0|15.14|3.6||sta=8
3851|Solid Iron Maul|133044|2|26|2|5|0|0|21.14|3.5|c|sta=12
3852|Golden Iron Destroyer|133041|2|29|2|5|0|0|22.88|3.3|c|sp=4,str=11
3853|Moonsteel Broadsword|135326|2|31|2|8|0|0|24.71|3.5|c|sp=12,str=4
3854|Frost Tiger Blade|135275|2|35|2|8|0|0|28.82|3.4|c|crit=1
3855|Massive Iron Axe|135423|2|32|2|1|0|0|25.57|3.5|c|sta=7,str=11
3856|Shadow Crescent Axe|132408|2|35|2|1|0|0|28.94|3.3|c|sp=10,str=11
3902|Staff of Nobles|135466|2|15|2|10|0|0|13.12|3.2||spi=5,sta=2
4437|Channeler's Staff|135151|2|18|2|10|0|0|15.15|3.4||int=8
4562|Severing Axe|135420|2|5|2|1|0|0|7.03|3.2||
4564|Spiked Club|133489|2|8|2|5|0|0|9.03|3.1||
4566|Sturdy Quarterstaff|135145|2|8|2|10|0|0|8.93|2.8||
4567|Merc Sword|135274|2|11|2|8|0|0|10.71|2.8||
4570|Birchwood Maul|133052|2|10|2|5|0|0|10.0|3.3||
4575|Medicine Staff|135168|2|14|2|10|0|0|12.6|2.5||
4777|Ironwood Maul|133053|2|13|2|5|0|0|11.79|2.8||sta=5
4778|Heavy Spiked Mace|133476|2|14|2|5|0|0|12.5|3.4||str=6
4817|Blessed Claymore|135311|2|17|2|8|0|0|14.6|2.5||sta=7
4818|Executioner's Sword|135329|2|19|2|8|0|0|15.88|3.4||str=8
5182|Shiver Blade|135327|2|17|2|8|0|0|14.41|3.4||
5423|Boahn's Fang|132408|3|17|2|1|0|0|19.0|2.5||spi=4,str=10
5749|Scythe Axe|132397|2|20|2|1|0|0|16.81|3.6||agi=7,sta=3
6205|Burrowing Shovel|134435|2|12|2|5|0|0|11.33|3.0||str=5
6214|Heavy Copper Maul|133055|2|11|2|5|0|0|10.76|3.3|c|str=4
6327|The Pacifier|133484|3|36|2|5|0|0|36.62|4.0||sta=8,str=20
7730|Cobalt Crusher|133041|3|29|2|5|0|0|28.91|3.2||
7753|Bloodspiller|132401|3|27|2|1|0|0|26.67|2.7||
7757|Windweaver Staff|135469|3|32|2|10|0|0|32.42|3.1||sp_arcane=51,sta=17
7758|Ruthless Shiv|135131|3|34|2|6|0|0|34.81|2.7||ap=38,sta=8
7955|Copper Claymore|135322|2|6|2|8|0|0|7.73|3.3|c|sta=1,str=1
7956|Bronze Warhammer|133055|2|20|2|5|0|0|16.86|3.5|c|sta=6,str=6
7957|Bronze Greatsword|135321|2|21|2|8|0|0|17.5|3.4|c|sp=7,sta=6
7958|Bronze Battle Axe|132415|2|22|2|1|0|0|18.33|3.3|c|str=10
7959|Blight|135130|3|45|2|6|0|0|43.38|3.7|c|
7960|Truesilver Champion|135317|3|47|2|8|0|0|45.0|3.4|c|
8178|Training Sword|135355|2|5|2|8|0|0|7.14|3.5||
8199|Battlefield Destroyer|135327|2|42|2|8|0|0|36.45|3.1||
9383|Obsidian Cleaver|132405|3|35|2|1|0|0|35.61|3.3||agi=5,sta=19,str=6
9385|Archaic Defender|135351|3|31|2|8|0|0|31.29|3.1||barmor=100,def=10
9391|The Shoveler|134436|3|32|2|5|1|0|32.5|3.4||ap=20,sta=15
9423|The Jackhammer|133044|3|40|2|5|0|0|39.6|2.5||
9480|Eyegouger|135128|3|43|2|6|0|0|41.83|3.0||agi=23,str=10
9481|The Minotaur|132394|3|44|2|1|0|0|42.66|3.2||barmor=50,sta=24,str=8
9482|Witch Doctor's Cane|135168|3|42|2|10|0|0|41.09|2.3||r_nature=18,sp_nature=66,spi=18
9486|Supercharger Battle Axe|132415|3|23|2|1|0|0|23.04|2.8||
9490|Gizmotron Megachopper|135347|3|24|2|8|0|0|23.91|3.2||agi=5,str=14
10570|Manslayer|132395|3|34|2|1|0|0|34.53|3.2||ap=30,sta=8
10573|Boneslasher|135351|3|32|2|8|0|0|32.59|2.7||sta=7,str=16
10626|Ragehammer|133043|3|45|2|5|0|0|43.38|3.7||
10627|Bludgeon of the Grinning Dog|135165|3|42|2|10|0|0|41.18|3.4||
10628|Deathblow|135341|3|43|2|8|0|0|41.96|2.8||
11607|Dark Iron Sunderer|135572|3|52|2|1|0|0|48.85|2.6|c|
11608|Dark Iron Pulverizer|133046|3|50|2|5|0|0|47.43|3.7|c|
12249|Merciless Axe|132408|2|26|2|1|0|0|21.09|3.2||str=12
12250|Midnight Axe|132408|2|29|2|1|0|0|22.96|2.7||
12251|Big Stick|135158|2|32|2|10|0|0|25.67|3.0||str=15
12252|Staff of Protection|135144|2|34|2|10|0|0|27.67|3.0||barmor=100,r_arcane=6,r_fire=6,r_frost=6,r_nature=6,r_shadow=6
12528|The Judge's Gavel|133044|3|47|2|5|0|0|45.0|3.4||
12532|Spire of the Stoneshaper|135469|3|51|2|10|0|0|48.24|3.4||int=17,sta=20,sp=64
12764|Thorium Greatsword|135323|2|47|2|8|0|0|40.42|3.6|c|str=22
12769|Bleakwood Hew|132418|3|49|2|1|0|0|46.48|2.7|c|sta=5,str=11
12772|Inlaid Thorium Hammer|133046|2|49|2|5|0|0|41.83|3.0|c|str=23
12775|Huge Thorium Battleaxe|135581|2|51|2|1|0|0|43.43|3.5|c|
12776|Enchanted Battlehammer|133042|3|51|2|5|0|0|48.29|3.5|c|hit=2,parry=1.4,r_arcane=4
12784|Arcanite Reaper|132400|3|58|2|1|0|0|53.82|3.8|c|ap=62,sta=13
12790|Arcanite Champion|135349|3|58|2|8|0|0|53.82|3.4|c|
12796|Hammer of the Titans|133046|3|58|2|5|0|0|53.82|3.8|c|str=15
12802|Darkspear|135131|3|55|2|6|0|0|51.25|3.2|c|
12975|Prospector Axe|132394|3|15|2|1|0|0|17.5|2.4||sta=8,str=7
12983|Rakzur Club|133046|3|16|2|5|0|0|18.27|2.6||spi=5,sta=8,str=4
12989|Gargoyle's Bite|135128|3|20|2|6|0|0|18.97|2.9||barmor=60,str=10
12992|Searing Blade|135322|3|18|2|8|0|0|19.6|2.5||
13000|Staff of Hale Magefire|135160|3|57|2|10|0|0|53.03|3.3||int=25,spi=22
13003|Lord Alexander's Battle Axe|135572|3|51|2|1|0|0|48.12|3.2||agi=17,sta=16,str=16
13016|Killmaim|132401|3|21|2|1|0|0|21.72|3.2||
13017|Hellslayer Battle Axe|132418|3|35|2|1|0|0|35.52|2.9||ap=34
13018|Executioner's Cleaver|132418|3|43|2|1|0|0|41.84|3.8||hit=1,str=23
13041|Guardian Blade|135326|3|21|2|8|0|0|21.72|2.9||barmor=40,def=9
13042|Sword of the Magistrate|135351|3|36|2|8|0|0|36.52|3.3||spi=10,sta=15,str=8
13043|Blade of the Titans|135277|3|44|2|8|0|0|42.58|3.3||sta=24,str=10
13044|Demonslayer|135273|3|52|2|8|0|0|48.87|3.1||ap=52
13045|Viscous Hammer|133488|3|30|2|5|0|0|30.17|2.9||ap=34,sta=6,str=3
13046|Blanchard's Stout|133041|3|45|2|5|0|0|43.39|3.1||r_fire=5,sta=15,str=20
13047|Twig of the World Tree|133488|3|53|2|5|0|0|49.73|3.7||spi=12,sta=21,str=14
13049|Deanship Claymore|135356|3|26|2|8|0|0|23.75|2.8||def=10,spi=4
13051|Witchfury|135345|3|39|2|8|0|0|38.93|2.8||
13052|Warmonger|135356|3|47|2|8|0|0|45.0|3.0||hit=3,str=3
13053|Doombringer|135271|3|55|2|8|0|0|51.43|2.8||
13054|Grim Reaper|135125|3|35|2|6|0|0|35.65|3.1||
13055|Bonechewer|135129|3|43|2|6|0|0|41.96|2.8||sta=10,str=23
13056|Frenzied Striker|135130|3|51|2|6|0|0|48.21|2.8||hit=2,parry=1
13057|Bloodpike|135125|3|23|2|6|0|0|23.12|3.2||
13058|Khoo's Point|135125|3|39|2|6|0|0|38.8|2.5||spi=10,sta=20
13059|Stoneraven|135130|3|47|2|6|0|0|44.85|3.3||agi=13,spi=9,sta=15,str=13
13060|The Needler|135131|3|55|2|6|0|0|51.36|2.2||
15248|Gleaming Claymore|135324|2|15|2|8|0|0|13.1|2.9||
15249|Polished Zweihander|135324|2|21|2|8|0|0|17.5|3.6||
15250|Glimmering Flamberge|135321|2|27|2|8|0|0|21.72|3.2||
15251|Headstriker Sword|135352|2|38|2|8|0|0|32.5|2.4||
15252|Tusker Sword|135355|2|44|2|8|0|0|37.97|3.7||
15253|Beheading Blade|135330|2|47|2|8|0|0|40.43|3.5||
15254|Dark Espadon|135327|2|49|2|8|0|0|41.82|3.3||
15255|Gallant Flamberge|135278|2|52|2|8|0|0|44.26|3.4||
15256|Massacre Sword|135327|2|54|2|8|0|0|45.79|3.8||
15257|Shin Blade|135280|2|57|2|8|0|0|47.95|2.2||
15258|Divine Warblade|135327|2|60|2|8|0|0|50.56|2.7||
15259|Hefty Battlehammer|133053|2|20|2|5|0|0|16.88|3.2||
15260|Stone Hammer|133054|2|33|2|5|0|0|26.67|3.0||
15261|Sequoia Branch|133053|2|35|2|5|0|0|28.95|3.8||
15262|Greater Maul|133056|2|41|2|5|0|0|35.74|3.4||
15263|Royal Mallet|133048|2|45|2|5|0|0|38.7|2.7||
15264|Backbreaker|133053|2|51|2|5|0|0|43.39|3.1||
15265|Painbringer|133047|2|53|2|5|0|0|44.82|2.8||
15266|Fierce Mauler|133045|2|56|2|5|0|0|47.42|3.3||
15267|Brutehammer|133047|2|58|2|5|0|0|48.97|3.4||
15268|Twin-bladed Axe|132400|2|11|2|1|0|0|10.74|2.7||
15269|Massive Battle Axe|132415|2|19|2|1|0|0|16.06|3.3||
15270|Gigantic War Axe|132408|2|41|2|1|0|0|35.62|3.2||
15271|Colossal Great Axe|132403|2|51|2|1|0|0|43.42|3.8||
15272|Razor Axe|132408|2|54|2|1|0|0|45.8|2.5||
15273|Death Striker|132409|2|58|2|1|0|0|48.93|2.8||
15274|Diviner Long Staff|135163|2|47|2|10|0|0|40.38|2.6||
15275|Thaumaturgist Staff|135140|2|49|2|10|0|0|41.81|3.6||
15276|Magus Long Staff|135151|2|53|2|10|0|0|45.0|3.4||
15278|Solstice Staff|135140|2|55|2|10|0|0|46.73|2.6||
16039|Ta'Kierthan Songblade|135351|3|54|2|8|0|0|50.45|3.3||agi=18,spi=18,str=18
17193|Sulfuron Hammer|133066|4|60|2|5|0|0|63.65|3.7|c|
19167|Blackfury|135131|4|60|2|6|0|0|62.62|2.1|c|crit=1,r_fire=10,sta=15,str=35
19169|Nightfall|132403|4|60|2|1|0|0|67.0|3.5|c|
20258|Zulian Ceremonial Staff|135171|3|60|2|10|0|0|54.42|2.6||int=16,sp=32,sta=13
20696|Crystal Spiked Maul|133047|3|58|2|5|0|0|53.85|3.9||crit=2,str=16
250603|Bronze Dory|135128|2|20|2|6|0|0|16.76|3.4|c|agi=8,ap=6
250605|Steel Spear|135131|2|32|2|6|0|0|25.61|3.3|c|agi=13,ap=10
250608|Mithril Warhammer|133040|2|38|2|5|0|0|32.57|3.5|c|agi=14,str=9
250610|Mithril Claymore|135324|2|40|2|8|0|0|34.61|3.8|c|sta=15,str=9
250612|Charged Mithril Battleaxe|132400|2|43|2|1|0|0|37.27|3.3|c|sp=15,str=14
250615|Thorium Poleaxe|135128|3|52|2|6|0|0|48.97|3.4|c|agi=25,sta=10,str=13
250617|Stormcarver|132395|3|58|2|1|0|0|53.89|3.6|c|sp=32,sta=11,str=15
279260|Forest Defender's Axe|7957675|4|60|2|1|0|0|61.52|3.3|c|sp=28,sta=27,str=18
]==]
ns.GEAR[21] = [==[
279513|Dream's Divide|135430|4|57|2|15|0|0|44.72|1.8||hit=1,int=7,sta=11,sp=90
284230|Rage Paw|132941|2|48|2|13|0|0|31.54|2.6||str=9
789|Stout Battlehammer|133045|2|17|2|4|0|0|10.87|2.3||
790|Forester's Axe|132405|2|18|2|0|0|0|11.6|2.5||
809|Bloodrazor|135329|4|45|2|7|0|0|37.04|2.7||ap=20
810|Hammer of the Northern Wind|133048|4|49|2|4|0|0|39.52|2.1||
811|Axe of the Deep Woods|132398|4|52|2|0|0|0|41.48|2.7||
826|Brutish Riverpaw Axe|132392|2|10|2|0|0|0|7.86|2.8||str=1
827|Wicked Blackjack|133476|2|12|2|4|0|0|8.7|2.3||str=2
868|Ardent Custodian|133488|4|38|2|4|0|0|32.86|2.1||barmor=100,def=5
869|Dazzling Longsword|135326|4|36|2|7|0|0|31.54|2.6||
885|Black Metal Axe|132405|2|19|2|0|0|0|12.38|2.1||sta=2,str=2
886|Black Metal Shortsword|135327|2|21|2|7|0|0|13.53|1.7||r_shadow=4
920|Wicked Spiked Mace|133486|2|20|2|4|0|0|12.8|2.5||agi=4
1214|Gnoll Punisher|133046|2|14|2|4|0|0|9.58|2.4||str=2
1219|Redridge Machete|135314|2|11|2|7|0|0|8.26|2.3||sta=2
1296|Blackrock Mace|133481|2|16|2|4|0|0|10.6|2.5||str=3
1394|Driftwood Club|133485|2|10|2|4|0|0|7.65|1.7||sta=1
1440|Gnoll Skull Basher|133048|2|14|2|4|0|0|9.63|2.7||sta=2,str=2
1457|Shadowhide Mace|133476|2|17|2|4|0|0|11.14|2.2||sta=3
1459|Shadowhide Scalper|135421|2|19|2|0|0|0|12.41|2.9||str=3
1469|Scimitar of Atun|135325|2|16|2|7|0|0|10.58|2.6||agi=3
1482|Shadowfang|135311|3|19|2|7|0|0|15.56|2.7||
1493|Heavy Marauder Scimitar|135325|3|22|2|7|0|0|17.08|2.4||sta=3,str=4
1721|Viking Warhammer|133046|3|49|2|4|0|0|35.83|2.4||sta=11,str=5
1727|Sword of Decay|135327|3|23|2|7|0|0|17.59|2.7||
1728|Teebu's Blazing Longsword|135323|4|60|2|7|0|0|47.24|2.9||
1913|Studded Blackjack|133476|2|7|2|4|0|0|6.59|2.2||str=1
1925|Defias Rapier|135340|2|11|2|7|0|0|8.12|1.6||agi=2
1926|Weighted Sap|133481|2|10|2|4|0|0|7.73|2.2||str=1
1927|Deadmines Cleaver|132402|2|10|2|0|0|0|7.88|2.6||spi=1
1938|Block Mallet|133052|2|19|2|4|0|0|12.22|1.8||sta=3
1958|Petrified Shinbone|133718|2|12|2|4|0|0|8.75|2.0||sta=2
2011|Twisted Sabre|135325|3|21|2|7|0|0|16.67|1.8||spi=5,sta=2
2018|Skeletal Longsword|135317|2|22|2|7|0|0|13.86|2.2||sta=4
2035|Sword of the Night Sky|135321|2|21|2|7|0|0|13.53|1.7||agi=3,str=3
2046|Bluegill Kukri|135662|2|19|2|7|0|0|12.32|2.8||str=3
2073|Dwarven Hatchet|132395|2|10|2|0|0|0|7.5|2.0||
2075|Priest's Mace|133481|2|7|2|4|0|0|6.5|2.0||
2244|Krol Blade|135316|4|51|2|7|0|0|40.89|2.8||crit=1,sta=5,str=7
2256|Skeletal Club|133729|3|19|2|4|0|0|15.58|2.6||
2265|Stonesplinter Axe|132410|2|8|2|0|0|0|6.82|2.2||str=1
2281|Rodentia Flint Axe|132410|2|6|2|0|0|0|6.0|2.0||spi=1
2567|Evocator's Blade|135651|3|20|2|15|0|0|16.25|1.6||int=2,spi=5,sp=28
2807|Guillotine Axe|132418|3|18|2|0|0|0|15.0|2.7||agi=3,str=3
2815|Curve-bladed Ripper|132417|3|40|2|0|0|0|30.26|1.9||sta=5,str=8
2821|Mo'grosh Masher|133052|2|13|2|4|0|0|9.2|2.5||str=2
2878|Bearded Boneaxe|132405|3|25|2|0|0|0|18.95|1.9||agi=4,str=4
3186|Viking Sword|135343|2|25|2|7|0|0|15.56|2.7||
3223|Frostmane Scepter|133482|2|8|2|4|0|0|6.82|2.2||sta=1
3414|Crested Scepter|133483|3|24|2|4|0|0|18.27|2.6||int=2,sta=6,sp=32
3740|Decapitating Sword|135662|2|19|2|7|0|0|12.31|2.6||
4303|Cranial Thumper|133054|2|9|2|4|0|0|7.32|2.8||str=1
4439|Bruiser Club|133485|2|19|2|4|0|0|12.27|2.2||sta=2,str=2
4445|Flesh Carver|132407|2|20|2|0|0|0|12.83|2.3||agi=3,sta=3
4561|Scalping Tomahawk|132410|2|6|2|0|0|0|5.83|1.8||
4569|Staunch Hammer|133045|2|9|2|4|0|0|7.27|2.2||
4765|Enamelled Broadsword|135321|2|9|2|7|0|0|7.29|2.4||str=1
4766|Feral Blade|135325|2|8|2|7|0|0|6.92|2.6||agi=1
4824|Blurred Axe|132405|2|22|2|0|0|0|13.82|1.7||agi=4
4826|Marauder Axe|132417|2|21|2|0|0|0|13.25|2.0||sta=4
4949|Orcish Cleaver|132414|2|16|2|0|0|0|10.56|1.8||str=1
5744|Pale Skinner|135325|2|9|2|7|0|0|7.27|2.2||sta=1
6622|Sword of Zeal|135349|3|58|2|7|0|0|41.43|2.8||
7752|Dreamslayer|133054|3|28|2|4|0|0|21.43|2.1||spi=3,str=7
7761|Steelclaw Reaver|132397|3|33|2|0|0|0|25.83|1.8||agi=3,sta=8
8224|Silithid Ripper|135662|2|33|2|7|0|0|20.65|2.3||
8226|The Butcher|135316|3|26|2|7|0|0|19.64|2.8||agi=5,sta=4
10623|Winter's Bite|132398|3|43|2|0|0|0|32.14|2.1||r_frost=4
10625|Stealthblade|135351|3|44|2|15|0|0|32.86|1.4||
11603|Vilerend Slicer|132369|3|46|2|13|0|0|33.93|1.4||
12527|Ribsplitter|132404|3|48|2|0|0|0|35.19|2.7||ap=10
12974|The Black Knight|135311|3|26|2|7|0|0|19.74|1.9||
13006|Mass of McGowan|133054|3|57|2|4|0|0|40.89|2.8||sta=10,str=10
13024|Beazel's Basher|133041|3|24|2|4|0|0|18.4|2.5||spi=2,str=6
13025|Deadwood Sledge|133053|3|32|2|4|0|0|25.0|1.9||spi=7,sta=2
13026|Heaven's Light|133041|3|40|2|4|0|0|30.37|2.7||agi=4,int=4,spi=5,sta=4,str=4
13027|Bonesnapper|133057|3|48|2|4|0|0|35.19|2.7||sta=5,str=11
13028|Bludstone Hammer|133056|3|56|2|4|0|0|40.24|2.1||spi=12,sta=5
13048|Looming Gavel|133041|3|26|2|4|0|0|19.79|2.4||agi=3,sta=6
15212|Fighter Broadsword|135356|2|22|2|7|0|0|13.93|2.8||
15215|Furious Falchion|135314|2|40|2|7|0|0|26.6|2.5||
15220|Battlefell Sabre|135346|2|57|2|7|0|0|37.05|2.2||
15222|Barbed Club|133045|2|14|2|4|0|0|9.57|2.3||
15223|Jagged Star|133045|2|19|2|4|0|0|12.32|2.8||
15225|Sequoia Hammer|133045|2|28|2|4|0|0|17.04|2.7||
15226|Giant Club|133053|2|32|2|4|0|0|19.74|1.9||
15230|Ridge Cleaver|132415|2|20|2|0|0|0|12.73|2.2||
15233|Savage Axe|132399|2|34|2|0|0|0|21.43|2.8||
15234|Greater Scythe|132394|2|35|2|0|0|0|22.14|2.8||
18610|Keen Machete|135314|2|5|2|7|0|0|5.28|1.8||sta=1
18671|Baron Charr's Sceptre|133483|3|55|2|4|0|0|39.42|2.6||str=5
20698|Elemental Attuned Blade|135323|4|58|2|7|0|0|41.9|2.1||int=6,mp5=3,sp=32
20720|Dark Whisper Blade|135652|3|60|2|15|0|0|41.79|1.4||sp=19,sta=6
21802|The Lost Kris of Zedd|135342|3|60|2|15|0|0|41.67|1.5||scrit=1,sp=14,sta=6
22383|Sageblade|135361|4|59|2|7|0|0|46.39|1.8|c|hit=1,int=6,sta=14,sp=94
250606|Iron Morningstar|133490|2|33|2|4|0|0|20.6|2.5|c|sp=5,str=4
]==]
ns.GEAR[23] = [==[
282088|Heart of Smoldar|134337|2|47|4|0|0|0|0|0||heal=16,sp_arcane=5,sp_fire=5,sp_frost=5,sp_holy=5,sp_nature=5,sp_shadow=5,sta=8
284228|Vial of Vile Liquid|454047|2|51|4|0|0|0|0|0||crit=0.5,int=13,sta=-10
287016|Shadow-Seer Orb|134336|3|40|4|0|0|0|0|0||sp_shadow=13,sta=9
1992|Swampchill Fetish|133731|3|33|4|0|0|0|0|0||r_frost=5,r_shadow=5,sp_frost=11,sp_shadow=11
2565|Rod of Molten Fire|135124|3|30|4|0|0|0|0|0||r_fire=6,sp_fire=13
2879|Antipodean Rod|135466|3|17|4|0|0|0|0|0||sp_fire=6,sp_frost=6
4696|Lapidis Tankard of Tidesippe|132790|3|54|4|0|0|0|0|0||agi=-15,int=5,spi=16
4836|Fireproof Orb|133434|2|23|4|0|0|0|0|0||r_fire=6
4837|Strength of Will|133438|2|25|4|0|0|0|0|0||spi=6
4838|Orb of Power|134564|2|21|4|0|0|0|0|0||int=4,sta=2
5028|Lord Sakrasis' Scepter|135472|2|42|4|0|0|0|0|0||int=6
7559|Runic Cane|135139|2|14|4|0|0|0|0|0||sta=3
7608|Seer's Fine Stein|132791|2|16|4|0|0|0|0|0||int=3,spi=1
7610|Aurora Sphere|134121|2|36|4|0|0|0|0|0||int=7,spi=4
7611|Mistscape Stave|135140|2|41|4|0|0|0|0|0||int=9,sta=3
9393|Beacon of Hope|134249|3|33|4|0|0|0|0|0||heal=22,sp_arcane=8,sp_fire=8,sp_frost=8,sp_holy=8,sp_nature=8,sp_shadow=8,spi=4
13029|Umbral Crystal|134336|3|38|4|0|0|0|0|0||sp_shadow=17,sta=5
13030|Basilisk Bone|133727|3|46|4|0|0|0|0|0||r_arcane=6,r_fire=6,r_frost=6,r_nature=6,r_shadow=6
13031|Orb of Mistmantle|134333|3|23|4|0|0|0|0|0||heal=9,sp_shadow=6,spi=4
15925|Journeyman's Stave|135157|2|5|4|0|0|0|0|0||sta=1
15926|Spellbinder Orb|134333|2|12|4|0|0|0|0|0||int=3
15927|Bright Sphere|134123|2|22|4|0|0|0|0|0||int=4,spi=2
15928|Silver-thread Rod|135469|2|26|4|0|0|0|0|0||spi=5,sta=3
15929|Nightsky Orb|134336|2|32|4|0|0|0|0|0||int=6,spi=3,sta=2
15930|Imperial Red Scepter|135468|2|51|4|0|0|0|0|0||agi=2,int=12,sta=4
15931|Arcane Star|135140|2|56|4|0|0|0|0|0||int=10,spi=8,sta=5
15937|Hibernal Sphere|134333|2|46|4|0|0|0|0|0||spi=12
15944|Ancestral Orb|134335|2|7|4|0|0|0|0|0||int=1
15945|Runic Stave|135153|2|13|4|0|0|0|0|0||spi=2,sta=2
15946|Mystic's Sphere|134121|2|18|4|0|0|0|0|0||spi=3,sta=2
15947|Sanguine Star|135160|2|23|4|0|0|0|0|0||spi=4,sta=4
15962|Satyr's Rod|135145|2|28|4|0|0|0|0|0||agi=1,int=6,spi=2
15963|Stonecloth Branch|135157|2|34|4|0|0|0|0|0||sta=8,str=3
15964|Silksand Star|134334|2|39|4|0|0|0|0|0||spi=9,sta=2
15965|Windchaser Orb|135140|2|44|4|0|0|0|0|0||agi=1,spi=11,sta=2
15966|Venomshroud Orb|134125|2|49|4|0|0|0|0|0||r_nature=3,spi=10,sta=5
15967|Highborne Star|135464|2|54|4|0|0|0|0|0||agi=3,int=11,sta=6
15968|Elunarian Sphere|134337|2|59|4|0|0|0|0|0||agi=2,int=14,sta=3
18672|Elemental Ember|134337|2|55|4|0|0|0|0|0||sp_fire=14,sta=11
20694|Glowing Black Orb|134336|2|55|4|0|0|0|0|0||int=10,sp=12
]==]
-- These drop too: Data/Loot.lua knows where.
ns.TRADE = {}
for id in ("4368 4373 4385 4393 10499 10500 10502 10503 10504 10506 10588 10726 15999 16008 282049 283545 284065 284199 287011 287017 287019 281598 282019 284067 284708 285095 286984 286995 287024 287035 281676 282004 282021 284105 287001 287008 287014 287022 287042 281666 281891 282094 284061 284162 285088 286571 286978 286999 287020 287037 282074 284158 284268 284848 285103 286612 286619 286980 286993 287032 287040 282009 284043 284272 284843 284847 286569 286986 286988 286990 286997 287002 287009 287013 287029 287031 282071 282631 284040 284154 284161 285047 285101 286616 286987 286991 287000 287007 287021 287033 287038 18709 18710 18711 18712 282048 282556 284104 286570 286981 286985 286998 287023 287028 287030 287039 287041 281896 282012 282097 282568 284218 284266 284285 286618 286979 286989 286992 287003 287010 287012 287018 5743 282026 282080 284041 284282 286597 287043 4381 7506 7734 16022 18637 260819 260820 260821 9718 274517 282010 282023 282550 282703 284046 284157 284283 284667 285043 285102 286996 287006 287034 287045 282555 284066 286609 286982 281600 282020 282029 284050 284070 284587 284859 285100 285284 287004 287026 287036 287068 287070 281599 282005 284197 284262 284866 286572 286994 287044 278991 282003 282014 282070 282632 282702 284063 284850 286540 286977 286983 287005 287015 287025 287046 279513 284230 282088 284228 287016 23197 23199 23203 279247 279248 279249 279250 279251"):gmatch("%d+") do ns.TRADE[tonumber(id)] = true end
