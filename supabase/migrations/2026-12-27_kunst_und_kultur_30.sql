-- =============================================================================
-- MIGRATION: Neue Kategorie „Kunst & Kultur“ mit 30 deutschen Fragen
-- =============================================================================
-- Idempotent: Bestehende Fragen bleiben erhalten; Duplikate werden übersprungen.
-- Ergebnis: 15 Kategorien, 418 Fragen insgesamt (davon 30 in „Kunst & Kultur“).
-- =============================================================================

INSERT INTO public.topics (name, is_active)
VALUES ('Kunst & Kultur', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

WITH t AS (
  SELECT id FROM public.topics WHERE name = 'Kunst & Kultur'
),
new_questions (question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    -- Leicht (10 Fragen)
    ('Wer malte das weltberühmte Porträt der „Mona Lisa“?', 'Michelangelo', 'Leonardo da Vinci', 'Raffael', 'Rembrandt', 'B', 'easy', 'Leonardo da Vinci malte die Mona Lisa Anfang des 16. Jahrhunderts; sie hängt im Louvre in Paris.'),
    ('In welcher Stadt steht der weltberühmte Louvre?', 'Rom', 'Madrid', 'Paris', 'Wien', 'C', 'easy', 'Der Louvre zählt zu den größten und meistbesuchten Kunstmuseen der Welt.'),
    ('Welcher niederländische Maler schuf das berühmte Werk „Sternennacht“ (1889)?', 'Jan Vermeer', 'Vincent van Gogh', 'Pieter Bruegel', 'Piet Mondrian', 'B', 'easy', 'Vincent van Gogh malte „Die Sternennacht“ während seines Aufenthalts in Saint-Rémy-de-Provence.'),
    ('Welcher spanische Künstler gilt als Hauptvertreter des Kubismus und malte „Guernica“?', 'Salvador Dalí', 'Joan Miró', 'Pablo Picasso', 'Francisco Goya', 'C', 'easy', 'Pablo Picassos monumentales Antikriegsgemälde entstand 1937.'),
    ('Aus welchem Land stammt die weltbekannte Oper „Die Zauberflöte“?', 'Italien', 'Österreich (Wien)', 'Frankreich', 'Russland', 'B', 'easy', 'Wolfgang Amadeus Mozart komponierte „Die Zauberflöte“ 1791 für das Theater auf der Wieden in Wien.'),
    ('Wie nennt man eine bildhauerische Darstellung eines menschlichen Kopfes und meist eines Teils des Oberkörpers?', 'Relief', 'Büste', 'Torso', 'Fresko', 'B', 'easy', 'Eine Büste zeigt Kopf, Hals und meist die Schultern bzw. Brust einer Person.'),
    ('Welche Bauart prägte das Mittelalter mit spitzen Bögen, hohen Gewölben und großen Buntglasfenstern?', 'Barock', 'Gotik', 'Bauhaus', 'Jugendstil', 'B', 'easy', 'Berühmte Beispiele der Gotik sind der Kölner Dom und die Kathedrale Notre-Dame in Paris.'),
    ('In welchem Museum in Berlin steht die berühmte Büste der ägyptischen Königin Nofretete?', 'Pergamonmuseum', 'Neues Museum', 'Alte Nationalgalerie', 'Hamburger Bahnhof', 'B', 'easy', 'Die über 3.300 Jahre alte Büste der Nofretete ist das Herzstück des Neuen Museums auf der Berliner Museumsinsel.'),
    ('Welcher italienische Künstler schuf die berühmten Deckenfresken in der Sixtinischen Kapelle?', 'Tizian', 'Caravaggio', 'Michelangelo', 'Botticelli', 'C', 'easy', 'Michelangelo Buonarroti bemalte die Decke zwischen 1508 und 1512.'),
    ('Welche drei Farben gelten in der klassischen Malerei als Primärfarben?', 'Grün, Orange, Violett', 'Rot, Gelb, Blau', 'Schwarz, Weiß, Grau', 'Rot, Grün, Blau', 'B', 'easy', 'Aus Rot, Gelb und Blau lassen sich in der traditionellen Farblehre (subtraktiv) viele Sekundärfarben mischen.'),

    -- Mittel (13 Fragen)
    ('Welche berühmte Kunstschule wurde 1919 von Walter Gropius in Weimar gegründet?', 'De Stijl', 'Bauhaus', 'Wiener Werkstätte', 'Blauer Reiter', 'B', 'medium', 'Das Bauhaus verband Kunst, Handwerk und Architektur zu klaren, funktionalen Formen.'),
    ('Welcher Künstler malte die berühmten „schmelzenden Uhren“ in dem Bild „Die Beständigkeit der Erinnerung“?', 'René Magritte', 'Salvador Dalí', 'Max Ernst', 'Frida Kahlo', 'B', 'medium', 'Das Werk von 1931 ist eines der bekanntesten Gemälde des Surrealismus.'),
    ('Wie nennt man die Maltechnik, bei der Farbpigmente direkt auf frisch aufgetragenen, feuchten Kalkputz gemalt werden?', 'Ölmalerei', 'Fresko', 'Tempera', 'Gouache', 'B', 'medium', 'Der Name leitet sich vom italienischen „al fresco“ (ins Frische) ab.'),
    ('Wer malte das berühmte Gemälde „Das Mädchen mit dem Perlenohrgehänge“?', 'Rembrandt van Rijn', 'Johannes Vermeer', 'Frans Hals', 'Peter Paul Rubens', 'B', 'medium', 'Das Werk aus dem Jahr um 1665 hängt im Mauritshuis in Den Haag.'),
    ('Welcher Maler steht im Zentrum des Impressionismus mit seiner Seerosen-Serie aus Giverny?', 'Édouard Manet', 'Claude Monet', 'Pierre-Auguste Renoir', 'Edgar Degas', 'B', 'medium', 'Monet legte in seinem Garten in Giverny einen eigenen Seerosenteich als Motiv an.'),
    ('Wie heißt die deutsche Künstlergruppe, die 1911 u. a. von Wassily Kandinsky und Franz Marc gegründet wurde?', 'Die Brücke', 'Der Blaue Reiter', 'Dadaismus', 'Neue Sachlichkeit', 'B', 'medium', 'Der Blaue Reiter war eine prägende Gruppe des deutschen Expressionismus in München.'),
    ('Welches berühmte Wahrzeichen in Spanien wurde über mehr als 140 Jahre nach Plänen von Antoni Gaudí erbaut?', 'Alhambra', 'Sagrada Família', 'Guggenheim-Museum Bilbao', 'Mezquita von Córdoba', 'B', 'medium', 'Die Basilika Sagrada Família in Barcelona verbindet Gotik mit organischen Jugendstilformen.'),
    ('Welcher Maler schnitt sich laut Überlieferung Ende 1888 einen Teil seines linken Ohrs ab?', 'Paul Gauguin', 'Vincent van Gogh', 'Henri Matisse', 'Paul Cézanne', 'B', 'medium', 'Dies geschah nach einem heftigen Streit mit Paul Gauguin in Arles.'),
    ('Was bezeichnet in der Architektur das Wort „Fassade“?', 'Das Fundament eines Hauses', 'Die repräsentative Außenseite bzw. Vorderansicht eines Gebäudes', 'Die Dachkonstruktion aus Holz', 'Einen offenen Innenhof', 'B', 'medium', 'Besonders im Barock und in der Renaissance wurden Fassaden aufwendig gegliedert.'),
    ('Aus welchem Land stammt die weltberühmte mexikanische Malerin, die für ihre eindringlichen Selbstporträts bekannt ist?', 'Argentinien', 'Mexiko (Frida Kahlo)', 'Spanien', 'Brasilien', 'B', 'medium', 'Frida Kahlo verarbeitete in ihren oft surrealistisch angehauchten Bildern ihre eigene Lebensgeschichte und mexikanische Kultur.'),
    ('Welcher französische Bildhauer schuf die weltberühmte Bronzeplastik „Der Denker“?', 'Auguste Rodin', 'Edgar Degas', 'Constantin Brâncuși', 'Alberto Giacometti', 'A', 'medium', '„Der Denker“ entstand ursprünglich als Teil des monumentalen „Höllentors“ für ein Pariser Museum.'),
    ('Welche Kunstform bezeichnet man mit dem japanischen Begriff „Ikebana“?', 'Schwertschmiedekunst', 'Kunst des Blumensteckens', 'Teezeremonie', 'Holzschnittdruck', 'B', 'medium', 'Ikebana folgt harmonischen Prinzipien von Linie, Raum und Jahreszeit.'),
    ('Welches Museum in Madrid beherbergt Meisterwerke von Velázquez, Goya und Hieronymus Bosch?', 'Uffizien', 'Museo del Prado', 'Rijksmuseum', 'Tate Modern', 'B', 'medium', 'Der Prado zählt zu den bedeutendsten Gemäldegalerien Europas.'),

    -- Schwer (7 Fragen)
    ('Welcher niederländische Maler des 20. Jahrhunderts wurde berühmt durch strenge Gitterbilder in Rot, Gelb, Blau, Schwarz und Weiß?', 'Theo van Doesburg', 'Piet Mondrian', 'M. C. Escher', 'Karel Appel', 'B', 'hard', 'Piet Mondrian war ein Wegbereiter der abstrakten Kunst und der Bewegung „De Stijl“.'),
    ('Welcher belgische Surrealist malte eine realistische Pfeife mit der Aufschrift „Ceci n’est pas une pipe“ (Das ist keine Pfeife)?', 'Yves Tanguy', 'René Magritte', 'Paul Delvaux', 'Marcel Duchamp', 'B', 'hard', 'Mit „Der Verrat der Bilder“ (1929) stellte Magritte den Unterschied zwischen Abbild und echtem Gegenstand infrage.'),
    ('Was bezeichnet in der Kunstgeschichte der Begriff „Chiaroscuro“?', 'Besonders dicke Ölfarbenschichten', 'Ausgeprägter Hell-Dunkel-Kontrast zur räumlichen Wirkung', 'Kleine Mosaiksteinchen', 'Rahmenlose Ausstellungsmontage', 'B', 'hard', 'Meister wie Caravaggio und Rembrandt nutzten Chiaroscuro für dramatische Lichtstimmungen.'),
    ('Welcher US-Künstler prägte die Pop-Art unter anderem mit Siebdrucken von Campbell’s-Suppendosen und Marilyn Monroe?', 'Roy Lichtenstein', 'Andy Warhol', 'Keith Haring', 'Jackson Pollock', 'B', 'hard', 'Andy Warhol arbeitete in seiner New Yorker „Factory“ mit seriellen Reproduktionen aus der Konsumkultur.'),
    ('Welcher deutsche Renaissance-Künstler schuf berühmte Kupferstiche wie „Ritter, Tod und Teufel“ sowie das „Feldhasen“-Aquarell?', 'Lucas Cranach', 'Albrecht Dürer', 'Hans Holbein', 'Caspar David Friedrich', 'B', 'hard', 'Der Nürnberger Künstler Albrecht Dürer (1471–1528) gilt als bedeutendster deutscher Maler und Grafiker der Renaissance.'),
    ('Welche Epoche brachte Caspar David Friedrich und Gemälde wie „Der Wanderer über dem Nebelmeer“ hervor?', 'Klassizismus', 'Romantik', 'Rokoko', 'Realismus', 'B', 'hard', 'Die deutsche Romantik betonte Gefühl, Sehnsucht, Erhabenheit der Natur und Individualität.'),
    ('Welcher österreichische Künstler des Wiener Jugendstils malte das berühmte goldene Porträt „Der Kuss“ (1907/08)?', 'Egon Schiele', 'Gustav Klimt', 'Oskar Kokoschka', 'Friedensreich Hundertwasser', 'B', 'hard', 'Klimts „Goldene Periode“ ist durch ornamentale Blattgold-Flächen gekennzeichnet; „Der Kuss“ hängt im Belvedere in Wien.')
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
