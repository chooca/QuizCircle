-- =============================================================================
-- MIGRATION: +100 kniffligere Fragen auf Schwierigkeitsstufe „Mittel“ (medium)
-- =============================================================================
-- Verteilt auf alle 14 bestehenden Kategorien (8×2 + 7×12 = 100 neue Fragen).
-- Idempotent: Bestehende Fragen bleiben erhalten; Duplikate werden übersprungen.
-- =============================================================================

WITH t AS (
  SELECT id, name FROM public.topics
),
new_questions (topic_name, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    -- =========================================================================
    -- ALLGEMEINWISSEN (+8)
    -- =========================================================================
    ('Allgemeinwissen', 'Wie heißt das kleinste unabhängige Land auf dem südamerikanischen Kontinent?', 'Uruguay', 'Surinam', 'Guyana', 'Paraguay', 'B', 'medium', 'Surinam ist mit rund 163.820 km² der flächenkleinste souveräne Staat Südamerikas.'),
    ('Allgemeinwissen', 'Welches griechische Wort steht für die Lehre von der Deutung von Texten?', 'Semantik', 'Hermeneutik', 'Rhetorik', 'Etymologie', 'B', 'medium', 'Die Hermeneutik befasst sich in Philosophie, Theologie und Rechtswissenschaft mit dem Verstehen und Auslegen von Texten.'),
    ('Allgemeinwissen', 'Wie viele Felder besitzt ein klassisches Schachbrett insgesamt?', '48', '56', '64', '72', 'C', 'medium', 'Ein Schachbrett besteht aus 8 × 8 = 64 abwechselnd hellen und dunklen Feldern.'),
    ('Allgemeinwissen', 'Welches Edelmetall hat die höchste elektrische Leitfähigkeit aller Metalle?', 'Gold', 'Kupfer', 'Silber', 'Platin', 'C', 'medium', 'Silber leitet Strom am besten; Kupfer wird dennoch häufiger verbaut, weil es deutlich günstiger ist.'),
    ('Allgemeinwissen', 'Aus welcher Sprache stammt das Lehnwort „Rucksack“, das auch im Englischen verwendet wird?', 'Niederländisch', 'Deutsch', 'Schwedisch', 'Dänisch', 'B', 'medium', '„Rucksack“ ist ein deutsches Wort aus „Rücken“ und „Sack“ und wurde unverändert ins Englische übernommen.'),
    ('Allgemeinwissen', 'Welcher Monat war im frühen römischen Kalender (vor den Reformen) der erste Monat des Jahres?', 'Januar', 'Februar', 'März', 'April', 'C', 'medium', 'Deshalb bedeutet „September“ eigentlich siebter Monat, „Oktober“ achter, „November“ neunter und „Dezember“ zehnter.'),
    ('Allgemeinwissen', 'Was bezeichnet man in der Typografie als „Serifen“?', 'Großbuchstaben am Satzanfang', 'Kleine Endstriche an den Buchstaben', 'Besonders fette Überschriften', 'Der Abstand zwischen zwei Zeilen', 'B', 'medium', 'Schriftarten wie Times New Roman besitzen Serifen, während Arial oder Inter serifenlos („sans-serif“) sind.'),
    ('Allgemeinwissen', 'Welche Farbe ergibt sich im additiven Farbmodell (RGB, z. B. auf Bildschirmen), wenn Rot und Grün gemischt werden?', 'Cyan', 'Magenta', 'Gelb', 'Braun', 'C', 'medium', 'Beim Lichtmischen (additiv) ergibt Rot + Grün = Gelb, Rot + Blau = Magenta und Grün + Blau = Cyan.'),

    -- =========================================================================
    -- ALLTAG & KURIOSES (+8)
    -- =========================================================================
    ('Alltag & Kurioses', 'Wie nennt man die kleine Vertiefung zwischen Nase und Oberlippe?', 'Septum', 'Philtrum', 'Frenulum', 'Glabella', 'B', 'medium', 'Das Philtrum entsteht während der Embryonalentwicklung, wenn die Gesichtsteile zusammenwachsen.'),
    ('Alltag & Kurioses', 'Aus welchem Land stammt der erste bekannte Vorläufer des heutigen Regenschirms als Schutz vor Sonne?', 'Norwegen', 'China / Altes Ägypten', 'Brasilien', 'Australien', 'B', 'medium', 'Sonnenschirme waren bereits im Alten Ägypten und im kaiserlichen China Statussymbole; in China wurden sie früh wasserdicht gemacht.'),
    ('Alltag & Kurioses', 'Warum sind Golfbälle mit kleinen Dellen („Dimples“) versehen?', 'Nur für besseren Griff in der Hand', 'Sie verringern den Luftwiderstand und sorgen für deutlich größere Flugweiten', 'Damit sie im Gras nicht wegrollen', 'Um die Bälle leichter zu machen', 'B', 'medium', 'Die Dellen erzeugen eine dünne turbulente Grenzschicht, die die Luftströmung länger am Ball hält und den Sog reduziert.'),
    ('Alltag & Kurioses', 'Welche Zahl steht auf einer analogen Uhr direkt gegenüber der 4?', '8', '9', '10', '11', 'C', 'medium', 'Auf einer 12-Stunden-Uhr unterscheiden sich gegenüberliegende Zahlen immer um genau 6 (4 + 6 = 10).'),
    ('Alltag & Kurioses', 'Wie nennt man die Kunst des künstlerischen Papierfaltens ohne Schneiden oder Kleben?', 'Ikea-Stil', 'Origami', 'Calligrafie', 'Ikebana', 'B', 'medium', 'Origami stammt aus Japan; Ikebana bezeichnet dort die traditionelle Kunst des Blumensteckens.'),
    ('Alltag & Kurioses', 'Welches bekannte Gesellschaftsspiel wurde in der Wirtschaftskrise der 1930er-Jahre populär und trug ursprünglich Züge von „The Landlord’s Game“?', 'Risiko', 'Monopoly', 'Siedler von Catan', 'Cluedo', 'B', 'medium', 'Elizabeth Magie entwickelte bereits 1903 „The Landlord’s Game“ als Kritik an Bodenmonopolen.'),
    ('Alltag & Kurioses', 'Wie viele Zeitzonen umfasst ganz China offiziell?', '1', '3', '4', '5', 'A', 'medium', 'Trotz seiner gewaltigen Ost-West-Ausdehnung gilt in ganz China offiziell nur eine einzige Zeitzone (Beijing Time).'),
    ('Alltag & Kurioses', 'Welches Tier hat den Spitznamen „Schiff der Wüste“ – und woraus bestehen seine Höcker hauptsächlich?', 'Wasser', 'Fettgewebe', 'Sandreserven', 'Knorpel', 'B', 'medium', 'Kamelhöcker speichern kein Wasser, sondern energiereiches Fett, das der Körper bei Bedarf abbaut.'),

    -- =========================================================================
    -- ERDKUNDE (+7)
    -- =========================================================================
    ('Erdkunde', 'Durch welche europäische Hauptstadt fließt die Moldau (Vltava)?', 'Budapest', 'Wien', 'Prag', 'Warschau', 'C', 'medium', 'Die Moldau ist der längste Fluss Tschechiens und wird in Prag von der berühmten Karlsbrücke überquert.'),
    ('Erdkunde', 'Wie heißt die Hauptstadt von Marokko?', 'Casablanca', 'Marrakesch', 'Rabat', 'Fès', 'C', 'medium', 'Obwohl Casablanca die größte Stadt ist, ist Rabat seit 1956 die Hauptstadt Marokkos.'),
    ('Erdkunde', 'Welches Land besitzt weltweit die längste Küstenlinie?', 'Australien', 'Russland', 'Kanada', 'Indonesien', 'C', 'medium', 'Durch seine unzähligen Buchten und Inseln kommt Kanada auf über 202.000 km Küstenlinie.'),
    ('Erdkunde', 'Welche beiden Meere verbindet der Panamakanal?', 'Atlantik und Indischer Ozean', 'Atlantik (Karibik) und Pazifik', 'Mittelmeer und Rotes Meer', 'Nordsee und Ostsee', 'B', 'medium', 'Der 1914 eröffnete Kanal erspart Schiffen den langen Umweg um Südamerika.'),
    ('Erdkunde', 'Wie heißt die Hauptstadt von Südafrika, in der das Parlament tagt?', 'Johannesburg', 'Pretoria', 'Kapstadt', 'Bloemfontein', 'C', 'medium', 'Südafrika hat drei Hauptstädte: Pretoria (Regierung), Kapstadt (Parlament) und Bloemfontein (Oberstes Gericht).'),
    ('Erdkunde', 'Welches Bundesland grenzt an die meisten anderen deutschen Bundesländer (nämlich neun)?', 'Bayern', 'Hessen', 'Niedersachsen', 'Thüringen', 'C', 'medium', 'Niedersachsen grenzt an 9 Bundesländer – mehr als jedes andere Land in Deutschland.'),
    ('Erdkunde', 'Welcher Kontinent hat keinen einzigen dauerhaft bewohnten souveränen Staat?', 'Ozeanien', 'Antarktis', 'Südamerika', 'Europa', 'B', 'medium', 'In der Antarktis arbeiten nur zeitweise Forschende in internationalen Stationen; geregelt wird dies durch den Antarktisvertrag.'),

    -- =========================================================================
    -- FILM & SERIEN (+7)
    -- =========================================================================
    ('Film & Serien', 'In welchem Film aus dem Jahr 1999 wählt Neo zwischen einer roten und einer blauen Pille?', 'Fight Club', 'Matrix', 'The Sixth Sense', 'Inception', 'B', 'medium', 'Die Wachowski-Schwestern revolutionierten mit „Matrix“ das Action- und Science-Fiction-Kino.'),
    ('Film & Serien', 'Welcher Schauspieler spielte den Schurken „Joker“ in Christopher Nolans „The Dark Knight“ (2008)?', 'Joaquin Phoenix', 'Heath Ledger', 'Jared Leto', 'Jack Nicholson', 'B', 'medium', 'Heath Ledger erhielt für seine Darstellung posthum den Oscar als bester Nebendarsteller.'),
    ('Film & Serien', 'Wie heißt das fiktive Kaffeehaus in der US-Sitcom „Friends“?', 'MacLaren’s Pub', 'Central Perk', 'Monk’s Café', 'Luke’s Diner', 'B', 'medium', 'Das Central Perk in Greenwich Village ist der zentrale Treffpunkt der sechs Freunde.'),
    ('Film & Serien', 'Welcher Film war 1929 der erste Gewinner des Oscars für den besten Film?', 'Metropolis', 'Wings', 'Sunrise', 'The Jazz Singer', 'B', 'medium', 'Das Stummfilmdrama „Wings“ über Piloten im Ersten Weltkrieg gewann bei der ersten Oscar-Verleihung.'),
    ('Film & Serien', 'In welcher Serie arbeiten die Figuren im fiktiven Unternehmen „Dunder Mifflin“ in Scranton?', 'Brooklyn Nine-Nine', 'The Office', 'Parks and Recreation', 'Mad Men', 'B', 'medium', '„The Office“ (US-Version) begleitet den Arbeitsalltag einer Papierfirma im Mockumentary-Stil.'),
    ('Film & Serien', 'Wie heißt die KI im Science-Fiction-Klassiker „2001: Odyssee im Weltraum“?', 'JARVIS', 'HAL 9000', 'GLaDOS', 'Skynet', 'B', 'medium', 'HAL 9000 steuert das Raumschiff Discovery One und gilt als eine der berühmtesten KIs der Filmgeschichte.'),
    ('Film & Serien', 'Welcher deutsche Regisseur inszenierte „Das Boot“ (1981) und „Die unendliche Geschichte“?', 'Wim Wenders', 'Wolfgang Petersen', 'Fatih Akin', 'Volker Schlöndorff', 'B', 'medium', 'Wolfgang Petersen drehte anschließend auch Hollywood-Erfolge wie „Air Force One“ und „Troja“.'),

    -- =========================================================================
    -- GESCHICHTE (+7)
    -- =========================================================================
    ('Geschichte', 'Welche Stadt war im 19. Jahrhundert Schauplatz des Wiener Kongresses zur Neuordnung Europas (1814/15)?', 'Berlin', 'Wien', 'Paris', 'Genf', 'B', 'medium', 'Nach Napoleons Niederlage legte der Wiener Kongress neue Grenzen in Europa fest.'),
    ('Geschichte', 'Welcher antike Herrscher eroberte ein Weltreich von Griechenland bis nach Nordindien?', 'Julius Caesar', 'Alexander der Große', 'Xerxes', 'Ramses II.', 'B', 'medium', 'Alexander von Makedonien starb bereits im Alter von 32 Jahren in Babylon.'),
    ('Geschichte', 'In welchem Jahr wurde die Bundesrepublik Deutschland gegründet (Verkündung des Grundgesetzes)?', '1945', '1948', '1949', '1950', 'C', 'medium', 'Am 23. Mai 1949 wurde das Grundgesetz in Bonn feierlich ausgefertigt und verkündet.'),
    ('Geschichte', 'Welches Abkommen beendete 1648 den Dreißigjährigen Krieg in Europa?', 'Vertrag von Versailles', 'Westfälischer Frieden', 'Frieden von Utrecht', 'Wiener Frieden', 'B', 'medium', 'Der Westfälische Frieden wurde gleichzeitig in Münster und Osnabrück ausgehandelt.'),
    ('Geschichte', 'Wie hieß das erste gedruckte Großwerk von Johannes Gutenberg um 1455?', 'Die 95 Thesen', 'Die 42-zeilige Bibel', 'Der Sachsenspiegel', 'Die Weltchronik', 'B', 'medium', 'Von den rund 180 gedruckten Gutenberg-Bibeln sind heute weltweit weniger als 50 erhalten.'),
    ('Geschichte', 'Welcher ägyptische Pharao wurde 1922 durch die Entdeckung seines nahezu unversehrten Grabes berühmt?', 'Cheops', 'Tutanchamun', 'Echnaton', 'Ramses III.', 'B', 'medium', 'Der britische Archäologe Howard Carter entdeckte die Grabkammer KV62 im Tal der Könige.'),
    ('Geschichte', 'Wie nannte man die wirtschaftliche Aufbauphase Westdeutschlands nach dem Zweiten Weltkrieg in den 1950er-Jahren?', 'New Deal', 'Wirtschaftswunder', 'Gründerzeit', 'Perestroika', 'B', 'medium', 'Stark verbunden ist dieser Begriff mit dem damaligen Wirtschaftsminister Ludwig Erhard.'),

    -- =========================================================================
    -- KINDERFRAGEN (+7)
    -- =========================================================================
    ('Kinderfragen', 'Wie viele Flügel hat eine einzelne Honigbiene?', '2', '4', '6', '8', 'B', 'medium', 'Bienen haben zwei Paar Flügel (insgesamt 4), die im Flug wie ein einziges Paar zusammenarbeiten.'),
    ('Kinderfragen', 'Welches Tier legt das größte Ei im Verhältnis zu seiner Körpergröße?', 'Strauß', 'Kiwi (Vogel aus Neuseeland)', 'Kaiserpinguin', 'Albatros', 'B', 'medium', 'Ein Kiwi-Ei kann bis zu einem Fünftel des Körpergewichts der Vogelmutter erreichen!'),
    ('Kinderfragen', 'Wie heißt die längste Schlange der Welt, die in Südamerika lebt?', 'Kobra', 'Grüne Anakonda', 'Kreuzotter', 'Boa', 'B', 'medium', 'Die Grüne Anakonda ist zwar die schwerste und kräftigste Schlange, teilt sich bei der Länge das Spitzenfeld mit dem Netzpython.'),
    ('Kinderfragen', 'Welcher Sinn ist bei Hunden besonders stark ausgeprägt?', 'Farbsehen', 'Geruchssinn', 'Geschmackssinn', 'Gleichgewicht', 'B', 'medium', 'Hunde haben je nach Rasse bis zu 300 Millionen Riechzellen – Menschen nur etwa 5 Millionen.'),
    ('Kinderfragen', 'Wie nennt man eine junge Ziege?', 'Ferkel', 'Zicklein (Kitz)', 'Fohlen', 'Küken', 'B', 'medium', 'Ein Ziegenbaby heißt Zicklein oder Kitz.'),
    ('Kinderfragen', 'Welcher Planet in unserem Sonnensystem hat einen großen roten Fleck (einen riesigen Sturm)?', 'Mars', 'Jupiter', 'Neptun', 'Saturn', 'B', 'medium', 'Der Große Rote Fleck ist ein gigantischer Wirbelsturm, der größer als die gesamte Erde ist.'),
    ('Kinderfragen', 'Woraus besteht das Horn eines Nashorns hauptsächlich?', 'Elfenbein', 'Keratin (wie Fingernägel und Haare)', 'Knochen', 'Kalk', 'B', 'medium', 'Anders als die Stoßzähne eines Elefanten wächst das Horn eines Nashorns aus festem Keratin.'),

    -- =========================================================================
    -- KÜCHE & KULINARIK (+7)
    -- =========================================================================
    ('Küche & Kulinarik', 'Wie heißt die klassische französische Zwiebelsuppe-Technik, bei der Gemüse fein in gleichmäßige Streifen geschnitten wird?', 'Brunoise', 'Julienne', 'Concassée', 'Chiffonade', 'B', 'medium', 'Julienne bezeichnet feine, streichholzgroße Gemüsestreifen; Brunoise sind winzige Würfel.'),
    ('Küche & Kulinarik', 'Aus welchem Land stammt das Gericht „Hummus“ traditionell?', 'Mexiko', 'Naher Osten / Levante', 'Indien', 'Spanien', 'B', 'medium', 'Hummus besteht aus pürierten Kichererbsen, Tahin (Sesampaste), Zitronensaft, Olivenöl und Knoblauch.'),
    ('Küche & Kulinarik', 'Was bewirkt Backpulver im Kuchenteig?', 'Es färbt den Teig braun', 'Es setzt bei Feuchtigkeit und Hitze Kohlendioxid frei und lockert den Teig', 'Es bindet das Fett', 'Es ersetzt Zucker', 'B', 'medium', 'Backpulver besteht meist aus Natron, einem Säuerungsmittel und Stärke als Trennmittel.'),
    ('Küche & Kulinarik', 'Welche Käsesorte stammt ursprünglich aus Zypern und schmilzt beim Grillen kaum?', 'Brie', 'Halloumi', 'Camembert', 'Gorgonzola', 'B', 'medium', 'Wegen seines hohen Schmelzpunkts eignet sich Halloumi ideal für die Pfanne oder den Grill.'),
    ('Küche & Kulinarik', 'Wie nennt man eine spanische kalte Tomaten-Gemüsesuppe?', 'Minestrone', 'Gazpacho', 'Bouillabaisse', 'Gulasch', 'B', 'medium', 'Gazpacho stammt aus Andalusien und wird traditionell gut gekühlt im Sommer serviert.'),
    ('Küche & Kulinarik', 'Welches Öl hat einen besonders hohen Rauchpunkt und eignet sich gut zum scharfen Anbraten?', 'Kaltgepresstes Leinöl', 'Raffiniertes Raps- oder Erdnussöl', 'Walnussöl', 'Kürbiskernöl', 'B', 'medium', 'Raffinierte Öle vertragen hohe Temperaturen deutlich besser als empfindliche kaltgepresste Speiseöle.'),
    ('Küche & Kulinarik', 'Aus welchem Ausgangsprodukt entsteht echter Balsamico-Essig aus Modena?', 'Äpfeln', 'Traubenmost', 'Zuckerrohr', 'Reis', 'B', 'medium', 'Traditioneller Aceto Balsamico reift viele Jahre in verschiedenen Holzfässern aus gekochtem Traubenmost.'),

    -- =========================================================================
    -- LITERATUR (+7)
    -- =========================================================================
    ('Literatur', 'Wie heißt der Autor von „Der Name der Rose“?', 'Italo Calvino', 'Umberto Eco', 'Primo Levi', 'Alberto Moravia', 'B', 'medium', 'Der italienische Semiotiker und Schriftsteller veröffentlichte den Mittelalter-Krimi 1980.'),
    ('Literatur', 'In welcher Stadt spielt Thomas Manns berühmter Roman „Buddenbrooks“?', 'Hamburg', 'Lübeck', 'Bremen', 'Danzig', 'B', 'medium', 'Der Roman schildert den Verfall einer Lübecker Kaufmannsfamilie über vier Generationen.'),
    ('Literatur', 'Wer schrieb die Romanvorlage zum Film „Der Marsianer“?', 'Andy Weir', 'Ernest Cline', 'Neil Gaiman', 'Brandon Sanderson', 'A', 'medium', 'Andy Weir veröffentlichte den Roman zunächst im Selbstverlag, bevor er zum weltweiten Bestseller wurde.'),
    ('Literatur', 'Welcher deutsche Dichter verfasste das Gedicht „Der Erlkönig“?', 'Friedrich Schiller', 'Johann Wolfgang von Goethe', 'Theodor Fontane', 'Joseph von Eichendorff', 'B', 'medium', 'Goethes Ballade entstand 1782 und wurde später unter anderem von Franz Schubert vertont.'),
    ('Literatur', 'Wie heißt der weiße Wal in Herman Melvilles Roman „Moby-Dick“?', 'Leviathan', 'Moby-Dick', 'Ahab', 'Pequod', 'B', 'medium', 'Kapitän Ahab jagt den weißen Pottwal mit seinem Schiff Pequod über die Weltmeere.'),
    ('Literatur', 'Welches literarische Stilmittel liegt vor, wenn man sagt „die kochende Wut“ oder „ein Meer aus Lichtern“?', 'Alliteration', 'Metapher', 'Anapher', 'Hyperbel', 'B', 'medium', 'Eine Metapher überträgt eine bildhafte Bedeutung ohne Vergleichswort („wie“).'),
    ('Literatur', 'Wer schrieb den Kinderbuchklassiker „Die kleine Hexe“?', 'Astrid Lindgren', 'Otfried Preußler', 'Erich Kästner', 'Cornelia Funke', 'B', 'medium', 'Otfried Preußler erschuf auch „Der Räuber Hotzenplotz“ und „Krabat“.'),

    -- =========================================================================
    -- MUSIK (+7)
    -- =========================================================================
    ('Musik', 'Wie viele Halbtonschritte umfasst eine reine Quinte auf dem Klavier?', '5', '7', '8', '12', 'B', 'medium', 'Vom Ton C bis G sind es genau 7 Halbtonschritte (12 entsprechen einer Oktave).'),
    ('Musik', 'Welches Streichinstrument ist das größte und am tiefsten klingende im Sinfonieorchester?', 'Viola (Bratsche)', 'Violoncello', 'Kontrabass', 'Harfe', 'C', 'medium', 'Der Kontrabass bildet mit seinen tiefen Tönen das klangliche Fundament des Streichersatzes.'),
    ('Musik', 'In welcher Stadt finden die berühmten Richard-Wagner-Festspiele statt?', 'Salzburg', 'Bayreuth', 'Leipzig', 'Weimar', 'B', 'medium', 'Die Bayreuther Festspiele werden seit 1876 im eigens gebauten Festspielhaus auf dem Grünen Hügel veranstaltet.'),
    ('Musik', 'Welche Band sang den 1979 erschienenen Hit „Another Brick in the Wall (Part 2)“?', 'Led Zeppelin', 'Pink Floyd', 'The Rolling Stones', 'Deep Purple', 'B', 'medium', 'Der Song stammt vom Konzeptalbum „The Wall“ von Pink Floyd.'),
    ('Musik', 'Wie nennt man eine Singstimme zwischen Sopran und Alt bei Frauen bzw. Knaben?', 'Bariton', 'Mezzosopran', 'Tenor', 'Bass', 'B', 'medium', 'Bei Männerstimmen liegt der Bariton zwischen Tenor und Bass.'),
    ('Musik', 'Welcher österreichische Komponist schrieb „Eine kleine Nachtmusik“?', 'Joseph Haydn', 'Wolfgang Amadeus Mozart', 'Franz Schubert', 'Anton Bruckner', 'B', 'medium', 'Die Serenade in G-Dur (KV 525) entstand 1787 in Wien.'),
    ('Musik', 'Was bedeutet die Abkürzung „BPM“ in der Musikproduktion?', 'Bass Per Minute', 'Beats Per Minute', 'Bars Per Measure', 'Beat Pitch Mode', 'B', 'medium', 'BPM gibt das Tempo eines Musikstücks in Schlägen pro Minute an.'),

    -- =========================================================================
    -- POLITIK (+7)
    -- =========================================================================
    ('Politik', 'Wie nennt man ein Gesetz, das vom Parlament verabschiedet wird, wenn es sich um den jährlichen Finanzplan des Staates handelt?', 'Steuergesetz', 'Haushaltsgesetz', 'Grundsatzgesetz', 'Rahmengesetz', 'B', 'medium', 'Über den Bundeshaushalt hat der Bundestag das sogenannte Budgetrecht.'),
    ('Politik', 'Welches Organ der Europäischen Union wird direkt von den Bürgerinnen und Bürgern der Mitgliedstaaten gewählt?', 'Europäische Kommission', 'Europäisches Parlament', 'Europäischer Rat', 'Rat der EU', 'B', 'medium', 'Die Europawahl findet alle fünf Jahre in allen EU-Mitgliedstaaten statt.'),
    ('Politik', 'Was bedeutet der Begriff „Koalition“ in der parlamentarischen Demokratie?', 'Ein Zusammenschluss von Bürgern zu einer Demo', 'Ein Regierungsbündnis aus zwei oder mehr Parteien zur Bildung einer Mehrheit', 'Ein Gericht zur Prüfung von Wahlen', 'Eine Redezeitbegrenzung im Parlament', 'B', 'medium', 'In einem Koalitionsvertrag halten die beteiligten Parteien ihre gemeinsamen politischen Vorhaben fest.'),
    ('Politik', 'In welcher Stadt befindet sich der Sitz des Internationalen Gerichtshofs der Vereinten Nationen?', 'Genf', 'Den Haag', 'Wien', 'New York', 'B', 'medium', 'Der Internationale Gerichtshof (IGH) tagt im Friedenspalast in Den Haag (Niederlande).'),
    ('Politik', 'Wie viele Abgeordnete sitzen im Deutschen Bundestag nach der Wahlrechtsreform von 2023 als feste Obergrenze?', '598', '630', '709', '736', 'B', 'medium', 'Die Reform legte die feste Regelgröße des Bundestages auf 630 Mandate ohne Überhang- und Ausgleichsmandate fest.'),
    ('Politik', 'Welches Land ist Mitglied der NATO, aber nicht der Europäischen Union?', 'Österreich', 'Irland', 'Norwegen', 'Schweden', 'C', 'medium', 'Norwegen (ebenso wie z. B. das Vereinigte Königreich oder Kanada) gehört der NATO an, ist aber kein EU-Mitglied.'),
    ('Politik', 'Was bezeichnet man als „Legislative“?', 'Die ausführende Gewalt (Regierung & Verwaltung)', 'Die gesetzgebende Gewalt (Parlamente)', 'Die rechtsprechende Gewalt (Gerichte)', 'Die freie Presse', 'B', 'medium', 'Exekutive = ausführend, Legislative = gesetzgebend, Judikative = rechtsprechend.'),

    -- =========================================================================
    -- RECHT (+7)
    -- =========================================================================
    ('Recht', 'Was unterscheidet im BGB die „Anfechtung“ eines Vertrags (§ 119 ff.) vom „Widerruf“ (§ 355)?', 'Die Anfechtung erfordert einen gesetzlichen Anfechtungsgrund (z. B. Irrtum oder Täuschung), der Widerruf bei Verbraucherverträgen meist keinen Grund', 'Beides ist exakt derselbe Begriff', 'Ein Widerruf ist nur bei Immobilien möglich', 'Eine Anfechtung geht nur per Notar', 'A', 'medium', 'Die wirksame Anfechtung lässt das Rechtsgeschäft rückwirkend (ex tunc) nichtig werden.'),
    ('Recht', 'Welche Kündigungsfrist gilt für Mieter einer unbefristeten Wohnung in Deutschland nach § 573c BGB grundsätzlich?', '1 Monat', '2 Monate', '3 Monate (bis zum 3. Werktag eines Monats zum Ablauf des übernächsten Monats)', '6 Monate', 'C', 'medium', 'Für Mieter bleibt die ordentliche Kündigungsfrist unabhängig von der Wohndauer bei drei Monaten.'),
    ('Recht', 'Was bezeichnet der Begriff „Eigentum“ (§ 903 BGB) im Vergleich zum „Besitz“ (§ 854 BGB)?', 'Eigentum ist die rechtliche Herrschaft, Besitz die tatsächliche Sachherrschaft', 'Besitz ist das stärkere Recht als Eigentum', 'Beide Begriffe bedeuten juristisch dasselbe', 'Eigentum gilt nur für Grundstücke', 'A', 'medium', 'Beispiel: Wer ein Buch aus der Bibliothek ausleiht, ist Besitzer, Eigentümer bleibt aber die Bibliothek.'),
    ('Recht', 'Was regelt die sogenannte „Unschuldsvermutung“ im Strafprozess (Art. 6 Abs. 2 EMRK)?', 'Jeder Beschuldigte gilt bis zum rechtskräftigen Nachweis seiner Schuld als unschuldig', 'Zeugen müssen vor Gericht schweigen', 'Das Gericht darf keine Beweise erheben', 'Jeder Prozess muss öffentlich im Fernsehen laufen', 'A', 'medium', 'Die Unschuldsvermutung ist ein zentrales Prinzip des fairen Verfahrens im Rechtsstaat.'),
    ('Recht', 'Wie nennt man eine Klage, mit der der Kläger im Zivilprozess die Feststellung eines Rechtsverhältnisses verlangt (z. B. § 256 ZPO)?', 'Leistungsklage', 'Feststellungsklage', 'Gestaltungsklage', 'Strafanzeige', 'B', 'medium', 'Eine Feststellungsklage setzt ein berechtigtes Feststellungsinteresse voraus.'),
    ('Recht', 'Welche Form ist nach § 311b Abs. 1 BGB für einen Kaufvertrag über ein Grundstück zwingend vorgeschrieben?', 'Mündliche Absprache per Handschlag', 'Einfache E-Mail', 'Notarielle Beurkundung', 'SMS mit Bestätigungscode', 'C', 'medium', 'Ohne notarielle Beurkundung ist ein Grundstückskaufvertrag formnichtig (Heilung erst durch Auflassung und Grundbucheintrag).'),
    ('Recht', 'Was bedeutet „Verhältnismäßigkeit“ im deutschen öffentlichen Recht?', 'Ein staatlicher Eingriff muss legitim, geeignet, erforderlich und angemessen sein', 'Alle Bußgelder müssen identisch hoch sein', 'Die Polizei braucht nie eine Rechtsgrundlage', 'Gesetze dürfen nur einmal pro Jahr geändert werden', 'A', 'medium', 'Der Grundsatz der Verhältnismäßigkeit (Übermaßverbot) schützt Bürger vor überzogenen staatlichen Eingriffen.'),

    -- =========================================================================
    -- SPORT (+7)
    -- =========================================================================
    ('Sport', 'Wie viele Spieler einer Handballmannschaft stehen regulär gleichzeitig pro Team auf dem Feld?', '5', '6', '7', '8', 'C', 'medium', 'Ein Handballteam besteht auf dem Feld aus sechs Feldspielern und einem Torwart.'),
    ('Sport', 'Welches Land erfand die Sportart Tischtennis als Gesellschaftsspiel Ende des 19. Jahrhunderts?', 'China', 'England', 'Japan', 'Deutschland', 'B', 'medium', 'Tischtennis entstand in den 1870er-Jahren in England als „Ping-Pong“-Salonspiel.'),
    ('Sport', 'Wie heißt das entscheidende fünfte Spiel in einem klassischen Tennis-Match bei den Herren-Grand-Slams (bzw. ein Satzentscheider bei 6:6)?', 'Deuce', 'Tie-Break', 'Advantage', 'Let', 'B', 'medium', 'Beim Stand von 6:6 entscheidet ein Tie-Break (meist bis 7 Punkte mit 2 Punkten Vorsprung) über den Satz.'),
    ('Sport', 'Welche Disziplin gehört nicht zum Zehnkampf in der Leichtathletik?', 'Stabhochsprung', 'Dreisprung', 'Speerwurf', '1500-Meter-Lauf', 'B', 'medium', 'Zum Zehnkampf gehören u. a. Weitsprung, Hochsprung und Stabhochsprung – nicht aber der Dreisprung.'),
    ('Sport', 'Wie viele Punkte gibt es im Eishockey bzw. beim modernen Fußball-Ligasystem (z. B. Bundesliga) für einen Sieg in der regulären Spielzeit?', '2', '3', '4', '5', 'B', 'medium', 'In der Fußball-Bundesliga wurde die Drei-Punkte-Regel zur Saison 1995/96 eingeführt.'),
    ('Sport', 'Wie hoch hängt ein offizieller Basketballkorb vom Hallenboden aus gemessen?', '2,85 m', '3,05 m', '3,20 m', '3,35 m', 'B', 'medium', 'Die internationale Korbhöhe beträgt exakt 3,05 Meter (10 Fuß).'),
    ('Sport', 'Welche Farbe hat das Trikot des Führenden in der Gesamtwertung beim Giro d’Italia (Radrennen)?', 'Gelb', 'Rosa', 'Grün', 'Weiß', 'B', 'medium', 'Die „Maglia Rosa“ lehnt sich an die rosa Papierfarbe der Sportzeitung La Gazzetta dello Sport an.'),

    -- =========================================================================
    -- TECHNIK & DIGITALES (+7)
    -- =========================================================================
    ('Technik & Digitales', 'Wofür steht die Abkürzung „URL“ bei einer Internetadresse?', 'Universal Routing Layer', 'Uniform Resource Locator', 'Unified Reference Link', 'User Remote Login', 'B', 'medium', 'Eine URL gibt eindeutig an, unter welchem Protokoll und Pfad eine Ressource im Web erreichbar ist.'),
    ('Technik & Digitales', 'Welches Protokoll wird typischerweise für das automatische Versenden von E-Mails über einen Mailserver genutzt?', 'HTTP', 'SMTP', 'FTP', 'SSH', 'B', 'medium', 'SMTP (Simple Mail Transfer Protocol) dient dem Versand; zum Abrufen nutzt man meist IMAP oder POP3.'),
    ('Technik & Digitales', 'Was beschreibt der Begriff „Open Source“ bei Software?', 'Software ist immer kostenpflichtig', 'Der Quellcode ist öffentlich einsehbar und darf unter bestimmten Lizenzbedingungen genutzt und verändert werden', 'Software läuft nur auf einem bestimmten Smartphone', 'Programme ohne grafische Oberfläche', 'B', 'medium', 'Bekannte Open-Source-Projekte sind Linux, Firefox, LibreOffice und PostgreSQL.'),
    ('Technik & Digitales', 'Wofür steht „SSD“ bei modernen Computerfestplatten?', 'Super Speed Disk', 'Solid State Drive', 'System Storage Device', 'Secure Sync Data', 'B', 'medium', 'SSDs speichern Daten auf Flash-Speicherchips statt auf rotierenden Magnetscheiben und sind dadurch viel schneller.'),
    ('Technik & Digitales', 'Welche Zahlensystembasis nutzt das Binärsystem in der Informatik?', 'Basis 8', 'Basis 2', 'Basis 10', 'Basis 16', 'B', 'medium', 'Das Binärsystem kennt nur die beiden Ziffern 0 und 1.'),
    ('Technik & Digitales', 'Was versteht man unter „Zwei-Faktor-Authentifizierung“ (2FA)?', 'Zwei verschiedene Passwörter hintereinander eingeben', 'Anmeldung mit zwei unabhängigen Merkmalen (z. B. Passwort + App-Code auf dem Handy)', 'Nur über zwei Browser gleichzeitig einloggen', 'Jeden Tag das Passwort ändern', 'B', 'medium', '2FA erhöht die Sicherheit erheblich, weil ein gestohlenes Passwort allein nicht mehr genügt.'),
    ('Technik & Digitales', 'Welcher Kurzbegriff steht für das Dateiformat „PNG“?', 'Photo Network Graphic', 'Portable Network Graphics', 'Pixel Native Grid', 'Print Node Gallery', 'B', 'medium', 'PNG unterstützt verlustfreie Komprimierung sowie Transparenz und eignet sich ideal für Logos und Grafiken.'),

    -- =========================================================================
    -- WISSENSCHAFT (+7)
    -- =========================================================================
    ('Wissenschaft', 'Welche Blutgruppe wird beim Menschen als „Universalspender“ für rote Blutkörperchen (ohne Rhesusfaktor-Ausschluss) bezeichnet?', 'AB positiv', '0 negativ', 'A negativ', 'B positiv', 'B', 'medium', 'Erythrozyten der Blutgruppe 0 negativ tragen keine A-, B- oder RhD-Antigene auf ihrer Oberfläche.'),
    ('Wissenschaft', 'Wie heißt die Temperatur, bei der Celsius- und Fahrenheit-Skala exakt denselben Zahlenwert anzeigen?', '-10°', '-20°', '-40°', '0°', 'C', 'medium', 'Bei -40 °C gilt zugleich exakt -40 °F.'),
    ('Wissenschaft', 'Welches Metall ist bei normaler Raumtemperatur (ca. 20 °C) flüssig?', 'Gallium', 'Quecksilber', 'Natrium', 'Blei', 'B', 'medium', 'Quecksilber (Hg) hat einen Schmelzpunkt von rund -38,8 °C und ist das einzige bei Raumtemperatur flüssige Metall.'),
    ('Wissenschaft', 'Welches Organ filtert beim Menschen rund 180 Liter Primärharn pro Tag aus dem Blut?', 'Leber', 'Nieren', 'Lunge', 'Magen', 'B', 'medium', 'Aus den rund 180 Litern Primärharn konzentrieren die Nieren schließlich etwa 1,5 bis 2 Liter Urin.'),
    ('Wissenschaft', 'Was beschreibt der pH-Wert 7 bei einer wässrigen Lösung (bei 25 °C)?', 'Stark sauer', 'Neutral', 'Stark alkalisch (basisch)', 'Gefrierpunkt erreicht', 'B', 'medium', 'Werte unter 7 gelten als sauer (z. B. Zitronensaft), Werte über 7 als basisch/alkalisch (z. B. Seifenlauge).'),
    ('Wissenschaft', 'Welche Einheit misst die Frequenz von Schallwellen oder Prozessortakten?', 'Newton', 'Hertz', 'Joule', 'Pascal', 'B', 'medium', 'Ein Hertz (Hz) entspricht einer Schwingung bzw. einem Taktzyklus pro Sekunde.'),
    ('Wissenschaft', 'Wie nennt man die Umwandlung eines Stoffes direkt vom festen in den gasförmigen Zustand (ohne flüssig zu werden)?', 'Kondensation', 'Sublimation', 'Destillation', 'Verdunstung', 'B', 'medium', 'Ein bekanntes Beispiel ist Trockeneis (festes CO₂), das bei Raumtemperatur direkt verdampft.')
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
JOIN t ON t.name = nq.topic_name
WHERE NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.question_text = nq.question_text
);

NOTIFY pgrst, 'reload schema';
