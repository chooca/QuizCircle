-- =============================================================================
-- MIGRATION: Erweiterung der Fragenpools & 6 neue Kategorien (+100 Fragen)
-- =============================================================================
-- Idempotent: Bestehende Fragen bleiben erhalten; Duplikate werden übersprungen.
-- Ergebnis: 10 Kategorien × 12 Fragen = 120 Fragen insgesamt.
-- =============================================================================

-- 1. Neue Kategorien anlegen
INSERT INTO public.topics (name, is_active) VALUES
  ('Recht', TRUE),
  ('Erdkunde', TRUE),
  ('Musik', TRUE),
  ('Politik', TRUE),
  ('Geschichte', TRUE),
  ('Sport', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

-- 2. 100 neue, abwechslungsreiche deutsche Fragen (Leicht, Mittel, Schwer)
WITH t AS (
  SELECT id, name FROM public.topics
),
new_questions (topic_name, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    -- =========================================================================
    -- ALLGEMEINWISSEN (+7 neue Fragen -> 12 gesamt)
    -- =========================================================================
    ('Allgemeinwissen', 'Wie viele Tage hat ein Schaltjahr?', '364', '365', '366', '367', 'C', 'easy', 'In einem Schaltjahr hat der Februar 29 statt 28 Tage, wodurch das Jahr 366 Tage zählt.'),
    ('Allgemeinwissen', 'Welches ist das kleinste Bundesland Deutschlands nach Fläche?', 'Saarland', 'Bremen', 'Hamburg', 'Berlin', 'B', 'easy', 'Die Freie Hansestadt Bremen ist mit rund 419 km² das flächenkleinste Bundesland.'),
    ('Allgemeinwissen', 'Welcher Sinn wird durch den Begriff „olfaktorisch“ beschrieben?', 'Hörsinn', 'Tastsinn', 'Geruchssinn', 'Gleichgewichtssinn', 'C', 'medium', '„Olfaktorisch“ leitet sich vom lateinischen „olfacere“ (riechen) ab.'),
    ('Allgemeinwissen', 'Aus welchem Land stammt ursprünglich das Brettspiel Schach?', 'China', 'Ägypten', 'Indien', 'Persien', 'C', 'medium', 'Die früheste bekannte Vorform des Schachs (Chaturanga) entstand um das 6. Jahrhundert in Indien.'),
    ('Allgemeinwissen', 'Wer schrieb den Roman „Faust – Der Tragödie erster Teil“?', 'Friedrich Schiller', 'Johann Wolfgang von Goethe', 'Heinrich Heine', 'Thomas Mann', 'B', 'easy', 'Goethes „Faust I“ erschien 1808 und gilt als eines der bedeutendsten Werke der deutschen Literatur.'),
    ('Allgemeinwissen', 'Wie nennt man eine Angst vor engen, geschlossenen Räumen?', 'Agoraphobie', 'Klaustrophobie', 'Akrophobie', 'Arachnophobie', 'B', 'medium', 'Klaustrophobie beschreibt die Angst vor engen oder geschlossenen Räumen; Agoraphobie hingegen vor offenen Plätzen.'),
    ('Allgemeinwissen', 'Welches Element hat die Ordnungszahl 1 im Periodensystem?', 'Helium', 'Sauerstoff', 'Wasserstoff', 'Kohlenstoff', 'C', 'easy', 'Wasserstoff (H) besitzt nur ein Proton im Kern und steht daher an erster Stelle des Periodensystems.'),

    -- =========================================================================
    -- FILM & SERIEN (+7 neue Fragen -> 12 gesamt)
    -- =========================================================================
    ('Film & Serien', 'Wie heißt das fiktive Königreich in Disneys „Die Eiskönigin“?', 'Arendelle', 'Narnia', 'Corona', 'Atlantica', 'A', 'easy', 'Die Schwestern Elsa und Anna stammen aus dem skandinavisch inspirierten Königreich Arendelle.'),
    ('Film & Serien', 'In welcher Stadt spielt die Kultserie „Tatort“ am häufigsten?', 'Wien', 'Berlin', 'Die Teams sind auf viele Städte im deutschsprachigen Raum verteilt', 'Zürich', 'C', 'easy', 'Der „Tatort“ wird seit 1970 von verschiedenen ARD-Landesrundfunkanstalten sowie ORF und SRF in wechselnden Städten produziert.'),
    ('Film & Serien', 'Wer spielt die Hauptrolle des Tony Stark alias Iron Man im Marvel Cinematic Universe?', 'Chris Evans', 'Robert Downey Jr.', 'Mark Ruffalo', 'Chris Hemsworth', 'B', 'easy', 'Robert Downey Jr. prägte die Rolle von „Iron Man“ (2008) bis „Avengers: Endgame“ (2019).'),
    ('Film & Serien', 'Wie heißt die deutsche Netflix-Mysteryserie über Zeitreisen in der fiktiven Stadt Winden?', 'Babylon Berlin', 'Dark', 'How to Sell Drugs Online (Fast)', 'Der Pass', 'B', 'medium', '„Dark“ (2017–2020) war die erste deutsche Netflix-Originalserie und wurde international gefeiert.'),
    ('Film & Serien', 'Welcher Schauspieler verkörperte Jack Dawson in „Titanic“ (1997)?', 'Brad Pitt', 'Matt Damon', 'Leonardo DiCaprio', 'Johnny Depp', 'C', 'easy', 'Leonardo DiCaprio spielte an der Seite von Kate Winslet (Rose DeWitt Bukater).'),
    ('Film & Serien', 'Wie heißt das Raumschiff von Han Solo in „Star Wars“?', 'USS Enterprise', 'Millennium Falcon', 'Serenity', 'Nostromo', 'B', 'easy', 'Der Millennium Falcon (Rasender Falke) ist ein modifizierter YT-1300-Frachter.'),
    ('Film & Serien', 'Welcher Animationsfilm von Studio Ghibli gewann 2003 den Oscar als bester Animationsfilm?', 'Prinzessin Mononoke', 'Mein Nachbar Totoro', 'Chihiros Reise ins Zauberland', 'Das wandelnde Schloss', 'C', 'hard', 'Hayao Miyazakis Meisterwerk „Chihiros Reise ins Zauberland“ war der erste Anime, der diesen Oscar erhielt.'),

    -- =========================================================================
    -- WISSENSCHAFT (+7 neue Fragen -> 12 gesamt)
    -- =========================================================================
    ('Wissenschaft', 'Bei welcher Temperatur siedet Wasser auf Meereshöhe?', '90 °C', '95 °C', '100 °C', '105 °C', 'C', 'easy', 'Unter Normaldruck (1013,25 hPa) liegt der Siedepunkt von Wasser bei exakt 100 °C.'),
    ('Wissenschaft', 'Welches Organ produziert im menschlichen Körper Insulin?', 'Leber', 'Bauchspeicheldrüse', 'Niere', 'Milz', 'B', 'easy', 'Die Betazellen der Langerhans-Inseln in der Bauchspeicheldrüse (Pankreas) bilden das Hormon Insulin.'),
    ('Wissenschaft', 'Welcher Planet unseres Sonnensystems besitzt das ausgeprägteste Ringsystem?', 'Mars', 'Uranus', 'Saturn', 'Venus', 'C', 'easy', 'Die Ringe des Saturn bestehen hauptsächlich aus Milliarden von Eis- und Gesteinspartikeln.'),
    ('Wissenschaft', 'In welcher Einheit wird der elektrische Widerstand gemessen?', 'Volt', 'Ampere', 'Watt', 'Ohm', 'D', 'medium', 'Der elektrische Widerstand wird in Ohm (Ω) gemessen, benannt nach Georg Simon Ohm.'),
    ('Wissenschaft', 'Was ist die ungefähre Lichtgeschwindigkeit im Vakuum?', '30.000 km/s', '150.000 km/s', '300.000 km/s', '1.000.000 km/s', 'C', 'medium', 'Exakt beträgt die Lichtgeschwindigkeit im Vakuum 299.792,458 km/s.'),
    ('Wissenschaft', 'Wie heißt das größte Organ des menschlichen Körpers?', 'Leber', 'Lunge', 'Haut', 'Darm', 'C', 'easy', 'Die Haut bedeckt bei Erwachsenen rund 1,5 bis 2 Quadratmeter und ist flächen- und gewichtsmäßig das größte Organ.'),
    ('Wissenschaft', 'Welcher Wissenschaftler formulierte die drei Gesetze der Planetenbewegung?', 'Galileo Galilei', 'Johannes Kepler', 'Isaac Newton', 'Nikolaus Kopernikus', 'B', 'hard', 'Johannes Kepler leitete Anfang des 17. Jahrhunderts die elliptischen Bahnen der Planeten aus Beobachtungsdaten ab.'),

    -- =========================================================================
    -- ALLTAG & KURIOSES (+7 neue Fragen -> 12 gesamt)
    -- =========================================================================
    ('Alltag & Kurioses', 'Welche Farbe hat ein handelsüblicher Tennisball bei Profi-Turnieren?', 'Reinweiß', 'Neongelb', 'Hellgrün', 'Orange', 'B', 'easy', '1972 führte der Weltverband gelbe Bälle ein, damit sie im Farbfernsehen besser sichtbar waren.'),
    ('Alltag & Kurioses', 'Welches Obst hat seine Samen außen auf der Schale?', 'Kiwi', 'Erdbeere', 'Mango', 'Granatapfel', 'B', 'easy', 'Botanisch gesehen ist die Erdbeere eine Sammelnussfrucht; die kleinen gelben „Kerne“ sind die eigentlichen Nüsschen.'),
    ('Alltag & Kurioses', 'Was bedeutet das italienische Wort „Espresso“ wörtlich?', 'Schnell getrunken', 'Ausgepresst / auf Bestellung gepresst', 'Stark geröstet', 'Kleine Tasse', 'B', 'medium', 'Espresso wird mit hohem Druck aus fein gemahlenem Kaffeepulver gepresst.'),
    ('Alltag & Kurioses', 'Wie viele Punkte liegen auf gegenüberliegenden Seiten eines klassischen Spielwürfels immer in Summe?', '6', '7', '8', '9', 'B', 'easy', '1 und 6, 2 und 5 sowie 3 und 4 liegen einander gegenüber und ergeben jeweils 7.'),
    ('Alltag & Kurioses', 'Welches Tier schläft im Stehen, kann sich aber zum Tiefschlaf hinlegen?', 'Pferd', 'Faultier', 'Koala', 'Fledermaus', 'A', 'easy', 'Durch einen speziellen Sehnenmechanismus in den Beinen können Pferde im Stehen dösen, ohne umzufallen.'),
    ('Alltag & Kurioses', 'Wie heißt das kleine Plastik- oder Metallröhrchen am Ende eines Schnürsenkels?', 'Öse', 'Aglet (Pinke)', 'Krampe', 'Kappe', 'B', 'hard', 'Im Deutschen nennt man das Ende eines Schnürsenkels „Pinke“, im Englischen „aglet“.'),
    ('Alltag & Kurioses', 'Aus wie vielen Karten besteht ein klassisches Skatblatt?', '24', '32', '36', '52', 'B', 'easy', 'Ein Skatspiel umfasst vier Farben mit jeweils acht Karten (7, 8, 9, 10, Bube, Dame, König, Ass).'),

    -- =========================================================================
    -- RECHT: DEUTSCHES GRUNDGESETZ & BGB (12 neue Fragen)
    -- =========================================================================
    ('Recht', 'Wie lautet der erste Satz von Artikel 1 Absatz 1 des Grundgesetzes?', 'Alle Menschen sind vor dem Gesetz gleich.', 'Die Würde des Menschen ist unantastbar.', 'Jeder hat das Recht auf die freie Entfaltung seiner Persönlichkeit.', 'Das Eigentum wird gewährleistet.', 'B', 'easy', 'Art. 1 Abs. 1 GG beginnt mit „Die Würde des Menschen ist unantastbar. Sie zu achten und zu schützen ist Verpflichtung aller staatlichen Gewalt.“'),
    ('Recht', 'In welchem Jahr trat das Grundgesetz für die Bundesrepublik Deutschland in Kraft?', '1945', '1949', '1952', '1955', 'B', 'easy', 'Das Grundgesetz wurde am 23. Mai 1949 verkündet und trat am 24. Mai 1949 in Kraft.'),
    ('Recht', 'Welcher Artikel des Grundgesetzes schützt die Meinungs- und Pressefreiheit?', 'Artikel 3', 'Artikel 5', 'Artikel 8', 'Artikel 14', 'B', 'medium', 'Art. 5 Abs. 1 GG schützt unter anderem die Meinungs-, Informations-, Presse- und Rundfunkfreiheit.'),
    ('Recht', 'Was garantiert Artikel 16a des Grundgesetzes?', 'Versammlungsfreiheit', 'Briefgeheimnis', 'Asylrecht für politisch Verfolgte', 'Berufsfreiheit', 'C', 'medium', 'Art. 16a Abs. 1 GG lautet: „Politisch Verfolgte genießen Asylrecht.“'),
    ('Recht', 'Was bedeutet die „Ewigkeitsklausel“ in Artikel 79 Absatz 3 GG?', 'Gesetze gelten mindestens 100 Jahre', 'Bestimmte Grundprinzipien (z. B. Menschenwürde, Demokratie, Bundesstaat) dürfen nicht geändert werden', 'Wahlperioden dauern immer vier Jahre', 'Der Bundespräsident wird auf Lebenszeit gewählt', 'B', 'hard', 'Art. 79 Abs. 3 GG schützt die in Art. 1 und Art. 20 niedergelegten Grundsätze sowie die föderale Gliederung dauerhaft.'),
    ('Recht', 'Wie lang ist die regelmäßige Verjährungsfrist nach § 195 BGB?', '1 Jahr', '2 Jahre', '3 Jahre', '5 Jahre', 'C', 'medium', 'Die regelmäßige Verjährungsfrist beträgt 3 Jahre und beginnt meist mit dem Schluss des Jahres, in dem der Anspruch entstanden ist.'),
    ('Recht', 'Ab welchem Alter ist man nach dem BGB voll geschäftsfähig?', '14 Jahre', '16 Jahre', '18 Jahre', '21 Jahre', 'C', 'easy', 'Mit Vollendung des 18. Lebensjahres tritt die Volljährigkeit (§ 2 BGB) und volle Geschäftsfähigkeit ein.'),
    ('Recht', 'Was regelt der „Taschengeldparagraf“ (§ 110 BGB)?', 'Höhe des gesetzlichen Taschengeldes', 'Wirksamkeit von Verträgen Minderjähriger, die mit eigenen Mitteln erfüllt werden', 'Steuerfreiheit von Geldgeschenken', 'Kündigungsfrist bei Nebenjobs', 'B', 'medium', 'Ein von einem Minderjährigen ohne Zustimmung geschlossener Vertrag gilt als wirksam, wenn er ihn mit Mitteln bewirkt, die ihm zu diesem Zweck überlassen wurden.'),
    ('Recht', 'Wie lange beträgt die gesetzliche Gewährleistungsfrist beim Kauf einer neuen beweglichen Sache nach § 438 BGB?', '6 Monate', '1 Jahr', '2 Jahre', '3 Jahre', 'C', 'easy', 'Die gesetzliche Mängelhaftung (Gewährleistung) für neue bewegliche Sachen beträgt grundsätzlich 2 Jahre ab Übergabe.'),
    ('Recht', 'Welches Prinzip unterscheidet im BGB das Verpflichtungsgeschäft (z. B. Kaufvertrag) vom Verfügungsgeschäft (Übereignung)?', 'Verhältnismäßigkeitsprinzip', 'Trennungs- und Abstraktionsprinzip', 'Analogieprinzip', 'Subsidiaritätsprinzip', 'B', 'hard', 'Im deutschen Zivilrecht sind Kaufvertrag (§ 433 BGB) und Eigentumsübergang (§ 929 BGB) rechtlich voneinander getrennt und in ihrer Wirksamkeit unabhängig.'),
    ('Recht', 'Wie lang ist die gesetzliche Widerrufsfrist bei den meisten Online-Käufen (Fernabsatzverträgen) nach § 355 BGB?', '7 Tage', '14 Tage', '30 Tage', '4 Wochen ab Bestellung', 'B', 'easy', 'Verbraucher haben bei Fernabsatzverträgen grundsätzlich 14 Tage Zeit, den Vertrag ohne Angabe von Gründen zu widerrufen.'),
    ('Recht', 'Welcher Artikel des Grundgesetzes garantiert die Gleichberechtigung von Männern und Frauen?', 'Artikel 2', 'Artikel 3', 'Artikel 6', 'Artikel 12', 'B', 'medium', 'In Art. 3 Abs. 2 GG heißt es: „Männer und Frauen sind gleichberechtigt.“'),

    -- =========================================================================
    -- ERDKUNDE (12 neue Fragen)
    -- =========================================================================
    ('Erdkunde', 'Welcher ist der längste Fluss der Erde (je nach Messmethode oft als Spitzenreiter geführt)?', 'Rhein', 'Nil', 'Elbe', 'Themse', 'B', 'easy', 'Der Nil (ca. 6.650 km) und der Amazonas liefern sich je nach Quellenbestimmung das Rennen um den längsten Fluss der Welt.'),
    ('Erdkunde', 'An welchem Ozean liegt die Westküste der USA?', 'Atlantischer Ozean', 'Indischer Ozean', 'Pazifischer Ozean', 'Arktischer Ozean', 'C', 'easy', 'Kalifornien, Oregon und Washington grenzen an den Pazifischen Ozean.'),
    ('Erdkunde', 'Wie heißt die Hauptstadt von Australien?', 'Sydney', 'Melbourne', 'Canberra', 'Brisbane', 'C', 'easy', 'Canberra wurde Anfang des 20. Jahrhunderts als Kompromiss zwischen Sydney und Melbourne als Hauptstadt gegründet.'),
    ('Erdkunde', 'Welches Gebirge trennt geografisch Europa und Asien?', 'Alpen', 'Pyrenäen', 'Ural', 'Anden', 'C', 'medium', 'Der Ural in Russland bildet traditionell einen großen Teil der Grenze zwischen Europa und Asien.'),
    ('Erdkunde', 'Welches Land hat die meisten Nachbarstaaten weltweit?', 'Deutschland', 'Russland und China', 'Brasilien', 'Indien', 'B', 'hard', 'China und Russland teilen sich mit jeweils 14 Nachbarstaaten den Spitzenplatz.'),
    ('Erdkunde', 'In welchem Land befindet sich die antike Felsenstadt Petra?', 'Ägypten', 'Jordanien', 'Marokko', 'Libanon', 'B', 'medium', 'Petra liegt im Süden Jordaniens und zählt zu den Neuen Sieben Weltwundern.'),
    ('Erdkunde', 'Wie heißt der höchste Berg Deutschlands?', 'Watzmann', 'Feldberg', 'Zugspitze', 'Brocken', 'C', 'easy', 'Die Zugspitze im Wettersteingebirge (Bayern) ist 2.962 Meter hoch.'),
    ('Erdkunde', 'Welcher See ist der tiefste See der Erde?', 'Bodensee', 'Tanganjikasee', 'Baikalsee', 'Kaspisches Meer', 'C', 'medium', 'Der Baikalsee in Sibirien erreicht eine Tiefe von 1.642 Metern.'),
    ('Erdkunde', 'Durch wie viele Bundesländer fließt der Rhein?', '2', '3', '4', '6', 'C', 'hard', 'Der Rhein fließt durch oder grenzt an Baden-Württemberg, Rheinland-Pfalz, Hessen und Nordrhein-Westfalen.'),
    ('Erdkunde', 'Welche Wüste ist die größte heiße Wüste der Erde?', 'Gobi', 'Kalahari', 'Sahara', 'Atacama', 'C', 'easy', 'Die Sahara in Nordafrika erstreckt sich über mehr als 9 Millionen Quadratkilometer.'),
    ('Erdkunde', 'Wie heißt die Meerenge zwischen Europa (Spanien) und Afrika (Marokko)?', 'Bosporus', 'Straße von Gibraltar', 'Ärmelkanal', 'Beringstraße', 'B', 'medium', 'Die Straße von Gibraltar verbindet das Mittelmeer mit dem Atlantik.'),
    ('Erdkunde', 'Auf welchem Kontinent liegt das Land Surinam?', 'Afrika', 'Asien', 'Südamerika', 'Ozeanien', 'C', 'hard', 'Surinam liegt im Norden Südamerikas; die Amtssprache ist Niederländisch.'),

    -- =========================================================================
    -- MUSIK (12 neue Fragen)
    -- =========================================================================
    ('Musik', 'Wie viele Saiten hat eine klassische Konzertgitarre standardmäßig?', '4', '5', '6', '8', 'C', 'easy', 'Eine klassische Gitarre ist standardmäßig auf die sechs Töne E-A-D-G-H-E gestimmt.'),
    ('Musik', 'Welcher Komponist schrieb die „9. Sinfonie“ mit der „Ode an die Freude“?', 'Wolfgang Amadeus Mozart', 'Ludwig van Beethoven', 'Johann Sebastian Bach', 'Franz Schubert', 'B', 'easy', 'Beethovens 9. Sinfonie wurde 1824 in Wien uraufgeführt; die Melodie ist heute die Europahymne.'),
    ('Musik', 'Aus welcher Stadt stammt die legendäre Rockband The Beatles?', 'London', 'Manchester', 'Liverpool', 'Birmingham', 'C', 'easy', 'John Lennon, Paul McCartney, George Harrison und Ringo Starr gründeten die Band 1960 in Liverpool.'),
    ('Musik', 'Welches Intervall bezeichnet in der Musik einen Abstand von acht Stammtönen?', 'Quinte', 'Sexte', 'Oktave', 'Terz', 'C', 'medium', 'Bei einer Oktave verdoppelt bzw. halbiert sich die Frequenz des Tons.'),
    ('Musik', 'Wer sang den Welthit „Thriller“ (1982)?', 'Prince', 'Michael Jackson', 'Stevie Wonder', 'Whitney Houston', 'B', 'easy', '„Thriller“ ist das meistverkaufte Studioalbum der Musikgeschichte.'),
    ('Musik', 'Wie heißt die schwedische Popband hinter Hits wie „Dancing Queen“ und „Mamma Mia“?', 'Ace of Base', 'Roxette', 'ABBA', 'A-ha', 'C', 'easy', 'ABBA gewannen 1974 den Eurovision Song Contest mit „Waterloo“.'),
    ('Musik', 'Welches Instrument wird auch als „Königin der Instrumente“ bezeichnet?', 'Klavier', 'Violine', 'Orgel', 'Harfe', 'C', 'medium', 'Wegen ihrer Größe, Klangvielfalt und Lautstärke trägt die Orgel diesen Beinamen.'),
    ('Musik', 'Wie heißt der Frontmann der britischen Band Queen, der 1991 verstarb?', 'David Bowie', 'Freddie Mercury', 'Elton John', 'George Michael', 'B', 'easy', 'Freddie Mercury gilt mit seinem großen Stimmumfang als einer der bedeutendsten Rocksänger.'),
    ('Musik', 'In welcher Tonart sind die weißen Tasten auf dem Klavier von C bis C ohne Vorzeichen aufgebaut?', 'G-Dur', 'F-Dur', 'C-Dur', 'D-Dur', 'C', 'medium', 'Die C-Dur-Tonleiter (c-d-e-f-g-a-h-c) verwendet ausschließlich die weißen Tasten.'),
    ('Musik', 'Wer komponierte den Zyklus „Die vier Jahreszeiten“?', 'Antonio Vivaldi', 'Georg Friedrich Händel', 'Joseph Haydn', 'Johannes Brahms', 'A', 'medium', 'Vivaldi veröffentlichte die vier Violinkonzerte 1725 in Amsterdam.'),
    ('Musik', 'Wie nennt man eine musikalische Tempobezeichnung für „sehr langsam“?', 'Allegro', 'Presto', 'Largo', 'Moderato', 'C', 'hard', '„Largo“ (ital. breit) steht für ein sehr langsames, feierliches Tempo; „Presto“ hingegen für sehr schnell.'),
    ('Musik', 'Welcher deutsche Künstler landete mit „99 Luftballons“ einen weltweiten Hit?', 'Herbert Grönemeyer', 'Nena', 'Falco', 'Peter Schilling', 'B', 'easy', 'Der 1983 erschienene Neue-Deutsche-Welle-Klassiker erreichte sogar Platz 2 der US-Charts.'),

    -- =========================================================================
    -- POLITIK (12 neue Fragen)
    -- =========================================================================
    ('Politik', 'Wie heißt das Parlament der Bundesrepublik Deutschland?', 'Bundesrat', 'Bundestag', 'Bundesversammlung', 'Europäisches Parlament', 'B', 'easy', 'Der Deutsche Bundestag hat seinen Sitz im Reichstagsgebäude in Berlin und wird direkt vom Volk gewählt.'),
    ('Politik', 'Wie viele Sterne hat die Flagge der Europäischen Union?', '10', '12', '15', '27', 'B', 'easy', 'Die 12 goldenen Sterne im Kreis stehen symbolisch für Vollkommenheit, Einheit und Solidarität – unabhängig von der Zahl der Mitgliedstaaten.'),
    ('Politik', 'Wer wählt in Deutschland den Bundespräsidenten?', 'Die Bürgerinnen und Bürger direkt', 'Der Bundestag allein', 'Die Bundesversammlung', 'Der Bundesrat', 'C', 'medium', 'Die Bundesversammlung besteht aus den Mitgliedern des Bundestages und ebenso vielen von den Landtagen gewählten Wahlleuten.'),
    ('Politik', 'Wie nennt man die Aufteilung der Staatsgewalt in Legislative, Exekutive und Judikative?', 'Föderalismus', 'Gewaltenteilung', 'Parlamentarismus', 'Koalition', 'B', 'easy', 'Die klassische Gewaltenteilung dient der gegenseitigen Kontrolle der Staatsgewalten.'),
    ('Politik', 'Welches Gremium vertritt die Interessen der 16 deutschen Bundesländer auf Bundesebene?', 'Bundestag', 'Bundesverfassungsgericht', 'Bundesrat', 'Kabinett', 'C', 'easy', 'Im Bundesrat wirken die Bundesländer an der Gesetzgebung und Verwaltung des Bundes mit.'),
    ('Politik', 'Wie hoch liegt bei Bundestagswahlen in Deutschland grundsätzlich die Sperrklausel (Hürde) für Parteien?', '3 Prozent', '4 Prozent', '5 Prozent', '7 Prozent', 'C', 'easy', 'Eine Partei zieht regulär erst ab 5 % der Zweitstimmen (oder über die Grundmandatsklausel) in den Bundestag ein.'),
    ('Politik', 'In welcher Stadt hat das Bundesverfassungsgericht seinen Sitz?', 'Berlin', 'Bonn', 'Karlsruhe', 'München', 'C', 'medium', 'Das höchste deutsche Gericht wacht seit 1951 in Karlsruhe über die Einhaltung des Grundgesetzes.'),
    ('Politik', 'Wie viele ständige Mitglieder hat der Sicherheitsrat der Vereinten Nationen (mit Vetorecht)?', '3', '5', '7', '10', 'B', 'medium', 'Die fünf ständigen Mitglieder sind China, Frankreich, Russland, das Vereinigte Königreich und die USA.'),
    ('Politik', 'Was versteht man unter der „Richtlinienkompetenz“ des Bundeskanzlers (Art. 65 GG)?', 'Er darf allein Gesetze beschließen', 'Er bestimmt die Grundlinien der Politik und trägt dafür die Verantwortung', 'Er darf Richter des Verfassungsgerichts entlassen', 'Er führt den Vorsitz im Bundesrat', 'B', 'hard', 'Innerhalb der von ihm vorgegebenen Richtlinien leitet jeder Bundesminister sein Ressort selbstständig.'),
    ('Politik', 'Wie lang ist die reguläre Amtszeit eines deutschen Bundespräsidenten?', '4 Jahre', '5 Jahre', '6 Jahre', '7 Jahre', 'B', 'medium', 'Der Bundespräsident wird für fünf Jahre gewählt; eine einmalige unmittelbare Wiederwahl ist zulässig.'),
    ('Politik', 'Wo haben die wichtigsten Institutionen der Europäischen Union (Kommission und Rat) ihren Hauptsitz?', 'Paris', 'Luxemburg', 'Brüssel', 'Den Haag', 'C', 'easy', 'Brüssel ist das politische Zentrum der EU; das Parlament tagt zudem regelmäßig in Straßburg.'),
    ('Politik', 'Welches Wahlsystem gilt bei der Bundestagswahl?', 'Reines Mehrheitswahlrecht', 'Reines Losverfahren', 'Personalisiertes Verhältniswahlrecht', 'Indirekte Wahl durch Wahlmänner', 'C', 'hard', 'Mit Erst- und Zweitstimme verbindet die Bundestagswahl Elemente der Persönlichkeits- und Verhältniswahl.'),

    -- =========================================================================
    -- GESCHICHTE (12 neue Fragen)
    -- =========================================================================
    ('Geschichte', 'In welchem Jahr begann der Zweite Weltkrieg?', '1937', '1938', '1939', '1941', 'C', 'easy', 'Der Zweite Weltkrieg begann mit dem deutschen Überfall auf Polen am 1. September 1939.'),
    ('Geschichte', 'Wer erfand im 15. Jahrhundert den modernen Buchdruck mit beweglichen Metalllettern in Europa?', 'Leonardo da Vinci', 'Johannes Gutenberg', 'Martin Luther', 'Nikolaus Kopernikus', 'B', 'easy', 'Johannes Gutenberg revolutionierte um 1450 in Mainz die Wissensverbreitung in Europa.'),
    ('Geschichte', 'Wie hieß das berühmte antike Amphitheater in Rom?', 'Parthenon', 'Kolosseum', 'Akropolis', 'Pantheon', 'B', 'easy', 'Das Kolosseum bot Platz für rund 50.000 Zuschauer und wurde im Jahr 80 n. Chr. eröffnet.'),
    ('Geschichte', 'In welchem Jahr fand die Französische Revolution statt (Sturm auf die Bastille)?', '1776', '1789', '1815', '1848', 'B', 'easy', 'Der Sturm auf die Bastille am 14. Juli 1789 gilt als Beginn der Französischen Revolution.'),
    ('Geschichte', 'Welcher Tag wird in Deutschland seit 1990 als „Tag der Deutschen Einheit“ gefeiert?', '9. November', '3. Oktober', '17. Juni', '23. Mai', 'B', 'easy', 'Am 3. Oktober 1990 trat die DDR der Bundesrepublik Deutschland bei.'),
    ('Geschichte', 'Welcher römische Feldherr soll die Worte „Veni, vidi, vici“ (Ich kam, ich sah, ich siegte) gesprochen haben?', 'Augustus', 'Nero', 'Julius Caesar', 'Hannibal', 'C', 'medium', 'Caesar soll diese knappe Botschaft nach seinem schnellen Sieg bei Zela (47 v. Chr.) nach Rom geschickt haben.'),
    ('Geschichte', 'Wer betrat 1969 als erster Mensch den Mond?', 'Buzz Aldrin', 'Juri Gagarin', 'Neil Armstrong', 'Michael Collins', 'C', 'easy', 'Neil Armstrong betrat am 20. Juli 1969 im Rahmen der Apollo-11-Mission die Mondoberfläche.'),
    ('Geschichte', 'Welches Handelsbündnis prägte im Mittelalter den Ostsee- und Nordseeraum (z. B. Lübeck, Hamburg, Bremen)?', 'Dreißigjähriger Bund', 'Die Hanse', 'Deutscher Zollverein', 'Liga von Delos', 'B', 'medium', 'Die Hanse verband vom 12. bis 17. Jahrhundert zahlreiche Kaufleute und Städte in Nordeuropa.'),
    ('Geschichte', 'In welchem Jahr wurde der Euro als Bargeld in Deutschland eingeführt?', '1999', '2000', '2002', '2004', 'C', 'medium', '1999 startete der Euro als Buchgeld; Scheine und Münzen kamen am 1. Januar 2002 in Umlauf.'),
    ('Geschichte', 'Welcher Reformator schlug der Überlieferung nach 1517 seine 95 Thesen in Wittenberg an?', 'Ulrich Zwingli', 'Johannes Calvin', 'Martin Luther', 'Philipp Melanchthon', 'C', 'easy', 'Die 95 Thesen kritisierten vor allem den Ablasshandel und lösten die Reformation aus.'),
    ('Geschichte', 'Welches Ereignis beendete 1914 den Frieden in Europa und löste den Ersten Weltkrieg aus?', 'Börsencrash in New York', 'Attentat von Sarajevo', 'Untergang der Titanic', 'Bau des Suezkanals', 'B', 'medium', 'Die Ermordung des österreichisch-ungarischen Thronfolgers Franz Ferdinand am 28. Juni 1914 löste die Julikrise aus.'),
    ('Geschichte', 'Welche Hochkultur erbaute die berühmte Bergstadt Machu Picchu in den Anden?', 'Maya', 'Azteken', 'Inka', 'Olmeken', 'C', 'hard', 'Machu Picchu wurde im 15. Jahrhundert von den Inka im heutigen Peru errichtet.'),

    -- =========================================================================
    -- SPORT (12 neue Fragen)
    -- =========================================================================
    ('Sport', 'Wie viele Spieler einer Fußballmannschaft stehen regulär gleichzeitig auf dem Feld?', '9', '10', '11', '12', 'C', 'easy', 'Eine Mannschaft besteht auf dem Feld aus zehn Feldspielern und einem Torwart.'),
    ('Sport', 'Wie oft wurde die deutsche Herren-Fußballnationalmannschaft bisher Weltmeister?', '2-mal', '3-mal', '4-mal', '5-mal', 'C', 'easy', 'Deutschland gewann die WM-Titel 1954, 1974, 1990 und 2014.'),
    ('Sport', 'Welche Distanz beträgt ein klassischer Marathonlauf exakt?', '40,000 km', '41,195 km', '42,195 km', '43,000 km', 'C', 'easy', 'Die offizielle Marathondistanz geht auf die Olympischen Spiele 1908 in London zurück.'),
    ('Sport', 'Wie viele Ringe hat das olympische Symbol?', '4', '5', '6', '7', 'B', 'easy', 'Die fünf verschlungenen Ringe symbolisieren die fünf bewohnten Kontinente.'),
    ('Sport', 'Wie nennt man beim Tennis einen direkten Punktgewinn durch den Aufschlag, ohne dass der Gegner den Ball berührt?', 'Break', 'Ass', 'Smash', 'Volley', 'B', 'easy', 'Ein Ass ist ein gültiger Aufschlag, den der Rückschläger nicht mit dem Schläger erreicht.'),
    ('Sport', 'Wie viele Minuten dauert ein reguläres Viertel in der NBA (Basketball)?', '8 Minuten', '10 Minuten', '12 Minuten', '15 Minuten', 'C', 'medium', 'Während nach FIBA-Regeln 4 × 10 Minuten gespielt werden, dauert ein Viertel in der NBA 12 Minuten.'),
    ('Sport', 'In welcher Sportart wurde Boris Becker 1985 als jüngster Spieler aller Zeiten Wimbledon-Sieger?', 'Golf', 'Tennis', 'Tischtennis', 'Badminton', 'B', 'easy', 'Mit nur 17 Jahren gewann Boris Becker 1985 erstmals das Rasenturnier in Wimbledon.'),
    ('Sport', 'Wie viele Felder hat eine klassische Dartscheibe mit Zahlen von 1 bis 20 (ohne Bull’s Eye)?', '18', '20', '22', '24', 'B', 'easy', 'Die Dartscheibe ist in 20 Sektoren mit jeweils Single-, Double- und Triple-Bereichen unterteilt.'),
    ('Sport', 'Welcher Fahrer hält (gemeinsam mit Lewis Hamilton) den Rekord von 7 Formel-1-Weltmeistertiteln?', 'Sebastian Vettel', 'Michael Schumacher', 'Ayrton Senna', 'Alain Prost', 'B', 'easy', 'Michael Schumacher gewann 7 Titel zwischen 1994 und 2004; Lewis Hamilton zog 2020 gleich.'),
    ('Sport', 'Wie nennt man im Bowling drei aufeinanderfolgende Strikes?', 'Double', 'Turkey', 'Spare', 'Eagle', 'B', 'medium', 'Drei Strikes in Folge werden im Bowling traditionell als „Turkey“ bezeichnet.'),
    ('Sport', 'Bei welchem Wintersport-Wettkampf wechseln die Athleten zwischen Skilanglauf und Schießen?', 'Nordische Kombination', 'Biathlon', 'Ski-Freestyle', 'Skeleton', 'B', 'easy', 'Biathlon verbindet Ausdauer beim Langlauf mit Präzision am Schießstand.'),
    ('Sport', 'Welches Land ist Rekordsieger bei den Fußball-Weltmeisterschaften der Herren?', 'Deutschland', 'Italien', 'Brasilien', 'Argentinien', 'C', 'easy', 'Brasilien konnte die WM bisher fünfmal gewinnen (1958, 1962, 1970, 1994 und 2002).')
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
