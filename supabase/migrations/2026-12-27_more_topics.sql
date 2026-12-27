-- =============================================================================
-- MIGRATION: 4 weitere Kategorien (+48 neue Fragen)
-- =============================================================================
-- Neue Themen: Technik & Digitales, Küche & Kulinarik, Literatur, Kinderfragen
-- Idempotent: Duplikate werden übersprungen.
-- Ergebnis: 14 Kategorien × 12 Fragen = 168 Fragen insgesamt.
-- =============================================================================

INSERT INTO public.topics (name, is_active) VALUES
  ('Technik & Digitales', TRUE),
  ('Küche & Kulinarik', TRUE),
  ('Literatur', TRUE),
  ('Kinderfragen', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

WITH t AS (
  SELECT id, name FROM public.topics
),
new_questions (topic_name, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    -- =========================================================================
    -- TECHNIK & DIGITALES (12 neue Fragen)
    -- =========================================================================
    ('Technik & Digitales', 'Wofür steht die Abkürzung „USB“?', 'Universal Serial Bus', 'Unified System Bridge', 'Ultra Speed Byte', 'Universal Software Base', 'A', 'easy', 'USB (Universal Serial Bus) wurde in den 1990er-Jahren eingeführt, um Computeranschlüsse zu vereinheitlichen.'),
    ('Technik & Digitales', 'Wie viele Bits ergeben genau ein Byte?', '4', '8', '16', '32', 'B', 'easy', 'Ein Byte besteht standardmäßig aus 8 Bits und kann 256 verschiedene Zustände darstellen.'),
    ('Technik & Digitales', 'Welche Taste auf der Tastatur macht in den meisten Programmen rückgängig (in Kombination mit Strg / Cmd)?', 'Strg + Y', 'Strg + Z', 'Strg + X', 'Strg + U', 'B', 'easy', 'Die Tastenkombination Strg + Z (bzw. Cmd + Z auf dem Mac) macht die letzte Aktion rückgängig.'),
    ('Technik & Digitales', 'Wofür steht „HTML“ im Webbereich?', 'Hypertext Markup Language', 'Highspeed Transfer Media Link', 'Home Tool Management Logic', 'Hyperlink Text Mode Layer', 'A', 'easy', 'HTML ist die Auszeichnungssprache, mit der die Struktur von Webseiten beschrieben wird.'),
    ('Technik & Digitales', 'Was bedeutet der HTTP-Statuscode „404“?', 'Zugriff verweigert', 'Interner Serverfehler', 'Seite nicht gefunden', 'Erfolgreich geladen', 'C', 'easy', 'Der Statuscode 404 (Not Found) zeigt an, dass die angeforderte Ressource auf dem Server nicht existiert.'),
    ('Technik & Digitales', 'Welches Unternehmen entwickelte das Betriebssystem Android ursprünglich, bevor Google es 2005 kaufte?', 'Apple', 'Microsoft', 'Android Inc.', 'Nokia', 'C', 'medium', 'Android Inc. wurde 2003 von Andy Rubin und Kollegen gegründet und 2005 von Google übernommen.'),
    ('Technik & Digitales', 'Wofür steht das „S“ am Ende von „HTTPS“?', 'System', 'Secure (verschlüsselt)', 'Server', 'Static', 'B', 'easy', 'HTTPS überträgt Webseiten-Daten verschlüsselt über TLS/SSL, erkennbar am Schloss-Symbol im Browser.'),
    ('Technik & Digitales', 'Welches drahtlose Übertragungsverfahren ist nach einem dänischen Wikingerkönig benannt?', 'WLAN', 'Bluetooth', 'NFC', 'Zigbee', 'B', 'medium', 'Bluetooth ist nach König Harald „Blauzahn“ Gormsson benannt, der verfeindete Stämme vereinte.'),
    ('Technik & Digitales', 'Was ist ein „Algorithmus“?', 'Ein spezieller Computerchip', 'Eine eindeutige Schritt-für-Schritt-Anleitung zur Lösung eines Problems', 'Ein verschlüsseltes Passwort', 'Ein Programmierfehler', 'B', 'medium', 'Ein Algorithmus beschreibt eine endliche, präzise Folge von Anweisungen – ähnlich einem Kochrezept.'),
    ('Technik & Digitales', 'Wie nennt man eine bösartige E-Mail, die versucht, Zugangsdaten oder Passwörter abzufangen?', 'Streaming', 'Phishing', 'Roaming', 'Caching', 'B', 'easy', 'Beim Phishing geben sich Betrüger meist als Banken, Paketdienste oder bekannte Anbieter aus.'),
    ('Technik & Digitales', 'Welches Programmierprinzip steckt hinter dem Namen „Git“ bei der Versionsverwaltung?', 'Es ist das Akronym für Global Information Tracker', 'Der Erfinder Linus Torvalds nannte es scherzhaft nach einem englischen Slangwort für „Sturkopf“', 'Es steht für General Internet Tool', 'Es wurde von Google als „Google IT“ gestartet', 'B', 'hard', 'Linus Torvalds entwickelte Git 2005 für den Linux-Kernel und wählte den Namen augenzwinkernd.'),
    ('Technik & Digitales', 'Welche Bildschirmauflösung bezeichnet „Full HD“?', '1280 × 720 Pixel', '1920 × 1080 Pixel', '2560 × 1440 Pixel', '3840 × 2160 Pixel', 'B', 'medium', 'Full HD (1080p) entspricht 1920 × 1080 Pixeln, also rund 2,07 Millionen Bildpunkten.'),

    -- =========================================================================
    -- KÜCHE & KULINARIK (12 neue Fragen)
    -- =========================================================================
    ('Küche & Kulinarik', 'Aus welchem Getreide wird traditionell echtes Risotto hergestellt?', 'Basmatireis', 'Rundkornreis (z. B. Arborio)', 'Wildreis', 'Jasminreis', 'B', 'easy', 'Stärkereicher italienischer Rundkornreis wie Arborio oder Carnaroli sorgt für die cremige Konsistenz.'),
    ('Küche & Kulinarik', 'Welches Gewürz ist das teuerste Gewürz der Welt (nach Gewicht)?', 'Vanille', 'Kardamom', 'Safran', 'Zimt', 'C', 'easy', 'Safran besteht aus den von Hand geernteten Blütenfäden des Safran-Krokus.'),
    ('Küche & Kulinarik', 'Was ist die Hauptzutat in einer klassischen Guacamole?', 'Zucchini', 'Avocado', 'Erbsen', 'Gurke', 'B', 'easy', 'Der mexikanische Dip besteht vor allem aus reifer Avocado, Limettensaft und Salz.'),
    ('Küche & Kulinarik', 'Welcher Käse wird klassischerweise für ein echtes Tiramisu verwendet?', 'Ricotta', 'Mozzarella', 'Mascarpone', 'Feta', 'C', 'easy', 'Mascarpone ist ein besonders cremiger italienischer Frischkäse mit hohem Fettanteil.'),
    ('Küche & Kulinarik', 'In welchem Land hat die Suppe „Pho“ ihren Ursprung?', 'Thailand', 'Japan', 'Vietnam', 'Korea', 'C', 'easy', 'Pho ist eine aromatische vietnamesische Reisnudelsuppe, die traditionell mit Kräutern und Limette serviert wird.'),
    ('Küche & Kulinarik', 'Was versteht man in der Küche unter „Blanchieren“?', 'Langsames Schmoren im Backofen', 'Kurzes Überbrühen in kochendem Wasser und anschließendes Abschrecken in Eiswasser', 'Braten ohne Fett', 'Würzen über Nacht im Kühlschrank', 'B', 'medium', 'Blanchieren erhält Farbe, Vitamine und Biss von Gemüse und erleichtert das Häuten von Tomaten.'),
    ('Küche & Kulinarik', 'Welche Zutaten gehören in ein klassisches Pesto alla Genovese (neben Olivenöl, Salz und Knoblauch)?', 'Petersilie, Mandeln, Gouda', 'Basilikum, Pinienkerne, Parmesan/Pecorino', 'Rucola, Walnüsse, Feta', 'Salbei, Cashews, Mozzarella', 'B', 'medium', 'Echtes Pesto alla Genovese stammt aus Ligurien und wird traditionell im Mörser zubereitet.'),
    ('Küche & Kulinarik', 'Welches Vitamin enthält Zitronensaft besonders reichlich?', 'Vitamin B12', 'Vitamin C', 'Vitamin D', 'Vitamin K', 'B', 'easy', 'Vitamin C (Ascorbinsäure) unterstützt das Immunsystem und wirkt als Antioxidans.'),
    ('Küche & Kulinarik', 'Was bedeutet „al dente“ beim Kochen von Pasta?', 'Sehr weich gekocht', 'Bissfest', 'Mit Tomatensoße', 'Kalt serviert', 'B', 'easy', '„Al dente“ heißt wörtlich „für den Zahn“ – die Nudeln haben im Kern noch leichten Biss.'),
    ('Küche & Kulinarik', 'Aus welcher Region Deutschlands stammt das Gericht „Maultaschen“?', 'Bayern', 'Schwaben', 'Hessen', 'Sachsen', 'B', 'easy', 'Schwäbische Maultaschen sind gefüllte Teigtaschen und in der EU als regionale Spezialität geschützt.'),
    ('Küche & Kulinarik', 'Welches Gas entsteht beim Backen durch Hefe und lässt den Teig aufgehen?', 'Sauerstoff', 'Kohlendioxid', 'Stickstoff', 'Helium', 'B', 'medium', 'Hefepilze wandeln Zucker in Alkohol und Kohlendioxid (CO₂) um, das kleine Bläschen im Teig bildet.'),
    ('Küche & Kulinarik', 'Wie nennt man die klassische französische Mehlschwitze aus gleichen Teilen Butter und Mehl?', 'Coulis', 'Roux', 'Julienne', 'Ganache', 'B', 'hard', 'Eine „Roux“ dient als Grundlage zum Binden von Saucen wie der Béchamelsauce.'),

    -- =========================================================================
    -- LITERATUR (12 neue Fragen)
    -- =========================================================================
    ('Literatur', 'Wer schrieb die Kinderbuchreihe „Pippi Langstrumpf“?', 'Erich Kästner', 'Astrid Lindgren', 'Cornelia Funke', 'Michael Ende', 'B', 'easy', 'Die schwedische Autorin Astrid Lindgren veröffentlichte das erste Pippi-Langstrumpf-Buch 1945.'),
    ('Literatur', 'Welcher berühmte Detektiv wohnt in der Baker Street 221B in London?', 'Hercule Poirot', 'Sherlock Holmes', 'Miss Marple', 'Kommissar Maigret', 'B', 'easy', 'Sir Arthur Conan Doyle erschuf Sherlock Holmes und seinen treuen Begleiter Dr. Watson.'),
    ('Literatur', 'Von wem stammt der Roman „Die unendliche Geschichte“?', 'Otfried Preußler', 'Michael Ende', 'Walter Moers', 'Andreas Steinhöfel', 'B', 'easy', 'Michael Ende veröffentlichte den Fantasy-Klassiker um Bastian und Phantásien 1979.'),
    ('Literatur', 'Wer schrieb das Drama „Romeo und Julia“?', 'Charles Dickens', 'William Shakespeare', 'Jane Austen', 'Oscar Wilde', 'B', 'easy', 'William Shakespeares Tragödie wurde Ende des 16. Jahrhunderts verfasst.'),
    ('Literatur', 'Wie heißt der Autor der Fantasy-Trilogie „Der Herr der Ringe“?', 'C. S. Lewis', 'J. R. R. Tolkien', 'George R. R. Martin', 'Terry Pratchett', 'B', 'easy', 'Der britische Sprachwissenschaftler Tolkien veröffentlichte das Werk in den Jahren 1954 und 1955.'),
    ('Literatur', 'Mit welchem Satz beginnt Franz Kafkas berühmte Erzählung „Die Verwandlung“?', 'Es war die beste aller Zeiten.', 'Als Gregor Samsa eines Morgens aus unruhigen Träumen erwachte, fand er sich in seinem Bett zu einem ungeheueren Ungeziefer verwandelt.', 'Nennen Sie mich Ismael.', 'Alle glücklichen Familien gleichen einander.', 'B', 'medium', '„Die Verwandlung“ (1915) gehört zu den meistgelesenen Werken der deutschsprachigen Literatur.'),
    ('Literatur', 'Wer verfasste die weltbekannte Novelle „Der kleine Prinz“?', 'Jules Verne', 'Antoine de Saint-Exupéry', 'Victor Hugo', 'Albert Camus', 'B', 'easy', 'Der französische Pilot und Schriftsteller veröffentlichte „Le Petit Prince“ 1943 in New York.'),
    ('Literatur', 'Welcher deutsche Schriftsteller schrieb „Die Blechtrommel“ und erhielt 1999 den Literaturnobelpreis?', 'Heinrich Böll', 'Günter Grass', 'Siegfried Lenz', 'Martin Walser', 'B', 'medium', '„Die Blechtrommel“ erschien 1959 und gilt als Schlüsselwerk der deutschen Nachkriegsliteratur.'),
    ('Literatur', 'Wie heißt der Roman von George Orwell über totale Überwachung und den „Großen Bruder“?', 'Schöne neue Welt', '1984', 'Fahrenheit 451', 'Die Farm der Tiere', 'B', 'easy', 'George Orwells Dystopie „1984“ erschien 1949 und prägte Begriffe wie „Big Brother“ und „Neusprech“.'),
    ('Literatur', 'Wer schrieb den Roman „Das Parfum – Die Geschichte eines Mörders“?', 'Patrick Süskind', 'Bernhard Schlink', 'Daniel Kehlmann', 'Sebastian Fitzek', 'A', 'medium', 'Patrick Süskinds Roman um Jean-Baptiste Grenouille erschien 1985 und wurde zum Welterfolg.'),
    ('Literatur', 'Wie nennt man eine Erzählform, bei der ein Roman ausschließlich aus Briefen besteht?', 'Bildungsroman', 'Briefroman', 'Entwicklungsroman', 'Ballade', 'B', 'medium', 'Ein berühmtes deutsches Beispiel ist Goethes „Die Leiden des jungen Werthers“.'),
    ('Literatur', 'Welcher Autor schrieb die Dystopie „Fahrenheit 451“, in der Bücher verbrannt werden?', 'Isaac Asimov', 'Ray Bradbury', 'Aldous Huxley', 'Philip K. Dick', 'B', 'hard', 'Der Titel bezieht sich auf die angebliche Zündtemperatur von Papier in Grad Fahrenheit (ca. 233 °C).'),

    -- =========================================================================
    -- KINDERFRAGEN (12 neue Fragen)
    -- =========================================================================
    ('Kinderfragen', 'Wie heißt das größte Landtier der Erde?', 'Giraffe', 'Afrikanischer Elefant', 'Nashorn', 'Eisbär', 'B', 'easy', 'Ein ausgewachsener Afrikanischer Elefantenbulle kann über 6 Tonnen wiegen.'),
    ('Kinderfragen', 'Welche Farbe entsteht, wenn man Blau und Gelb mischt?', 'Lila', 'Orange', 'Grün', 'Braun', 'C', 'easy', 'Beim Mischen von blauer und gelber Malfarbe entsteht Grün.'),
    ('Kinderfragen', 'Wie viele Beine hat eine Spinne?', '6', '8', '10', '12', 'B', 'easy', 'Spinnen gehören zu den Spinnentieren und haben 8 Beine – Insekten hingegen haben 6.'),
    ('Kinderfragen', 'Wie heißt das Baby eines Schafs?', 'Fohlen', 'Kalb', 'Lamm', 'Ferkel', 'C', 'easy', 'Ein junges Schaf nennt man Lamm; beim Pferd heißt es Fohlen, bei der Kuh Kalb.'),
    ('Kinderfragen', 'Welches Tier hat den längsten Hals der Welt?', 'Strauß', 'Giraffe', 'Flamingo', 'Kamel', 'B', 'easy', 'Der Hals einer Giraffe kann über zwei Meter lang werden – hat aber genau wie beim Menschen nur 7 Halswirbel.'),
    ('Kinderfragen', 'Welcher Planet ist unserer Sonne am nächsten?', 'Venus', 'Merkur', 'Mars', 'Erde', 'B', 'easy', 'Der kleine Gesteinsplanet Merkur umkreist die Sonne in nur 88 Tagen.'),
    ('Kinderfragen', 'Wie viele Monate im Jahr haben 31 Tage?', '5', '6', '7', '8', 'C', 'easy', 'Januar, März, Mai, Juli, August, Oktober und Dezember haben jeweils 31 Tage.'),
    ('Kinderfragen', 'Was machen Bienen aus Blütennektar?', 'Milch', 'Honig', 'Zuckerwatte', 'Butter', 'B', 'easy', 'Bienen sammeln Nektar, dicken ihn im Bienenstock ein und machen daraus Honig.'),
    ('Kinderfragen', 'Wie heißt der Freund von Biene Maja, ein kleiner Grashüpfer?', 'Willi', 'Flip', 'Puck', 'Max', 'B', 'easy', 'Flip ist der freundliche Grashüpfer, der Maja und Willi auf ihren Abenteuern begleitet.'),
    ('Kinderfragen', 'Welches Tier kann seinen Kopf fast ganz im Kreis drehen?', 'Hund', 'Eule', 'Pferd', 'Hase', 'B', 'easy', 'Eulen können ihren Kopf bis zu 270 Grad drehen, weil ihre Augen fest sitzen.'),
    ('Kinderfragen', 'Aus welchem Märchen stammen die beiden Geschwister, die ein Lebkuchenhaus finden?', 'Rotkäppchen', 'Hänsel und Gretel', 'Dornröschen', 'Aschenputtel', 'B', 'easy', 'In dem Märchen der Brüder Grimm verlaufen sich Hänsel und Gretel im Wald und finden das Knusperhäuschen.'),
    ('Kinderfragen', 'Wie viele Farben hat ein Regenbogen klassischerweise?', '5', '6', '7', '9', 'C', 'easy', 'Klassischerweise zählt man sieben Spektralfarben: Rot, Orange, Gelb, Grün, Blau, Indigo und Violett.')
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
