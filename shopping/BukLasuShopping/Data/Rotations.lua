-- Leveling rotations after the WoW Forever guides (Wowhead and others, December 2026), told in Polish.
-- Checked on 31 Dec 2026: levels against the Forever trainer lists, texts against the Forever spell tooltips.
-- step: { spell, when to use it, what it does, level = learned at, unless = spell, with = spell, talent = true }
-- unless: gone once that spell is known. with: there only once that spell is known. talent: comes from the talent tree.
-- A loop is a priority: always the first one from the left that is ready.
local _, ns = ...

local SOR = "Każde twoje uderzenie bronią zadaje dodatkowe obrażenia Holy. Trzyma się na tobie i nie znika po Judgement."
local SOC = "Uderzenia bronią mają szansę na mocny dodatkowy cios Holy. Najlepszy z wolną bronią dwuręczną."
local SEAL = "Włącz raz przed walką. Drugi raz dopiero, gdy się skończy (ok. 30 sekund)."
local JUDGE = "Uderza wroga z dystansu mocą włączonego seala. Seal zostaje na tobie, nie trzeba go włączać od nowa."
local STRIKE = "Natychmiastowy cios Holy bronią. Odświeża też na wrogu efekt z Judgement."
local STUN = "Ogłusza wroga na 3 sekundy: nie bije i nie czaruje."
local EXO = "Obrażenia Holy z dystansu. Działa tylko na nieumarłych i demony."
local WRATH = "Rzuca młotem z dystansu. Działa tylko na wroga, który ma mniej niż 20% życia."
local CONS = "Święci ziemię pod tobą na 8 sekund i rani wrogów, którzy na niej stoją. Zjada dużo many."

ns.ROTATIONS = {
	PALADIN = { first = "retribution",
		retribution = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz", { 19740, "Miej zawsze na sobie.", "Zwiększa twoją siłę ataku, więc bijesz mocniej.", level = 4 },
					{ 465, "Miej zawsze włączoną, do 16 poziomu.", "Daje więcej pancerza tobie i grupie.", unless = 7294 },
					{ 7294, "Miej zawsze włączoną.", "Kto cię uderzy, sam dostaje obrażenia Holy.", level = 16 },
					{ 21084, SEAL, SOR, unless = 20375 }, { 20375, SEAL, SOC, with = 20375 } },
				{ "W walce", loop = true, { 20271, "Zawsze, gdy jest gotowy.", JUDGE, level = 4 }, { 679, "Zawsze, gdy jest gotowy.", STRIKE, level = 6 },
					{ 24275, "Gdy wróg ma mniej niż 20% życia.", WRATH, level = 44 }, { 879, "Na nieumarłych i demony, gdy reszta się odnawia.", EXO, level = 20 } },
				{ "Gdy się przyda", { 853, "Gdy wróg ucieka, czaruje albo mocno bije. Z Seal of Command zaraz po nim daj Judgement.", STUN, level = 8 },
					{ 21084, "Gdy masz 3 ładunki Unsealed Wrath: włącz na jedno uderzenie i wróć do Seal of Command.", SOR, with = 1310735 } },
				{ "Gdy jest źle", { 635, "Między walkami albo gdy wróg jest ogłuszony.", "Leczy cię. Rzuca się chwilę, a ciosy wroga to opóźniają." },
					{ 498, "Gdy zaraz zginiesz, a nie masz czasu się leczyć.", "Przez 6 sekund nic cię nie zrani, ale sam nie możesz bić. Odnawia się 5 minut.", level = 6 },
					{ 633, "Ostatni ratunek.", "Od razu leczy tyle, ile sam masz całego życia. Zabiera całą manę, odnawia się 20 minut.", level = 10 } },
			},
			{ "Elita albo boss",
				{ "Początek walki", { 21082, "Włącz przed samą walką.", "Bijesz szybciej, ale słabiej. Po Judgement osłabia wroga.", level = 6 },
					{ 20271, "Od razu, z włączonym Seal of the Crusader.", "Osłabia wroga na 40 sekund: dostaje więcej obrażeń Holy. Twoje ciosy to przedłużają.", level = 4 },
					{ 21084, "Teraz przełącz się na ten seal.", SOR, unless = 20375 }, { 20375, "Teraz przełącz się na ten seal.", SOC, with = 20375 } },
				{ "W walce", loop = true, { 679, "Zawsze, gdy jest gotowy.", "Cios Holy. Odświeża osłabienie z początku walki, więc nie spadnie.", level = 6 }, { 20271, "Zawsze, gdy jest gotowy.", JUDGE, level = 4 },
					{ 24275, "Gdy wróg ma mniej niż 20% życia.", WRATH, level = 44 }, { 879, "Na nieumarłych i demony.", EXO, level = 20 } },
			},
			{ "Kilku wrogów",
				{ "Zanim zaczniesz", { 21084, SEAL, SOR, unless = 20375 }, { 20375, SEAL, SOC, with = 20375 } },
				{ "W walce", loop = true, { 20271, "Zawsze, gdy jest gotowy.", JUDGE, level = 4 }, { 26573, "Gdy stoi przy tobie kilku wrogów i masz manę.", CONS, level = 20 },
					{ 679, "Zawsze, gdy jest gotowy.", STRIKE, level = 6 }, { 24275, "Gdy któryś ma mniej niż 20% życia.", WRATH, level = 44 } },
				{ "Gdy jest źle", { 853, "Na tego, który bije najmocniej.", STUN, level = 8 }, { 633, "Ostatni ratunek.", "Od razu leczy tyle, ile sam masz całego życia. Zabiera całą manę, odnawia się 20 minut.", level = 10 } },
			},
		},
		protection = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz", { 25780, "Miej zawsze włączone, gdy tankujesz.", "Obrażenia Holy robią dużo więcej threatu, więc wróg trzyma się ciebie.", level = 10 },
					{ 465, "Miej zawsze włączoną.", "Daje więcej pancerza tobie i grupie." },
					{ 1311649, "Włącz przed walką i odnawiaj, gdy się skończy (30 sekund). Załóż tarczę, bez niej nie ma osłony.", "Seal tanka: uderzenia zadają obrażenia Holy i dają ci osłonę, która pochłania ciosy.", level = 10 },
					{ 20925, "Tuż przed wejściem w walkę.", "Częściej blokujesz tarczą, a każdy blok rani wroga.", talent = true } },
				{ "W walce", loop = true, { 20271, "Zawsze, gdy jest gotowy.", "Z Seal of Fury ściąga wroga na ciebie i zadaje obrażenia Holy.", level = 4 },
					{ 20925, "Zawsze, gdy jest gotowy.", "Częściej blokujesz tarczą, a każdy blok rani wroga.", talent = true },
					{ 679, "Zawsze, gdy jest gotowy. Najlepiej podczas Holy Shield.", STRIKE, level = 6 }, { 26573, "Gdy masz dużo many.", CONS, level = 20 },
					{ 879, "Na nieumarłych i demony.", EXO, level = 20 }, { 24275, "Gdy wróg ma mniej niż 20% życia.", WRATH, level = 44 } },
				{ "Gdy jest źle", { 853, "Gdy dostajesz za mocno.", STUN, level = 8 }, { 1022, "Na kogoś z grupy, kogo biją. Nie na siebie, bo wróg cię zostawi.", "Przez 6 sekund nikt nie zrani go bronią, ale sam też nie może bić.", level = 10 },
					{ 498, "Gdy zaraz zginiesz.", "Przez 6 sekund nic cię nie zrani, ale sam nie możesz bić. Odnawia się 5 minut.", level = 6 }, { 633, "Ostatni ratunek, dla ciebie albo healera.", "Od razu leczy tyle, ile sam masz całego życia. Zabiera całą manę, odnawia się 20 minut.", level = 10 } },
			},
			{ "Grupa wrogów",
				{ "Zanim zaczniesz", { 25780, "Miej zawsze włączone, gdy tankujesz.", "Obrażenia Holy robią dużo więcej threatu, więc wrogowie trzymają się ciebie.", level = 10 },
					{ 1311649, "Włącz przed walką i odnawiaj, gdy się skończy (30 sekund).", "Seal tanka: obrażenia Holy i osłona, która pochłania ciosy. Osłona tylko z tarczą.", level = 10 },
					{ 20925, "Tuż przed wejściem w grupę.", "Częściej blokujesz tarczą, a każdy blok rani wroga.", talent = true } },
				{ "W walce", loop = true, { 26573, "Od razu, gdy wrogowie do ciebie dobiegną. Stój na tym z nimi.", CONS, level = 20 },
					{ 20271, "Na tego, który od ciebie ucieka do kogoś innego.", "Z Seal of Fury ściąga wroga na ciebie i zadaje obrażenia Holy.", level = 4 },
					{ 20925, "Zawsze, gdy jest gotowy.", "Częściej blokujesz tarczą, a każdy blok rani wroga.", talent = true }, { 679, "Zawsze, gdy jest gotowy. Zmieniaj cele.", STRIKE, level = 6 } },
				{ "Gdy jest źle", { 853, "Na tego, który bije najmocniej.", STUN, level = 8 }, { 1022, "Na kogoś z grupy, kogo biją.", "Przez 6 sekund nikt nie zrani go bronią, ale sam też nie może bić.", level = 10 },
					{ 633, "Ostatni ratunek, dla ciebie albo healera.", "Od razu leczy tyle, ile sam masz całego życia. Zabiera całą manę, odnawia się 20 minut.", level = 10 } },
			},
		},
		["holy"] = {
			{ "Jedna osoba",
				{ "Zanim zaczniesz",
					{ 1328548, "Na tanka, zanim zacznie się walka.", "Twoje leczenie na tej osobie jest mocniejsze. Można dać tylko jednej osobie.", talent = true }, -- Oath of Light
					{ 19742, "Na sobie. Tankowi i bijącym daj Blessing of Might.", "Oddaje manę co 5 sekund. Działa godzinę.", level = 14 }, -- Blessing of Wisdom
					{ 19746, "Miej włączoną, gdy leczysz.", "Ciosy rzadziej przerywają czary tobie i grupie.", level = 22 }, -- Concentration Aura
					{ 20166, "Miej zawsze włączony.", "Twoje ciosy mogą oddawać manę. Po Judgement oddaje ją też wróg, gdy go bijesz.", level = 38 }, -- Seal of Wisdom
				},
				{ "W walce", loop = true,
					{ 1311606, "Gdy ktoś nagle stracił dużo życia albo gdy biegniesz.", "Kogoś z grupy od razu leczy, wroga od razu rani. Odnawia się 10 sekund.", talent = true }, -- Holy Shock
					{ 635, "Gdy brakuje dużo życia i masz czas.", "Duże leczenie, rzuca się 2,5 sekundy." }, -- Holy Light
					{ 19750, "Cały czas, na małe braki.", "Małe, szybkie i tanie leczenie.", level = 20 }, -- Flash of Light
					{ 20271, "Z Seal of Wisdom, gdy nikt nie potrzebuje leczenia. Tak wraca mana.", "Uderza wroga z dystansu mocą włączonego seala. Seal zostaje na tobie.", level = 4 }, -- Judgement
				},
				{ "Gdy się przyda",
					{ 20216, "Tuż przed dużym leczeniem.", "Następne leczenie na pewno będzie mocniejsze (crit).", talent = true }, -- Divine Favor
					{ 1152, "Gdy ktoś z grupy jest chory albo zatruty.", "Zdejmuje chorobę i truciznę.", level = 8, unless = 4987 }, -- Purify
					{ 4987, "Gdy ktoś z grupy ma na sobie coś złego.", "Zdejmuje truciznę, chorobę i magię.", level = 42 }, -- Cleanse
				},
				{ "Gdy jest źle",
					{ 633, "Ostatni ratunek, zwykle dla tanka.", "Od razu leczy tyle, ile sam masz całego życia. Zabiera całą manę, odnawia się 20 minut.", level = 10 }, -- Lay on Hands
					{ 1022, "Na kogoś z grupy, kogo biją. Nie na tanka, bo wróg go zostawi.", "Przez 6 sekund nikt nie zrani go bronią, ale sam też nie może bić.", level = 10 }, -- Blessing of Protection
					{ 642, "Gdy wrogowie biją ciebie.", "Przez 10 sekund nic cię nie zrani. Odnawia się 5 minut.", level = 34 }, -- Divine Shield
				},
			},
			{ "Cała grupa",
				{ "W walce", loop = true,
					{ 1310911, "Na kogoś z grupy, tuż zanim wszyscy dostaną.", "Przez 30 sekund czeka na tej osobie. Twój następny Holy Shock w nią leczy całą grupę.", talent = true }, -- Light's Vigil
					{ 1311606, "Zaraz potem w tę samą osobę: leczy całą grupę.", "Kogoś z grupy od razu leczy, wroga od razu rani. Odnawia się 10 sekund.", talent = true }, -- Holy Shock
					{ 635, "Na tego, komu brakuje najwięcej.", "Duże leczenie, rzuca się 2,5 sekundy." }, -- Holy Light
					{ 19750, "Na resztę po kolei.", "Małe, szybkie i tanie leczenie.", level = 20 }, -- Flash of Light
				},
				{ "Gdy jest źle",
					{ 20216, "Tuż przed Holy Shock albo Holy Light.", "Następne leczenie na pewno będzie mocniejsze (crit).", talent = true }, -- Divine Favor
					{ 633, "Ostatni ratunek, zwykle dla tanka.", "Od razu leczy tyle, ile sam masz całego życia. Zabiera całą manę, odnawia się 20 minut.", level = 10 }, -- Lay on Hands
				},
			},
			{ "Gdy grasz sam",
				{ "Zanim zaczniesz",
					{ 19740, "Miej zawsze na sobie.", "Zwiększa siłę ataku. Działa godzinę.", level = 4, unless = 20217 }, -- Blessing of Might
					{ 20217, "Miej zawsze na sobie.", "Zwiększa wszystkie statystyki. Działa godzinę.", level = 20 }, -- Blessing of Kings
					{ 7294, "Miej zawsze włączoną.", "Kto cię uderzy, sam dostaje obrażenia Holy.", level = 16 }, -- Retribution Aura
					{ 21084, "Włącz raz przed walką, odnów po 30 sekundach.", "Każde twoje uderzenie bronią zadaje dodatkowe obrażenia Holy. Nie znika po Judgement." }, -- Seal of Righteousness
				},
				{ "W walce", loop = true,
					{ 1311606, "We wroga, na start i zawsze, gdy jest gotowy.", "Kogoś z grupy od razu leczy, wroga od razu rani. Odnawia się 10 sekund.", talent = true }, -- Holy Shock
					{ 20271, "Gdy do niego biegniesz i zawsze, gdy jest gotowy.", "Uderza wroga z dystansu mocą włączonego seala. Seal zostaje na tobie.", level = 4 }, -- Judgement
					{ 679, "Zawsze, gdy jest gotowy.", "Natychmiastowy cios Holy bronią.", level = 6 }, -- Holy Strike
					{ 26573, "Gdy stoi przy tobie kilku wrogów i masz manę.", "Święci ziemię pod tobą na 8 sekund i rani wrogów, którzy na niej stoją. Zjada dużo many.", level = 20 }, -- Consecration
				},
				{ "Gdy jest źle",
					{ 635, "Między walkami albo gdy wróg jest ogłuszony.", "Duże leczenie, rzuca się 2,5 sekundy." }, -- Holy Light
					{ 498, "Gdy zaraz zginiesz.", "Przez 6 sekund nic cię nie zrani, ale sam nie możesz bić. Odnawia się 5 minut.", level = 6 }, -- Divine Protection
					{ 633, "Ostatni ratunek.", "Od razu leczy tyle, ile sam masz całego życia. Zabiera całą manę, odnawia się 20 minut.", level = 10 }, -- Lay on Hands
				},
			},
		},
	},
	DRUID = { first = "feral-cat",
		["balance"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1126, "Miej zawsze na sobie.", "Daje więcej pancerza. Działa godzinę." }, -- Mark of the Wild
					{ 467, "Miej zawsze na sobie.", "Kto cię uderzy, sam dostaje obrażenia.", level = 6 }, -- Thorns
					{ 24858, "Miej zawsze włączoną w walce.", "Twoje czary Arcane i Nature biją mocniej, ale w tej formie nie leczysz.", talent = true }, -- Moonkin Form
				},
				{ "W walce", loop = true,
					{ 770, "W grupie, na bossie albo elicie, jeśli nie robi tego inny druid.", "Zabiera wrogowi pancerz na 40 sekund i nie pozwala mu się ukryć.", level = 18 }, -- Faerie Fire
					{ 8921, "Gdy cel go nie ma i jeszcze pożyje.", "Od razu rani, a potem jeszcze przez chwilę zabiera życie.", level = 4 }, -- Moonfire
					{ 5570, "Gdy cel go nie ma i jeszcze pożyje.", "Zabiera życie przez 12 sekund, a wróg rzadziej trafia.", talent = true }, -- Insect Swarm
					{ 2912, "Dwa razy pod rząd.", "Mocny czar, ale długo się rzuca.", level = 20 }, -- Starfire
					{ 5176, "Raz po dwóch Starfire. Zanim nauczysz się Starfire, rzucaj go cały czas.", "Szybki czar. Z talentem Eclipse przyspiesza następne Starfire." }, -- Wrath
				},
				{ "Gdy się przyda",
					{ 339, "Na drugiego wroga albo gdy chcesz odejść.", "Trzyma wroga w miejscu. Obrażenia mogą go uwolnić.", level = 8 }, -- Entangling Roots
					{ 16689, "Gdy ktoś już cię bije.", "Wróg, który cię uderzy, zostaje przytrzymany w miejscu.", level = 10 }, -- Nature's Grasp
					{ 29166, "Gdy kończy się mana. W grupie daj healerowi, jeśli jej potrzebuje.", "Przez 20 sekund bardzo szybko wraca mana.", level = 40 }, -- Innervate
				},
				{ "Gdy jest źle",
					{ 22812, "Gdy dostajesz za mocno.", "Przez 15 sekund dostajesz o 20% mniej obrażeń od ciosów, a ciosy nie przerywają ci czarów.", level = 44 }, -- Barkskin
					{ 5185, "Wyjdź z formy i się wylecz, najlepiej gdy wróg jest przytrzymany.", "Duże leczenie, ale trzeba poczekać na rzucenie." }, -- Healing Touch
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 16914, "Gdy jest ich pięciu albo więcej. Nie przerywaj.", "Przez 10 sekund rani wrogów w wybranym miejscu i spowalnia ich ataki.", level = 40 }, -- Hurricane
					{ 8921, "Gdy jest ich od dwóch do czterech: na każdego.", "Od razu rani, a potem jeszcze przez chwilę zabiera życie.", level = 4 }, -- Moonfire
					{ 5570, "Gdy jest ich od dwóch do czterech: na każdego.", "Zabiera życie przez 12 sekund, a wróg rzadziej trafia.", talent = true }, -- Insect Swarm
					{ 2912, "Na głównego, dwa razy pod rząd.", "Mocny czar, ale długo się rzuca.", level = 20 }, -- Starfire
					{ 5176, "Na głównego, raz po dwóch Starfire.", "Szybki czar. Z talentem Eclipse przyspiesza następne Starfire." }, -- Wrath
				},
				{ "Gdy jest źle",
					{ 22812, "Gdy dostajesz za mocno albo ciosy przerywają ci Hurricane.", "Przez 15 sekund dostajesz o 20% mniej obrażeń od ciosów, a ciosy nie przerywają ci czarów.", level = 44 }, -- Barkskin
					{ 16689, "Gdy ktoś już cię bije.", "Wróg, który cię uderzy, zostaje przytrzymany w miejscu.", level = 10 }, -- Nature's Grasp
				},
			},
		},
		["feral-cat"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1126, "Miej zawsze na sobie.", "Daje więcej pancerza. Działa godzinę." }, -- Mark of the Wild
					{ 768, "Miej zawsze włączoną w walce.", "Zmieniasz się w kota: bijesz szybko i używasz energii.", level = 20 }, -- Cat Form
					{ 5215, "Podejdź do wroga od tyłu.", "Znikasz, ale chodzisz wolniej. Tylko w formie kota.", level = 20 }, -- Prowl
					{ 5221, "Na start, z ukrycia i zza pleców.", "Mocny cios, tylko zza pleców wroga. Daje combo point.", level = 20 }, -- Shred
				},
				{ "W walce", loop = true,
					{ 770, "Gdy cel go nie ma.", "Zabiera wrogowi pancerz na 40 sekund i nie pozwala mu się ukryć.", level = 18 }, -- Faerie Fire
					{ 1822, "Gdy cel nie krwawi, a pożyje jeszcze ponad 6 sekund.", "Rani od razu, potem wróg krwawi 9 sekund. Daje combo point.", level = 24 }, -- Rake
					{ 1079, "Przy 5 combo pointach, gdy cel pożyje jeszcze ponad 10 sekund.", "Zużywa combo pointy. Wróg krwawi przez 12 sekund.", level = 20 }, -- Rip
					{ 1328618, "Przy 5 combo pointach, gdy cel zaraz padnie.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy.", level = 24 }, -- Ferocious Bite
					{ 1322605, "Gdy kończy się energia.", "Zamienia manę na 40 energii.", talent = true }, -- Shifting Power
					{ 5221, "Gdy stoisz za wrogiem.", "Mocny cios, tylko zza pleców wroga. Daje combo point.", level = 20 }, -- Shred
					{ 1082, "Gdy nie możesz stanąć za wrogiem.", "Podstawowy cios. Daje combo point.", level = 20 }, -- Claw
				},
				{ "Gdy się przyda",
					{ 8998, "W grupie, gdy wróg zaraz ruszy na ciebie.", "Nie rani, ale zmniejsza threat, więc wróg cię zostawi. Tylko w formie kota.", level = 28 }, -- Cower
					{ 1850, "Gdy musisz uciec albo kogoś dogonić.", "Przez 15 sekund biegniesz o połowę szybciej. Tylko w formie kota.", level = 26 }, -- Dash
				},
				{ "Gdy jest źle",
					{ 22812, "Gdy dostajesz za mocno.", "Przez 15 sekund dostajesz o 20% mniej obrażeń od ciosów, a ciosy nie przerywają ci czarów.", level = 44 }, -- Barkskin
					{ 5185, "Wyjdź z formy i się wylecz.", "Duże leczenie, ale trzeba poczekać na rzucenie." }, -- Healing Touch
				},
			},
			{ "Kilku wrogów",
				{ "Zanim zaczniesz",
					{ 1126, "Miej zawsze na sobie.", "Daje więcej pancerza. Działa godzinę." }, -- Mark of the Wild
					{ 467, "Miej zawsze na sobie, gdy grasz sam: każdy, kto cię bije, dostaje.", "Kto cię uderzy, sam dostaje obrażenia.", level = 6 }, -- Thorns
				},
				{ "W walce", loop = true,
					{ 1822, "Na każdego po kolei, ale nie na tego, który już krwawi.", "Rani od razu, potem wróg krwawi 9 sekund. Daje combo point.", level = 24 }, -- Rake
					{ 1079, "Przy 5 combo pointach, na głównego, gdy długo pożyje.", "Zużywa combo pointy. Wróg krwawi przez 12 sekund.", level = 20 }, -- Rip
					{ 1328618, "Przy 5 combo pointach, gdy główny zaraz padnie. Potem bierz następnego.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy.", level = 24 }, -- Ferocious Bite
					{ 1322605, "Gdy masz mniej niż 55 energii.", "Zamienia manę na 40 energii.", talent = true }, -- Shifting Power
					{ 5221, "Na głównego, zza pleców.", "Mocny cios, tylko zza pleców wroga. Daje combo point.", level = 20 }, -- Shred
					{ 1082, "Na głównego, gdy nie możesz stanąć za nim.", "Podstawowy cios. Daje combo point.", level = 20 }, -- Claw
				},
				{ "Gdy bije cię kilku naraz",
					{ 5487, "Kot nie ma ciosu w kilku naraz. Gdy grasz sam i bije cię dwóch albo więcej, zmień się w niedźwiedzia.", "Zmieniasz się w niedźwiedzia: masz więcej pancerza i używasz rage.", level = 10 }, -- Bear Form
					{ 99, "W niedźwiedziu, od razu.", "Wrogowie wokół biją słabiej przez 30 sekund.", level = 10 }, -- Demoralizing Roar
					{ 779, "W niedźwiedziu, cały czas.", "Trafia do 3 wrogów naraz.", level = 16 }, -- Swipe
				},
				{ "Gdy jest źle",
					{ 22812, "Gdy dostajesz za mocno.", "Przez 15 sekund dostajesz o 20% mniej obrażeń od ciosów, a ciosy nie przerywają ci czarów.", level = 44 }, -- Barkskin
					{ 1850, "Gdy musisz uciec.", "Przez 15 sekund biegniesz o połowę szybciej. Tylko w formie kota.", level = 26 }, -- Dash
				},
			},
			{ "Do 20 poziomu",
				{ "Zanim zaczniesz",
					{ 1126, "Miej zawsze na sobie.", "Daje więcej pancerza. Działa godzinę." }, -- Mark of the Wild
					{ 467, "Miej zawsze na sobie.", "Kto cię uderzy, sam dostaje obrażenia.", level = 6 }, -- Thorns
				},
				{ "W walce", loop = true,
					{ 8921, "Zanim zmienisz formę, na każdego wroga. Możesz brać dwóch naraz.", "Od razu rani, a potem jeszcze przez chwilę zabiera życie.", level = 4 }, -- Moonfire
					{ 5176, "Dopóki nie masz Bear Form, czyli do 10 poziomu.", "Szybki czar. Z talentem Eclipse przyspiesza następne Starfire." }, -- Wrath
					{ 5487, "Od 10 do 19 poziomu, zaraz po Moonfire.", "Zmieniasz się w niedźwiedzia: masz więcej pancerza i używasz rage.", level = 10 }, -- Bear Form
					{ 99, "W niedźwiedziu, gdy wróg bije bronią.", "Wrogowie wokół biją słabiej przez 30 sekund.", level = 10 }, -- Demoralizing Roar
					{ 779, "W niedźwiedziu, gdy bije cię dwóch albo więcej.", "Trafia do 3 wrogów naraz.", level = 16 }, -- Swipe
					{ 6807, "W niedźwiedziu, gdy bijesz jednego.", "Następne uderzenie jest mocniejsze.", level = 10 }, -- Maul
				},
				{ "Gdy jest źle",
					{ 774, "Wyjdź z formy. To daj jako pierwsze.", "Leczy po trochu przez 12 sekund.", level = 4 }, -- Rejuvenation
					{ 5185, "Gdy masz bardzo mało życia.", "Duże leczenie, ale trzeba poczekać na rzucenie." }, -- Healing Touch
				},
			},
		},
		["feral-bear"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1126, "Miej zawsze na sobie.", "Daje więcej pancerza. Działa godzinę." }, -- Mark of the Wild
					{ 467, "Miej zawsze na sobie.", "Kto cię uderzy, sam dostaje obrażenia.", level = 6 }, -- Thorns
					{ 5487, "Miej zawsze włączoną, gdy tankujesz. Od 40 poziomu Dire Bear Form.", "Zmieniasz się w niedźwiedzia: masz więcej pancerza i używasz rage.", level = 10 }, -- Bear Form
					{ 5229, "Tuż przed walką, gdy nie masz rage. Ostrożnie przy mocnych wrogach.", "Daje od razu 10 rage i jeszcze 20 przez 10 sekund, ale masz mniej pancerza.", level = 12 }, -- Enrage
				},
				{ "W walce", loop = true,
					{ 770, "Na start, żeby ściągnąć wroga, potem gdy go nie ma.", "Zabiera wrogowi pancerz na 40 sekund i nie pozwala mu się ukryć.", level = 18 }, -- Faerie Fire
					{ 99, "Gdy wróg go nie ma.", "Wrogowie wokół biją słabiej przez 30 sekund.", level = 10 }, -- Demoralizing Roar
					{ 407995, "Zawsze, gdy jest gotowy.", "Mocny cios, który robi dużo threatu.", talent = true }, -- Primal Bite
					{ 1328617, "Nałóż 5 razy i odnawiaj, zanim spadnie.", "Wróg krwawi 15 sekund. Można nałożyć do 5 razy.", talent = true }, -- Lacerate
					{ 6807, "Gdy masz za dużo rage.", "Następne uderzenie jest mocniejsze.", level = 10 }, -- Maul
				},
				{ "Gdy się przyda",
					{ 6795, "Gdy wróg bije kogoś innego.", "Zmusza wroga, żeby bił ciebie.", level = 10 }, -- Growl
					{ 1238122, "Gdy wróg jest daleko albo czaruje.", "Doskakujesz do wroga, zatrzymujesz go na 4 sekundy i przerywasz mu czar.", talent = true }, -- Feral Charge
					{ 5211, "Gdy wróg czaruje albo mocno bije.", "Ogłusza wroga na 2 sekundy.", level = 14 }, -- Bash
				},
				{ "Gdy jest źle",
					{ 22842, "Gdy masz mało życia i dużo rage.", "Przez 10 sekund zamienia rage na życie.", level = 36 }, -- Frenzied Regeneration
				},
			},
			{ "Grupa wrogów",
				{ "W walce", loop = true,
					{ 99, "Na początku, gdy wszyscy są przy tobie.", "Wrogowie wokół biją słabiej przez 30 sekund.", level = 10 }, -- Demoralizing Roar
					{ 779, "Cały czas, gdy bije cię kilku.", "Trafia do 3 wrogów naraz.", level = 16 }, -- Swipe
					{ 1328617, "Na głównego, nałóż 5 razy.", "Wróg krwawi 15 sekund. Można nałożyć do 5 razy.", talent = true }, -- Lacerate
					{ 6807, "Gdy masz za dużo rage.", "Następne uderzenie jest mocniejsze.", level = 10 }, -- Maul
				},
				{ "Gdy się przyda",
					{ 6795, "Na tego, który pobiegł do kogoś innego.", "Zmusza wroga, żeby bił ciebie.", level = 10 }, -- Growl
					{ 5209, "Gdy kilku naraz ruszyło na grupę.", "Wszyscy wrogowie wokół biją ciebie przez 6 sekund. Odnawia się 10 minut.", level = 28 }, -- Challenging Roar
				},
				{ "Gdy jest źle",
					{ 22842, "Gdy masz mało życia i dużo rage.", "Przez 10 sekund zamienia rage na życie.", level = 36 }, -- Frenzied Regeneration
				},
			},
		},
		["restoration"] = {
			{ "Jedna osoba",
				{ "Zanim zaczniesz",
					{ 1126, "Daj sobie i grupie.", "Daje więcej pancerza. Działa godzinę." }, -- Mark of the Wild
					{ 774, "Na tanka, zanim zacznie dostawać.", "Leczy po trochu przez 12 sekund.", level = 4 }, -- Rejuvenation
				},
				{ "W walce", loop = true,
					{ 774, "Na tanka, gdy go nie ma.", "Leczy po trochu przez 12 sekund.", level = 4 }, -- Rejuvenation
					{ 18562, "Gdy ktoś szybko traci życie, a ma twoje Rejuvenation albo Regrowth. Potem odnów Rejuvenation.", "Od razu leczy. Zużywa twoje Rejuvenation albo Regrowth na tej osobie.", talent = true }, -- Swiftmend
					{ 8936, "Gdy ktoś stracił sporo życia i go nie ma.", "Leczy od razu, a potem jeszcze po trochu przez 21 sekund.", level = 12 }, -- Regrowth
					{ 5185, "Gdy masz czas, a brakuje dużo życia.", "Duże leczenie, ale trzeba poczekać na rzucenie." }, -- Healing Touch
				},
				{ "Gdy się przyda",
					{ 2782, "Gdy ktoś z grupy ma groźną klątwę.", "Zdejmuje klątwę.", level = 24 }, -- Remove Curse
					{ 2893, "Gdy ktoś z grupy jest zatruty.", "Zdejmuje truciznę.", level = 26 }, -- Abolish Poison
					{ 29166, "W długiej walce, zanim skończy się mana.", "Przez 20 sekund bardzo szybko wraca mana.", level = 40 }, -- Innervate
				},
				{ "Gdy jest źle",
					{ 17116, "Tuż przed Healing Touch, gdy ktoś zaraz zginie.", "Następny czar Nature rzucasz od razu, bez czekania.", talent = true }, -- Nature's Swiftness
					{ 22812, "Gdy wrogowie biją ciebie.", "Przez 15 sekund dostajesz o 20% mniej obrażeń od ciosów, a ciosy nie przerywają ci czarów.", level = 44 }, -- Barkskin
					{ 20484, "Gdy zginie tank albo ktoś bardzo potrzebny.", "Wskrzesza kogoś nawet w walce. Odnawia się 30 minut.", level = 20 }, -- Rebirth
				},
			},
			{ "Cała grupa",
				{ "W walce", loop = true,
					{ 408120, "Tuż zanim cała grupa dostanie, potem zawsze, gdy jest gotowe.", "Leczy całą grupę przez 7 sekund.", talent = true }, -- Wild Growth
					{ 774, "Na każdego, kto traci życie.", "Leczy po trochu przez 12 sekund.", level = 4 }, -- Rejuvenation
					{ 18562, "Na tego, kto ma najmniej życia.", "Od razu leczy. Zużywa twoje Rejuvenation albo Regrowth na tej osobie.", talent = true }, -- Swiftmend
					{ 8936, "Na tego, kto stracił sporo życia.", "Leczy od razu, a potem jeszcze po trochu przez 21 sekund.", level = 12 }, -- Regrowth
				},
				{ "Gdy jest źle",
					{ 740, "Gdy cała grupa ma mało życia.", "Przez 10 sekund leczy grupę wokół ciebie. Nie ruszaj się. Odnawia się 5 minut.", level = 30 }, -- Tranquility
				},
			},
			{ "Gdy grasz sam",
				{ "Zanim zaczniesz",
					{ 1126, "Miej zawsze na sobie.", "Daje więcej pancerza. Działa godzinę." }, -- Mark of the Wild
					{ 467, "Miej zawsze na sobie.", "Kto cię uderzy, sam dostaje obrażenia.", level = 6 }, -- Thorns
				},
				{ "W walce", loop = true,
					{ 8921, "Zaraz po pierwszym Wrath i gdy cel go nie ma.", "Od razu rani, a potem jeszcze przez chwilę zabiera życie.", level = 4 }, -- Moonfire
					{ 5176, "Zaczynaj z daleka i rzucaj cały czas. Na koniec dobij go bronią, żeby oszczędzać manę.", "Szybki czar. Z talentem Eclipse przyspiesza następne Starfire." }, -- Wrath
				},
				{ "Gdy jest źle",
					{ 16689, "Gdy chcesz odejść od wroga.", "Wróg, który cię uderzy, zostaje przytrzymany w miejscu.", level = 10 }, -- Nature's Grasp
					{ 774, "W walce, gdy tracisz życie.", "Leczy po trochu przez 12 sekund.", level = 4 }, -- Rejuvenation
					{ 5185, "Gdy wróg jest przytrzymany albo po walce.", "Duże leczenie, ale trzeba poczekać na rzucenie." }, -- Healing Touch
				},
			},
		},
	},
	HUNTER = { first = "beast-mastery",
		["beast-mastery"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 13165, "Miej zawsze włączony.", "Twoje strzały są mocniejsze.", level = 10 }, -- Aspect of the Hawk
					{ 1130, "Oznacz cel, potem wyślij peta.", "Strzały w ten cel są mocniejsze. Trzyma się 2 minuty.", level = 6 }, -- Hunter's Mark
				},
				{ "W walce", loop = true,
					{ 1978, "Gdy cel nie jest zatruty.", "Trucizna, która zabiera życie przez 15 sekund.", level = 4 }, -- Serpent Sting
					{ 1293241, "Zawsze, gdy jest gotowy. Odnawia się razem z Arcane Shot.", "Jastrząb spada na wroga i atakuje go jeszcze przez 18 sekund.", talent = true }, -- Summon Hawk
					{ 19434, "Zawsze, gdy jest gotowy.", "Mocny strzał, ale celujesz 2 sekundy. Odnawia się razem z Multi-Shot.", level = 20 }, -- Aimed Shot
					{ 3044, "Gdy masz manę.", "Szybki strzał z dystansu.", level = 6 }, -- Arcane Shot
				},
				{ "Gdy się przyda",
					{ 19574, "Zawsze, gdy jest gotowe, a cel jeszcze pożyje.", "Pet bije o połowę mocniej przez 18 sekund i nic go nie zatrzyma.", talent = true }, -- Bestial Wrath
					{ 3045, "Na mocnych wrogów, zawsze gdy jest gotowe.", "Przez 15 sekund strzelasz i bijesz o 40% szybciej.", level = 26 }, -- Rapid Fire
					{ 136, "Gdy pet ma mało życia.", "Leczy peta przez 5 sekund. Nie ruszaj się.", level = 12 }, -- Mend Pet
				},
				{ "Gdy jest źle",
					{ 19577, "Gdy wróg bije ciebie zamiast peta.", "Następny cios peta ogłusza wroga na 3 sekundy.", talent = true }, -- Intimidation
					{ 5384, "Gdy wszystko idzie źle.", "Udajesz martwego, więc wrogowie mogą cię zostawić.", level = 30 }, -- Feign Death
				},
			},
			{ "Kilku wrogów",
				{ "Zanim zaczniesz",
					{ 13165, "Miej zawsze włączony.", "Twoje strzały są mocniejsze.", level = 10 }, -- Aspect of the Hawk
					{ 1130, "Na tego, kto ma paść pierwszy.", "Strzały w ten cel są mocniejsze. Trzyma się 2 minuty.", level = 6 }, -- Hunter's Mark
					{ 13813, "Jeśli zdążysz postawić.", "Pułapka, która wybucha pod wrogami.", level = 34 }, -- Explosive Trap
				},
				{ "W walce", loop = true,
					{ 2643, "Zawsze, gdy jest gotowy.", "Strzał w 3 wrogów naraz. Odnawia się razem z Aimed Shot.", level = 18 }, -- Multi-Shot
					{ 1293241, "Zawsze, gdy jest gotowy.", "Jastrząb spada na wroga i atakuje go jeszcze przez 18 sekund.", talent = true }, -- Summon Hawk
					{ 1510, "Gdy stoją w miejscu. Nie przerywaj.", "Przez 6 sekund deszcz strzał na wybrane miejsce.", level = 40 }, -- Volley
					{ 1978, "Na tych, co długo pożyją.", "Trucizna, która zabiera życie przez 15 sekund.", level = 4 }, -- Serpent Sting
				},
			},
		},
		["marksmanship"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 13165, "Miej zawsze włączony.", "Twoje strzały są mocniejsze.", level = 10 }, -- Aspect of the Hawk
					{ 1299346, "Miej zawsze włączoną.", "Strzały twoje i grupy są mocniejsze.", talent = true }, -- Trueshot Aura
					{ 1130, "Oznacz cel przed walką.", "Strzały w ten cel są mocniejsze. Trzyma się 2 minuty.", level = 6 }, -- Hunter's Mark
					{ 1310687, "Na start, z daleka. Z talentem Lone Wolf najpierw odeślij peta, bo bez niego bijesz mocniej.", "Bardzo mocny strzał, ale celujesz 4 sekundy.", talent = true }, -- Sniper Shot
				},
				{ "W walce", loop = true,
					{ 1978, "Gdy cel nie jest zatruty i jeszcze pożyje.", "Trucizna, która zabiera życie przez 15 sekund.", level = 4 }, -- Serpent Sting
					{ 3044, "Zawsze, gdy jest gotowy.", "Szybki strzał z dystansu.", level = 6 }, -- Arcane Shot
					{ 2643, "Zawsze, gdy jest gotowy, też na jeden cel.", "Strzał w 3 wrogów naraz. Odnawia się razem z Aimed Shot.", level = 18 }, -- Multi-Shot
					{ 1310687, "Gdy jest gotowy i możesz stać w miejscu.", "Bardzo mocny strzał, ale celujesz 4 sekundy.", talent = true }, -- Sniper Shot
					{ 19434, "Gdy nic innego nie jest gotowe.", "Mocny strzał, ale celujesz 2 sekundy. Odnawia się razem z Multi-Shot.", level = 20 }, -- Aimed Shot
				},
				{ "Gdy się przyda",
					{ 3045, "Zawsze, gdy jest gotowe, a cel jeszcze pożyje.", "Przez 15 sekund strzelasz i bijesz o 40% szybciej.", level = 26 }, -- Rapid Fire
					{ 5116, "Gdy wróg biegnie do ciebie.", "Strzał, po którym wróg chodzi o połowę wolniej przez 4 sekundy.", level = 8 }, -- Concussive Shot
					{ 1499, "Na wroga, który do ciebie dobiegł. Potem odejdź i strzelaj.", "Zamraża pierwszego wroga do 10 sekund. Obrażenia go uwalniają.", level = 20 }, -- Freezing Trap
				},
				{ "Gdy jest źle",
					{ 781, "W grupie, gdy wróg ruszył na ciebie.", "Zmniejsza threat, więc wróg cię zostawi.", level = 20 }, -- Disengage
					{ 5384, "Gdy wszystko idzie źle.", "Udajesz martwego, więc wrogowie mogą cię zostawić.", level = 30 }, -- Feign Death
				},
			},
			{ "Kilku wrogów",
				{ "Zanim zaczniesz",
					{ 13813, "Jeśli zdążysz postawić.", "Pułapka, która wybucha pod wrogami.", level = 34 }, -- Explosive Trap
				},
				{ "W walce", loop = true,
					{ 2643, "Zawsze, gdy jest gotowy.", "Strzał w 3 wrogów naraz. Odnawia się razem z Aimed Shot.", level = 18 }, -- Multi-Shot
					{ 1510, "Gdy stoją w miejscu. Nie przerywaj.", "Przez 6 sekund deszcz strzał na wybrane miejsce.", level = 40 }, -- Volley
					{ 1978, "Na tych, co długo pożyją.", "Trucizna, która zabiera życie przez 15 sekund.", level = 4 }, -- Serpent Sting
					{ 3044, "Na głównego.", "Szybki strzał z dystansu.", level = 6 }, -- Arcane Shot
				},
				{ "Gdy jest źle",
					{ 5384, "Gdy wszyscy ruszyli na ciebie.", "Udajesz martwego, więc wrogowie mogą cię zostawić.", level = 30 }, -- Feign Death
				},
			},
		},
		["survival"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 13165, "Miej zawsze włączony.", "Twoje strzały są mocniejsze.", level = 10 }, -- Aspect of the Hawk
					{ 1130, "Oznacz cel i pilnuj, żeby zawsze był oznaczony.", "Strzały w ten cel są mocniejsze. Trzyma się 2 minuty.", level = 6 }, -- Hunter's Mark
					{ 13795, "Postaw tam, gdzie wróg będzie stał.", "Pułapka, która podpala pierwszego wroga na 15 sekund.", level = 16 }, -- Immolation Trap
					{ 19434, "Na start, z daleka.", "Mocny strzał, ale celujesz 2 sekundy. Odnawia się razem z Multi-Shot.", level = 20 }, -- Aimed Shot
				},
				{ "W walce", loop = true,
					{ 1978, "Gdy cel nie jest zatruty.", "Trucizna, która zabiera życie przez 15 sekund.", level = 4 }, -- Serpent Sting
					{ 13795, "Zawsze, gdy jest gotowa.", "Pułapka, która podpala pierwszego wroga na 15 sekund.", level = 16 }, -- Immolation Trap
					{ 2973, "Podejdź do wroga zaraz po swoim strzale i uderz.", "Cios bronią z bliska." }, -- Raptor Strike
					{ 1495, "Gdy się podświetli.", "Mocny cios z bliska. Działa dopiero po twoim uniku.", level = 16 }, -- Mongoose Bite
					{ 1317257, "Na koniec, żeby szybko odbiec i znów strzelać.", "Cios z bliska, po którym biegniesz szybciej przez 3 sekundy. Odnawia się razem z Aimed Shot i Multi-Shot.", talent = true }, -- Strider Kick
					{ 3044, "Z dystansu, zawsze gdy jest gotowy.", "Szybki strzał z dystansu.", level = 6 }, -- Arcane Shot
					{ 2643, "Z dystansu, gdy Strider Kick nie jest ci zaraz potrzebny.", "Strzał w 3 wrogów naraz. Odnawia się razem z Aimed Shot.", level = 18 }, -- Multi-Shot
				},
				{ "Gdy się przyda",
					{ 3045, "Zawsze, gdy jest gotowe, a cel jeszcze pożyje.", "Przez 15 sekund strzelasz i bijesz o 40% szybciej.", level = 26 }, -- Rapid Fire
					{ 19306, "Gdy się podświetli, czyli po sparowaniu.", "Cios, którego nie da się uniknąć. Trzyma wroga w miejscu 5 sekund.", talent = true }, -- Counterattack
					{ 2974, "Gdy chcesz odejść od wroga.", "Wróg chodzi o połowę wolniej przez 10 sekund.", level = 12 }, -- Wing Clip
				},
				{ "Gdy jest źle",
					{ 19263, "Gdy wróg mocno cię bije z bliska.", "Przez 10 sekund masz o 25% większą szansę na unik i parowanie.", talent = true }, -- Deterrence
					{ 5384, "Gdy wszystko idzie źle.", "Udajesz martwego, więc wrogowie mogą cię zostawić.", level = 30 }, -- Feign Death
				},
			},
			{ "Kilku wrogów",
				{ "Zanim zaczniesz",
					{ 13813, "Postaw tam, gdzie będą stali.", "Pułapka, która wybucha pod wrogami.", level = 34 }, -- Explosive Trap
					{ 13809, "Możesz mieć ją razem z pułapką ognia, ale odnawiają się razem.", "Robi lód na ziemi: wrogowie chodzą dużo wolniej.", level = 28 }, -- Frost Trap
				},
				{ "W walce", loop = true,
					{ 13813, "Zawsze, gdy jest gotowa.", "Pułapka, która wybucha pod wrogami.", level = 34 }, -- Explosive Trap
					{ 2643, "Zawsze, gdy jest gotowy.", "Strzał w 3 wrogów naraz. Odnawia się razem z Aimed Shot.", level = 18 }, -- Multi-Shot
					{ 2973, "Gdy stoisz przy wrogu.", "Cios bronią z bliska." }, -- Raptor Strike
					{ 1495, "Gdy się podświetli.", "Mocny cios z bliska. Działa dopiero po twoim uniku.", level = 16 }, -- Mongoose Bite
				},
				{ "Gdy jest źle",
					{ 19263, "Gdy bije cię kilku.", "Przez 10 sekund masz o 25% większą szansę na unik i parowanie.", talent = true }, -- Deterrence
					{ 5384, "Gdy wszystko idzie źle.", "Udajesz martwego, więc wrogowie mogą cię zostawić.", level = 30 }, -- Feign Death
				},
			},
		},
	},
	MAGE = { first = "frost",
		["arcane"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1459, "Miej zawsze na sobie.", "Daje więcej Intellect, czyli więcej many. Działa godzinę." }, -- Arcane Intellect
					{ 168, "Miej zawsze na sobie, do 34 poziomu.", "Daje więcej pancerza, a kto cię uderzy, może zostać spowolniony.", unless = 6117 }, -- Frost Armor
					{ 6117, "Miej zawsze na sobie.", "Mana wraca też podczas rzucania czarów.", level = 34 }, -- Mage Armor
					{ 759, "Zrób przed walką i użyj, gdy kończy się mana.", "Robi kamień, który w walce oddaje manę.", level = 28 }, -- Conjure Mana Agate
				},
				{ "W walce", loop = true,
					{ 5143, "Gdy masz darmowe z Missile Barrage, najlepiej po dwóch Arcane Blast. Do 20 poziomu zawsze.", "Pociski, które lecą w cel przez 3 sekundy.", level = 8 }, -- Arcane Missiles
					{ 1326079, "Po 3 albo 4 Arcane Blast. Wcześniej, gdy masz mało many.", "Mocny czar. Im więcej masz many, tym mocniejszy.", talent = true }, -- Arcane Wrath
					{ 2136, "Zawsze, gdy jest gotowy.", "Natychmiastowe obrażenia od ognia.", level = 6 }, -- Fire Blast
					{ 11366, "Tylko gdy masz 3 ładunki Heating Up.", "Wielka kula ognia. Długo się rzuca.", talent = true }, -- Pyroblast
					{ 400574, "Cały czas, gdy reszta się odnawia.", "Każdy następny bije mocniej, ale kosztuje więcej many. Zbiera się do 4 razy.", talent = true }, -- Arcane Blast
					{ 133, "Cały czas, dopóki nie masz Arcane Blast.", "Kula ognia, która jeszcze chwilę pali.", unless = 400574 }, -- Fireball
					{ 5019, "Na dobicie, żeby oszczędzać manę.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy się przyda",
					{ 12042, "Na mocnych wrogów, gdy masz dużo many.", "Przez 15 sekund czary biją o 30% mocniej i kosztują o 30% więcej many.", talent = true }, -- Arcane Power
					{ 12043, "Zaraz po Arcane Power, potem mocny czar.", "Następny czar rzucasz od razu, bez czekania.", talent = true }, -- Presence of Mind
					{ 12051, "Gdy skończyła się mana, a walka jeszcze trwa.", "Przez 8 sekund bardzo szybko wraca mana. Nie ruszaj się. Odnawia się 8 minut.", level = 20 }, -- Evocation
					{ 2139, "Gdy wróg rzuca groźny czar.", "Przerywa czar i blokuje wrogowi ten rodzaj magii na 10 sekund.", level = 24 }, -- Counterspell
				},
				{ "Gdy jest źle",
					{ 122, "Gdy wróg do ciebie dobiegł. Potem się odsuń.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
					{ 118, "Na drugiego wroga.", "Zamienia wroga w owcę na 20 sekund. Obrażenia ją odczarowują.", level = 8 }, -- Polymorph
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 1449, "Cały czas, gdy tank ich trzyma, a ty stoisz blisko.", "Natychmiast rani wszystkich wokół ciebie.", level = 14 }, -- Arcane Explosion
					{ 10, "Z daleka, gdy stoją w miejscu.", "Przez 8 sekund lodowa burza rani wrogów w wybranym miejscu.", level = 20 }, -- Blizzard
				},
				{ "Gdy jest źle",
					{ 122, "Gdy ruszyli na ciebie. Potem odejdź.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
				},
			},
		},
		["arcane-fire"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1459, "Miej zawsze na sobie.", "Daje więcej Intellect, czyli więcej many. Działa godzinę." }, -- Arcane Intellect
					{ 168, "Miej zawsze na sobie, do 34 poziomu.", "Daje więcej pancerza, a kto cię uderzy, może zostać spowolniony.", unless = 6117 }, -- Frost Armor
					{ 6117, "Miej zawsze na sobie.", "Mana wraca też podczas rzucania czarów.", level = 34 }, -- Mage Armor
					{ 759, "Zrób przed walką i użyj, gdy kończy się mana.", "Robi kamień, który w walce oddaje manę.", level = 28 }, -- Conjure Mana Agate
				},
				{ "W walce", loop = true,
					{ 11366, "Gdy masz 3 ładunki Heating Up, najlepiej przy 4 Arcane Blast.", "Wielka kula ognia. Długo się rzuca.", talent = true }, -- Pyroblast
					{ 2136, "Zawsze, gdy jest gotowy. Daje ładunki Heating Up.", "Natychmiastowe obrażenia od ognia.", level = 6 }, -- Fire Blast
					{ 5143, "Gdy masz darmowe z Missile Barrage. Do 20 poziomu zawsze.", "Pociski, które lecą w cel przez 3 sekundy.", level = 8 }, -- Arcane Missiles
					{ 1326079, "Gdy jest gotowy i masz 4 Arcane Blast. Wcześniej, gdy masz mało many.", "Mocny czar. Im więcej masz many, tym mocniejszy.", talent = true }, -- Arcane Wrath
					{ 400574, "Cały czas, gdy reszta się odnawia.", "Każdy następny bije mocniej, ale kosztuje więcej many. Zbiera się do 4 razy.", talent = true }, -- Arcane Blast
					{ 133, "Cały czas, dopóki nie masz Arcane Blast.", "Kula ognia, która jeszcze chwilę pali.", unless = 400574 }, -- Fireball
					{ 5019, "Na dobicie, żeby oszczędzać manę.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy się przyda",
					{ 12042, "Na mocnych wrogów, gdy masz dużo many.", "Przez 15 sekund czary biją o 30% mocniej i kosztują o 30% więcej many.", talent = true }, -- Arcane Power
					{ 12043, "Zaraz po Arcane Power, potem Arcane Wrath albo Pyroblast.", "Następny czar rzucasz od razu, bez czekania.", talent = true }, -- Presence of Mind
					{ 133, "Zamiast Arcane Blast, gdy wróg jest odporny na Arcane.", "Kula ognia, która jeszcze chwilę pali." }, -- Fireball
					{ 2948, "Gdy wróg jest odporny na Arcane, a masz mało czasu.", "Szybki czar od ognia. Z talentem wróg dostaje potem więcej od ognia.", level = 22 }, -- Scorch
					{ 12051, "Gdy skończyła się mana, a walka jeszcze trwa.", "Przez 8 sekund bardzo szybko wraca mana. Nie ruszaj się. Odnawia się 8 minut.", level = 20 }, -- Evocation
					{ 2139, "Gdy wróg rzuca groźny czar.", "Przerywa czar i blokuje wrogowi ten rodzaj magii na 10 sekund.", level = 24 }, -- Counterspell
				},
				{ "Gdy jest źle",
					{ 122, "Gdy wróg do ciebie dobiegł. Potem się odsuń.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
					{ 118, "Na drugiego wroga.", "Zamienia wroga w owcę na 20 sekund. Obrażenia ją odczarowują.", level = 8 }, -- Polymorph
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 2120, "Na początku, gdy stoją razem.", "Słup ognia: rani wrogów w wybranym miejscu i jeszcze pali ziemię 8 sekund.", level = 16 }, -- Flamestrike
					{ 1449, "Cały czas, gdy tank ich trzyma, a ty stoisz blisko.", "Natychmiast rani wszystkich wokół ciebie.", level = 14 }, -- Arcane Explosion
					{ 10, "Z daleka, gdy stoją w miejscu.", "Przez 8 sekund lodowa burza rani wrogów w wybranym miejscu.", level = 20 }, -- Blizzard
				},
				{ "Gdy jest źle",
					{ 122, "Gdy ruszyli na ciebie. Potem odejdź.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
				},
			},
		},
		["fire"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1459, "Miej zawsze na sobie.", "Daje więcej Intellect, czyli więcej many. Działa godzinę." }, -- Arcane Intellect
					{ 168, "Miej zawsze na sobie.", "Daje więcej pancerza, a kto cię uderzy, może zostać spowolniony." }, -- Frost Armor
				},
				{ "W walce", loop = true,
					{ 11366, "Na start albo gdy masz ładunki Heating Up, bo wtedy rzuca się szybko.", "Wielka kula ognia. Długo się rzuca.", talent = true }, -- Pyroblast
					{ 2136, "W biegu albo na dobicie. Też daje ładunek Heating Up.", "Natychmiastowe obrażenia od ognia.", level = 6 }, -- Fire Blast
					{ 5143, "Gdy masz darmowe z talentu Missile Barrage.", "Pociski, które lecą w cel przez 3 sekundy.", level = 8 }, -- Arcane Missiles
					{ 2948, "Z talentem Improved Scorch: nałóż 5 razy na mocnego wroga.", "Szybki czar od ognia. Z talentem wróg dostaje potem więcej od ognia.", level = 22 }, -- Scorch
					{ 401502, "Gdy cel się nie pali od tego czaru.", "Rani od razu, spowalnia i jeszcze pali przez 9 sekund.", level = 40 }, -- Frostfire Bolt
					{ 133, "Cały czas.", "Kula ognia, która jeszcze chwilę pali." }, -- Fireball
					{ 5019, "Na dobicie, żeby oszczędzać manę.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy się przyda",
					{ 11129, "Na mocnych wrogów, zawsze gdy jest gotowe.", "Z każdym trafieniem masz większą szansę na mocny cios (crit) z ognia.", talent = true }, -- Combustion
					{ 2139, "Gdy wróg rzuca groźny czar.", "Przerywa czar i blokuje wrogowi ten rodzaj magii na 10 sekund.", level = 24 }, -- Counterspell
					{ 12051, "Gdy skończyła się mana, a walka jeszcze trwa.", "Przez 8 sekund bardzo szybko wraca mana. Nie ruszaj się. Odnawia się 8 minut.", level = 20 }, -- Evocation
				},
				{ "Gdy jest źle",
					{ 122, "Gdy wróg do ciebie dobiegł. Potem się odsuń.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
					{ 118, "Na drugiego wroga.", "Zamienia wroga w owcę na 20 sekund. Obrażenia ją odczarowują.", level = 8 }, -- Polymorph
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 2120, "Na początku, gdy stoją razem.", "Słup ognia: rani wrogów w wybranym miejscu i jeszcze pali ziemię 8 sekund.", level = 16 }, -- Flamestrike
					{ 11113, "Gdy są przy tobie. Potem odejdź.", "Fala ognia wokół ciebie: rani i spowalnia o połowę na 6 sekund.", talent = true }, -- Blast Wave
					{ 10, "Gdy stoją w miejscu.", "Przez 8 sekund lodowa burza rani wrogów w wybranym miejscu.", level = 20 }, -- Blizzard
					{ 1449, "Gdy są przy tobie i zaraz padną.", "Natychmiast rani wszystkich wokół ciebie.", level = 14 }, -- Arcane Explosion
				},
				{ "Gdy jest źle",
					{ 122, "Gdy są przy tobie. Potem odejdź.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
				},
			},
		},
		["frost"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1459, "Miej zawsze na sobie.", "Daje więcej Intellect, czyli więcej many. Działa godzinę." }, -- Arcane Intellect
					{ 168, "Miej zawsze na sobie.", "Daje więcej pancerza, a kto cię uderzy, może zostać spowolniony." }, -- Frost Armor
					{ 11426, "Przed walką i zawsze, gdy jest gotowa.", "Tarcza, która pochłania obrażenia. Z nią twoje lodowe czary biją mocniej.", talent = true }, -- Ice Barrier
				},
				{ "W walce", loop = true,
					{ 1312002, "Gdy wróg jest zamrożony.", "Natychmiastowy pocisk. W zamrożonych bije dużo mocniej.", talent = true }, -- Ice Lance
					{ 122, "Gdy wróg do ciebie dobiegnie. Potem się odsuń i rzuć Ice Lance.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 5143, "Gdy masz darmowe z talentu Missile Barrage.", "Pociski, które lecą w cel przez 3 sekundy.", level = 8 }, -- Arcane Missiles
					{ 116, "Zaczynaj z daleka i rzucaj cały czas.", "Główny czar: rani i spowalnia wroga.", level = 4 }, -- Frostbolt
					{ 5019, "Na dobicie, żeby oszczędzać manę.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy się przyda",
					{ 2136, "Gdy wróg jest blisko albo na dobicie.", "Natychmiastowe obrażenia od ognia.", level = 6 }, -- Fire Blast
					{ 120, "Gdy wróg stoi przed tobą.", "Fala zimna: rani i spowalnia wszystkich przed tobą.", level = 26 }, -- Cone of Cold
					{ 2139, "Gdy wróg rzuca groźny czar.", "Przerywa czar i blokuje wrogowi ten rodzaj magii na 10 sekund.", level = 24 }, -- Counterspell
				},
				{ "Gdy jest źle",
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
					{ 118, "Na drugiego wroga.", "Zamienia wroga w owcę na 20 sekund. Obrażenia ją odczarowują.", level = 8 }, -- Polymorph
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 122, "Gdy są przy tobie. Potem odejdź.", "Przymraża wrogów wokół do ziemi, najwyżej na 8 sekund.", level = 10 }, -- Frost Nova
					{ 120, "Na zamrożonych.", "Fala zimna: rani i spowalnia wszystkich przed tobą.", level = 26 }, -- Cone of Cold
					{ 2120, "Na zamrożonych, na początku.", "Słup ognia: rani wrogów w wybranym miejscu i jeszcze pali ziemię 8 sekund.", level = 16 }, -- Flamestrike
					{ 1449, "Cały czas, gdy są zamrożeni albo zaraz padną.", "Natychmiast rani wszystkich wokół ciebie.", level = 14 }, -- Arcane Explosion
					{ 10, "W grupie, gdy lepiej nie podchodzić.", "Przez 8 sekund lodowa burza rani wrogów w wybranym miejscu.", level = 20 }, -- Blizzard
				},
				{ "Gdy się przyda",
					{ 12472, "Gdy Frost Nova i Cone of Cold się odnawiają.", "Od razu odnawia twoje lodowe czary.", talent = true }, -- Cold Snap
				},
				{ "Gdy jest źle",
					{ 1953, "Żeby szybko odskoczyć.", "Przeskakujesz kawałek do przodu i uwalniasz się z ogłuszenia.", level = 20 }, -- Blink
				},
			},
		},
	},
	PRIEST = { first = "shadow",
		["discipline"] = {
			{ "Jedna osoba",
				{ "Zanim zaczniesz",
					{ 1243, "Daj sobie i grupie.", "Daje więcej życia. Działa godzinę." }, -- Power Word: Fortitude
					{ 588, "Miej zawsze na sobie.", "Daje dużo więcej pancerza na 10 minut.", level = 12 }, -- Inner Fire
					{ 14752, "Daj sobie i tym, co używają many.", "Daje więcej Spirit, więc szybciej wraca mana. Działa godzinę.", level = 30 }, -- Divine Spirit
					{ 17, "Na tanka tuż przed walką.", "Tarcza, która pochłania obrażenia. Na tę samą osobę dopiero po 15 sekundach.", level = 6 }, -- Power Word: Shield
				},
				{ "W walce", loop = true,
					{ 17, "Zanim ktoś dostanie, nie po fakcie.", "Tarcza, która pochłania obrażenia. Na tę samą osobę dopiero po 15 sekundach.", level = 6 }, -- Power Word: Shield
					{ 402174, "Gdy ktoś właśnie mocno oberwał.", "W ciebie albo kogoś z grupy mocno leczy, we wroga rani. Trwa 2 sekundy.", talent = true }, -- Penance
					{ 139, "Na tanka, gdy go nie ma.", "Leczy po trochu przez 15 sekund.", level = 8 }, -- Renew
					{ 2061, "Tylko gdy ktoś nie może czekać.", "Szybkie leczenie, ale zjada dużo many.", level = 20 }, -- Flash Heal
					{ 2060, "Gdy brakuje dużo życia i masz czas.", "Największe leczenie, rzuca się 3 sekundy.", level = 40 }, -- Greater Heal
					{ 2054, "Gdy masz czas na spokojne leczenie.", "Dobre i oszczędne leczenie, rzuca się 3 sekundy.", level = 16 }, -- Heal
					{ 2050, "Dopóki nie masz Heal.", "Małe leczenie.", unless = 2054 }, -- Lesser Heal
				},
				{ "Gdy się przyda",
					{ 10060, "Na siebie albo maga, gdy walka jest najcięższa.", "Przez 15 sekund czary i leczenie są o 20% mocniejsze.", talent = true }, -- Power Infusion
					{ 527, "Gdy ktoś z grupy ma groźny czar.", "Zdejmuje zły czar z kogoś z grupy albo dobry z wroga.", level = 18 }, -- Dispel Magic
				},
				{ "Gdy jest źle",
					{ 14751, "Tuż przed Greater Heal.", "Następny czar jest za darmo i ma większą szansę na crit.", talent = true }, -- Inner Focus
					{ 586, "Od razu, gdy wróg ruszy na ciebie.", "Na 10 sekund wrogowie tracą tobą zainteresowanie.", level = 8 }, -- Fade
					{ 8122, "Gdy wrogowie są przy tobie, a tank ich nie bierze.", "Dwóch wrogów obok ucieka w strachu na 8 sekund.", level = 14 }, -- Psychic Scream
				},
			},
			{ "Cała grupa",
				{ "W walce", loop = true,
					{ 17, "Na tego, kto zaraz dostanie.", "Tarcza, która pochłania obrażenia. Na tę samą osobę dopiero po 15 sekundach.", level = 6 }, -- Power Word: Shield
					{ 596, "Gdy kilka osób ma mało życia.", "Leczy całą grupę, rzuca się 3 sekundy.", level = 30 }, -- Prayer of Healing
					{ 402174, "Na tego, komu brakuje najwięcej.", "W ciebie albo kogoś z grupy mocno leczy, we wroga rani. Trwa 2 sekundy.", talent = true }, -- Penance
					{ 139, "Na każdego, kto traci życie.", "Leczy po trochu przez 15 sekund.", level = 8 }, -- Renew
				},
				{ "Gdy jest źle",
					{ 10060, "Na siebie, tuż przed Prayer of Healing.", "Przez 15 sekund czary i leczenie są o 20% mocniejsze.", talent = true }, -- Power Infusion
					{ 14751, "Tuż przed Prayer of Healing.", "Następny czar jest za darmo i ma większą szansę na crit.", talent = true }, -- Inner Focus
					{ 586, "Od razu, gdy wrogowie ruszą na ciebie.", "Na 10 sekund wrogowie tracą tobą zainteresowanie.", level = 8 }, -- Fade
				},
			},
			{ "Gdy grasz sam",
				{ "Zanim zaczniesz",
					{ 1243, "Miej zawsze na sobie.", "Daje więcej życia. Działa godzinę." }, -- Power Word: Fortitude
					{ 588, "Miej zawsze na sobie.", "Daje dużo więcej pancerza na 10 minut.", level = 12 }, -- Inner Fire
					{ 17, "Tuż przed walką, gdy masz manę.", "Tarcza, która pochłania obrażenia. Na tę samą osobę dopiero po 15 sekundach.", level = 6 }, -- Power Word: Shield
				},
				{ "W walce", loop = true,
					{ 585, "Na start, z daleka.", "Podstawowy czar Holy z dystansu." }, -- Smite
					{ 589, "Zaraz potem, gdy cel go nie ma.", "Zabiera życie przez 18 sekund.", level = 4 }, -- Shadow Word: Pain
					{ 402174, "Zawsze, gdy jest gotowa: we wroga albo w siebie, gdy tracisz życie.", "W ciebie albo kogoś z grupy mocno leczy, we wroga rani. Trwa 2 sekundy.", talent = true }, -- Penance
					{ 5019, "Gdy czary już działają. Mniej więcej do 40 poziomu różdżka bije bardzo dobrze i nie zjada many, więc miej zawsze dobrą.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy jest źle",
					{ 139, "W walce, gdy tracisz życie.", "Leczy po trochu przez 15 sekund.", level = 8 }, -- Renew
					{ 2050, "Gdy masz mało życia, a osłona jeszcze działa.", "Małe leczenie.", unless = 2061 }, -- Lesser Heal
					{ 2061, "Gdy masz mało życia.", "Szybkie leczenie, ale zjada dużo many.", level = 20 }, -- Flash Heal
					{ 8122, "Gdy bije cię kilku. Uważaj, żeby nie przyprowadzili innych.", "Dwóch wrogów obok ucieka w strachu na 8 sekund.", level = 14 }, -- Psychic Scream
				},
			},
		},
		["holy"] = {
			{ "Jedna osoba",
				{ "Zanim zaczniesz",
					{ 1243, "Daj sobie i grupie.", "Daje więcej życia. Działa godzinę." }, -- Power Word: Fortitude
					{ 588, "Miej zawsze na sobie.", "Daje dużo więcej pancerza na 10 minut.", level = 12 }, -- Inner Fire
					{ 14752, "Daj sobie i tym, co używają many.", "Daje więcej Spirit, więc szybciej wraca mana. Działa godzinę.", level = 30 }, -- Divine Spirit
					{ 401859, "Na tanka tuż przed walką.", "Leczy, gdy ta osoba dostanie cios, i przeskakuje na następną. Do 5 razy.", talent = true }, -- Prayer of Mending
					{ 17, "Na tanka tuż przed walką.", "Tarcza, która pochłania obrażenia. Na tę samą osobę dopiero po 15 sekundach.", level = 6 }, -- Power Word: Shield
				},
				{ "W walce", loop = true,
					{ 401859, "Zawsze, gdy jest gotowe, na tego, kto zaraz dostanie.", "Leczy, gdy ta osoba dostanie cios, i przeskakuje na następną. Do 5 razy.", talent = true }, -- Prayer of Mending
					{ 139, "Na tego, kto cały czas dostaje, albo gdy biegniesz.", "Leczy po trochu przez 15 sekund.", level = 8 }, -- Renew
					{ 2061, "Tylko gdy ktoś nie może czekać.", "Szybkie leczenie, ale zjada dużo many.", level = 20 }, -- Flash Heal
					{ 2060, "Gdy brakuje dużo życia i masz czas.", "Największe leczenie, rzuca się 3 sekundy.", level = 40 }, -- Greater Heal
					{ 2054, "Główne leczenie, gdy masz czas.", "Dobre i oszczędne leczenie, rzuca się 3 sekundy.", level = 16 }, -- Heal
					{ 2050, "Dopóki nie masz Heal.", "Małe leczenie.", unless = 2054 }, -- Lesser Heal
				},
				{ "Gdy się przyda",
					{ 527, "Gdy ktoś z grupy ma groźny czar.", "Zdejmuje zły czar z kogoś z grupy albo dobry z wroga.", level = 18 }, -- Dispel Magic
				},
				{ "Gdy jest źle",
					{ 14751, "Tuż przed Greater Heal.", "Następny czar jest za darmo i ma większą szansę na crit.", talent = true }, -- Inner Focus
					{ 586, "Od razu, gdy wróg ruszy na ciebie.", "Na 10 sekund wrogowie tracą tobą zainteresowanie.", level = 8 }, -- Fade
					{ 8122, "Gdy wrogowie są przy tobie, a tank ich nie bierze.", "Dwóch wrogów obok ucieka w strachu na 8 sekund.", level = 14 }, -- Psychic Scream
				},
			},
			{ "Cała grupa",
				{ "W walce", loop = true,
					{ 401859, "Zawsze, gdy jest gotowe.", "Leczy, gdy ta osoba dostanie cios, i przeskakuje na następną. Do 5 razy.", talent = true }, -- Prayer of Mending
					{ 596, "Gdy kilka osób ma mało życia.", "Leczy całą grupę, rzuca się 3 sekundy.", level = 30 }, -- Prayer of Healing
					{ 139, "Na każdego, kto traci życie.", "Leczy po trochu przez 15 sekund.", level = 8 }, -- Renew
					{ 15237, "Gdy grupa stoi blisko i brakuje jej mało. Zjada dużo many.", "Od razu leczy grupę wokół ciebie i rani wrogów. Nie robi threatu.", talent = true }, -- Holy Nova
				},
				{ "Gdy jest źle",
					{ 14751, "Tuż przed Prayer of Healing.", "Następny czar jest za darmo i ma większą szansę na crit.", talent = true }, -- Inner Focus
					{ 586, "Od razu, gdy wrogowie ruszą na ciebie.", "Na 10 sekund wrogowie tracą tobą zainteresowanie.", level = 8 }, -- Fade
				},
			},
			{ "Gdy grasz sam",
				{ "Zanim zaczniesz",
					{ 1243, "Miej zawsze na sobie.", "Daje więcej życia. Działa godzinę." }, -- Power Word: Fortitude
					{ 588, "Miej zawsze na sobie.", "Daje dużo więcej pancerza na 10 minut.", level = 12 }, -- Inner Fire
					{ 17, "Tuż przed walką, gdy masz manę.", "Tarcza, która pochłania obrażenia. Na tę samą osobę dopiero po 15 sekundach.", level = 6 }, -- Power Word: Shield
				},
				{ "W walce", loop = true,
					{ 585, "Na start, z daleka.", "Podstawowy czar Holy z dystansu." }, -- Smite
					{ 589, "Zaraz potem, gdy cel go nie ma.", "Zabiera życie przez 18 sekund.", level = 4 }, -- Shadow Word: Pain
					{ 5019, "Gdy czary już działają. Mniej więcej do 40 poziomu różdżka bije bardzo dobrze i nie zjada many, więc miej zawsze dobrą.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy jest źle",
					{ 139, "W walce, gdy tracisz życie.", "Leczy po trochu przez 15 sekund.", level = 8 }, -- Renew
					{ 2050, "Gdy masz mało życia, a osłona jeszcze działa.", "Małe leczenie.", unless = 2061 }, -- Lesser Heal
					{ 2061, "Gdy masz mało życia.", "Szybkie leczenie, ale zjada dużo many.", level = 20 }, -- Flash Heal
					{ 8122, "Gdy bije cię kilku. Uważaj, żeby nie przyprowadzili innych.", "Dwóch wrogów obok ucieka w strachu na 8 sekund.", level = 14 }, -- Psychic Scream
				},
			},
		},
		["shadow"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1243, "Miej zawsze na sobie.", "Daje więcej życia. Działa godzinę." }, -- Power Word: Fortitude
					{ 588, "Miej zawsze na sobie.", "Daje dużo więcej pancerza na 10 minut.", level = 12 }, -- Inner Fire
					{ 15473, "Miej zawsze włączoną w walce.", "Bijesz mocniej czarami Shadow, są tańsze, a ty dostajesz mniej. Nie możesz w niej leczyć.", talent = true }, -- Shadowform
					{ 17, "Tuż przed walką.", "Tarcza, która pochłania obrażenia. Na tę samą osobę dopiero po 15 sekundach.", level = 6 }, -- Power Word: Shield
				},
				{ "W walce", loop = true,
					{ 8092, "Na start i zawsze, gdy jest gotowy.", "Mocne obrażenia Shadow. Robi dużo threatu.", level = 10 }, -- Mind Blast
					{ 589, "Gdy cel go nie ma.", "Zabiera życie przez 18 sekund.", level = 4 }, -- Shadow Word: Pain
					{ 15286, "Gdy cel go nie ma, a ty albo grupa traci życie.", "Część twoich obrażeń Shadow leczy ciebie i grupę przez 30 sekund.", talent = true }, -- Vampiric Embrace
					{ 2944, "Zawsze, gdy jest gotowe.", "Zabiera wrogowi życie przez 24 sekundy i leczy ciebie.", level = 20 }, -- Devouring Plague
					{ 1309595, "Tylko na dobicie, gdy na pewno zabije.", "Od razu mocno rani. Jeśli wróg przeżyje, sam tracisz sporo życia.", level = 32 }, -- Shadow Word: Death
					{ 15407, "Gdy masz manę.", "Przez 3 sekundy rani i spowalnia wroga o połowę.", talent = true }, -- Mind Flay
					{ 5019, "Gdy czary już działają. Mniej więcej do 40 poziomu różdżka bije bardzo dobrze i nie zjada many, więc miej zawsze dobrą.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy jest źle",
					{ 8122, "Gdy bije cię kilku. Uważaj, żeby nie przyprowadzili innych.", "Dwóch wrogów obok ucieka w strachu na 8 sekund.", level = 14 }, -- Psychic Scream
					{ 586, "W grupie, gdy wróg ruszy na ciebie.", "Na 10 sekund wrogowie tracą tobą zainteresowanie.", level = 8 }, -- Fade
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 589, "Na każdego po kolei.", "Zabiera życie przez 18 sekund.", level = 4 }, -- Shadow Word: Pain
					{ 8092, "Na głównego, gdy jest gotowy.", "Mocne obrażenia Shadow. Robi dużo threatu.", level = 10 }, -- Mind Blast
					{ 2944, "Zawsze, gdy jest gotowe.", "Zabiera wrogowi życie przez 24 sekundy i leczy ciebie.", level = 20 }, -- Devouring Plague
					{ 15407, "Gdy masz manę.", "Przez 3 sekundy rani i spowalnia wroga o połowę.", talent = true }, -- Mind Flay
				},
				{ "Gdy jest źle",
					{ 8122, "Gdy bije cię kilku. Uważaj, żeby nie przyprowadzili innych.", "Dwóch wrogów obok ucieka w strachu na 8 sekund.", level = 14 }, -- Psychic Scream
				},
			},
		},
	},
	ROGUE = { first = "combat",
		["assassination"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1784, "Przed walką. Wcześniej nałóż trucizny na oba sztylety.", "Znikasz, ale chodzisz o połowę wolniej." }, -- Stealth
					{ 703, "Na start z ukrycia, gdy stoisz za wrogiem. Nie za wrogiem: Cheap Shot.", "Wróg krwawi 18 sekund. Tylko z ukrycia i zza pleców.", level = 14 }, -- Garrote
					{ 1833, "Na start z ukrycia, gdy wolisz go ogłuszyć.", "Ogłusza wroga na 4 sekundy i daje 2 combo pointy. Tylko z ukrycia.", level = 26 }, -- Cheap Shot
				},
				{ "W walce", loop = true,
					{ 5171, "Pierwsze combo pointy na to. Odnawiaj, zanim się skończy.", "Zużywa combo pointy. Atakujesz o 20% szybciej, nawet przez 21 sekund.", level = 10 }, -- Slice and Dice
					{ 1329283, "Zawsze, gdy jest gotowe, a nie masz pełnej energii.", "Cios bronią z drugiej ręki, który oddaje ci 15 energii. Nie może spudłować.", level = 24 }, -- Shank
					{ 2098, "Przy 4 albo 5 combo pointach, gdy działa Slice and Dice.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy." }, -- Eviscerate
					{ 399956, "Gdy masz energię.", "Cios obiema broniami, daje 2 combo pointy. W zatrutych bije mocniej. Tylko sztylety.", talent = true }, -- Mutilate
					{ 53, "Dopóki nie masz Mutilate, gdy stoisz za wrogiem.", "Mocny cios sztyletem zza pleców, daje combo point.", level = 4, unless = 399956 }, -- Backstab
					{ 1752, "Dopóki nie masz Mutilate, gdy stoisz przed wrogiem.", "Podstawowy cios, daje combo point.", unless = 399956 }, -- Sinister Strike
				},
				{ "Gdy się przyda",
					{ 14177, "Tuż przed Eviscerate albo Mutilate.", "Następny cios na pewno będzie mocniejszy (crit).", talent = true }, -- Cold Blood
					{ 1766, "Gdy wróg czaruje.", "Przerywa czar i blokuje ten rodzaj magii na 5 sekund.", level = 12 }, -- Kick
					{ 408, "Zamiast Eviscerate, gdy wróg mocno bije.", "Zużywa combo pointy. Ogłusza wroga nawet na 5 sekund.", level = 30 }, -- Kidney Shot
					{ 8647, "W grupie, na bossa, gdy nikt inny nie zdejmuje mu pancerza.", "Zużywa combo pointy. Zabiera wrogowi pancerz na 30 sekund.", level = 14 }, -- Expose Armor
					{ 1966, "W grupie, zanim wróg ruszy na ciebie.", "Nie rani, ale zmniejsza threat, więc wróg cię zostawi.", level = 16 }, -- Feint
				},
				{ "Gdy jest źle",
					{ 5277, "Gdy dostajesz za mocno.", "Przez 15 sekund masz o 50% większą szansę na unik.", level = 8 }, -- Evasion
					{ 1856, "Gdy zaraz zginiesz.", "Znikasz w środku walki.", level = 22 }, -- Vanish
				},
			},
			{ "Kilku wrogów",
				{ "Zanim zaczniesz",
					{ 6770, "Na drugiego wroga, z ukrycia. Zostaje ci jeden do bicia.", "Wyłącza człekokształtnego wroga poza walką nawet na 25 sekund. Tylko z ukrycia.", level = 10 }, -- Sap
					{ 1833, "Na start, na tego, kto ma paść pierwszy.", "Ogłusza wroga na 4 sekundy i daje 2 combo pointy. Tylko z ukrycia.", level = 26 }, -- Cheap Shot
				},
				{ "W walce", loop = true,
					{ 5171, "Pierwsze combo pointy na to. Działa dalej, gdy przejdziesz na następnego.", "Zużywa combo pointy. Atakujesz o 20% szybciej, nawet przez 21 sekund.", level = 10 }, -- Slice and Dice
					{ 13877, "Jeśli wziąłeś je z drzewka Combat: gdy dwóch stoi obok siebie. Jedyny twój cios w kilku naraz.", "Przez 15 sekund bijesz szybciej i trafiasz też drugiego wroga.", talent = true }, -- Blade Flurry
					{ 1329283, "Zawsze, gdy jest gotowe, a nie masz pełnej energii.", "Cios bronią z drugiej ręki, który oddaje ci 15 energii. Nie może spudłować.", level = 24 }, -- Shank
					{ 2098, "Bij jednego, aż padnie, i dopiero wtedy bierz następnego.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy." }, -- Eviscerate
					{ 399956, "Gdy masz energię.", "Cios obiema broniami, daje 2 combo pointy. W zatrutych bije mocniej. Tylko sztylety.", talent = true }, -- Mutilate
					{ 53, "Dopóki nie masz Mutilate, gdy stoisz za wrogiem.", "Mocny cios sztyletem zza pleców, daje combo point.", level = 4, unless = 399956 }, -- Backstab
					{ 1752, "Dopóki nie masz Mutilate, gdy stoisz przed wrogiem.", "Podstawowy cios, daje combo point.", unless = 399956 }, -- Sinister Strike
				},
				{ "Gdy bije cię kilku naraz",
					{ 5277, "Od razu, gdy bije cię dwóch albo więcej.", "Przez 15 sekund masz o 50% większą szansę na unik.", level = 8 }, -- Evasion
					{ 2094, "Na drugiego wroga. Potem go nie bij.", "Wyłącza wroga nawet na 10 sekund. Obrażenia go budzą. Odnawia się 5 minut.", level = 34 }, -- Blind
					{ 1776, "Na drugiego wroga, na krótką chwilę.", "Wyłącza wroga na 4 sekundy. Musi stać przodem do ciebie, a obrażenia go budzą.", level = 6 }, -- Gouge
					{ 408, "Na tego, który bije najmocniej.", "Zużywa combo pointy. Ogłusza wroga nawet na 5 sekund.", level = 30 }, -- Kidney Shot
				},
				{ "Gdy jest źle",
					{ 1856, "Gdy zaraz zginiesz.", "Znikasz w środku walki.", level = 22 }, -- Vanish
					{ 2983, "Gdy musisz uciec.", "Przez 15 sekund biegniesz o połowę szybciej.", level = 10 }, -- Sprint
				},
			},
		},
		["combat"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1784, "Przed walką. Wcześniej nałóż trucizny na obie bronie.", "Znikasz, ale chodzisz o połowę wolniej." }, -- Stealth
					{ 1833, "Na start, z ukrycia.", "Ogłusza wroga na 4 sekundy i daje 2 combo pointy. Tylko z ukrycia.", level = 26 }, -- Cheap Shot
				},
				{ "W walce", loop = true,
					{ 1329283, "Zawsze, gdy jest gotowe.", "Cios bronią z drugiej ręki, który oddaje ci 15 energii. Nie może spudłować.", level = 24 }, -- Shank
					{ 2098, "Gdy wróg zaraz padnie albo masz 5 combo pointów.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy." }, -- Eviscerate
					{ 1752, "Gdy masz energię.", "Podstawowy cios, daje combo point." }, -- Sinister Strike
				},
				{ "Gdy się przyda",
					{ 5171, "Na elitę albo bossa: pierwsze combo pointy na to.", "Zużywa combo pointy. Atakujesz o 20% szybciej, nawet przez 21 sekund.", level = 10 }, -- Slice and Dice
					{ 14251, "Zaraz po sparowaniu.", "Mocny kontratak, który rozbraja wroga na 6 sekund.", talent = true }, -- Riposte
					{ 1766, "Gdy wróg czaruje.", "Przerywa czar i blokuje ten rodzaj magii na 5 sekund.", level = 12 }, -- Kick
					{ 13877, "Też na jednego wroga, bo bijesz szybciej. Zostaw, jeśli zaraz przyjdzie drugi.", "Przez 15 sekund bijesz szybciej i trafiasz też drugiego wroga.", talent = true }, -- Blade Flurry
					{ 13750, "Na mocnych wrogów.", "Przez 15 sekund energia wraca dwa razy szybciej.", talent = true }, -- Adrenaline Rush
				},
				{ "Gdy jest źle",
					{ 5277, "Gdy dostajesz za mocno.", "Przez 15 sekund masz o 50% większą szansę na unik.", level = 8 }, -- Evasion
					{ 1856, "Gdy zaraz zginiesz.", "Znikasz w środku walki.", level = 22 }, -- Vanish
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 5171, "Gdy masz combo pointy, a obok stoi następny wróg.", "Zużywa combo pointy. Atakujesz o 20% szybciej, nawet przez 21 sekund.", level = 10 }, -- Slice and Dice
					{ 13877, "Zawsze, gdy jest gotowe.", "Przez 15 sekund bijesz szybciej i trafiasz też drugiego wroga.", talent = true }, -- Blade Flurry
					{ 2098, "Dobijaj ich po kolei.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy." }, -- Eviscerate
					{ 1752, "Gdy masz energię.", "Podstawowy cios, daje combo point." }, -- Sinister Strike
				},
				{ "Gdy jest źle",
					{ 5277, "Gdy bije cię kilku.", "Przez 15 sekund masz o 50% większą szansę na unik.", level = 8 }, -- Evasion
					{ 1856, "Gdy zaraz zginiesz.", "Znikasz w środku walki.", level = 22 }, -- Vanish
				},
			},
		},
		["subtlety"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 1784, "Przed walką. Wcześniej nałóż trucizny na obie bronie.", "Znikasz, ale chodzisz o połowę wolniej." }, -- Stealth
					{ 14183, "Tuż przed pierwszym ciosem.", "Daje od razu 2 combo pointy.", talent = true }, -- Premeditation
					{ 703, "Na start z ukrycia, zza pleców, gdy cel długo pożyje.", "Wróg krwawi 18 sekund. Tylko z ukrycia i zza pleców.", level = 14 }, -- Garrote
					{ 8676, "Na start z ukrycia, zza pleców, gdy cel szybko padnie. Trzymaj sztylet w głównej ręce.", "Bardzo mocny cios sztyletem. Tylko z ukrycia i zza pleców.", level = 18 }, -- Ambush
				},
				{ "W walce", loop = true,
					{ 1943, "Gdy cel nie krwawi, a jeszcze pożyje.", "Zużywa combo pointy. Wróg krwawi od 8 do 16 sekund.", level = 20 }, -- Rupture
					{ 5171, "W długiej walce, odnawiaj, zanim się skończy.", "Zużywa combo pointy. Atakujesz o 20% szybciej, nawet przez 21 sekund.", level = 10 }, -- Slice and Dice
					{ 1316709, "Przy 5 combo pointach, gdy wróg już krwawi.", "Zużywa combo pointy. Zbiera część twoich obrażeń i po 6 sekundach zadaje je naraz.", talent = true }, -- Death Mark
					{ 2098, "Przy 5 combo pointach, gdy reszta już działa.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy." }, -- Eviscerate
					{ 1329283, "Zawsze, gdy jest gotowe, a nie masz pełnej energii.", "Cios bronią z drugiej ręki, który oddaje ci 15 energii. Nie może spudłować.", level = 24 }, -- Shank
					{ 14278, "Zawsze, gdy jest gotowe. Zaraz potem Garrote albo Ambush.", "Daje combo point i większą szansę na unik. Zaraz potem Ambush i Garrote działają bez ukrycia.", talent = true }, -- Ghostly Strike
					{ 16511, "Gdy masz energię.", "Daje combo point, a Rupture i Garrote ranią ten cel mocniej przez 15 sekund.", talent = true }, -- Hemorrhage
					{ 1752, "Dopóki nie masz Hemorrhage.", "Podstawowy cios, daje combo point.", unless = 16511 }, -- Sinister Strike
				},
				{ "Gdy się przyda",
					{ 14185, "Gdy Vanish i Premeditation się odnawiają.", "Od razu odnawia twoje inne umiejętności.", talent = true }, -- Preparation
					{ 1766, "Gdy wróg czaruje.", "Przerywa czar i blokuje ten rodzaj magii na 5 sekund.", level = 12 }, -- Kick
					{ 6770, "Na drugiego wroga, zanim zaczniesz walkę.", "Wyłącza człekokształtnego wroga poza walką nawet na 25 sekund. Tylko z ukrycia.", level = 10 }, -- Sap
				},
				{ "Gdy jest źle",
					{ 5277, "Gdy dostajesz za mocno.", "Przez 15 sekund masz o 50% większą szansę na unik.", level = 8 }, -- Evasion
					{ 1856, "Żeby uciec albo zacząć jeszcze raz z ukrycia.", "Znikasz w środku walki.", level = 22 }, -- Vanish
					{ 2983, "Gdy musisz uciec.", "Przez 15 sekund biegniesz o połowę szybciej.", level = 10 }, -- Sprint
				},
			},
			{ "Kilku wrogów",
				{ "Zanim zaczniesz",
					{ 6770, "Na drugiego wroga, z ukrycia. Zostaje ci jeden do bicia.", "Wyłącza człekokształtnego wroga poza walką nawet na 25 sekund. Tylko z ukrycia.", level = 10 }, -- Sap
					{ 14183, "Tuż przed pierwszym ciosem.", "Daje od razu 2 combo pointy.", talent = true }, -- Premeditation
					{ 8676, "Na start, na tego, kto ma paść pierwszy.", "Bardzo mocny cios sztyletem. Tylko z ukrycia i zza pleców.", level = 18 }, -- Ambush
				},
				{ "W walce", loop = true,
					{ 5171, "Pierwsze combo pointy na to. Działa dalej, gdy przejdziesz na następnego.", "Zużywa combo pointy. Atakujesz o 20% szybciej, nawet przez 21 sekund.", level = 10 }, -- Slice and Dice
					{ 13877, "Jeśli wziąłeś je z drzewka Combat: gdy dwóch stoi obok siebie. Jedyny twój cios w kilku naraz.", "Przez 15 sekund bijesz szybciej i trafiasz też drugiego wroga.", talent = true }, -- Blade Flurry
					{ 1329283, "Zawsze, gdy jest gotowe, a nie masz pełnej energii.", "Cios bronią z drugiej ręki, który oddaje ci 15 energii. Nie może spudłować.", level = 24 }, -- Shank
					{ 1943, "Na tego, kto długo pożyje. Krwawi dalej, gdy bijesz innego.", "Zużywa combo pointy. Wróg krwawi od 8 do 16 sekund.", level = 20 }, -- Rupture
					{ 2098, "Bij jednego, aż padnie, i dopiero wtedy bierz następnego.", "Zużywa combo pointy na mocny cios. Im więcej ich masz, tym mocniejszy." }, -- Eviscerate
					{ 14278, "Zawsze, gdy jest gotowe, bo masz większą szansę na unik.", "Daje combo point i większą szansę na unik. Zaraz potem Ambush i Garrote działają bez ukrycia.", talent = true }, -- Ghostly Strike
					{ 16511, "Gdy masz energię.", "Daje combo point, a Rupture i Garrote ranią ten cel mocniej przez 15 sekund.", talent = true }, -- Hemorrhage
					{ 1752, "Dopóki nie masz Hemorrhage.", "Podstawowy cios, daje combo point.", unless = 16511 }, -- Sinister Strike
				},
				{ "Gdy bije cię kilku naraz",
					{ 5277, "Od razu, gdy bije cię dwóch albo więcej.", "Przez 15 sekund masz o 50% większą szansę na unik.", level = 8 }, -- Evasion
					{ 2094, "Na drugiego wroga. Potem go nie bij.", "Wyłącza wroga nawet na 10 sekund. Obrażenia go budzą. Odnawia się 5 minut.", level = 34 }, -- Blind
					{ 1776, "Na drugiego wroga, na krótką chwilę.", "Wyłącza wroga na 4 sekundy. Musi stać przodem do ciebie, a obrażenia go budzą.", level = 6 }, -- Gouge
					{ 408, "Na tego, który bije najmocniej.", "Zużywa combo pointy. Ogłusza wroga nawet na 5 sekund.", level = 30 }, -- Kidney Shot
				},
				{ "Gdy jest źle",
					{ 1856, "Żeby uciec albo zacząć jeszcze raz z ukrycia.", "Znikasz w środku walki.", level = 22 }, -- Vanish
					{ 14185, "Odnawia Evasion i Vanish, więc możesz użyć ich drugi raz.", "Od razu odnawia twoje inne umiejętności.", talent = true }, -- Preparation
				},
			},
		},
	},
	SHAMAN = { first = "enhancement",
		["elemental"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 324, "Miej zawsze na sobie.", "Kto cię uderzy, dostaje piorunem.", level = 8 }, -- Lightning Shield
					{ 66842, "Przed większą walką.", "Stawia naraz do 4 twoich totemów.", level = 20 }, -- Call of the Elements
				},
				{ "W walce", loop = true,
					{ 3599, "Postaw blisko wroga i odnawiaj.", "Totem, który przez 30 sekund strzela ogniem w pobliskiego wroga.", level = 10 }, -- Searing Totem
					{ 8050, "Gdy cel się nie pali.", "Rani od razu i jeszcze pali przez 12 sekund.", level = 10 }, -- Flame Shock
					{ 421, "Gdy masz darmowy czar (Clearcasting).", "Błyskawica, która przeskakuje na 3 wrogów. Kosztuje dużo many.", level = 32 }, -- Chain Lightning
					{ 403, "Cały czas. Zaczynaj z daleka.", "Pocisk z błyskawicy, twój podstawowy czar z dystansu." }, -- Lightning Bolt
				},
				{ "Gdy się przyda",
					{ 8042, "Gdy wróg czaruje. Odnawia się razem z Flame Shock.", "Od razu rani i przerywa wrogowi czar.", level = 4 }, -- Earth Shock
					{ 16166, "Na mocnych wrogów, gdy możesz stać w miejscu.", "Przez 15 sekund szybciej rzucasz Lightning Bolt, a Chain Lightning nie musi się odnawiać.", talent = true }, -- Lightning Mastery
					{ 36936, "Po walce, zanim pójdziesz dalej.", "Zabiera totemy i oddaje część many.", level = 20 }, -- Totemic Recall
				},
				{ "Gdy jest źle",
					{ 2484, "Gdy chcesz odejść od wroga.", "Totem, który spowalnia wrogów wokół.", level = 6 }, -- Earthbind Totem
					{ 331, "Między walkami albo gdy wróg jest daleko.", "Główne leczenie jednej osoby." }, -- Healing Wave
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 8190, "Na początku, gdy stoją razem.", "Totem, który przez 20 sekund pali wrogów tuż obok siebie.", level = 26 }, -- Magma Totem
					{ 408341, "Zawsze, gdy jest gotowa i stoi twój totem ognia.", "Wybuch ognia wokół twojego totemu ognia.", level = 12 }, -- Fire Nova
					{ 421, "Gdy jest ich trzech albo więcej i masz manę.", "Błyskawica, która przeskakuje na 3 wrogów. Kosztuje dużo many.", level = 32 }, -- Chain Lightning
					{ 403, "Na głównego.", "Pocisk z błyskawicy, twój podstawowy czar z dystansu." }, -- Lightning Bolt
				},
				{ "Gdy się przyda",
					{ 16166, "Potem rzucaj Chain Lightning raz za razem.", "Przez 15 sekund szybciej rzucasz Lightning Bolt, a Chain Lightning nie musi się odnawiać.", talent = true }, -- Lightning Mastery
					{ 2484, "Gdy wrogowie rzucą się na ciebie.", "Totem, który spowalnia wrogów wokół.", level = 6 }, -- Earthbind Totem
				},
			},
		},
		["enhancement"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 8017, "Miej zawsze na broni, do 30 poziomu.", "Bijesz mocniej bronią. Działa godzinę.", unless = 8232 }, -- Rockbiter Weapon
					{ 8232, "Miej zawsze na broni.", "Cios ma szansę dać dwa dodatkowe uderzenia. Działa godzinę.", level = 30 }, -- Windfury Weapon
					{ 324, "Miej zawsze na sobie.", "Kto cię uderzy, dostaje piorunem.", level = 8 }, -- Lightning Shield
					{ 403, "Na start, z daleka.", "Pocisk z błyskawicy, twój podstawowy czar z dystansu." }, -- Lightning Bolt
				},
				{ "W walce", loop = true,
					{ 17364, "Zawsze, gdy jest gotowy.", "Mocny cios bronią. Następny Earth Shock albo Lightning Bolt jest o 20% mocniejszy.", talent = true }, -- Stormstrike
					{ 403, "Gdy masz 5 ładunków Maelstrom Weapon, bo wtedy rzuca się od razu.", "Pocisk z błyskawicy, twój podstawowy czar z dystansu." }, -- Lightning Bolt
					{ 8050, "Na mocnych wrogów, gdy cel się nie pali. Odnawia się razem z Earth Shock.", "Rani od razu i jeszcze pali przez 12 sekund.", level = 10 }, -- Flame Shock
					{ 8042, "Gdy masz manę, najlepiej zaraz po Stormstrike.", "Od razu rani i przerywa wrogowi czar.", level = 4 }, -- Earth Shock
				},
				{ "Gdy się przyda",
					{ 425336, "Na mocnych wrogów i na kilku naraz.", "Przez 25 sekund bijesz dużo szybciej.", talent = true }, -- Rage of the Farseer
					{ 3599, "Na mocnych wrogów, na początku.", "Totem, który przez 30 sekund strzela ogniem w pobliskiego wroga.", level = 10 }, -- Searing Totem
					{ 8075, "Gdy bijesz dłużej w jednym miejscu.", "Totem, który daje tobie i grupie więcej siły.", level = 10 }, -- Strength of Earth Totem
				},
				{ "Gdy jest źle",
					{ 2484, "Gdy chcesz odejść od wroga.", "Totem, który spowalnia wrogów wokół.", level = 6 }, -- Earthbind Totem
					{ 331, "Między walkami albo gdy wróg jest daleko.", "Główne leczenie jednej osoby." }, -- Healing Wave
					{ 8004, "W walce, gdy masz mało życia.", "Szybkie leczenie, ale droższe.", level = 20 }, -- Lesser Healing Wave
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 8190, "Na początku, gdy stoją przy tobie.", "Totem, który przez 20 sekund pali wrogów tuż obok siebie.", level = 26 }, -- Magma Totem
					{ 408341, "Zawsze, gdy jest gotowa i stoi twój totem ognia.", "Wybuch ognia wokół twojego totemu ognia.", level = 12 }, -- Fire Nova
					{ 17364, "Zawsze, gdy jest gotowy.", "Mocny cios bronią. Następny Earth Shock albo Lightning Bolt jest o 20% mocniejszy.", talent = true }, -- Stormstrike
					{ 8050, "Na kilku wrogów po kolei.", "Rani od razu i jeszcze pali przez 12 sekund.", level = 10 }, -- Flame Shock
				},
				{ "Gdy się przyda",
					{ 3599, "Dopóki nie masz Magma Totem.", "Totem, który przez 30 sekund strzela ogniem w pobliskiego wroga.", level = 10, unless = 8190 }, -- Searing Totem
					{ 2484, "Gdy wrogowie rzucą się na ciebie.", "Totem, który spowalnia wrogów wokół.", level = 6 }, -- Earthbind Totem
				},
			},
		},
		["restoration"] = {
			{ "Jedna osoba",
				{ "Zanim zaczniesz",
					{ 408510, "Miej zawsze na sobie.", "Oddaje manę, gdy cię uderzą albo gdy twój czar mocno trafi (crit).", talent = true }, -- Water Shield
					{ 324, "Miej na sobie, dopóki nie masz Water Shield.", "Kto cię uderzy, dostaje piorunem.", level = 8, unless = 408510 }, -- Lightning Shield
					{ 5394, "Postaw przed walką.", "Totem, który cały czas po trochu leczy grupę.", level = 20 }, -- Healing Stream Totem
					{ 66842, "Przed większą walką, stawia wszystkie twoje totemy.", "Stawia naraz do 4 twoich totemów.", level = 20 }, -- Call of the Elements
				},
				{ "W walce", loop = true,
					{ 408521, "Na tanka, zanim dostanie, i zawsze, gdy jest gotowe.", "Leczy po trochu przez 15 sekund i wzmacnia Chain Heal na tej osobie.", talent = true }, -- Riptide
					{ 8004, "Gdy ktoś nie może czekać.", "Szybkie leczenie, ale droższe.", level = 20 }, -- Lesser Healing Wave
					{ 331, "Cały czas. Na małe braki użyj niższej rangi.", "Główne leczenie jednej osoby." }, -- Healing Wave
				},
				{ "Gdy się przyda",
					{ 5675, "Zamiast Healing Stream Totem, gdy bardziej brakuje many niż leczenia.", "Totem, który cały czas po trochu oddaje manę grupie.", level = 26 }, -- Mana Spring Totem
					{ 16190, "Zanim całkiem skończy się mana.", "Totem, który przez 12 sekund oddaje manę całej grupie.", talent = true }, -- Mana Tide Totem
					{ 8042, "Gdy wróg rzuca groźny czar, a nikt zaraz nie zginie.", "Od razu rani i przerywa wrogowi czar.", level = 4 }, -- Earth Shock
					{ 8177, "Gdy wróg rzuca groźne czary.", "Totem, który łapie na siebie zły czar.", level = 30 }, -- Grounding Totem
				},
				{ "Gdy jest źle",
					{ 16188, "Tuż przed Healing Wave, gdy ktoś zaraz zginie.", "Następny czar Nature rzucasz od razu, bez czekania.", talent = true }, -- Nature's Swiftness
				},
			},
			{ "Cała grupa",
				{ "W walce", loop = true,
					{ 408521, "Na tego, od kogo zaczniesz Chain Heal.", "Leczy po trochu przez 15 sekund i wzmacnia Chain Heal na tej osobie.", talent = true }, -- Riptide
					{ 1064, "Gdy kilka osób ma mało życia i stoją blisko. Zacznij od osoby z Riptide.", "Leczy 3 osoby stojące blisko siebie, każdą następną słabiej.", level = 40 }, -- Chain Heal
					{ 8004, "Na tego, kto nie może czekać.", "Szybkie leczenie, ale droższe.", level = 20 }, -- Lesser Healing Wave
				},
				{ "Gdy się przyda",
					{ 5394, "Niech stoi cały czas.", "Totem, który cały czas po trochu leczy grupę.", level = 20 }, -- Healing Stream Totem
					{ 16190, "Zanim całkiem skończy się mana.", "Totem, który przez 12 sekund oddaje manę całej grupie.", talent = true }, -- Mana Tide Totem
				},
				{ "Gdy jest źle",
					{ 16188, "Tuż przed Chain Heal.", "Następny czar Nature rzucasz od razu, bez czekania.", talent = true }, -- Nature's Swiftness
				},
			},
			{ "Gdy grasz sam",
				{ "Zanim zaczniesz",
					{ 408510, "Miej zawsze na sobie.", "Oddaje manę, gdy cię uderzą albo gdy twój czar mocno trafi (crit).", talent = true }, -- Water Shield
					{ 324, "Miej na sobie, dopóki nie masz Water Shield.", "Kto cię uderzy, dostaje piorunem.", level = 8, unless = 408510 }, -- Lightning Shield
					{ 3599, "Postaw tam, gdzie będziesz walczyć.", "Totem, który przez 30 sekund strzela ogniem w pobliskiego wroga.", level = 10 }, -- Searing Totem
				},
				{ "W walce", loop = true,
					{ 8050, "Zaraz po pierwszym Lightning Bolt i gdy cel się nie pali.", "Rani od razu i jeszcze pali przez 12 sekund.", level = 10 }, -- Flame Shock
					{ 403, "Zaczynaj z daleka i rzucaj cały czas.", "Pocisk z błyskawicy, twój podstawowy czar z dystansu." }, -- Lightning Bolt
				},
				{ "Gdy się przyda",
					{ 8042, "Gdy wróg czaruje albo na dobicie.", "Od razu rani i przerywa wrogowi czar.", level = 4 }, -- Earth Shock
				},
				{ "Gdy jest źle",
					{ 2484, "Gdy chcesz odejść od wroga.", "Totem, który spowalnia wrogów wokół.", level = 6 }, -- Earthbind Totem
					{ 331, "Między walkami albo gdy wróg jest daleko.", "Główne leczenie jednej osoby." }, -- Healing Wave
					{ 8004, "W walce, gdy masz mało życia.", "Szybkie leczenie, ale droższe.", level = 20 }, -- Lesser Healing Wave
				},
			},
		},
	},
	WARLOCK = { first = "affliction",
		["affliction"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 687, "Miej na sobie, dopóki nie masz Demon Armor.", "Daje więcej pancerza i po trochu wraca życie.", unless = 706 }, -- Demon Skin
					{ 706, "Miej zawsze na sobie.", "Daje dużo więcej pancerza i po trochu wraca życie.", level = 20 }, -- Demon Armor
					{ 697, "Gdy grasz sam.", "Demon, który trzyma wroga przy sobie, żeby nie bił ciebie.", level = 10 }, -- Summon Voidwalker
					{ 691, "W dungeonie, gdy wrogowie dużo czarują.", "Demon dobry na wrogów, którzy czarują.", level = 30 }, -- Summon Felhunter
					{ 6201, "Zrób przed walką.", "Robi kamień, który w walce leczy.", level = 10 }, -- Create Healthstone
				},
				{ "W walce", loop = true,
					{ 980, "Na start, gdy demon już biegnie do wroga.", "Zabiera życie przez 24 sekundy. Na jednym celu może być tylko jedna twoja Bane.", level = 8 }, -- Bane of Agony
					{ 172, "Zaraz potem.", "Zabiera życie przez 12 sekund albo dłużej.", level = 4 }, -- Corruption
					{ 18265, "Gdy cel go nie ma.", "Przez 30 sekund zabiera wrogowi życie i oddaje je tobie.", talent = true }, -- Siphon Life
					{ 348, "Na cele z dużą ilością życia.", "Podpala wroga: rani od razu i jeszcze przez 15 sekund." }, -- Immolate
					{ 686, "Gdy podświetli się Shadow Trance: wtedy rzuca się od razu.", "Podstawowy pocisk Shadow." }, -- Shadow Bolt
					{ 1316697, "Gdy na celu działa już cała reszta. Nie przerywaj.", "Rani przez 6 sekund, a Corruption, Bane of Agony i Siphon Life działają wtedy dwa razy szybciej.", talent = true }, -- Wrack
					{ 689, "Od około 30 poziomu: gdy reszta już działa albo masz mało życia.", "Przez 5 sekund wysysa życie wroga i leczy ciebie.", level = 14 }, -- Drain Life
					{ 5019, "Mniej więcej do 30 poziomu: gdy reszta już działa. Potem na dobicie.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy się przyda",
					{ 18288, "Tuż przed Bane of Agony, zawsze, gdy jest gotowe.", "Następny Bane of Agony jest o połowę mocniejszy.", talent = true }, -- Amplify Curse
					{ 1454, "Gdy masz mało many i dużo życia.", "Zamienia twoje życie na manę.", level = 6 }, -- Life Tap
					{ 1120, "Na dobicie, gdy brakuje ci Soul Shardów.", "Rani przez 15 sekund i daje Soul Shard, gdy wróg padnie.", level = 10 }, -- Drain Soul
					{ 5782, "Na drugiego wroga. Najpierw daj mu Corruption i Bane of Agony, potem bij pierwszego.", "Wróg ucieka w strachu do 10 sekund. Tylko jeden naraz.", level = 8 }, -- Fear
				},
				{ "Gdy jest źle",
					{ 6789, "Gdy wróg mocno cię bije.", "Rani i na 3 sekundy przegania wroga.", level = 42 }, -- Death Coil
					{ 755, "Gdy demon zaraz zginie, a ty masz dużo życia.", "Oddaje twoje życie demonowi.", level = 12 }, -- Health Funnel
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 172, "Na każdego po kolei.", "Zabiera życie przez 12 sekund albo dłużej.", level = 4 }, -- Corruption
					{ 980, "Na każdego, kto długo pożyje.", "Zabiera życie przez 24 sekundy. Na jednym celu może być tylko jedna twoja Bane.", level = 8 }, -- Bane of Agony
					{ 1949, "Gdy stoi przy tobie trzech albo więcej, a healer o tym wie.", "Pali wrogów wokół, ale ciebie też.", level = 30 }, -- Hellfire
					{ 5740, "Z daleka, gdy stoją w miejscu.", "Przez 8 sekund deszcz ognia na wybrane miejsce.", level = 20 }, -- Rain of Fire
				},
				{ "Gdy się przyda",
					{ 1454, "Gdy masz mało many i dużo życia.", "Zamienia twoje życie na manę.", level = 6 }, -- Life Tap
				},
			},
		},
		["demonology"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 687, "Miej na sobie, dopóki nie masz Demon Armor.", "Daje więcej pancerza i po trochu wraca życie.", unless = 706 }, -- Demon Skin
					{ 706, "Miej zawsze na sobie.", "Daje dużo więcej pancerza i po trochu wraca życie.", level = 20 }, -- Demon Armor
					{ 18788, "Z talentem Demonic Pact: poświęć jednego demona i wezwij innego. Bez niego nowy demon kasuje wzmocnienie.", "Poświęcasz demona i dostajesz wzmocnienie na 2 godziny. Każdy demon daje inne.", talent = true }, -- Demonic Sacrifice
					{ 697, "Gdy grasz sam.", "Demon, który trzyma wroga przy sobie, żeby nie bił ciebie.", level = 10 }, -- Summon Voidwalker
					{ 691, "W dungeonie, gdy wrogowie dużo czarują.", "Demon dobry na wrogów, którzy czarują.", level = 30 }, -- Summon Felhunter
					{ 19028, "Miej zawsze włączony.", "Część obrażeń, które dostajesz, bierze demon. Oboje bijecie trochę mocniej.", talent = true }, -- Soul Link
					{ 6201, "Zrób przed walką.", "Robi kamień, który w walce leczy.", level = 10 }, -- Create Healthstone
				},
				{ "W walce", loop = true,
					{ 5676, "Tylko z talentem Demonic Brand: gdy cel go nie ma. Bez talentu nie używaj, bo wróg ruszy na ciebie.", "Szybki czar od ognia. Z Demonic Brand demon bije ten cel mocniej.", level = 18 }, -- Searing Pain
					{ 980, "Gdy cel jej nie ma i jeszcze pożyje.", "Zabiera życie przez 24 sekundy. Na jednym celu może być tylko jedna twoja Bane.", level = 8 }, -- Bane of Agony
					{ 348, "Gdy cel się nie pali.", "Podpala wroga: rani od razu i jeszcze przez 15 sekund." }, -- Immolate
					{ 172, "Gdy cel jej nie ma.", "Zabiera życie przez 12 sekund albo dłużej.", level = 4 }, -- Corruption
					{ 6353, "Gdy wróg ma mniej niż 35% życia i działa Decimation.", "Bardzo mocny ogień, ale długo się rzuca i zużywa Soul Shard.", level = 48 }, -- Soul Fire
					{ 686, "Cały czas, gdy reszta już działa.", "Podstawowy pocisk Shadow." }, -- Shadow Bolt
					{ 5019, "Na dobicie, żeby oszczędzać manę.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy się przyda",
					{ 1454, "Gdy masz mało many i dużo życia, najlepiej w biegu.", "Zamienia twoje życie na manę.", level = 6 }, -- Life Tap
					{ 1120, "Na dobicie, gdy brakuje ci Soul Shardów.", "Rani przez 15 sekund i daje Soul Shard, gdy wróg padnie.", level = 10 }, -- Drain Soul
					{ 5782, "Na drugiego wroga.", "Wróg ucieka w strachu do 10 sekund. Tylko jeden naraz.", level = 8 }, -- Fear
				},
				{ "Gdy jest źle",
					{ 755, "Gdy demon zaraz zginie, a ty masz dużo życia.", "Oddaje twoje życie demonowi.", level = 12 }, -- Health Funnel
					{ 18708, "Gdy demon zginął w walce. Zaraz potem wezwij nowego.", "Następnego demona wzywasz dużo szybciej i za pół many.", talent = true }, -- Fel Domination
					{ 6789, "Gdy wróg mocno cię bije.", "Rani i na 3 sekundy przegania wroga.", level = 42 }, -- Death Coil
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 980, "Na każdego. Demon niech bije głównego.", "Zabiera życie przez 24 sekundy. Na jednym celu może być tylko jedna twoja Bane.", level = 8 }, -- Bane of Agony
					{ 172, "Na każdego, kto długo pożyje.", "Zabiera życie przez 12 sekund albo dłużej.", level = 4 }, -- Corruption
					{ 1949, "Gdy stoi przy tobie trzech albo więcej, a healer o tym wie.", "Pali wrogów wokół, ale ciebie też.", level = 30 }, -- Hellfire
					{ 5740, "Z daleka, gdy stoją w miejscu.", "Przez 8 sekund deszcz ognia na wybrane miejsce.", level = 20 }, -- Rain of Fire
				},
				{ "Gdy się przyda",
					{ 1454, "Gdy masz mało many i dużo życia.", "Zamienia twoje życie na manę.", level = 6 }, -- Life Tap
				},
			},
		},
		["destruction"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 687, "Miej na sobie, dopóki nie masz Demon Armor.", "Daje więcej pancerza i po trochu wraca życie.", unless = 706 }, -- Demon Skin
					{ 706, "Miej zawsze na sobie.", "Daje dużo więcej pancerza i po trochu wraca życie.", level = 20 }, -- Demon Armor
					{ 697, "Gdy grasz sam.", "Demon, który trzyma wroga przy sobie, żeby nie bił ciebie.", level = 10 }, -- Summon Voidwalker
					{ 691, "W dungeonie, gdy wrogowie dużo czarują.", "Demon dobry na wrogów, którzy czarują.", level = 30 }, -- Summon Felhunter
					{ 6201, "Zrób przed walką.", "Robi kamień, który w walce leczy.", level = 10 }, -- Create Healthstone
					{ 6353, "Na start, gdy masz co najmniej 2 Soul Shardy.", "Bardzo mocny ogień, ale długo się rzuca i zużywa Soul Shard.", level = 48 }, -- Soul Fire
				},
				{ "W walce", loop = true,
					{ 980, "Gdy cel jej nie ma i jeszcze pożyje.", "Zabiera życie przez 24 sekundy. Na jednym celu może być tylko jedna twoja Bane.", level = 8 }, -- Bane of Agony
					{ 1293817, "Zawsze, gdy jest gotowe, a cel się pali. Potem znów daj Immolate.", "Mocny wybuch ognia. Zużywa Immolate z tego wroga.", talent = true }, -- Conflagrate
					{ 348, "Gdy cel się nie pali.", "Podpala wroga: rani od razu i jeszcze przez 15 sekund." }, -- Immolate
					{ 172, "Gdy cel jej nie ma.", "Zabiera życie przez 12 sekund albo dłużej.", level = 4 }, -- Corruption
					{ 17877, "Gdy jest gotowe i masz zapasowy Soul Shard, najlepiej na dobicie.", "Od razu rani. Oddaje Soul Shard, jeśli wróg zaraz padnie.", talent = true }, -- Shadowburn
					{ 412758, "Cały czas, gdy reszta już działa.", "Główny czar od ognia. W podpalonych Immolate bije o 25% mocniej.", talent = true }, -- Incinerate
					{ 686, "Cały czas, dopóki nie masz Incinerate.", "Podstawowy pocisk Shadow.", unless = 412758 }, -- Shadow Bolt
					{ 5019, "Na dobicie, żeby oszczędzać manę.", "Strzela różdżką za darmo, bez many." }, -- Shoot
				},
				{ "Gdy się przyda",
					{ 1454, "W krótkiej przerwie albo w biegu, gdy masz mało many.", "Zamienia twoje życie na manę.", level = 6 }, -- Life Tap
					{ 1120, "Na dobicie, gdy brakuje ci Soul Shardów.", "Rani przez 15 sekund i daje Soul Shard, gdy wróg padnie.", level = 10 }, -- Drain Soul
					{ 5782, "Na drugiego wroga.", "Wróg ucieka w strachu do 10 sekund. Tylko jeden naraz.", level = 8 }, -- Fear
				},
				{ "Gdy jest źle",
					{ 6789, "Gdy wróg mocno cię bije.", "Rani i na 3 sekundy przegania wroga.", level = 42 }, -- Death Coil
					{ 689, "Gdy masz mało życia.", "Przez 5 sekund wysysa życie wroga i leczy ciebie.", level = 14 }, -- Drain Life
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 1225228, "Na wroga, którego akurat nie bijesz.", "Przez 5 minut część obrażeń, które zadajesz innym, trafia też w tego wroga.", talent = true }, -- Bane of Havoc
					{ 5740, "Z daleka, gdy stoją razem.", "Przez 8 sekund deszcz ognia na wybrane miejsce.", level = 20 }, -- Rain of Fire
					{ 1949, "Gdy stoi przy tobie trzech albo więcej. Nie na dwóch.", "Pali wrogów wokół, ale ciebie też.", level = 30 }, -- Hellfire
				},
				{ "Gdy się przyda",
					{ 1454, "Gdy masz mało many i dużo życia.", "Zamienia twoje życie na manę.", level = 6 }, -- Life Tap
					{ 17877, "Na dobicie, gdy masz zapasowy Soul Shard.", "Od razu rani. Oddaje Soul Shard, jeśli wróg zaraz padnie.", talent = true }, -- Shadowburn
				},
			},
		},
	},
	WARRIOR = { first = "arms",
		["arms"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 6673, "Miej zawsze na sobie.", "Zwiększa siłę ataku tobie i grupie na 3 minuty." }, -- Battle Shout
					{ 100, "Na start, z dystansu.", "Dobiegasz do wroga, ogłuszasz go na moment i dostajesz rage.", level = 4 }, -- Charge
				},
				{ "W walce", loop = true,
					{ 5308, "Zawsze, gdy wróg ma mniej niż 20% życia.", "Bardzo mocny cios. Działa tylko na wroga poniżej 20% życia.", level = 24 }, -- Execute
					{ 772, "Gdy wróg nie krwawi, a pożyje jeszcze chwilę.", "Wróg krwawi i traci życie co kilka sekund.", level = 4 }, -- Rend
					{ 12294, "Zawsze, gdy jest gotowy.", "Najmocniejszy cios bronią. Wróg gorzej się leczy przez 10 sekund.", talent = true }, -- Mortal Strike
					{ 7384, "Gdy się podświetli. Z talentem Bloodthrill co chwilę, gdy wróg ma na sobie Rend.", "Mocny cios, którego nie da się uniknąć. Działa w Battle Stance.", level = 12 }, -- Overpower
					{ 1310222, "Gdy brakuje ci rage, bo go daje.", "Daje 15 rage i rani. Raz na 15 sekund.", talent = true }, -- Spearing Strike
					{ 1240193, "Tylko z talentem Improved Slam, gdy reszta się odnawia.", "Mocny cios, który rzuca się półtorej sekundy.", level = 20 }, -- Slam
					{ 78, "Gdy masz 40 rage albo więcej.", "Mocniejszy cios bronią. Robi dużo threatu." }, -- Heroic Strike
				},
				{ "Gdy się przyda",
					{ 402927, "Zaraz po zabiciu wroga, na następnym.", "Cios, który leczy ci 10% życia.", level = 20 }, -- Victory Rush
					{ 2687, "Na początku walki, gdy nie masz rage.", "Daje rage, ale kosztuje trochę życia.", level = 10 }, -- Bloodrage
					{ 6343, "Gdy dostajesz za mocno.", "Rani wrogów wokół i spowalnia ich ataki na 10 sekund.", level = 6 }, -- Thunder Clap
					{ 1160, "Gdy bije cię kilku.", "Wrogowie wokół biją słabiej przez 45 sekund.", level = 14 }, -- Demoralizing Shout
				},
				{ "Gdy jest źle",
					{ 5246, "Gdy bije cię kilku. Uważaj, żeby nie przyprowadzili innych.", "Do 5 wrogów wokół ucieka w strachu na 8 sekund.", level = 22 }, -- Intimidating Shout
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 12292, "Zawsze, gdy jest gotowe.", "Następne 5 ciosów trafia też drugiego wroga.", talent = true }, -- Sweeping Strikes
					{ 12294, "Zawsze, gdy jest gotowy.", "Najmocniejszy cios bronią. Wróg gorzej się leczy przez 10 sekund.", talent = true }, -- Mortal Strike
					{ 1680, "Zawsze, gdy jest gotowy.", "Kręcisz się i trafiasz do 4 wrogów wokół. Działa w Berserker Stance.", level = 36 }, -- Whirlwind
					{ 845, "Gdy masz ponad 50 rage.", "Cios, który trafia też wroga obok.", level = 20 }, -- Cleave
				},
				{ "Gdy się przyda",
					{ 1160, "Na początku.", "Wrogowie wokół biją słabiej przez 45 sekund.", level = 14 }, -- Demoralizing Shout
					{ 6343, "Na początku.", "Rani wrogów wokół i spowalnia ich ataki na 10 sekund.", level = 6 }, -- Thunder Clap
					{ 402927, "Zaraz po zabiciu wroga, na następnym.", "Cios, który leczy ci 10% życia.", level = 20 }, -- Victory Rush
				},
			},
		},
		["fury"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 6673, "Miej zawsze na sobie.", "Zwiększa siłę ataku tobie i grupie na 3 minuty." }, -- Battle Shout
					{ 100, "Na start, z dystansu, w Battle Stance.", "Dobiegasz do wroga, ogłuszasz go na moment i dostajesz rage.", level = 4 }, -- Charge
					{ 2687, "Na początku walki, żeby mieć rage.", "Daje rage, ale kosztuje trochę życia.", level = 10 }, -- Bloodrage
					{ 2458, "Zaraz po Charge. Zostań w niej.", "Częściej trafiasz mocno (crit), ale dostajesz o 10% więcej obrażeń.", level = 30 }, -- Berserker Stance
				},
				{ "W walce", loop = true,
					{ 5308, "Zawsze, gdy wróg ma mniej niż 20% życia.", "Bardzo mocny cios. Działa tylko na wroga poniżej 20% życia.", level = 24 }, -- Execute
					{ 23881, "Zawsze, gdy jest gotowy.", "Mocny cios. Im masz więcej siły ataku, tym mocniejszy.", talent = true }, -- Bloodthirst
					{ 1680, "Zawsze, gdy jest gotowy, też na jeden cel.", "Kręcisz się i trafiasz do 4 wrogów wokół. Działa w Berserker Stance.", level = 36 }, -- Whirlwind
					{ 7384, "Gdy się podświetli. Zmień na chwilę na Battle Stance, ale tylko gdy masz 30 rage albo mniej.", "Mocny cios, którego nie da się uniknąć. Działa w Battle Stance.", level = 12 }, -- Overpower
					{ 1329555, "Zawsze, gdy jest gotowe.", "Następne 4 ciosy dają dodatkowe rage.", talent = true }, -- Reckless Swings
					{ 78, "Gdy masz 40 rage albo więcej.", "Mocniejszy cios bronią. Robi dużo threatu." }, -- Heroic Strike
				},
				{ "Gdy się przyda",
					{ 7386, "Raz na bossa, gdy nikt inny nie zdejmuje mu pancerza.", "Zabiera wrogowi pancerz na 30 sekund. Można nałożyć 5 razy.", level = 10 }, -- Sunder Armor
					{ 12328, "Na mocnych wrogów. W krótkiej walce zostaw na ostatnie 20% życia wroga.", "Przez 30 sekund bijesz o 20% mocniej i nikt cię nie przestraszy, ale dostajesz trochę więcej.", talent = true }, -- Death Wish
					{ 1719, "Na najtrudniejszego bossa.", "Przez 15 sekund każdy cios to crit, ale dostajesz o 20% więcej. Odnawia się 30 minut.", level = 50 }, -- Recklessness
					{ 402927, "Zaraz po zabiciu wroga, na następnym.", "Cios, który leczy ci 10% życia.", level = 20 }, -- Victory Rush
					{ 6552, "Gdy wróg czaruje.", "Przerywa czar. Działa w Berserker Stance.", level = 38 }, -- Pummel
				},
				{ "Gdy jest źle",
					{ 18499, "Gdy ktoś cię przestraszył albo zaraz to zrobi.", "Przez 10 sekund nikt cię nie przestraszy, a z ciosów wroga masz więcej rage.", level = 30 }, -- Berserker Rage
					{ 5246, "Gdy bije cię kilku. Uważaj, żeby nie przyprowadzili innych.", "Do 5 wrogów wokół ucieka w strachu na 8 sekund.", level = 22 }, -- Intimidating Shout
				},
			},
			{ "Kilku wrogów",
				{ "W walce", loop = true,
					{ 1680, "Zawsze jako pierwszy, gdy jest gotowy.", "Kręcisz się i trafiasz do 4 wrogów wokół. Działa w Berserker Stance.", level = 36 }, -- Whirlwind
					{ 23881, "Zawsze, gdy jest gotowy.", "Mocny cios. Im masz więcej siły ataku, tym mocniejszy.", talent = true }, -- Bloodthirst
					{ 845, "Gdy masz dużo rage, a obok stoi drugi wróg.", "Cios, który trafia też wroga obok.", level = 20 }, -- Cleave
				},
				{ "Gdy się przyda",
					{ 6343, "Gdy dostajesz za mocno.", "Rani wrogów wokół i spowalnia ich ataki na 10 sekund.", level = 6 }, -- Thunder Clap
					{ 1160, "Gdy bije cię kilku.", "Wrogowie wokół biją słabiej przez 45 sekund.", level = 14 }, -- Demoralizing Shout
					{ 402927, "Zaraz po zabiciu wroga, na następnym.", "Cios, który leczy ci 10% życia.", level = 20 }, -- Victory Rush
				},
			},
		},
		["protection"] = {
			{ "Jeden przeciwnik",
				{ "Zanim zaczniesz",
					{ 71, "Miej zawsze włączoną, gdy tankujesz.", "Dostajesz o 10% mniej i robisz dużo więcej threatu, ale bijesz słabiej.", level = 10 }, -- Defensive Stance
					{ 6673, "Miej zawsze na sobie.", "Zwiększa siłę ataku tobie i grupie na 3 minuty." }, -- Battle Shout
					{ 2687, "Tuż przed walką, żeby mieć rage.", "Daje rage, ale kosztuje trochę życia.", level = 10 }, -- Bloodrage
					{ 100, "Na start. W Defensive Stance działa dopiero z talentem Vanguard.", "Dobiegasz do wroga, ogłuszasz go na moment i dostajesz rage.", level = 4 }, -- Charge
				},
				{ "W walce", loop = true,
					{ 23922, "Zawsze, gdy jest gotowy.", "Mocny cios tarczą, który robi bardzo dużo threatu.", talent = true }, -- Shield Slam
					{ 6572, "Zawsze, gdy się podświetli.", "Tani kontratak. Podświetla się po bloku, uniku albo sparowaniu.", level = 14 }, -- Revenge
					{ 6343, "Gdy wróg go nie ma.", "Rani wrogów wokół i spowalnia ich ataki na 10 sekund.", level = 6 }, -- Thunder Clap
					{ 772, "Gdy grasz sam, a wróg pożyje jeszcze chwilę.", "Wróg krwawi i traci życie co kilka sekund.", level = 4 }, -- Rend
					{ 7386, "Nałóż 5 razy i odnawiaj, zanim spadnie.", "Zabiera wrogowi pancerz na 30 sekund. Można nałożyć 5 razy.", level = 10 }, -- Sunder Armor
					{ 2565, "Przed mocnym ciosem.", "Przez 7 sekund prawie zawsze blokujesz, najwyżej 2 ciosy.", level = 16 }, -- Shield Block
					{ 78, "Gdy masz za dużo rage.", "Mocniejszy cios bronią. Robi dużo threatu." }, -- Heroic Strike
				},
				{ "Gdy się przyda",
					{ 355, "Gdy wróg bije kogoś innego.", "Zmusza wroga, żeby bił ciebie.", level = 10 }, -- Taunt
					{ 72, "Gdy wróg czaruje.", "Uderza tarczą i przerywa czar na 6 sekund.", level = 12 }, -- Shield Bash
					{ 1160, "Gdy wróg mocno bije.", "Wrogowie wokół biją słabiej przez 45 sekund.", level = 14 }, -- Demoralizing Shout
					{ 676, "Gdy wróg bije bronią.", "Zabiera wrogowi broń na 10 sekund.", level = 18 }, -- Disarm
				},
				{ "Gdy jest źle",
					{ 12809, "Gdy potrzebujesz chwili spokoju.", "Ogłusza wroga na 5 sekund.", talent = true }, -- Concussion Blow
					{ 12975, "Gdy masz mało życia. Powiedz o tym healerowi.", "Na 20 sekund dostajesz 30% więcej życia.", talent = true }, -- Last Stand
					{ 871, "Ostatni ratunek.", "Przez 12 sekund dostajesz o 60% mniej obrażeń. Odnawia się 15 minut.", level = 28 }, -- Shield Wall
				},
			},
			{ "Grupa wrogów",
				{ "W walce", loop = true,
					{ 6343, "Od razu, gdy są przy tobie, i zawsze, gdy jest gotowe.", "Rani wrogów wokół i spowalnia ich ataki na 10 sekund.", level = 6 }, -- Thunder Clap
					{ 1160, "Gdy jest ich trzech albo więcej.", "Wrogowie wokół biją słabiej przez 45 sekund.", level = 14 }, -- Demoralizing Shout
					{ 23922, "Na głównego, zawsze gdy jest gotowy.", "Mocny cios tarczą, który robi bardzo dużo threatu.", talent = true }, -- Shield Slam
					{ 6572, "Zawsze, gdy się podświetli.", "Tani kontratak. Podświetla się po bloku, uniku albo sparowaniu.", level = 14 }, -- Revenge
					{ 7386, "Po razie na każdego, zmieniaj cele.", "Zabiera wrogowi pancerz na 30 sekund. Można nałożyć 5 razy.", level = 10 }, -- Sunder Armor
					{ 845, "Gdy masz za dużo rage.", "Cios, który trafia też wroga obok.", level = 20 }, -- Cleave
				},
				{ "Gdy się przyda",
					{ 355, "Na tego, który pobiegł do kogoś innego.", "Zmusza wroga, żeby bił ciebie.", level = 10 }, -- Taunt
					{ 1161, "Gdy kilku naraz ruszyło na grupę.", "Wszyscy wrogowie wokół biją ciebie przez 6 sekund. Odnawia się 10 minut.", level = 26 }, -- Challenging Shout
				},
				{ "Gdy jest źle",
					{ 2565, "Gdy bije cię kilku.", "Przez 7 sekund prawie zawsze blokujesz, najwyżej 2 ciosy.", level = 16 }, -- Shield Block
					{ 12975, "Gdy masz mało życia. Powiedz o tym healerowi.", "Na 20 sekund dostajesz 30% więcej życia.", talent = true }, -- Last Stand
					{ 871, "Ostatni ratunek.", "Przez 12 sekund dostajesz o 60% mniej obrażeń. Odnawia się 15 minut.", level = 28 }, -- Shield Wall
				},
			},
		},
	},
}
