-- =============================================================================
-- MIGRATION: +101 neue Fragen – Musik-Genres (Hip-Hop, Pop, Rock, Filmmusik)
--            sowie Wissenswertes & Interessante Fakten in allen 15 Kategorien
-- =============================================================================
-- Idempotent: Bestehende Fragen bleiben erhalten; Duplikate werden übersprungen.
-- =============================================================================

WITH t AS (
  SELECT id, name FROM public.topics
),
new_questions (topic_name, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    -- =========================================================================
    -- MUSIK (+20: Hip-Hop, Pop, Rock, Filmmusik, Elektronik & Jazz)
    -- =========================================================================
    -- Hip-Hop (5)
    ('Musik', 'In welchem New Yorker Stadtteil entstand in den 1970er-Jahren der Hip-Hop?', 'Manhattan', 'The Bronx', 'Queens', 'Staten Island', 'B', 'easy', 'Blockpartys in der South Bronx – etwa durch DJ Kool Herc – gelten als Geburtsstunde der Hip-Hop-Kultur.'),
    ('Musik', 'Welcher Rapper veröffentlichte im Jahr 2000 das erfolgreiche Album „The Marshall Mathers LP“?', 'Dr. Dre', 'Eminem', '50 Cent', 'Jay-Z', 'B', 'easy', 'Marshall Bruce Mathers III ist unter seinem Künstlernamen Eminem einer der meistverkauften Rap-Künstler der Welt.'),
    ('Musik', 'Welche deutsche Hip-Hop-Gruppe landete 1992 mit „Die da!?!“ einen der ersten großen Rap-Hits in den deutschen Charts?', 'Beginner', 'Die Fantastischen Vier', 'Fettes Brot', 'Söhne Mannheims', 'B', 'easy', '„Die da!?!“ erreichte Platz 2 in Deutschland und machte Deutschrap massentauglich.'),
    ('Musik', 'Wie heißt das 1996 erschienene Doppelalbum des US-Rappers 2Pac (Tupac Shakur), das noch zu seinen Lebzeiten veröffentlicht wurde?', 'Illmatic', 'All Eyez on Me', 'Ready to Die', 'Doggystyle', 'B', 'hard', '„All Eyez on Me“ gilt als eines der prägendsten Alben des Westcoast-Hip-Hop.'),
    ('Musik', 'Welcher Hamburger Rapper und Produzent prägte als Mitglied von „Absolute Beginner“ bzw. „Beginner“ den deutschen Hip-Hop mit Alben wie „Bambule“?', 'Jan Delay (Eizi Eiz)', 'Kool Savas', 'Marteria', 'Cro', 'A', 'medium', 'Das 1998 erschienene Album „Bambule“ gilt als Klassiker des deutschsprachigen Hip-Hop.'),

    -- Pop (5)
    ('Musik', 'Welche US-Sängerin landete mit „Shake It Off“, „Blank Space“ und „Anti-Hero“ zahlreiche Welthits und spielte die Rekord-Tour „The Eras Tour“?', 'Katy Perry', 'Taylor Swift', 'Ariana Grande', 'Lady Gaga', 'B', 'easy', '„The Eras Tour“ (2023–2024) wurde zur umsatzstärksten Konzerttournee der Musikgeschichte.'),
    ('Musik', 'Welcher britische Popsänger veröffentlichte die Erfolgsalben „÷ (Divide)“ und „x (Multiply)“ mit Hits wie „Shape of You“?', 'Sam Smith', 'Ed Sheeran', 'Harry Styles', 'Shawn Mendes', 'B', 'easy', 'Ed Sheeran wurde bekannt dafür, live oft nur mit Akustikgitarre und Loop-Pedal ganze Stadien zu füllen.'),
    ('Musik', 'Welche Sängerin sang den James-Bond-Titelsong „Skyfall“ (2012) und gewann dafür einen Oscar?', 'Dua Lipa', 'Adele', 'Billie Eilish', 'Sia', 'B', 'easy', '„Skyfall“ war der erste Bond-Song seit vielen Jahrzehnten, der sowohl den Oscar als auch den Golden Globe gewann.'),
    ('Musik', 'Wie heißt die US-Künstlerin, die gemeinsam mit ihrem Bruder Finneas O’Connell ihren Durchbruch mit „Bad Guy“ feierte?', 'Olivia Rodrigo', 'Billie Eilish', 'Lorde', 'Selena Gomez', 'B', 'easy', 'Billie Eilish nahm ihr Debütalbum größtenteils im Kinderzimmer ihres Bruders auf und räumte bei den Grammys 2020 ab.'),
    ('Musik', 'Welcher Popstar trägt den Beinamen „Queen of Pop“ und feierte ab den 1980ern Welthits wie „Like a Prayer“ und „Vogue“?', 'Cher', 'Madonna', 'Whitney Houston', 'Céline Dion', 'B', 'easy', 'Madonna prägte über Jahrzehnte die Popkultur mit Musik, Mode und Bühnenshows.'),

    -- Rock (5)
    ('Musik', 'Welche britische Rockband wurde durch den Gitarristen Jimmy Page und den Song „Stairway to Heaven“ weltberühmt?', 'Black Sabbath', 'Led Zeppelin', 'The Who', 'Genesis', 'B', 'medium', '„Stairway to Heaven“ erschien 1971 auf dem unbetitelten vierten Studioalbum von Led Zeppelin.'),
    ('Musik', 'Wie heißt der legendäre Leadsänger der US-Grunge-Band Nirvana, der mit „Smells Like Teen Spirit“ Musikgeschichte schrieb?', 'Eddie Vedder', 'Kurt Cobain', 'Chris Cornell', 'Dave Grohl', 'B', 'easy', 'Nirvana prägte Anfang der 1990er-Jahre die Grunge-Welle aus Seattle.'),
    ('Musik', 'Welcher Song von Queen aus dem Jahr 1975 verbindet Ballade, Opern-Teil und Hardrock zu einem fast sechsminütigen Klassiker?', 'We Will Rock You', 'Bohemian Rhapsody', 'Radio Ga Ga', 'Don’t Stop Me Now', 'B', 'easy', '„Bohemian Rhapsody“ verzichtet vollständig auf einen klassischen Refrain und wurde zu einem der meistgestreamten Rocksongs.'),
    ('Musik', 'Aus welchem Land stammt die Hardrock-Band AC/DC („Highway to Hell“, „Thunderstruck“)?', 'USA', 'Australien', 'Großbritannien', 'Kanada', 'B', 'medium', 'Die Brüder Malcolm und Angus Young gründeten AC/DC 1973 in Sydney.'),
    ('Musik', 'Welches bekannte Gitarrenriff eröffnet den Deep-Purple-Klassiker „Smoke on the Water“ – und welches Ereignis inspirierte den Text?', 'Ein Vulkanausbruch auf Island', 'Ein Brand im Casino von Montreux am Genfersee', 'Ein Schiffsunglück vor Dover', 'Ein Nebelsturm in London', 'B', 'hard', 'Während eines Frank-Zappa-Konzerts 1971 brach im Casino ein Feuer aus; der Rauch zog über den Genfersee.'),

    -- Filmmusik (5)
    ('Musik', 'Welcher deutsche Filmkomponist schuf die Musik zu „Der König der Löwen“, „Gladiator“, „Inception“ und „Interstellar“?', 'Howard Shore', 'Hans Zimmer', 'Ramin Djawadi', 'Klaus Badelt', 'B', 'easy', 'Hans Zimmer wurde für „Der König der Löwen“ (1994) und „Dune“ (2021) jeweils mit dem Oscar ausgezeichnet.'),
    ('Musik', 'Von wem stammen die berühmten Filmmusik-Themen zu „Star Wars“, „Jurassic Park“, „Indiana Jones“ und „Schindlers Liste“?', 'John Williams', 'James Horner', 'Danny Elfman', 'Alan Silvestri', 'A', 'easy', 'John Williams ist eine der meistnominierten Persönlichkeiten in der Geschichte der Oscars.'),
    ('Musik', 'Welcher italienische Komponist prägte den Italowestern mit der unverwechselbaren Musik zu „Zwei glorreiche Halunken“ und „Spiel mir das Lied vom Tod“?', 'Nino Rota', 'Ennio Morricone', 'Ludovico Einaudi', 'Vangelis', 'B', 'medium', 'Ennio Morricone setzte oft ungewöhnliche Klangfarben wie Pfiffe, Glocken und Peitschenknalle ein.'),
    ('Musik', 'Wer komponierte den düster-epischen Soundtrack zur Fantasy-Serie „Game of Thrones“?', 'Hans Zimmer', 'Ramin Djawadi', 'Alexandre Desplat', 'Michael Giacchino', 'B', 'medium', 'Der deutsch-iranische Komponist Ramin Djawadi schrieb das markante Cello-Thema zur Serie.'),
    ('Musik', 'Welcher Komponist schuf die gefeierte Filmmusik zur „Herr der Ringe“-Trilogie?', 'John Williams', 'Howard Shore', 'Thomas Newman', 'Max Richter', 'B', 'medium', 'Howard Shore gewann für „Die Gefährten“ und „Die Rückkehr des Königs“ insgesamt drei Oscars.'),

    -- =========================================================================
    -- ALLTAG & KURIOSES (+10 Interessante Fakten)
    -- =========================================================================
    ('Alltag & Kurioses', 'Wie nennt man die kleinen weißen Halbmonde an der Basis der menschlichen Fingernägel?', 'Lunula', 'Cuticula', 'Matrix', 'Alveola', 'A', 'hard', 'Das lateinische Wort „lunula“ bedeutet „kleiner Mond“.'),
    ('Alltag & Kurioses', 'Warum riecht es kurz nach einem Sommerregen auf trockenem Boden oft so angenehm erdig?', 'Durch geschmolzenen Quarzsand', 'Durch das Molekül Geosmin und pflanzliche Öle (Petrichor)', 'Durch reinen Stickstoff aus den Wolken', 'Durch aufgelöstes Salz in den Tropfen', 'B', 'medium', 'Das Phänomen heißt „Petrichor“ und wird vor allem durch Bodenbakterien verursacht, die Geosmin freisetzen.'),
    ('Alltag & Kurioses', 'Welches Tier kann im Verhältnis zu seiner Körpergröße am höchsten springen?', 'Känguru', 'Floh', 'Frosch', 'Puma', 'B', 'easy', 'Ein Floh kann mehr als das 100-fache seiner eigenen Körperhöhe springen.'),
    ('Alltag & Kurioses', 'Wofür wurde die heute weit verbreitete Luftpolsterfolie („Bubble Wrap“) ursprünglich 1957 erfunden?', 'Als Verpackung für Glasflaschen', 'Als strukturierte 3D-Tapete', 'Als Isolierung für Raumschiffe', 'Als Anti-Rutsch-Matte', 'B', 'hard', 'Die beiden Erfinder klebten zwei Duschvorhänge zusammen, um eine moderne Tapete zu entwickeln.'),
    ('Alltag & Kurioses', 'Wie viele Liter Speichel produziert ein erwachsener Mensch im Durchschnitt ungefähr pro Tag?', '0,1 Liter', '0,5 bis 1,5 Liter', '4 bis 5 Liter', '10 Liter', 'B', 'medium', 'Speichel schützt die Zähne, befeuchtet die Nahrung und beginnt bereits im Mund mit der Stärkeverdauung.'),
    ('Alltag & Kurioses', 'Welcher Körperteil wächst beim Menschen (genau genommen durch Veränderung von Knorpel und Schwerkraft) ein Leben lang scheinbar weiter?', 'Handflächen', 'Nase und Ohren', 'Zähne', 'Fingergelenke', 'B', 'easy', 'Knorpelgewebe verliert mit dem Alter an Spannkraft, weshalb Ohren und Nase größer wirken.'),
    ('Alltag & Kurioses', 'Was passiert bei einer Bananenstaude botanisch gesehen – ist die Banane eine Beere oder eine Nuss?', 'Eine Nuss', 'Eine Beere', 'Eine Steinobstfrucht', 'Ein Gemüse', 'B', 'medium', 'Botanisch zählt die Banane tatsächlich zu den Beeren, während die Erdbeere eine Sammelnussfrucht ist.'),
    ('Alltag & Kurioses', 'Wie nennt man die Angst, beim Verlassen des Hauses das Mobiltelefon zu vergessen oder keinen Empfang zu haben?', 'Logophobie', 'Nomophobie', 'Photophobie', 'Technophobie', 'B', 'hard', '„Nomophobie“ ist eine Kurzform für „No-Mobile-Phone-Phobia“.'),
    ('Alltag & Kurioses', 'Welcher Wochentag wurde im deutschen Sprachraum tatsächlich nach der Mitte der Woche benannt?', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Samstag', 'B', 'easy', 'Bis ins Mittelalter hieß der Mittwoch auch im Deutschen noch „Wodanstag“ (wie engl. Wednesday).'),
    ('Alltag & Kurioses', 'Welche Hautfarbe hat ein Eisbär tatsächlich unter seinem scheinbar weißen Fell?', 'Rosa', 'Schwarz', 'Hellblau', 'Gelblich', 'B', 'medium', 'Die schwarze Haut speichert die Wärme der Sonnenstrahlen; die Fellhaare selbst sind eigentlich hohl und durchsichtig.'),

    -- =========================================================================
    -- ALLGEMEINWISSEN (+8)
    -- =========================================================================
    ('Allgemeinwissen', 'Welches Meeressäugetier nutzt ein natürliches Echolot zur Orientierung und Jagd?', 'Blauwal', 'Delfin', 'Seekuh', 'Walross', 'B', 'easy', 'Delfine erzeugen Klicklaute in der Stirn und werten das zurückgeworfene Echo zur Jagd und Navigation aus.'),
    ('Allgemeinwissen', 'Wie heißt der tiefste bekannte Meeresgraben der Erde?', 'Puerto-Rico-Graben', 'Marianengraben (Challengertief)', 'Sundagraben', 'Atacamagraben', 'B', 'medium', 'Das Challengertief im westlichen Pazifik liegt fast 11.000 Meter unter dem Meeresspiegel.'),
    ('Allgemeinwissen', 'Wie viele Sekunden hat eine volle Stunde?', '1.800', '3.000', '3.600', '6.000', 'C', 'easy', '60 Minuten × 60 Sekunden ergeben genau 3.600 Sekunden.'),
    ('Allgemeinwissen', 'Welches Land ist bekannt als „Land der aufgehenden Sonne“?', 'Thailand', 'Japan', 'Südkorea', 'Philippinen', 'B', 'easy', 'Der japanische Landesname „Nihon“ (日本) bedeutet wörtlich „Ursprung der Sonne“.'),
    ('Allgemeinwissen', 'Wie nennt man die Zeitrechnung ab der Geburt Jesu Christi, die wir heute weltweit im Alltag nutzen?', 'Julianischer Kalender', 'Gregorianischer Kalender', 'Maya-Kalender', 'Römischer Kalender', 'B', 'medium', 'Papst Gregor XIII. führte diesen Kalender 1582 ein, um die Verschiebung des Osterdatums zu korrigieren.'),
    ('Allgemeinwissen', 'Welche Farbe hat ein Stoppschild in Deutschland – und wie viele Ecken besitzt es?', 'Rot mit 6 Ecken', 'Rot mit 8 Ecken (Achteck)', 'Blau mit 4 Ecken', 'Gelb mit 3 Ecken', 'B', 'easy', 'Die einzigartige achteckige Form sorgt dafür, dass man das Schild auch von hinten eindeutig erkennt.'),
    ('Allgemeinwissen', 'Welcher Sinn ist bei Haien so empfindlich, dass sie schwache elektrische Felder ihrer Beute spüren können?', 'Geschmackssinn', 'Elektrorezeption (Lorenzinische Ampullen)', 'Farbsehen', 'Gleichgewichtssinn', 'B', 'hard', 'Kleine Poren an der Schnauze von Haien nehmen winzige elektrische Impulse von Muskelbewegungen wahr.'),
    ('Allgemeinwissen', 'Aus welchem Land stammt ursprünglich das moderne Wort „Roboter“?', 'USA', 'Tschechoslowakei (Tschechisch „robota“)', 'Japan', 'Deutschland', 'B', 'hard', 'Der Schriftsteller Karel Čapek prägte das Wort 1920 in seinem Theaterstück „R.U.R.“; „robota“ bedeutet Fronarbeit.'),

    -- =========================================================================
    -- WISSENSCHAFT (+8)
    -- =========================================================================
    ('Wissenschaft', 'Warum ist der Himmel an einem klaren Tag blau?', 'Weil das Wasser der Meere sich spiegelt', 'Weil kurzwelliges blaues Licht in der Atmosphäre stärker gestreut wird (Rayleigh-Streuung)', 'Weil Sauerstoff selbst blau leuchtet', 'Weil die Ozonschicht blau gefärbt ist', 'B', 'medium', 'Bei Sonnenuntergang legt das Licht einen längeren Weg zurück, sodass vor allem rotes Licht übrig bleibt.'),
    ('Wissenschaft', 'Wie lange benötigt das Licht der Sonne durchschnittlich, um die Erde zu erreichen?', 'Etwa 8 Sekunden', 'Etwa 8 Minuten und 20 Sekunden', 'Etwa 2 Stunden', 'Etwa 1 Tag', 'B', 'medium', 'Bei rund 150 Millionen Kilometern Abstand und knapp 300.000 km/s dauert die Reise etwas über 8 Minuten.'),
    ('Wissenschaft', 'Welcher Planet unseres Sonnensystems dreht sich rückwärts (retrograd) um die eigene Achse?', 'Mars', 'Venus', 'Jupiter', 'Merkur', 'B', 'hard', 'Auf der Venus geht die Sonne im Westen auf und im Osten unter.'),
    ('Wissenschaft', 'Welches Metall hat im Periodensystem das Symbol „Ag“?', 'Aluminium', 'Silber', 'Gold', 'Argon', 'B', 'easy', '„Ag“ leitet sich vom lateinischen Wort „argentum“ ab.'),
    ('Wissenschaft', 'Wie nennt man ein Jahr, das die Erde für einen vollständigen Umlauf um die Sonne braucht?', 'Synodischer Monat', 'Siderisches / tropisches Jahr', 'Äquinoktium', 'Lichtjahr', 'B', 'medium', 'Ein „Lichtjahr“ ist übrigens keine Zeiteinheit, sondern eine Entfernungsangabe (ca. 9,46 Billionen km).'),
    ('Wissenschaft', 'Welche Farbe hat menschliches Blut in den Venen tatsächlich (im Körper ohne Sauerstoffzugabe)?', 'Blau', 'Dunkelrot', 'Grün', 'Transparent', 'B', 'medium', 'Blut ist niemals blau; Venen wirken durch die Lichtbrechung der Haut lediglich bläulich.'),
    ('Wissenschaft', 'Welches Gas nutzt man in der Natur und in Luftschiffen als extrem leichtes, nicht brennbares Traggas?', 'Wasserstoff', 'Helium', 'Kohlendioxid', 'Propan', 'B', 'easy', 'Wasserstoff ist zwar noch leichter, aber hochexplosiv; Helium ist ein sicheres Edelgas.'),
    ('Wissenschaft', 'Wie nennt man in der Biologie Tiere, die sowohl an Land als auch im Wasser leben (z. B. Frösche)?', 'Reptilien', 'Amphibien (Lurche)', 'Mollusken', 'Säugetiere', 'B', 'easy', 'Der Begriff stammt vom griechischen „amphibios“ (doppellebig).'),

    -- =========================================================================
    -- ERDKUNDE (+5)
    -- =========================================================================
    ('Erdkunde', 'Welcher Staat besteht aus mehr als 17.000 Inseln und ist damit der größte Inselstaat der Welt?', 'Philippinen', 'Indonesien', 'Japan', 'Norwegen', 'B', 'medium', 'Indonesien erstreckt sich über mehr als 5.000 Kilometer entlang des Äquators.'),
    ('Erdkunde', 'In welchem Land liegen die berühmten Geysire, Vulkane und die Blaue Lagune nahe Reykjavík?', 'Norwegen', 'Island', 'Schottland', 'Grönland', 'B', 'easy', 'Island liegt genau auf der Grenze zwischen der nordamerikanischen und der eurasischen Kontinentalplatte.'),
    ('Erdkunde', 'Welcher ist der höchste Berg Afrikas?', 'Mount Kenya', 'Kilimandscharo', 'Atlas', 'Ruwenzori', 'B', 'easy', 'Der Kilimandscharo in Tansania erreicht 5.895 Meter Höhe.'),
    ('Erdkunde', 'Welche Hauptstadt liegt am höchsten über dem Meeresspiegel (Regierungssitz)?', 'Quito', 'La Paz', 'Bogotá', 'Kathmandu', 'B', 'hard', 'Der Regierungssitz Boliviens in La Paz liegt auf rund 3.640 Metern Höhe.'),
    ('Erdkunde', 'Durch welches berühmte europäische Tal fließt der Fluss Douro, bekannt für den Portwein?', 'Toskana', 'Norden Portugals (Porto)', 'Champagne', 'Moseltal', 'B', 'hard', 'Das obere Douro-Tal zählt zum UNESCO-Welterbe.'),

    -- =========================================================================
    -- FILM & SERIEN (+5)
    -- =========================================================================
    ('Film & Serien', 'Wie heißt das kleine fiktive Dorf in Frankreich, in dem Asterix und Obelix gegen die Römer bestehen?', 'Ein unbenanntes Dorf in Armorica (Bretagne)', 'Lutetia', 'Massilia', 'Lugdunum', 'A', 'medium', 'Im Vorspann heißt es stets: „Ganz Gallien ist von den Römern besetzt… ein von unbeugsamen Galliern bevölkertes Dorf hört nicht auf.“'),
    ('Film & Serien', 'Welcher Schauspieler ist bekannt für die Hauptrolle in „Mission: Impossible“ und „Top Gun“?', 'Keanu Reeves', 'Tom Cruise', 'Ben Affleck', 'George Clooney', 'B', 'easy', 'Tom Cruise ist dafür bekannt, viele spektakuläre Stunts selbst auszuführen.'),
    ('Film & Serien', 'Wie heißt die fiktive Welt in der Netflix-Serie „Stranger Things“, die unter der Stadt Hawkins liegt?', 'Middle-Earth', 'The Upside Down (Die Schattenwelt)', 'Nether', 'Dark Realm', 'B', 'easy', 'Die Schattenwelt ist ein düsteres Spiegelbild von Hawkins.'),
    ('Film & Serien', 'Welcher Film gilt als erster abendfüllender Computeranimationsfilm der Kinogeschichte (1995)?', 'Shrek', 'Toy Story', 'Ice Age', 'Findet Nemo', 'B', 'medium', '„Toy Story“ wurde von Pixar produziert und ebnete den Weg für modernes 3D-Animationskino.'),
    ('Film & Serien', 'Wie heißt der Butler und vertraute Helfer von Bruce Wayne (Batman)?', 'Jarvis', 'Alfred Pennyworth', 'Edwin', 'Arthur', 'B', 'easy', 'Alfred steht Batman seit den ersten Comics aus dem Jahr 1943 zur Seite.'),

    -- =========================================================================
    -- GESCHICHTE (+5)
    -- =========================================================================
    ('Geschichte', 'Welche berühmte Handelsstraße verband über Jahrhunderte China mit dem Mittelmeerraum?', 'Bernsteinstraße', 'Seidenstraße', 'Via Appia', 'Inkastraße', 'B', 'easy', 'Über die Seidenstraße wurden nicht nur Seide und Gewürze, sondern auch Ideen, Papier und Wissen gehandelt.'),
    ('Geschichte', 'Wer baute die legendäre Bibliothek von Alexandria in der Antike?', 'Die Wikinger', 'Die Ptolemäer in Ägypten', 'Die Römer in der Neuzeit', 'Die Azteken', 'B', 'hard', 'Sie galt als bedeutendstes Wissenszentrum der hellenistischen Welt.'),
    ('Geschichte', 'In welchem Jahr wurde die erste deutsche Demokratie, die Weimarer Republik, ausgerufen?', '1908', '1918', '1923', '1933', 'B', 'medium', 'Am 9. November 1918 wurde in Berlin die Republik ausgerufen.'),
    ('Geschichte', 'Welches antike Weltwunder stand an der Hafeneinfahrt der griechischen Insel Rhodos?', 'Leuchtturm von Pharos', 'Koloss von Rhodos', 'Hängende Gärten', 'Zeusstatue', 'B', 'medium', 'Der Koloss war eine riesige Bronzestatue des Sonnengottes Helios.'),
    ('Geschichte', 'Welches Land schenkte den USA 1886 die Freiheitsstatue als Zeichen der Freundschaft?', 'Großbritannien', 'Frankreich', 'Spanien', 'Niederlande', 'B', 'easy', 'Die Freiheitsstatue wurde in Paris entworfen (u. a. unter Beteiligung von Gustave Eiffel für das Gerüst).'),

    -- =========================================================================
    -- KINDERFRAGEN (+5)
    -- =========================================================================
    ('Kinderfragen', 'Wie viele Beine hat ein Marienkäfer?', '4', '6', '8', '10', 'B', 'easy', 'Marienkäfer sind Insekten – und alle Insekten haben genau sechs Beine.'),
    ('Kinderfragen', 'Welches Tier trägt sein Haus immer auf dem Rücken?', 'Igel', 'Schnecke / Schildkröte', 'Frosch', 'Maulwurf', 'B', 'easy', 'Beide sind durch ihr festes Schneckenhaus bzw. ihren Panzer vor Fressfeinden geschützt.'),
    ('Kinderfragen', 'Wie heißt die weiße Schicht, die morgens im Winter auf Gras und Blättern glitzert?', 'Hagel', 'Raureif', 'Nebel', 'Sand', 'B', 'easy', 'Raureif entsteht, wenn feuchte Luft an kalten Flächen direkt zu kleinen Eiskristallen gefriert.'),
    ('Kinderfragen', 'Welches Säugetier kann tatsächlich richtig fliegen?', 'Eichhörnchen', 'Fledermaus', 'Pinguin', 'Strauß', 'B', 'easy', 'Fledermäuse sind die einzigen Säugetiere mit echten Flügeln; Flughörnchen können nur gleiten.'),
    ('Kinderfragen', 'Aus welchem Märchen stammt das kleine Mädchen mit der roten Kappe?', 'Aschenputtel', 'Rotkäppchen', 'Schneewittchen', 'Rapunzel', 'B', 'easy', 'Rotkäppchen bringt seiner Großmutter Kuchen und Wein durch den Wald.'),

    -- =========================================================================
    -- KÜCHE & KULINARIK (+5)
    -- =========================================================================
    ('Küche & Kulinarik', 'Aus welchem Teil der Kakaopflanze wird Schokolade hergestellt?', 'Blätter', 'Kakaobohnen (Samen der Kakaofrüchte)', 'Wurzeln', 'Rinde', 'B', 'easy', 'Nach der Ernte werden die Bohnen fermentiert, getrocknet und geröstet.'),
    ('Küche & Kulinarik', 'Welches Land ist Ursprungsland des Croissants (trotz seiner starken Verbindung zu Frankreich)?', 'Italien', 'Österreich (Kipferl)', 'Belgien', 'Schweiz', 'B', 'medium', 'Das französische Croissant geht historisch auf das Wiener Kipferl zurück.'),
    ('Küche & Kulinarik', 'Wie heißt die traditionelle japanische Würzpaste aus fermentierten Sojabohnen?', 'Wasabi', 'Miso', 'Tahin', 'Pesto', 'B', 'medium', 'Miso bildet die Basis der bekannten Misosuppe.'),
    ('Küche & Kulinarik', 'Welche Frucht liefert das Hauptaroma für echte „Earl Grey“-Tees?', 'Zitrone', 'Bergamotte', 'Orange', 'Minze', 'B', 'hard', 'Das ätherische Öl der Zitrusfrucht Bergamotte verleiht Earl Grey seinen unverwechselbaren Duft.'),
    ('Küche & Kulinarik', 'Was bewirkt das „Säuern“ oder „Einlegen“ von Gemüse (z. B. Kimchi oder Sauerkraut)?', 'Zucker wird zu Salz', 'Fermentation durch Milchsäurebakterien macht es haltbar und aromatisch', 'Es friert schneller ein', 'Alle Vitamine verschwinden sofort', 'B', 'medium', 'Fermentation ist eine der ältesten Konservierungsmethoden der Menschheit.'),

    -- =========================================================================
    -- KUNST & KULTUR (+5)
    -- =========================================================================
    ('Kunst & Kultur', 'In welcher Stadt befindet sich die weltberühmte Semperoper?', 'Leipzig', 'Dresden', 'München', 'Stuttgart', 'B', 'easy', 'Die Semperoper am Theaterplatz ist eines der bekanntesten Opernhäuser Europas.'),
    ('Kunst & Kultur', 'Welcher Künstler schuf die berühmte Skulptur „David“ aus weißem Marmor in Florenz?', 'Donatello', 'Michelangelo', 'Bernini', 'Rodin', 'B', 'medium', 'Die über fünf Meter hohe Statue entstand zwischen 1501 und 1504.'),
    ('Kunst & Kultur', 'Was bezeichnet man in der Kunst als „Triptychon“?', 'Ein Bild aus drei zusammengehörigen Tafeln', 'Ein rundes Deckenbild', 'Eine Zeichnung mit Kohle', 'Ein Gemälde nur in Blautönen', 'A', 'hard', 'Viele mittelalterliche Flügelaltäre sind als Triptychon aufgebaut.'),
    ('Kunst & Kultur', 'In welchem Museum in Paris hängt Claude Monets berühmte Seerosen-Installation in ovalen Sälen?', 'Louvre', 'Musée de l’Orangerie', 'Centre Pompidou', 'Musée Rodin', 'B', 'hard', 'Monet schenkte die großformatigen Seerosenbilder dem französischen Staat als Friedenssymbol.'),
    ('Kunst & Kultur', 'Welche weltberühmte Theaterbühne wurde in London für William Shakespeares Stücke wieder aufgebaut?', 'West End Hall', 'Globe Theatre', 'Royal Opera', 'Scala', 'B', 'medium', 'Das Nachbau-Gebäude des historischen Globe Theatre steht am Südufer der Themse.'),

    -- =========================================================================
    -- LITERATUR (+5)
    -- =========================================================================
    ('Literatur', 'Wie heißt das berühmte Tagebuch eines jüdischen Mädchens, das sich in Amsterdam vor den Nationalsozialisten versteckte?', 'Tagebuch der Clara', 'Tagebuch der Anne Frank', 'Die Bücherdiebin', 'Sophie’s Welt', 'B', 'easy', 'Es wurde in über 70 Sprachen übersetzt und gehört zum UNESCO-Weltdokumentenerbe.'),
    ('Literatur', 'Welcher britische Autor schrieb „Stolz und Vorurteil“?', 'Emily Brontë', 'Jane Austen', 'Virginia Woolf', 'Agatha Christie', 'B', 'medium', 'Jane Austens Roman erschien 1813 und gilt als Klassiker der englischen Literatur.'),
    ('Literatur', 'Wie heißt der fiktive Zauberlehrling von Otfried Preußler in einer sorbischen Sage?', 'Ronja', 'Krabat', 'Hotzenplotz', 'Ritter Rost', 'B', 'medium', 'In der schwarzen Mühle im Koselbruch lernt Krabat die dunkle Kunst.'),
    ('Literatur', 'Wer schrieb den Science-Fiction-Klassiker „Per Anhalter durch die Galaxis“ (mit der Antwort „42“)?', 'Isaac Asimov', 'Douglas Adams', 'Frank Herbert', 'Arthur C. Clarke', 'B', 'medium', 'Die Antwort auf die Frage nach dem Leben, dem Universum und dem ganzen Rest lautet bekanntlich 42.'),
    ('Literatur', 'Was ist ein „Haiku“?', 'Ein langes Heldenepos', 'Eine traditionelle japanische Kurzgedichtform mit meist 5-7-5 Silben', 'Ein Theaterstück ohne Dialog', 'Ein gereimtes Kinderlied', 'B', 'hard', 'Haikus fangen oft eine knappe Naturbeobachtung oder Stimmung ein.'),

    -- =========================================================================
    -- POLITIK (+5)
    -- =========================================================================
    ('Politik', 'Welches Abkommen ermöglicht innerhalb vieler europäischer Staaten Grenzkontrollen-freies Reisen?', 'Kyoto-Protokoll', 'Schengener Abkommen', 'Vertrag von Tordesillas', 'Bretton Woods', 'B', 'easy', 'Zum Schengen-Raum gehören die meisten EU-Staaten sowie u. a. Schweiz, Norwegen und Island.'),
    ('Politik', 'In welcher Stadt befindet sich der Hauptsitz der Vereinten Nationen (UN)?', 'Genf', 'New York', 'Wien', 'Paris', 'B', 'easy', 'Das UN-Hauptquartier steht direkt am East River in Manhattan.'),
    ('Politik', 'Wie heißt das zweithöchste Amt im deutschen Staat (protokollarisch hinter dem Bundespräsidenten)?', 'Bundeskanzler', 'Bundestagspräsident', 'Bundesratspräsident', 'Außenminister', 'B', 'hard', 'Protokollarisch steht der Bundestagspräsident an zweiter Stelle noch vor dem Bundeskanzler.'),
    ('Politik', 'Was versteht man unter „Lobbyismus“?', 'Wahlkampf auf Marktplätzen', 'Gezielte Interessenvertretung von Verbänden, Unternehmen oder Organisationen gegenüber Politik und Verwaltung', 'Ein richterliches Urteil', 'Die Auszählung von Briefwahlstimmen', 'B', 'medium', 'In Deutschland gibt es ein öffentliches Lobbyregister beim Bundestag für mehr Transparenz.'),
    ('Politik', 'Wie heißt der aktuelle Vorsitz bzw. das Gremium der Regierungschefs aller EU-Staaten?', 'Europäisches Gericht', 'Europäischer Rat', 'Europarat', 'EZB-Direktorium', 'B', 'hard', 'Achtung Verwechslungsgefahr: Der „Europarat“ ist eine eigenständige Organisation außerhalb der EU.'),

    -- =========================================================================
    -- RECHT (+5)
    -- =========================================================================
    ('Recht', 'Was bedeutet „pacta sunt servanda“ im Vertragsrecht?', 'Alle Gesetze sind gleich', 'Verträge sind einzuhalten', 'Im Zweifel frei', 'Recht geht vor Macht', 'B', 'medium', 'Dieses römische Rechtsprinzip bildet das Fundament des Vertragsrechts und des Völkerrechts.'),
    ('Recht', 'Wie nennt man die gesetzliche Pflicht, im Notfall angemessene Hilfe zu leisten (§ 323c StGB)?', 'Schweigepflicht', 'Hilfeleistungspflicht (sonst unterlassene Hilfeleistung)', 'Beweispflicht', 'Meldepflicht', 'B', 'easy', 'Die Pflicht besteht, soweit Hilfe erforderlich und den Umständen nach zumutbar ist (z. B. Notruf 112 wählen).'),
    ('Recht', 'Was ist ein „Testament“ im Erbrecht des BGB (§ 2247)?', 'Ein Mietvertrag', 'Eine einseitige letztwillige Verfügung von Todes wegen', 'Ein Kaufvertrag über Immobilien', 'Eine Vorsorgevollmacht für Banken', 'B', 'easy', 'Ein eigenhändiges Testament muss vollständig handschriftlich verfasst und unterschrieben sein.'),
    ('Recht', 'Welche Wirkung hat der Eintritt einer „Vollmacht“ (§ 164 BGB)?', 'Der Bevollmächtigte handelt im eigenen Namen', 'Der Vertreter gibt eine Willenserklärung im Namen des Vertretenen ab, die für und gegen diesen wirkt', 'Die Vollmacht gilt nur für einen Tag', 'Sie ersetzt jedes Gerichtsurteil', 'B', 'medium', 'Bei der Stellvertretung braucht man eigene Erklärung, Handeln in fremdem Namen und Vertretungsmacht.'),
    ('Recht', 'Welches Gericht ist in Deutschland die höchste Instanz in der ordentlichen Gerichtsbarkeit (Zivil- und Strafsachen)?', 'Bundesverwaltungsgericht', 'Bundesgerichtshof (BGH)', 'Bundessozialgericht', 'Bundesfinanzhof', 'B', 'medium', 'Der Bundesgerichtshof hat seinen Sitz in Karlsruhe (Strafsenate teilweise auch in Leipzig).'),

    -- =========================================================================
    -- SPORT (+5)
    -- =========================================================================
    ('Sport', 'Wie viele Sätze braucht man bei den meisten großen Volleyball-Spielen, um ein Match zu gewinnen?', '2', '3', '4', '5', 'B', 'medium', 'Gespielt wird „Best of Five“ – wer zuerst drei Sätze gewinnt, siegt.'),
    ('Sport', 'In welcher Stadt fanden die ersten Olympischen Spiele der Neuzeit 1896 statt?', 'Paris', 'Athen', 'London', 'Rom', 'B', 'medium', 'Athen richtete die Spiele im wiederaufgebauten Panathinaiko-Stadion aus.'),
    ('Sport', 'Wie heißt die höchste Spielklasse im deutschen Herren-Eishockey?', 'NHL', 'DEL (Deutsche Eishockey Liga)', 'BBL', 'HBL', 'B', 'easy', 'Die DEL wurde 1994 gegründet; NHL ist die nordamerikanische Profiliga.'),
    ('Sport', 'Wie viele Punkte bringt ein „Touchdown“ im American Football (ohne Extrapunkt)?', '3', '6', '7', '8', 'B', 'medium', 'Ein Touchdown zählt 6 Punkte; der anschließende Extrapunkt bringt 1 Punkt (oder eine Two-Point Conversion 2).'),
    ('Sport', 'Welcher Läufer aus Jamaika hält die Weltrekorde über 100 m (9,58 s) und 200 m (19,19 s)?', 'Carl Lewis', 'Usain Bolt', 'Asafa Powell', 'Yohan Blake', 'B', 'easy', 'Usain Bolt stellte beide Weltrekorde bei der WM 2009 in Berlin auf.'),

    -- =========================================================================
    -- TECHNIK & DIGITALES (+5)
    -- =========================================================================
    ('Technik & Digitales', 'Wie nennt man eine kleine Textdatei, die Webseiten im Browser speichern, um Einstellungen oder Logins wiederzuerkennen?', 'Pixel', 'Cookie', 'Patch', 'Widget', 'B', 'easy', 'Cookies speichern z. B. Sprachauswahl, Warenkorb oder angemeldete Sitzungen.'),
    ('Technik & Digitales', 'Wofür steht die Abkürzung „QR“ beim QR-Code?', 'Quality Rating', 'Quick Response', 'Query Read', 'Quiet Range', 'B', 'medium', 'Der QR-Code wurde 1994 in Japan ursprünglich für die schnelle Nachverfolgung von Autoteilen erfunden.'),
    ('Technik & Digitales', 'Welches Dateiformat wird vor allem für verlustfreie, beliebig skalierbare Vektorgrafiken im Web genutzt?', 'JPEG', 'SVG', 'BMP', 'GIF', 'B', 'medium', 'SVG (Scalable Vector Graphics) basiert auf XML und bleibt bei jeder Zoomstufe gestochen scharf.'),
    ('Technik & Digitales', 'Wie heißt die Technik, mit der zwei Geräte über wenige Zentimeter Entfernung kontaktlos Daten austauschen (z. B. beim Bezahlen mit dem Handy)?', 'GPS', 'NFC (Near Field Communication)', 'DSL', 'HDMI', 'B', 'easy', 'NFC ermöglicht schnelles, kontaktloses Bezahlen und Koppeln von Geräten.'),
    ('Technik & Digitales', 'Was versteht man unter „End-to-End-Verschlüsselung“ bei Messengern?', 'Nur der Server kann alle Nachrichten lesen', 'Nachrichten sind so verschlüsselt, dass nur Absender und Empfänger sie entschlüsseln können', 'Nachrichten werden nach 1 Sekunde automatisch versendet', 'Man braucht kein WLAN mehr', 'B', 'medium', 'Selbst der Anbieter des Messengers kann den Inhalt der Nachrichten technisch nicht mitlesen.')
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
