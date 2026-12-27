-- =============================================================================
-- MIGRATION: +100 neue, eigenständig formulierte Quizfragen (Quizshow-Stil)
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
    ('Allgemeinwissen', 'Welcher Vogel kann als einziger rückwärts fliegen?', 'Eisvogel', 'Kolibri', 'Schwalbe', 'Specht', 'B', 'easy', 'Kolibris schlagen ihre Flügel in einer Achter-Bewegung und können dadurch auf der Stelle schweben sowie rückwärts fliegen.'),
    ('Allgemeinwissen', 'Welche Farbe hat ein normaler Smaragd?', 'Rot', 'Blau', 'Grün', 'Gelb', 'C', 'easy', 'Der Smaragd ist eine grüne Varietät des Minerals Beryll; Rubine sind rot und Saphire meist blau.'),
    ('Allgemeinwissen', 'Wie nennt man eine Gruppe von Löwen?', 'Herde', 'Rudel', 'Schwarm', 'Rotte', 'B', 'easy', 'Löwen leben als einzige Großkatzen in dauerhaften Sozialverbänden, die man Rudel nennt.'),
    ('Allgemeinwissen', 'Aus welchem Material besteht ein klassischer Bleistiftkern tatsächlich?', 'Blei', 'Graphit', 'Kohlefaser', 'Zink', 'B', 'easy', 'Trotz des Namens enthält ein Bleistift heute kein Blei, sondern ein Gemisch aus Graphit und Ton.'),
    ('Allgemeinwissen', 'Wie viele Zähne hat ein erwachsener Mensch mit allen vier Weisheitszähnen?', '28', '30', '32', '34', 'C', 'easy', 'Das vollständige bleibende Gebiss besteht aus 32 Zähnen (inklusive der vier Weisheitszähne).'),
    ('Allgemeinwissen', 'Welches griechische Wort steht am Anfang des Begriffs „Demokratie“ und bedeutet „Volk“?', 'Kratos', 'Demos', 'Polis', 'Nomos', 'B', 'medium', 'Demokratie setzt sich aus „demos“ (Volk) und „kratos“ (Herrschaft/Macht) zusammen.'),
    ('Allgemeinwissen', 'Was bezeichnet man in der Kunst als „Aquarell“?', 'Ein Ölgemälde auf Holz', 'Ein Gemälde mit wasserlöslichen, lasierenden Farben', 'Eine Bleistiftskizze', 'Eine Skulptur aus Ton', 'B', 'medium', 'Beim Aquarell werden transparente Wasserfarben auf speziellem, saugfähigem Papier aufgetragen.'),
    ('Allgemeinwissen', 'Wie nennt man den kürzesten Tag des Jahres auf der Nordhalbkugel?', 'Tagundnachtgleiche', 'Wintersonnenwende', 'Sommersonnenwende', 'Perihel', 'B', 'medium', 'Die Wintersonnenwende fällt meist auf den 21. Dezember und markiert den astronomischen Winterbeginn.'),

    -- =========================================================================
    -- ALLTAG & KURIOSES (+8)
    -- =========================================================================
    ('Alltag & Kurioses', 'Warum haben viele Kugelschreiberkappen oben ein kleines Loch?', 'Zum schnelleren Trocknen der Tinte', 'Um bei versehentlichem Verschlucken eine Erstickungsgefahr zu verringern', 'Zum Aufhängen an Haken', 'Um Druck beim Fliegen abzubauen', 'B', 'medium', 'Das Luftloch in der Kappe entspricht einer Sicherheitsnorm, damit im Notfall noch Luft durch die Luftröhre strömen kann.'),
    ('Alltag & Kurioses', 'Welche Taste befindet sich auf einer deutschen QWERTZ-Tastatur direkt zwischen „T“ und „U“?', 'Y', 'Z', 'R', 'I', 'B', 'easy', 'Im deutschsprachigen Raum ist das Z oben neben dem T platziert, anders als auf englischen QWERTY-Tastaturen.'),
    ('Alltag & Kurioses', 'Wie nennt man die Angst vor der Zahl 13?', 'Triskaidekaphobie', 'Numerophobie', 'Hexadezimalphobie', 'Akrophobie', 'A', 'hard', 'Wegen dieser weitverbreiteten abergläubischen Scheu fehlt in manchen Hotels oder Flugzeugen die Nummer 13.'),
    ('Alltag & Kurioses', 'Welches Tier hat einen blauen Farbton in seinem Blut aufgrund von Kupfer?', 'Hund', 'Tintenfisch', 'Pferd', 'Adler', 'B', 'medium', 'Statt eisenhaltigem Hämoglobin nutzen Tintenfische und viele Krebse kupferhaltiges Hämocyanin zum Sauerstofftransport.'),
    ('Alltag & Kurioses', 'Wie viele Streifen hat die Flagge der USA insgesamt?', '11', '12', '13', '15', 'C', 'medium', 'Die 13 roten und weißen Streifen stehen für die ursprünglichen 13 Gründerkolonien; die 50 Sterne für die Bundesstaaten.'),
    ('Alltag & Kurioses', 'Welche Form hat ein klassisches deutsches Vorfahrt-achten-Schild?', 'Achteck', 'Kreis', 'Auf der Spitze stehendes Dreieck', 'Raute', 'C', 'easy', 'Das Zeichen „Vorfahrt gewähren“ (Zeichen 205) ist ein weißes Dreieck mit rotem Rand, das auf der Spitze steht.'),
    ('Alltag & Kurioses', 'Welches Geräusch macht man beim traditionellen „Prosten“ – und warum hielt man früher die Gläser aneinander?', 'Zum Wärmen des Getränks', 'Als Zeichen des Vertrauens und früher angeblich, um böse Geister zu vertreiben', 'Zur Prüfung der Glasdicke', 'Um Kohlensäure zu lösen', 'B', 'easy', 'Beim kräftigen Anstoßen schwappte sogar manchmal etwas ins andere Glas, was Vertrauen signalisierte.'),
    ('Alltag & Kurioses', 'Wie nennt man das Phänomen, wenn man glaubt, eine gerade erlebte Situation schon einmal exakt so erlebt zu haben?', 'Fata Morgana', 'Déjà-vu', 'Placebo-Effekt', 'Tinnitus', 'B', 'easy', '„Déjà-vu“ ist Französisch und bedeutet wörtlich „schon gesehen“.'),

    -- =========================================================================
    -- ERDKUNDE (+7)
    -- =========================================================================
    ('Erdkunde', 'Welches Land ist flächenmäßig das größte Land der Welt?', 'Kanada', 'China', 'Russland', 'USA', 'C', 'easy', 'Russland umfasst rund 17,1 Millionen Quadratkilometer und erstreckt sich über Europa und Asien.'),
    ('Erdkunde', 'Wie heißt die Hauptstadt von Portugal?', 'Porto', 'Lissabon', 'Faro', 'Coimbra', 'B', 'easy', 'Lissabon liegt an der Mündung des Flusses Tejo in den Atlantik.'),
    ('Erdkunde', 'Auf welchem Kontinent befindet sich die Sahara?', 'Asien', 'Afrika', 'Australien', 'Südamerika', 'B', 'easy', 'Die Sahara erstreckt sich über große Teile Nordafrikas vom Atlantik bis zum Roten Meer.'),
    ('Erdkunde', 'Welcher Staat liegt komplett innerhalb der Stadtgrenzen von Rom?', 'San Marino', 'Monaco', 'Vatikanstadt', 'Andorra', 'C', 'easy', 'Die Vatikanstadt ist mit rund 0,44 km² der kleinste unabhängige Staat der Welt.'),
    ('Erdkunde', 'Wie heißt die Hauptstadt von Norwegen?', 'Stockholm', 'Helsinki', 'Oslo', 'Kopenhagen', 'C', 'easy', 'Oslo liegt am inneren Ende des Oslofjords im Süden Norwegens.'),
    ('Erdkunde', 'Welcher Gebirgszug verläuft entlang der Westküste Südamerikas?', 'Rocky Mountains', 'Anden', 'Himalaya', 'Apennin', 'B', 'medium', 'Die Anden sind mit rund 7.000 km Länge die längste kontinentale Gebirgskette der Erde.'),
    ('Erdkunde', 'Welches Meer grenzt direkt an Jordanien und Israel und ist für seinen extrem hohen Salzgehalt bekannt?', 'Rotes Meer', 'Totes Meer', 'Schwarzes Meer', 'Kaspisches Meer', 'B', 'easy', 'Das Tote Meer ist eigentlich ein abflussloser Salzsee mit einem Salzgehalt von rund 30 Prozent.'),

    -- =========================================================================
    -- FILM & SERIEN (+7)
    -- =========================================================================
    ('Film & Serien', 'Wie heißt die fiktive Schule für Hexerei und Zauberei bei Harry Potter?', 'Beauxbatons', 'Hogwarts', 'Durmstrang', 'Ilvermorny', 'B', 'easy', 'Hogwarts liegt versteckt in den schottischen Highlands und hat vier Häuser.'),
    ('Film & Serien', 'In welchem Film sagt Forrest Gump den berühmten Satz mit der Pralinenschachtel?', 'Cast Away', 'Forrest Gump', 'Green Mile', 'Rain Man', 'B', 'easy', 'Tom Hanks gewann 1995 für seine Rolle in „Forrest Gump“ den Oscar als bester Hauptdarsteller.'),
    ('Film & Serien', 'Welcher fiktive Archäologe trägt Hut, Peitsche und fürchtet sich vor Schlangen?', 'James Bond', 'Indiana Jones', 'Jack Sparrow', 'Nathan Drake', 'B', 'easy', 'Harrison Ford spielte Indiana Jones ab 1981 in „Jäger des verlorenen Schatzes“.'),
    ('Film & Serien', 'Wie heißt der grüne Jedi-Meister aus „Star Wars“, der Sätze oft umstellt?', 'Obi-Wan Kenobi', 'Yoda', 'Mace Windu', 'Qui-Gon Jinn', 'B', 'easy', 'Yoda war über 800 Jahre alt und bildete zahlreiche Jedi-Ritter aus.'),
    ('Film & Serien', 'Welche TV-Serie handelt von einem Chemielehrer namens Walter White?', 'Ozark', 'Better Call Saul', 'Breaking Bad', 'Dexter', 'C', 'easy', '„Breaking Bad“ lief von 2008 bis 2013 über fünf Staffeln und spielt in Albuquerque.'),
    ('Film & Serien', 'Wer führte Regie bei den drei „Herr der Ringe“-Kinofilmen?', 'Ridley Scott', 'Peter Jackson', 'George Lucas', 'James Cameron', 'B', 'medium', 'Der neuseeländische Regisseur Peter Jackson drehte alle drei Teile am Stück in Neuseeland.'),
    ('Film & Serien', 'Wie heißt der Clown-Fisch, der in Pixars „Findet Nemo“ seinen Sohn sucht?', 'Dorie', 'Marlin', 'Nemo', 'Gill', 'B', 'medium', 'Marlin reist quer durch den Ozean bis nach Sydney, um Nemo zurückzubringen.'),

    -- =========================================================================
    -- GESCHICHTE (+7)
    -- =========================================================================
    ('Geschichte', 'In welchem Land wurden die Pyramiden von Gizeh errichtet?', 'Griechenland', 'Ägypten', 'Mesopotamien', 'Indien', 'B', 'easy', 'Die Cheops-Pyramide entstand vor rund 4.500 Jahren und ist das älteste der sieben Weltwunder der Antike.'),
    ('Geschichte', 'Welcher Seefahrer erreichte 1492 im Auftrag der spanischen Krone Amerika?', 'Vasco da Gama', 'Christoph Kolumbus', 'Ferdinand Magellan', 'James Cook', 'B', 'easy', 'Kolumbus suchte eigentlich einen westlichen Seeweg nach Indien und landete in der Karibik.'),
    ('Geschichte', 'Wie hieß der legendäre König der Franken, der im Jahr 800 zum Kaiser gekrönt wurde?', 'Karl der Große', 'Otto I.', 'Heinrich IV.', 'Friedrich Barbarossa', 'A', 'medium', 'Papst Leo III. krönte Karl den Großen an Weihnachten des Jahres 800 in Rom.'),
    ('Geschichte', 'Welches Schiff sank auf seiner Jungfernfahrt im April 1912 nach einer Kollision mit einem Eisberg?', 'Lusitania', 'Titanic', 'Bismarck', 'Britannic', 'B', 'easy', 'Die RMS Titanic war auf dem Weg von Southampton nach New York.'),
    ('Geschichte', 'Wie nannte man das erste große westdeutsche Bundeskanzler-Amt unter Konrad Adenauer in welcher Stadt?', 'Frankfurt am Main', 'Bonn', 'Köln', 'Weimar', 'B', 'easy', 'Bonn war von 1949 bis 1990 provisorische Hauptstadt der Bundesrepublik Deutschland.'),
    ('Geschichte', 'Welches Jahr gilt als das Ende des Zweiten Weltkriegs in Europa?', '1943', '1944', '1945', '1946', 'C', 'easy', 'Mit der bedingungslosen Kapitulation der Wehrmacht endete der Krieg in Europa am 8. Mai 1945.'),
    ('Geschichte', 'Welche berühmte Stadt wurde im Jahr 79 n. Chr. durch einen Ausbruch des Vesuvs verschüttet?', 'Athen', 'Pompeji', 'Karthago', 'Alexandria', 'B', 'medium', 'Durch die Ascheschicht blieben Straßen, Häuser und Alltagsgegenstände in Pompeji erstaunlich gut erhalten.'),

    -- =========================================================================
    -- KINDERFRAGEN (+7)
    -- =========================================================================
    ('Kinderfragen', 'Welches Tier hat einen langen Rüssel und sehr große Ohren?', 'Flusspferd', 'Elefant', 'Büffel', 'Känguru', 'B', 'easy', 'Elefanten nutzen ihren Rüssel zum Greifen, Riechen, Trinken und sogar zum Winken.'),
    ('Kinderfragen', 'Welche Jahreszeit folgt direkt nach dem Frühling?', 'Winter', 'Herbst', 'Sommer', 'Regenzeit', 'C', 'easy', 'Die vier Jahreszeiten folgen in der Reihenfolge Frühling, Sommer, Herbst, Winter.'),
    ('Kinderfragen', 'Welcher Vogel kann nicht fliegen, aber sehr schnell schwimmen und lebt oft im Eis?', 'Ente', 'Pinguin', 'Taube', 'Adler', 'B', 'easy', 'Pinguine sind Vögel, nutzen ihre Flügel unter Wasser aber wie Flossen.'),
    ('Kinderfragen', 'Wie heißt das rote Fahrzeug, das Menschen hilft, wenn es brennt?', 'Krankenwagen', 'Feuerwehrauto', 'Polizeiauto', 'Müllauto', 'B', 'easy', 'Die Feuerwehr erreicht man in ganz Europa über die Notrufnummer 112.'),
    ('Kinderfragen', 'Wie viele Tage hat eine ganze Woche?', '5', '6', '7', '8', 'C', 'easy', 'Montag bis Sonntag ergeben zusammen genau sieben Tage.'),
    ('Kinderfragen', 'Welches Tier ist das schnellste Landtier der Welt?', 'Löwe', 'Gepard', 'Hund', 'Pferd', 'B', 'easy', 'Ein Gepard kann im Sprint kurzzeitig über 100 km/h schnell laufen.'),
    ('Kinderfragen', 'Woraus entsteht ein Schmetterling?', 'Aus einer Biene', 'Aus einer Raupe', 'Aus einem Frosch', 'Aus einem Käfer', 'B', 'easy', 'Die Raupe verpuppt sich in einem Kokon und schlüpft später als bunter Schmetterling.'),

    -- =========================================================================
    -- KÜCHE & KULINARIK (+7)
    -- =========================================================================
    ('Küche & Kulinarik', 'Aus welcher Pflanze wird Zucker in Europa überwiegend gewonnen?', 'Zuckermais', 'Zuckerrübe', 'Kartoffel', 'Weizen', 'B', 'easy', 'Während in tropischen Ländern Zuckerrohr dominiert, stammt Haushaltszucker in Europa meist aus Zuckerrüben.'),
    ('Küche & Kulinarik', 'Welches Land ist berühmt für Sushi, Ramen und Matcha-Tee?', 'China', 'Japan', 'Vietnam', 'Indien', 'B', 'easy', 'Matcha ist fein gemahlener grüner Tee aus der japanischen Teekultur.'),
    ('Küche & Kulinarik', 'Welche Zutat macht Brotteig mit Sauerteig charakteristisch leicht säuerlich?', 'Backpulver', 'Milchsäure- und Essigsäurebakterien', 'Gelatine', 'Speisestärke', 'B', 'medium', 'Im Sauerteig arbeiten wilde Hefen und Milchsäurebakterien zusammen für Aroma und Bekömmlichkeit.'),
    ('Küche & Kulinarik', 'Welcher italienische Dessert-Klassiker heißt wörtlich übersetzt „Zieh mich hoch“?', 'Panna Cotta', 'Tiramisu', 'Gelato', 'Cannolo', 'B', 'medium', 'Wegen Kaffee und Zucker trägt Tiramisu diesen schwungvollen Namen.'),
    ('Küche & Kulinarik', 'Wie heißt das spanische Nationalgericht mit Reis und Safran aus der großen Pfanne?', 'Tortilla', 'Paella', 'Gazpacho', 'Tapas', 'B', 'easy', 'Die klassische Paella stammt aus der Region Valencia.'),
    ('Küche & Kulinarik', 'Welche Nuss steckt typischerweise in klassischem Marzipan?', 'Haselnuss', 'Mandel', 'Walnuss', 'Pistazie', 'B', 'easy', 'Echtes Marzipan wird aus fein gemahlenen Mandeln und Zucker hergestellt.'),
    ('Küche & Kulinarik', 'Womit wird eine klassische „Crème brûlée“ kurz vor dem Servieren karamellisiert?', 'Mit Puderzucker im Kühlschrank', 'Mit einer Zuckerschicht und einem Flambierbrenner', 'Mit Honig und Zimt', 'Mit Schokoladenglasur', 'B', 'easy', 'Beim Brennen entsteht die typische knusprige Karamellkruste.'),

    -- =========================================================================
    -- LITERATUR (+7)
    -- =========================================================================
    ('Literatur', 'Wer schrieb den Jugendbuch-Klassiker „Emil und die Detektive“?', 'Astrid Lindgren', 'Erich Kästner', 'Otfried Preußler', 'Paul Maar', 'B', 'easy', 'Erich Kästners Buch erschien 1929 und spielt größtenteils in Berlin.'),
    ('Literatur', 'Wie heißt der Autor der Krimis um den schwäbischen Kommissar oder wen erfand Agatha Christie für „Mord im Orient-Express“?', 'Sherlock Holmes', 'Hercule Poirot', 'Miss Marple', 'Inspector Barnaby', 'B', 'easy', 'Der belgische Meisterdetektiv Hercule Poirot klärt den Fall im eingeschneiten Zug auf.'),
    ('Literatur', 'Welcher deutsche Dichter verfasste das Schauspiel „Wilhelm Tell“?', 'Johann Wolfgang von Goethe', 'Friedrich Schiller', 'Gotthold Ephraim Lessing', 'Heinrich von Kleist', 'B', 'medium', 'Schillers Drama „Wilhelm Tell“ wurde 1804 in Weimar uraufgeführt.'),
    ('Literatur', 'Wie heißt das kleine Mädchen in „Alice im Wunderland“?', 'Clara', 'Alice', 'Wendy', 'Dorothy', 'B', 'easy', 'Lewis Carroll veröffentlichte die Geschichte 1865.'),
    ('Literatur', 'Welcher Autor schrieb die Romanreihe „Das Lied von Eis und Feuer“ (Vorlage zu „Game of Thrones“)?', 'J. R. R. Tolkien', 'George R. R. Martin', 'Stephen King', 'Dan Brown', 'B', 'easy', 'Der erste Band erschien 1996 unter dem Titel „A Game of Thrones“.'),
    ('Literatur', 'Wie nennt man eine sehr kurze Erzählung mit Tieren, die meist eine Lebensweisheit vermittelt?', 'Ballade', 'Fabel', 'Sonett', 'Novelle', 'B', 'medium', 'Bekannte Fabeldichter sind Äsop, Jean de La Fontaine und Gotthold Ephraim Lessing.'),
    ('Literatur', 'Wer schrieb den Klassiker „Momo“ über die Zeitdiebe und die grauen Herren?', 'Cornelia Funke', 'Michael Ende', 'Otfried Preußler', 'Rolf Krenzer', 'B', 'easy', '„Momo“ erschien 1973 und wurde mit dem Deutschen Jugendliteraturpreis ausgezeichnet.'),

    -- =========================================================================
    -- MUSIK (+7)
    -- =========================================================================
    ('Musik', 'Wie viele weiße und schwarze Tasten hat ein Standard-Klavier zusammen?', '72', '88', '96', '104', 'B', 'easy', 'Ein modernes Konzertklavier besitzt 52 weiße und 36 schwarze Tasten.'),
    ('Musik', 'Welches Holzblasinstrument wird trotz seines Metallkörpers nicht zu den Blechblasinstrumenten gezählt?', 'Trompete', 'Saxofon', 'Posaune', 'Tuba', 'B', 'medium', 'Das Saxofon erzeugt seinen Ton über ein einzelnes Rohrblatt aus Holz und gehört daher zu den Holzblasinstrumenten.'),
    ('Musik', 'Welcher Komponist gilt als „Vater der Wiener Klassik“ und schrieb u. a. die „Kaiserhymne“?', 'Joseph Haydn', 'Richard Wagner', 'Johann Strauss', 'Carl Orff', 'A', 'hard', 'Die Melodie von Haydns Kaiserquartett bildet auch die Musik der heutigen deutschen Nationalhymne.'),
    ('Musik', 'Wie heißt das berühmte Musical von Andrew Lloyd Webber über eine Maskenfigur in der Pariser Oper?', 'Cats', 'Das Phantom der Oper', 'Mamma Mia!', 'Tanz der Vampire', 'B', 'easy', 'Das Phantom der Oper ist eines der erfolgreichsten Musicals der Geschichte.'),
    ('Musik', 'Welcher Rapper und Musiker stammt aus Stuttgart und ist Teil der Band Die Fantastischen Vier?', 'Sido', 'Smudo', 'Cro', 'Kontra K', 'B', 'medium', 'Smudo bildet gemeinsam mit Thomas D, Michi Beck und And.Ypsilon die Fantastischen Vier.'),
    ('Musik', 'Wie nennt man ein Musikstück für zwei Solisten?', 'Solo', 'Duett', 'Quartett', 'Oktett', 'B', 'easy', 'Ein Stück für zwei Stimmen oder Instrumente heißt Duett (oder Duo).'),
    ('Musik', 'Welche Sängerin veröffentlichte 2011 den Welthit „Rolling in the Deep“?', 'Beyoncé', 'Adele', 'Rihanna', 'Pink', 'B', 'easy', 'Das zugehörige Album „21“ gewann mehrere Grammy Awards.'),

    -- =========================================================================
    -- POLITIK (+7)
    -- =========================================================================
    ('Politik', 'Wer ist in Deutschland das Staatsoberhaupt?', 'Der Bundeskanzler', 'Der Bundespräsident', 'Der Bundestagspräsident', 'Der Innenminister', 'B', 'easy', 'Der Bundespräsident repräsentiert die Bundesrepublik Deutschland nach innen und außen.'),
    ('Politik', 'Wie heißt die aktuelle Bundeshauptstadt der Bundesrepublik Deutschland?', 'Bonn', 'Frankfurt', 'Berlin', 'Hamburg', 'C', 'easy', 'Berlin ist seit dem Hauptstadtbeschluss 1991 wieder offiziell Hauptstadt und Regierungssitz.'),
    ('Politik', 'Wie nennt man die schriftliche Befragung aller Wahlberechtigten zu einer einzelnen Sachfrage?', 'Misstrauensvotum', 'Volksentscheid / Referendum', 'Koalitionsvertrag', 'Erste Lesung', 'B', 'easy', 'Auf Landesebene gibt es in Deutschland regelmäßig Volksbegehren und Volksentscheide.'),
    ('Politik', 'Welche Farben hat die Flagge der Bundesrepublik Deutschland von oben nach unten?', 'Rot-Weiß-Blau', 'Schwarz-Rot-Gold', 'Schwarz-Gold-Rot', 'Gold-Rot-Schwarz', 'B', 'easy', 'Die Farben sind in Artikel 22 Absatz 2 des Grundgesetzes festgelegt.'),
    ('Politik', 'Was ist ein „konstruktives Misstrauensvotum“ im Bundestag (Art. 67 GG)?', 'Die Auflösung des Bundesrats', 'Die Abwahl des Bundeskanzlers nur durch gleichzeitige Wahl eines Nachfolgers', 'Ein Antrag auf Neuwahl des Bundespräsidenten', 'Die Sperrung eines Haushalts', 'B', 'hard', 'Es soll regierungslose Krisenzeiten verhindern, wie sie in der Weimarer Republik häufig vorkamen.'),
    ('Politik', 'Wie heißt die europäische Gemeinschaftswährung, die auch in Deutschland genutzt wird?', 'D-Mark', 'Euro', 'Franken', 'Pfund', 'B', 'easy', 'Der Euro wird aktuell in 20 EU-Staaten als offizielles Zahlungsmittel verwendet.'),
    ('Politik', 'Wie viele Bundesländer umfasst Deutschland nach der Wiedervereinigung?', '14', '15', '16', '18', 'C', 'easy', 'Durch den Beitritt der fünf neuen Länder und Ost-Berlins stieg die Zahl 1990 auf 16.'),

    -- =========================================================================
    -- RECHT (+7)
    -- =========================================================================
    ('Recht', 'Was schützt Artikel 10 des Grundgesetzes?', 'Die Berufsfreiheit', 'Das Brief-, Post- und Fernmeldegeheimnis', 'Das Streikrecht', 'Die Religionsfreiheit', 'B', 'medium', 'Art. 10 GG lautet: „Das Briefgeheimnis sowie das Post- und Fernmeldegeheimnis sind unverletzlich.“'),
    ('Recht', 'Welches Gericht ist im deutschen Zivilrecht in erster Instanz meist für kleinere Streitwerte (bis 5.000 Euro) zuständig?', 'Bundesgerichtshof', 'Amtsgericht', 'Oberlandesgericht', 'Landesarbeitsgericht', 'B', 'medium', 'Das Amtsgericht ist Eingangsinstanz für die meisten alltäglichen Zivilstreitigkeiten sowie Mietsachen.'),
    ('Recht', 'Ab welchem Alter gilt man nach deutschem Strafrecht (§ 19 StGB) als strafmündig?', '12 Jahre', '14 Jahre', '16 Jahre', '18 Jahre', 'B', 'easy', 'Kinder unter 14 Jahren sind schuldunfähig; ab 14 greift zunächst das Jugendstrafrecht.'),
    ('Recht', 'Welcher Paragraf des BGB regelt das Prinzip von „Treu und Glauben“?', '§ 100 BGB', '§ 242 BGB', '§ 433 BGB', '§ 823 BGB', 'B', 'hard', 'Nach § 242 BGB ist der Schuldner verpflichtet, die Leistung so zu bewirken, wie Treu und Glauben es erfordern.'),
    ('Recht', 'Welche beiden übereinstimmenden Willenserklärungen braucht man für einen wirksamen Vertrag nach BGB?', 'Antrag und Zahlung', 'Angebot und Annahme', 'Rechnung und Mahnung', 'Unterschrift und Stempel', 'B', 'easy', 'Im BGB kommt ein Vertrag grundsätzlich durch Angebot (§ 145) und rechtzeitige Annahme (§ 147) zustande.'),
    ('Recht', 'Welcher Artikel des Grundgesetzes garantiert die Unverletzlichkeit der Wohnung?', 'Artikel 11', 'Artikel 13', 'Artikel 17', 'Artikel 19', 'B', 'medium', 'Nach Art. 13 GG darf eine Wohnung grundsätzlich nur durch richterliche Anordnung durchsucht werden.'),
    ('Recht', 'Was bedeutet der Grundsatz „in dubio pro reo“?', 'Gleiches Recht für alle', 'Im Zweifel für den Angeklagten', 'Gesetze gelten nicht rückwirkend', 'Niemand darf zweimal bestraft werden', 'B', 'easy', 'Kann die Schuld einer Person nicht zweifelsfrei bewiesen werden, ist sie freizusprechen.'),

    -- =========================================================================
    -- SPORT (+7)
    -- =========================================================================
    ('Sport', 'Wie lange dauert ein reguläres Fußballspiel ohne Nachspielzeit und Verlängerung?', '80 Minuten', '90 Minuten', '100 Minuten', '120 Minuten', 'B', 'easy', 'Zwei Halbzeiten à 45 Minuten ergeben 90 Minuten reguläre Spielzeit.'),
    ('Sport', 'Wie viele Bahnen hat ein klassisches olympisches Schwimmbecken in der Regel?', '6', '8', '10', '12', 'B', 'medium', 'Bei internationalen Meisterschaften wird auf acht Bahnen (50 m Länge) geschwommen.'),
    ('Sport', 'Welcher Tennis-Grand-Slam wird traditionell auf Sandplätzen in Paris ausgetragen?', 'Wimbledon', 'French Open (Roland Garros)', 'US Open', 'Australian Open', 'B', 'easy', 'Die French Open sind das einzige Grand-Slam-Turnier auf rotem Sand.'),
    ('Sport', 'Wie viele Punkte bringt ein normaler Korberfolg (außerhalb der Dreierlinie) im Basketball?', '1', '2', '3', '4', 'B', 'easy', 'Ein Freiwurf zählt 1 Punkt, ein normaler Feldkorb 2 und ein Distanzwurf 3 Punkte.'),
    ('Sport', 'In welchem Land finden traditionell die „Tour de France“ statt?', 'Belgien', 'Schweiz', 'Frankreich', 'Italien', 'C', 'easy', 'Das berühmteste Radrennen der Welt endet traditionell auf den Champs-Élysées in Paris.'),
    ('Sport', 'Was erhält ein Fußballspieler, der in einem Spiel zwei Gelbe Karten bekommt?', 'Verwarnung ohne Folgen', 'Gelb-Rote Karte (Platzverweis)', 'Elfmeter gegen das eigene Team', 'Sperre für fünf Spiele automatisch', 'B', 'easy', 'Die zweite Gelbe Karte in derselben Partie führt zum Platzverweis.'),
    ('Sport', 'Wie nennt man im Golf einen Schlag unter Par auf einem Loch?', 'Bogey', 'Birdie', 'Eagle', 'Albatross', 'B', 'medium', 'Ein Schlag unter Par ist ein Birdie, zwei Schläge unter Par nennt man Eagle.'),

    -- =========================================================================
    -- TECHNIK & DIGITALES (+7)
    -- =========================================================================
    ('Technik & Digitales', 'Wie nennt man das weltweite Netzwerk, das Computer und Smartphones miteinander verbindet?', 'Intranet', 'Internet', 'Ethernet', 'Bluetooth', 'B', 'easy', 'Das Internet verknüpft Milliarden Geräte über standardisierte Protokolle wie TCP/IP.'),
    ('Technik & Digitales', 'Wofür steht „PDF“ bei Dokumentdateien?', 'Personal Data File', 'Portable Document Format', 'Print Design Form', 'Public Digital Folder', 'B', 'medium', 'PDF wurde von Adobe entwickelt, damit Dokumente auf jedem Gerät identisch aussehen.'),
    ('Technik & Digitales', 'Wie nennt man einen kleinen, wiederaufladbaren Zusatzakku für unterwegs?', 'Router', 'Powerbank', 'Modem', 'Switch', 'B', 'easy', 'Eine Powerbank speichert Energie, um Smartphones oder Kopfhörer mobil nachzuladen.'),
    ('Technik & Digitales', 'Welches Symbol steht fast immer vor einer E-Mail-Domain (z. B. name___beispiel.de)?', '§', '@', '&', '#', 'B', 'easy', 'Das @-Zeichen („at“) wurde 1971 von Ray Tomlinson für die Trennung von Benutzer und Rechnernamen eingeführt.'),
    ('Technik & Digitales', 'Wofür steht „KI“ im Kontext moderner Software?', 'Kabel-Internet', 'Künstliche Intelligenz', 'Kompakte Information', 'Kunden-Interface', 'B', 'easy', 'KI bezeichnet Computersysteme, die Aufgaben lösen, die normalerweise menschliches Lernen oder Entscheiden erfordern.'),
    ('Technik & Digitales', 'Welche Taste schließt unter Windows häufig ein Programm mit Alt zusammen (Alt + ___)?', 'F2', 'F4', 'F8', 'F12', 'B', 'easy', 'Die Kombination Alt + F4 schließt das aktuell aktive Fenster bzw. Programm.'),
    ('Technik & Digitales', 'Wie nennt man das kurzfristige Zwischenspeichern von Daten, um Webseiten beim nächsten Aufruf schneller zu laden?', 'Caching', 'Hashing', 'Phishing', 'Pinging', 'A', 'medium', 'Im Browser-Cache werden z. B. Bilder und Skripte lokal gespeichert, um Ladezeit und Datenvolumen zu sparen.'),

    -- =========================================================================
    -- WISSENSCHAFT (+7)
    -- =========================================================================
    ('Wissenschaft', 'Welches Gas atmen Pflanzen bei der Fotosynthese vor allem aus?', 'Kohlendioxid', 'Sauerstoff', 'Stickstoff', 'Methan', 'B', 'easy', 'Bei der Fotosynthese nehmen Pflanzen CO₂ und Wasser auf und geben mithilfe von Licht Sauerstoff ab.'),
    ('Wissenschaft', 'Wie nennt man die Lehre von den Gesteinen und dem Aufbau der Erde?', 'Botanik', 'Geologie', 'Astronomie', 'Akustik', 'B', 'easy', 'Die Geologie untersucht Entstehung, Zusammensetzung und Veränderung der Erdkruste.'),
    ('Wissenschaft', 'Welches ist das härteste natürlich vorkommende Mineral der Erde?', 'Quarz', 'Eisen', 'Diamant', 'Granit', 'C', 'easy', 'Auf der Mohs-Härteskala erreicht Diamant den Höchstwert 10.'),
    ('Wissenschaft', 'Welcher Teil der Erde ist für unser Magnetfeld hauptverantwortlich?', 'Die Ozeane', 'Der flüssige äußere Erdkern aus Eisen und Nickel', 'Die Ozonschicht', 'Der Mond', 'B', 'medium', 'Strömungen im leitfähigen flüssigen äußeren Erdkern erzeugen das schützende Erdmagnetfeld.'),
    ('Wissenschaft', 'Wie heißt das kleinste Knochenpaar bzw. der kleinste Knochen im menschlichen Körper?', 'Kniescheibe', 'Steigbügel (im Mittelohr)', 'Nasenbein', 'Schlüsselbein', 'B', 'medium', 'Der Steigbügel (Stapes) ist nur etwa 3 Millimeter groß und überträgt Schallschwingungen.'),
    ('Wissenschaft', 'Was misst ein Barometer?', 'Temperatur', 'Luftdruck', 'Windgeschwindigkeit', 'Luftfeuchtigkeit', 'B', 'easy', 'Sinkender Luftdruck am Barometer deutet oft auf heranziehendes Regenwetter hin.'),
    ('Wissenschaft', 'Wie viele Chromosomenpaare besitzt ein gesunder Mensch in einer Körperzelle?', '21', '22', '23', '24', 'C', 'hard', '23 Paare ergeben insgesamt 46 Chromosomen (22 Autosomenpaare und ein Geschlechtschromosomenpaar).')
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
