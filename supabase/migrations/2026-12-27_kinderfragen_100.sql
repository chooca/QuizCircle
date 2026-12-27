-- =============================================================================
-- MIGRATION: +100 zusätzliche Fragen für die Kategorie „Kinderfragen“ (8–14 Jahre)
-- =============================================================================
-- 6 Themenbereiche:
--   1. Tiere & Natur (20)
--   2. Filme, Serien, Bücher & Gaming (20)
--   3. Unglaubliche Fakten („Wahr oder falsch?“) & Schätzfragen (15)
--   4. Weltraum & Wissenschaft (15)
--   5. Geografie & Weltwissen (15)
--   6. Sport & Hobbys (15)
-- Idempotent: Bestehende Fragen bleiben erhalten; Duplikate werden übersprungen.
-- =============================================================================

INSERT INTO public.topics (name, is_active)
VALUES ('Kinderfragen', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

WITH t AS (
  SELECT id FROM public.topics WHERE name = 'Kinderfragen'
),
new_questions (question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    -- =========================================================================
    -- 1. TIERE & NATUR (20 Fragen)
    -- =========================================================================
    ('Welches Tier ist das lauteste Lebewesen der Erde (über 180 Dezibel laut)?', 'Löwe', 'Blauwal', 'Brüllaffe', 'Elefant', 'B', 'medium', 'Die tiefen Gesänge eines Blauwals können unter Wasser über hunderte Kilometer hinweg gehört werden.'),
    ('Welches Säugetier schläft am längsten am Tag (bis zu 20 Stunden)?', 'Hund', 'Koala', 'Delfin', 'Pferd', 'B', 'easy', 'Koalas fressen Eukalyptusblätter, die sehr wenig Energie liefern – deshalb schlafen sie fast den ganzen Tag.'),
    ('Wie heißt das Jungtier eines Rehs?', 'Kalb', 'Kitz', 'Fohlen', 'Welpe', 'B', 'easy', 'Ein Reh-Baby nennt man Rehkitz; seine weißen Flecken auf dem Fell tarnen es im Wald.'),
    ('Wie heißt das Jungtier eines Wildschweins mit seinen typischen Längsstreifen?', 'Ferkel', 'Frischling', 'Bache', 'Keiler', 'B', 'medium', 'Junge Wildschweine heißen Frischlinge, die Mutter heißt Bache und der Vater Keiler.'),
    ('Wie nennt man ein junges Känguru, das noch im Beutel seiner Mutter lebt?', 'Welpe', 'Joey', 'Kitz', 'Junges', 'B', 'medium', 'In Australien heißen Kängurubabys „Joey“. Bei der Geburt sind sie nur etwa so groß wie ein Gummibärchen!'),
    ('Welcher Dinosaurier war ein berühmter riesiger Fleischfresser mit sehr kurzen Vorderarmen?', 'Triceratops', 'Tyrannosaurus rex', 'Brachiosaurus', 'Stegosaurus', 'B', 'easy', 'Der T. rex hatte einen der stärksten Bisse aller Landtiere, die je gelebt haben.'),
    ('Was fraß der Dinosaurier Triceratops (mit den drei Hörnern auf dem Kopf)?', 'Fleisch', 'Pflanzen', 'Fische', 'Insekten', 'B', 'easy', 'Der Triceratops war ein Pflanzenfresser und nutzte seine Hörner wahrscheinlich zur Verteidigung.'),
    ('Welcher Dinosaurier hatte große knöcherne Platten auf dem Rücken und Stacheln am Schwanzende?', 'Velociraptor', 'Stegosaurus', 'Diplodocus', 'Pteranodon', 'B', 'medium', 'Der Stegosaurus lebte im Jura und hatte trotz seiner Größe nur ein walnussgroßes Gehirn.'),
    ('Welcher Vogel fliegt auf seinem Weg zwischen Nord- und Südpol die längste Strecke der Welt?', 'Schwalbe', 'Küstenseeschwalbe', 'Storch', 'Ente', 'B', 'hard', 'Die Küstenseeschwalbe legt pro Jahr bis zu 70.000 Kilometer zurück!'),
    ('Wie viele Krallen sieht man im Pfotenabdruck eines Hundes normalerweise (anders als bei der Katze)?', 'Keine Krallen', '4 Krallenspitzen', '2 Krallenspitzen', '8 Krallenspitzen', 'B', 'medium', 'Katzen ziehen ihre Krallen beim Laufen ein, Hunde nicht – daher sieht man bei Hundespuren fast immer die Krallenabdrücke.'),
    ('Wie wehrt sich ein Stinktier (Skunk), wenn es sich bedroht fühlt?', 'Es spuckt Feuer', 'Es versprüht ein extrem stark riechendes Sekret', 'Es rollt sich wie ein Igel zusammen', 'Es wird unsichtbar', 'B', 'easy', 'Ein Skunk kann sein übelriechendes Sekret bis zu drei Meter weit sprühen.'),
    ('Welche Farbe hat das Blut eines Hummer-Krebses (und vieler Tintenfische)?', 'Rot', 'Blau', 'Gelb', 'Grün', 'B', 'medium', 'Statt Eisen enthält ihr Blut Kupfer – dadurch wird es bläulich, sobald es mit Sauerstoff in Kontakt kommt.'),
    ('Welches Meerestier kann verlorene Arme wieder komplett nachwachsen lassen?', 'Delfin', 'Seestern', 'Hai', 'Robbe', 'B', 'easy', 'Seesterne können abgetrennte Arme regenerieren – manche Arten sogar einen ganzen Körper aus einem einzelnen Arm.'),
    ('Wie nennt man Tiere, die im Winter einen sehr tiefen Schlaf halten und ihre Körpertemperatur stark absenken (z. B. Igel)?', 'Zugvögel', 'Winterschläfer', 'Wechselwarme', 'Nachtaktive', 'B', 'easy', 'Igel, Murmeltiere und Siebenschläfer halten echten Winterschlaf; Eichhörnchen halten nur Winterruhe.'),
    ('Welches heimische Waldtier klopft mit dem Schnabel gegen Baumstämme, um Insekten zu finden?', 'Amsel', 'Specht', 'Meise', 'Kuckuck', 'B', 'easy', 'Spechte haben eine besonders lange Zunge und einen gepolsterten Schädel, damit sie beim Hämmern keine Kopfschmerzen bekommen.'),
    ('Welcher große Fisch ist der größte heute lebende Fisch der Welt (frisst aber nur winziges Plankton)?', 'Weißer Hai', 'Walhai', 'Schwertwal (Orca)', 'Hammerhai', 'B', 'medium', 'Walhaie können über 12 Meter lang werden, sind aber für Menschen völlig harmlos.'),
    ('Wie heißt der kleinste Vogel der Welt, der in Kuba lebt?', 'Spatz', 'Bienenelfe (Kolibri)', 'Rotkehlchen', 'Zaunkönig', 'B', 'hard', 'Die Bienenelfe ist nur etwa 5 bis 6 Zentimeter groß und wiegt weniger als 2 Gramm!'),
    ('Welches Tier erkennt man an seinen schwarz-weißen Streifen, die bei jedem Tier einzigartig sind wie ein Fingerabdruck?', 'Tiger', 'Zebra', 'Panda', 'Dachs', 'B', 'easy', 'Jedes Zebra hat sein ganz eigenes Streifenmuster – vermutlich verwirrt es Fliegen und Raubtiere.'),
    ('Wie nennt man eine Gruppe von Wölfen?', 'Herde', 'Rudel', 'Schwarm', 'Kolonie', 'B', 'easy', 'Ein Wolfsrudel ist meist eine große Familie aus Eltern und ihren Jungtieren.'),
    ('Welches Organ hilft Fischen dabei, im Wasser zu atmen?', 'Lungen', 'Kiemen', 'Flossen', 'Schuppen', 'B', 'easy', 'Fische nehmen den im Wasser gelösten Sauerstoff über ihre feinen Kiemenblättchen auf.'),

    -- =========================================================================
    -- 2. FILME, SERIEN, BÜCHER & GAMING (20 Fragen)
    -- =========================================================================
    ('Wie heißt der lustige, sprechende Schneemann aus Disneys „Die Eiskönigin“?', 'Sven', 'Olaf', 'Kristoff', 'Hans', 'B', 'easy', 'Olaf träumt davon, einmal den Sommer zu erleben – obwohl er aus Schnee besteht.'),
    ('Wie heißt der kleine Junge mit dem Hund bei der „PAW Patrol“?', 'Marshall', 'Ryder', 'Chase', 'Rubble', 'B', 'easy', 'Der zehnjährige Ryder leitet die Hundestaffel in Abenteuerbucht.'),
    ('Welche Farbe haben die lustigen, kleinen Helfer „Minions“ aus „Ich – Einfach unverbesserlich“?', 'Blau', 'Gelb', 'Grün', 'Rot', 'B', 'easy', 'Die gelben Minions lieben Bananen und sprechen ihre eigene lustige Fantasiesprache.'),
    ('Wie heißt der beste Freund von SpongeBob Schwammkopf (ein rosafarbener Seestern)?', 'Thaddäus', 'Patrick Star', 'Mr. Krabs', 'Sandy', 'B', 'easy', 'Patrick wohnt direkt neben SpongeBob unter einem großen Stein.'),
    ('In welchem Pixar-Film fliegen ein alter Mann und ein Pfadfinder mit tausenden bunten Luftballons im Haus weg?', 'Cars', 'Oben', 'Ratatouille', 'WALL·E', 'B', 'easy', 'Carl Fredricksen erfüllt sich in „Oben“ den Traum, zu den Paradiesfällen in Südamerika zu reisen.'),
    ('Wie heißt das bekannteste gelbe Elektro-Pokémon aus den Spielen und der Serie?', 'Glumanda', 'Pikachu', 'Bisasam', 'Schiggy', 'B', 'easy', 'Pikachu ist das treue Partner-Pokémon von Ash Ketchum und hat die Nummer 25 im Pokédex.'),
    ('Welches berühmte Baumaterial baut man in Minecraft als allererstes mit den Händen ab, um Werkzeuge zu machen?', 'Diamanten', 'Holz (Baumstämme)', 'Obsidian', 'Eisen', 'B', 'easy', 'Aus Holzstämmen baut man Bretter, eine Werkbank und die erste Holzspitzhacke.'),
    ('Wie heißt das grüne, zischende Monster in Minecraft, das explodiert, wenn man ihm zu nahe kommt?', 'Zombie', 'Creeper', 'Enderman', 'Skelett', 'B', 'easy', 'Der Creeper entstand ursprünglich durch einen Programmierfehler beim Erstellen eines Schweins!'),
    ('Wie heißt der rote Klempner-Bruder aus den Nintendo-Spielen, der oft Prinzessin Peach rettet?', 'Luigi', 'Mario', 'Wario', 'Toad', 'B', 'easy', 'Sein grüner Zwillingsbruder heißt Luigi; ihr treuer Dino-Freund ist Yoshi.'),
    ('Welches Tier ist Henrietta in der beliebten Buchreihe „Die Schule der magischen Tiere“?', 'Eine Eule', 'Eine Schildkröte', 'Ein Fuchs', 'Ein Chamäleon', 'B', 'hard', 'Henrietta ist die weise, sehr gemütliche Schildkröte von Benni.'),
    ('Wie heißen die drei jungen Detektive aus Rocky Beach in „Die drei ???“?', 'Tim, Karl und Klößchen', 'Justus Jonas, Peter Shaw und Bob Andrews', 'Harry, Ron und Hermine', 'Tick, Trick und Track', 'B', 'easy', 'Justus ist der Erste Detektiv, Peter der Zweite und Bob kümmert sich um Recherchen und Archiv.'),
    ('Wie heißt die tollpatschige Hauptfigur aus der beliebten Comic-Romanreihe „Gregs Tagebuch“?', 'Rowley', 'Greg Heffley', 'Roderick', 'Fregley', 'B', 'easy', 'Jeff Kinney schrieb und zeichnete die witzigen Tagebücher über Gregs Schulalltag.'),
    ('Wie heißt Harry Potters weiße Schneeeule?', 'Krummbein', 'Hedwig', 'Fawkes', 'Seidenschnabel', 'B', 'easy', 'Hagrid schenkte Harry die Eule Hedwig zu seinem elften Geburtstag in der Winkelgasse.'),
    ('Welches Haus in Hogwarts ist für Mut und Tapferkeit bekannt und hat einen Löwen als Wappentier?', 'Slytherin', 'Gryffindor', 'Hufflepuff', 'Ravenclaw', 'B', 'easy', 'Harry Potter, Hermine Granger und Ron Weasley gehören alle zum Haus Gryffindor.'),
    ('Wie heißt das rote Rennauto mit der Nummer 95 in Disneys „Cars“?', 'Hook', 'Lightning McQueen', 'Doc Hudson', 'Sally', 'B', 'easy', '„Ka-Chow!“ ist der berühmte Spruch von Lightning McQueen.'),
    ('Welcher Drache ist der treue Freund von Hicks in „Drachenzähmen leicht gemacht“?', 'Smaug', 'Ohnezahn (Nachtschatten)', 'Mushu', 'Elliott', 'B', 'easy', 'Ohnezahn kann seine Zähne im Maul einziehen – daher bekam er seinen Namen.'),
    ('In welcher Stadt unter dem Meer lebt SpongeBob Schwammkopf?', 'Atlantis', 'Bikini Bottom', 'Coral City', 'Pearl Harbor', 'B', 'easy', 'Bikini Bottom liegt tief auf dem Meeresgrund des Pazifiks.'),
    ('Welches Tier trägt in dem Kinderbuchklassiker „Der Grüffelo“ eine Geschichte über ein Monster, um den Fuchs zu erschrecken?', 'Ein Eichhörnchen', 'Eine kleine Maus', 'Ein Hase', 'Ein Igel', 'B', 'easy', 'Die clevere kleine Maus erfindet den Grüffelo – bis dieser plötzlich wirklich vor ihr steht!'),
    ('Wie nennt man den magischen Sport auf fliegenden Besen in Harry Potter?', 'Blitzzball', 'Quidditch', 'Nimbus', 'Klatscher', 'B', 'easy', 'Beim Quidditch gibt es den Quaffel, zwei Klatscher und den goldenen Schnatz.'),
    ('Welcher grüne, mürrische Held lebt allein in einem Sumpf und befreundet sich mit einem sprechenden Esel?', 'Grinch', 'Shrek', 'Hulk', 'Yoda', 'B', 'easy', 'Der Oger Shrek erlebte in mehreren Kinofilmen witzige Märchenabenteuer.'),

    -- =========================================================================
    -- 3. „WAHR ODER FALSCH?“ & SCHÄTZFRAGEN (15 Fragen)
    -- =========================================================================
    ('Wahr oder falsch? Ein Oktopus (Krake) hat tatsächlich drei Herzen.', 'Falsch – er hat nur eins', 'Wahr – zwei für die Kiemen und eins für den Körper', 'Falsch – er hat zwei Herzen', 'Falsch – er hat gar kein Herz', 'B', 'easy', 'Zwei Kiemenherzen pumpen das Blut durch die Kiemen, das dritte versorgt den restlichen Körper.'),
    ('Wahr oder falsch? Bananen wachsen an echten Bäumen aus Holz.', 'Wahr – es sind echte Obstbäume', 'Falsch – es sind riesige Stauden (Kräuter)', 'Wahr – es sind Nadelbäume', 'Falsch – sie wachsen unter der Erde', 'B', 'medium', 'Der scheinbare Stamm einer Banane besteht nur aus fest übereinandergelegten Blattscheiden!'),
    ('Wahr oder falsch? Kühe können Treppen hochlaufen, aber wegen ihres Körperbaus nur schwer wieder hinunter.', 'Falsch – sie hüpfen die Treppe hinunter', 'Wahr – ihre Knie und das Gewicht machen das Hinabsteigen extrem schwierig', 'Falsch – sie laufen rückwärts', 'Wahr – aber nur bei Regen', 'B', 'medium', 'Stimmt tatsächlich: Die Gelenke und das hohe Gewicht auf den Vorderbeinen verhindern ein sicheres Hinuntergehen.'),
    ('Wahr oder falsch? Auf dem Mond gibt es Wind und Regen, weshalb die Fußabdrücke schnell verschwinden.', 'Wahr – jeden Tag', 'Falsch – der Mond hat keine Atmosphäre, die Abdrücke bleiben sehr lange erhalten', 'Wahr – aber nur nachts', 'Falsch – es regnet nur Eis', 'B', 'easy', 'Weil auf dem Mond kein Wind weht, können die Fußspuren der Apollo-Astronauten Millionen Jahre bleiben.'),
    ('Wahr oder falsch? Schmetterlinge schmecken ihr Futter unter anderem mit ihren Füßen.', 'Falsch – nur mit dem Rüssel', 'Wahr – an den Füßen sitzen Geschmacksrezeptoren', 'Falsch – sie haben gar keinen Geschmackssinn', 'Wahr – aber nur bei Regen', 'B', 'medium', 'Sobald ein Schmetterling auf einer Blüte landet, merkt er sofort mit den Füßen, ob es dort süßen Nektar gibt.'),
    ('Wahr oder falsch? Ein Blitz ist heißer als die Oberfläche unserer Sonne.', 'Falsch – er ist nur so heiß wie kochendes Wasser', 'Wahr – ein Blitz kann bis zu 30.000 °C heiß werden', 'Falsch – Blitze sind kalt', 'Wahr – aber nur im Winter', 'B', 'hard', 'Die Sonnenoberfläche ist etwa 5.500 °C heiß, ein Blitzkanal erhitzt die Luft kurzzeitig auf rund 30.000 °C!'),
    ('Wahr oder falsch? Pinguine leben in freier Natur am Nordpol.', 'Wahr – zusammen mit Eisbären', 'Falsch – Pinguine leben auf der Südhalbkugel (z. B. Antarktis)', 'Wahr – im hohen Norden Europas', 'Falsch – sie leben nur in der Wüste', 'B', 'easy', 'Eisbären leben in der Arktis (Norden), Pinguine in der Antarktis und anderen Regionen der Südhalbkugel – sie begegnen sich in freier Natur nie!'),
    ('Wahr oder falsch? Ein Mensch hat im Erwachsenenalter mehr Knochen als ein Neugeborenes.', 'Wahr – es wachsen ständig neue dazu', 'Falsch – Babys haben rund 300, Erwachsene ca. 206 Knochen', 'Wahr – exakt doppelt so viele', 'Falsch – beide haben immer genau 100', 'B', 'medium', 'Viele kleine Knochen bei Babys wachsen während der Kindheit fest zusammen.'),
    ('Wahr oder falsch? Ein Goldfisch hat wirklich nur ein Gedächtnis von drei Sekunden.', 'Wahr – deshalb vergisst er alles sofort', 'Falsch – Goldfische können sich Dinge über Monate merken', 'Wahr – genau 3,0 Sekunden', 'Falsch – sie haben gar kein Gehirn', 'B', 'medium', 'Forscher haben gezeigt, dass Goldfische Farben, Zeiten und sogar kleine Tricks wochen- bis monatelang behalten können.'),
    ('Schätzfrage: Wie viele Zähne kann ein einzelner Hai im Laufe seines gesamten Lebens insgesamt bilden und verlieren?', 'Etwa 100', 'Etwa 1.000', 'Bis zu 30.000 (Revolvergebiss)', 'Genau 32', 'C', 'medium', 'Haie haben mehrere Zahnreihen hintereinander: Fällt einer aus, rückt sofort ein neuer nach.'),
    ('Schätzfrage: Wie schwer kann ein ausgewachsener Blauwal ungefähr werden?', 'Etwa 15 Tonnen', 'Etwa 50 Tonnen', 'Etwa 150 bis 180 Tonnen', 'Etwa 500 Tonnen', 'C', 'medium', 'Ein Blauwal ist damit schwerer als etwa 30 Afrikanische Elefanten zusammen!'),
    ('Schätzfrage: Wie oft schlägt das Herz eines ruhenden Kindes (8–10 Jahre) ungefähr pro Minute?', 'Etwa 30-mal', 'Etwa 75- bis 95-mal', 'Etwa 180-mal', 'Etwa 250-mal', 'B', 'medium', 'Kinderherzen schlagen etwas schneller als die Herzen von Erwachsenen (ca. 60–80 Schläge/Min.).'),
    ('Schätzfrage: Wie viele Tage braucht der Mond etwa für eine vollständige Umrundung der Erde (Mondzyklus)?', 'Etwa 7 Tage', 'Etwa 14 Tage', 'Etwa 29 Tage', 'Etwa 90 Tage', 'C', 'medium', 'Von einem Vollmond bis zum nächsten vergehen rund 29,5 Tage.'),
    ('Schätzfrage: Wie hoch ist der Eiffelturm in Paris (inklusive Antennenspitze) ungefähr?', 'Etwa 120 Meter', 'Etwa 210 Meter', 'Etwa 330 Meter', 'Etwa 550 Meter', 'C', 'medium', 'Ohne Antenne misst er 300 Meter – im Sommer wird er durch die Wärme sogar einige Zentimeter höher!'),
    ('Schätzfrage: Wie viele Liter Wasser verbraucht eine moderne Dusche durchschnittlich pro Minute?', 'Etwa 1 Liter', 'Etwa 10 bis 12 Liter', 'Etwa 50 Liter', 'Etwa 100 Liter', 'B', 'easy', 'Darum spart kurzes Duschen gegenüber einem vollen Wannenbad (ca. 150 Liter) eine Menge Wasser.'),

    -- =========================================================================
    -- 4. WELTRAUM & WISSENSCHAFT (15 Fragen)
    -- =========================================================================
    ('Wie lautet die richtige Reihenfolge der ersten vier Planeten ab der Sonne?', 'Erde, Venus, Merkur, Mars', 'Merkur, Venus, Erde, Mars', 'Mars, Merkur, Venus, Erde', 'Venus, Merkur, Mars, Erde', 'B', 'easy', 'Ein bekannter Merkspruch lautet: „Mein Vater erklärt mir jeden Sonntag unseren Nachthimmel.“'),
    ('Welcher Planet ist der größte in unserem Sonnensystem?', 'Saturn', 'Jupiter', 'Neptun', 'Erde', 'B', 'easy', 'Jupiter ist so groß, dass unsere Erde mehr als 1.300-mal in ihn hineinpassen würde!'),
    ('Wie heißt die Galaxie, in der sich unsere Sonne und die Erde befinden?', 'Andromeda', 'Milchstraße', 'Orion', 'Sternbild Bär', 'B', 'easy', 'Die Milchstraße ist eine riesige Spiralgalaxie mit über 100 Milliarden Sternen.'),
    ('Wie nennt man einen Menschen, der beruflich mit einer Rakete ins Weltall fliegt?', 'Archäologe', 'Astronaut (bzw. Kosmonaut)', 'Geologe', 'Kapitän', 'B', 'easy', 'Der erste deutsche Astronaut war Sigmund Jähn (1978); Alexander Gerst leitete sogar die ISS.'),
    ('Wie heißt die große Raumstation, die hoch über der Erde kreist und auf der Forschende aus vielen Ländern leben?', 'Hubble', 'ISS (Internationale Raumstation)', 'Voyager', 'Apollo', 'B', 'medium', 'Die ISS umkreist die Erde in etwa 400 km Höhe und braucht für eine Runde nur rund 90 Minuten.'),
    ('Woraus besteht normales Fensterglas hauptsächlich?', 'Aus Plastik', 'Aus geschmolzenem Quarzsand (mit Soda und Kalk)', 'Aus geschliffenem Eis', 'Aus weißem Ton', 'B', 'medium', 'Wenn Sand bei über 1.500 °C geschmolzen wird, entsteht eine durchsichtige Glasmasse.'),
    ('Warum bekommen wir manchmal Schluckauf?', 'Weil wir zu viel denken', 'Weil unser Zwerchfell sich plötzlich ruckartig zusammenzieht', 'Weil unser Herz kurz anhält', 'Weil die Ohren verstopft sind', 'B', 'medium', 'Durch das Zucken des Zwerchfells schießt Luft ein, die Stimmlippen schließen sich – es macht „Hicks!“.'),
    ('Wofür bekommen wir bei Kälte oder Gänse-Momenten „Gänsehaut“?', 'Um schneller rennen zu können', 'Kleine Muskeln stellen die Körperhaare auf (ein Erbe unserer haarigen Vorfahren, um Wärme zu speichern)', 'Damit die Haut nicht nass wird', 'Um besser zu hören', 'B', 'medium', 'Tiere mit dichtem Fell sehen dadurch wärmer oder bei Angst sogar größer aus.'),
    ('Welcher Gegenstand schwimmt auf normalem Wasser?', 'Ein massiver Eisenstein', 'Ein Holzstück (oder Korken)', 'Eine Glasmurmel', 'Ein Euro-Stück', 'B', 'easy', 'Holz hat eine geringere Dichte als Wasser – deshalb treibt es an der Oberfläche.'),
    ('Was passiert mit Wasser, wenn es unter 0 °C abkühlt?', 'Es verdampft', 'Es gefriert zu festem Eis', 'Es wird salzig', 'Es leuchtet im Dunkeln', 'B', 'easy', 'Eis dehnt sich beim Gefrieren aus und schwimmt deshalb auf flüssigem Wasser.'),
    ('Welches Gas brauchen Menschen und Tiere unbedingt zum Atmen?', 'Stickstoff', 'Sauerstoff', 'Kohlendioxid', 'Helium', 'B', 'easy', 'Die Luft besteht zu etwa 21 % aus Sauerstoff und zu etwa 78 % aus Stickstoff.'),
    ('Wie nennt man den Vorgang, bei dem Wasser aus Seen durch Sonne aufsteigt und zu Wolken wird?', 'Schmelzen', 'Verdunstung', 'Gefrieren', 'Magnetismus', 'B', 'medium', 'So entsteht der ewige Wasserkreislauf: Verdunstung → Wolkenbildung → Regen → Flüsse → Meer.'),
    ('Welches kleine Teilchen sorgt bei einem echten Gewitter für den elektrischen Blitz?', 'Kleine Wolken-Wassertröpfchen und Eiskristalle, die sich aneinander reiben', 'Sonnenstrahlen', 'Flugzeuge', 'Vögel', 'A', 'hard', 'Durch Reibung trennen sich elektrische Ladungen in der Gewitterwolke, bis sie sich als Blitz entladen.'),
    ('Welcher Stern ist der Erde am allernächsten?', 'Der Polarstern', 'Unsere Sonne', 'Der Sirius', 'Der Abendstern (Venus)', 'B', 'medium', 'Die Sonne ist ein echter Stern – die Venus heißt nur „Abendstern“, ist aber ein Planet.'),
    ('Wie heißt die Kraft, die uns auf der Erde hält und Dinge nach unten fallen lässt?', 'Magnetkraft', 'Schwerkraft (Gravitation)', 'Reibungskraft', 'Windkraft', 'B', 'easy', 'Sir Isaac Newton beschrieb die Schwerkraft – auf dem Mond ist sie rund sechsmal schwächer als auf der Erde.'),

    -- =========================================================================
    -- 5. GEOGRAFIE & WELTWISSEN (15 Fragen)
    -- =========================================================================
    ('Aus welchem Land stammt Pizza ursprünglich?', 'USA', 'Italien (Neapel)', 'Frankreich', 'Spanien', 'B', 'easy', 'Die klassische Pizza Margherita mit Tomate, Mozzarella und Basilikum zeigt die Farben der italienischen Flagge.'),
    ('Woher kommen Tacos und Tortillas ursprünglich?', 'Brasilien', 'Mexiko', 'Griechenland', 'Indien', 'B', 'easy', 'In Mexiko werden Tortillas traditionell aus Maismehl gebacken.'),
    ('Welches Tier lebt in freier Natur vor allem in Australien und trägt sein Junges im Beutel?', 'Eisbär', 'Känguru', 'Pinguin', 'Jaguar', 'B', 'easy', 'Auch Koalas und Wombats sind berühmte australische Beuteltiere.'),
    ('In welchem Land stehen die großen Pyramiden von Gizeh?', 'Mexiko', 'Ägypten', 'Griechenland', 'China', 'B', 'easy', 'Die Große Sphinx wacht ebenfalls direkt vor den Pyramiden von Gizeh.'),
    ('Welche drei Farben hat die Flagge von Frankreich (senkrechte Streifen)?', 'Schwarz, Rot, Gold', 'Blau, Weiß, Rot', 'Grün, Weiß, Rot', 'Gelb, Blau, Rot', 'B', 'easy', 'Die französische Flagge heißt „Trikolore“.'),
    ('Auf der Flagge welches Landes befindet sich ein rotes Ahornblatt in der Mitte?', 'USA', 'Kanada', 'Schweiz', 'Österreich', 'B', 'easy', 'Kanada ist auch weltberühmt für seinen süßen Ahornsirup.'),
    ('Welche Farbe hat die Flagge von Japan – und was ist in der Mitte zu sehen?', 'Gelbes Quadrat auf Grün', 'Roter Kreis auf weißem Grund (Sonne)', 'Blauer Stern auf Gelb', 'Weißes Kreuz auf Rot', 'B', 'easy', 'Der rote Kreis symbolisiert die aufgehende Sonne.'),
    ('Auf welchem Kontinent liegt Deutschland?', 'Asien', 'Europa', 'Afrika', 'Nordamerika', 'B', 'easy', 'Deutschland liegt mitten in Europa und hat neun Nachbarländer.'),
    ('Wie viele Kontinente zählt man auf der Erde klassischerweise (meist in der Schule gelernt)?', '3', '5', '7', '10', 'C', 'easy', 'Die 7 Kontinente sind Europa, Asien, Afrika, Nordamerika, Südamerika, Australien/Ozeanien und Antarktis.'),
    ('Wie heißt der höchste Berg der gesamten Erde?', 'Zugspitze', 'Mount Everest', 'Kilimandscharo', 'Mont Blanc', 'B', 'easy', 'Der Mount Everest im Himalaya ist 8.848 Meter hoch.'),
    ('Wie heißt das Land mit der weltweit berühmten Großen Mauer?', 'Indien', 'China', 'Russland', 'Japan', 'B', 'easy', 'Die Chinesische Mauer ist über viele tausend Kilometer lang.'),
    ('Wie heißt die berühmte Hauptstadt von Großbritannien, durch die die Themse fließt?', 'Dublin', 'London', 'Edinburgh', 'Manchester', 'B', 'easy', 'In London stehen Big Ben, die Tower Bridge und der Buckingham Palace.'),
    ('In welcher Stadt steht das berühmte Brandenburger Tor?', 'München', 'Berlin', 'Hamburg', 'Köln', 'B', 'easy', 'Das Brandenburger Tor ist das bekannteste Wahrzeichen Deutschlands.'),
    ('Welcher Kontinent ist von der Fläche her der allergrößte?', 'Afrika', 'Asien', 'Europa', 'Nordamerika', 'B', 'medium', 'Asien macht fast ein Drittel der gesamten Landfläche der Erde aus.'),
    ('Welches europäische Land hat eine Flagge mit einem weißen Kreuz auf rotem Hintergrund (quadratisch)?', 'Österreich', 'Schweiz', 'Dänemark', 'Norwegen', 'B', 'easy', 'Die Schweizer Flagge ist eine von nur zwei quadratischen Staatsflaggen der Welt (die andere ist der Vatikan).'),

    -- =========================================================================
    -- 6. SPORT & HOBBYS (15 Fragen)
    -- =========================================================================
    ('Welchen besonderen „Ball“ schlägt man beim Badminton (Federball)?', 'Einen gelben Filzball', 'Einen leichten Federball (Shuttlecock)', 'Einen Golfball', 'Einen Tischtennisball', 'B', 'easy', 'Federbälle werden im Profi-Sport beim Schmetterball über 400 km/h schnell!'),
    ('Wie heißt das höchste Ziel beim Fußball, bei dem ein Spieler direkt vor dem Torhüter einen Schuss vom Punkt ausführen darf?', 'Eckball', 'Elfmeter (Strafstoß)', 'Einwurf', 'Abstoß', 'B', 'easy', 'Der Elfmeterpunkt liegt genau 11 Meter vor der Torlinie.'),
    ('Welcher Spieler einer Fußballmannschaft darf den Ball im eigenen Strafraum mit den Händen berühren?', 'Der Kapitän', 'Der Torwart', 'Der Stürmer', 'Der Schiedsrichter', 'B', 'easy', 'Außerhalb des eigenen Strafraums darf auch der Torwart den Ball nicht mit der Hand spielen.'),
    ('Was zeigt der Schiedsrichter im Fußball, wenn ein Spieler nach einem sehr groben Foul sofort vom Platz muss?', 'Eine blaue Karte', 'Eine rote Karte', 'Eine weiße Flagge', 'Eine grüne Karte', 'B', 'easy', 'Eine gelbe Karte ist eine Verwarnung; Rot bedeutet sofortiger Platzverweis.'),
    ('Wie nennt man beim Bowling, wenn man mit dem ersten Wurf alle 10 Pins auf einmal umwirft?', 'Spare', 'Strike', 'Goal', 'Home Run', 'B', 'easy', 'Wenn man mit zwei Würfen alle Pins räumt, heißt das „Spare“.'),
    ('In welcher Sportart nutzt man einen sehr kleinen, harten weißen Ball mit Dellen und versucht ihn mit wenigen Schlägen in ein Loch zu spielen?', 'Tennis', 'Golf', 'Hockey', 'Volleyball', 'B', 'easy', 'Die meisten Golfplätze haben 18 Löcher.'),
    ('Welche Ballsportart wird im Schwimmbecken gespielt, bei der zwei Teams versuchen, den Ball ins gegnerische Tor zu werfen?', 'Turmspringen', 'Wasserball', 'Synchronschwimmen', 'Rudern', 'B', 'easy', 'Wasserballspieler dürfen den Boden des Beckens während des Spiels nicht berühren – sie treten ständig Wasser!'),
    ('Wie heißt der berühmte Schläger-Sport auf einer grünen Platte mit einem kleinen Netz in der Mitte?', 'Squash', 'Tischtennis (Ping-Pong)', 'Cricket', 'Curling', 'B', 'easy', 'Ein Tischtennis-Satz geht bis 11 Punkte (mit 2 Punkten Vorsprung).'),
    ('Welche Wintersportart nennt man manchmal „Schach auf dem Eis“, bei der man schwere Granitsteine über das Eis gleiten lässt und fegt?', 'Bobfahren', 'Curling', 'Eiskunstlauf', 'Skispringen', 'B', 'medium', 'Durch das Fegen mit speziellen Besen wird das Eis leicht geglättet, damit der Stein weiter und gerader rutscht.'),
    ('Welches Gerät nutzt man in einer olympischen Turn-Disziplin, bei der man besonders hoch in die Luft springt und Saltos dreht?', 'Trampolin', 'Surfbrett', 'Snowboard', 'Kanupaddel', 'A', 'easy', 'Trampolinturnen ist sogar eine offizielle olympische Sportart!'),
    ('Wie nennt man ein berühmtes Radrennen über drei Wochen quer durch Frankreich?', 'Giro d’Italia', 'Tour de France', 'Vuelta', 'Olympia-Sprint', 'B', 'easy', 'Der Gesamtführende trägt dabei das berühmte Gelbe Trikot.'),
    ('Welche Farbe hat das Band / der Gürtel eines Anfängers im Judo oder Karate normalerweise?', 'Schwarz', 'Weiß', 'Rot', 'Blau', 'B', 'easy', 'Mit jeder bestandenen Gürtelprüfung steigt man eine Farbe auf – bis zum schwarzen Gürtel (Meistergrad).'),
    ('Wie viele Spieler bilden bei einem normalen Beachvolleyball-Match ein Team auf dem Sand?', '1', '2', '4', '6', 'B', 'medium', 'Im Hallenvolleyball stehen 6 Spieler pro Team auf dem Feld, im Beachvolleyball nur 2!'),
    ('Wie nennt man die große Welt-Sportveranstaltung, die alle vier Jahre mit Sommer- und Winterspielen stattfindet?', 'Bundesliga', 'Olympische Spiele', 'Champions League', 'Super Bowl', 'B', 'easy', 'Die antiken Olympischen Spiele fanden vor fast 2.800 Jahren in Griechenland statt.'),
    ('Welches runde Brett nutzt man im Sommer am Strand oder im Park, um es sich gegenseitig zuzuwerfen und in der Luft zu fangen?', 'Frisbee', 'Skateboard', 'Hantel', 'Tischtennisschläger', 'A', 'easy', 'Durch den Spin (Drehung) bleibt eine Frisbee-Scheibe stabil in der Luft!')
)
INSERT INTO public.questions (
  topic_id, question_text, option_a, option_b, option_c, option_d,
  correct_option, difficulty, explanation
)
SELECT
  t.id,
  nq.question_text,
  nq.option_a,
  nq.option_b,
  nq.option_c,
  nq.option_d,
  nq.correct_option,
  nq.difficulty,
  nq.explanation
FROM new_questions nq
CROSS JOIN t
WHERE NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.question_text = nq.question_text
);

NOTIFY pgrst, 'reload schema';
