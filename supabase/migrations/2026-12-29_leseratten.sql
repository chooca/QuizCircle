-- Neue Kinder-Spezialkategorie: Leseratten (200 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Leseratten', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der etwas schusselige Hauptheld in Jeff Kinneys berühmter Comic-Roman-Reihe?', 'Greg Heffley', 'Tom Gates', 'Timmy Flop', 'Nate Wright', 'A', 'easy', 'In „Gregs Tagebuch“ schildert Greg Heffley mit witzigen Strichzeichnungen seinen chaotischen Alltag zwischen Schule, Familie und seinem besten Freund Rupert.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der etwas schusselige Hauptheld in Jeff Kinneys berühmter Comic-Roman-Reihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das geheime Gestaltwandler-Internat in Katja Brandis’ „Woodwalkers“-Reihe?', 'Blue Reef High', 'Clearwater High', 'Redwood Academy', 'Silver Creek High', 'B', 'easy', 'An der Clearwater High in den Rocky Mountains lernen junge Gestaltwandler wie der Puma-Junge Carag, ihre tierischen und menschlichen Seiten zu meistern.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das geheime Gestaltwandler-Internat in Katja Brandis’ „Woodwalkers“-Reihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Schule in Margit Auers Buchreihe, in der Kinder sprechende Tiergefährten bekommen?', 'Schule der Fabeltiere', 'Schule der Waldtiere', 'Schule der magischen Tiere', 'Schule der wilden Tiere', 'C', 'easy', 'In „Die Schule der magischen Tiere“ bringt Mister Morrison immer wieder geheimnisvolle Tiere wie den Fuchs Rabbat oder die Schildkröte Henrietta in die Klasse.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Schule in Margit Auers Buchreihe, in der Kinder sprechende Tiergefährten bekommen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches mutige Mädchen zieht in „Die Tribute von Panem“ freiwillig für ihre Schwester in die Arena?', 'Primrose Everdeen', 'Tris Prior', 'Hazel Grace', 'Katniss Everdeen', 'D', 'easy', 'Katniss Everdeen aus Distrikt 12 wird durch ihren Mut und ihre Spotttölpel-Brosche zum Symbol des Widerstands gegen das Kapitol.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches mutige Mädchen zieht in „Die Tribute von Panem“ freiwillig für ihre Schwester in die Arena?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das magische Reich in Michael Endes „Die unendliche Geschichte“?', 'Phantásien', 'Mittelerde', 'Nimmerland', 'Lummerland', 'A', 'easy', 'Das grenzenlose Reich Phantásien wird vom geheimnisvollen „Nichts“ bedroht und kann nur durch die Fantasie eines Menschenkindes gerettet werden.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das magische Reich in Michael Endes „Die unendliche Geschichte“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berühmte Zauberwald-Klassiker von C. S. Lewis, den man durch einen alten Kleiderschrank betritt?', 'Mittelerde', 'Narnia', 'Nimmerland', 'Phantásien', 'B', 'easy', 'Die vier Pevensie-Geschwister entdecken hinter den Pelzmänteln eines Kleiderschranks das verschneite Land Narnia und den Löwen Aslan.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berühmte Zauberwald-Klassiker von C. S. Lewis, den man durch einen alten Kleiderschrank betritt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche vier wilden Katzen-Clans stehen im Mittelpunkt der riesigen Fantasy-Reihe „Warrior Cats“?', 'Sonne, Mond, Stern, Nacht', 'Wald, Berg, Meer, Wiese', 'Donner, Wind, Fluss, Schatten', 'Feuer, Wasser, Erde, Luft', 'C', 'easy', 'Hinter dem Pseudonym Erin Hunter steckt ein ganzes Autorenteam, das seit 2003 dutzende Bände über Feuerstern und die vier Clans schreibt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche vier wilden Katzen-Clans stehen im Mittelpunkt der riesigen Fantasy-Reihe „Warrior Cats“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das bekannte Jugendbuch von R. J. Palacio über den Jungen August mit einem besonderen Gesicht?', 'Stark', 'Anders', 'Mutig', 'Wunder', 'D', 'easy', '„Wunder“ (Wonder) erzählt einfühlsam aus verschiedenen Perspektiven über Ausgrenzung, Mobbing, Freundschaft und den Satz „Wähle freundlich!“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das bekannte Jugendbuch von R. J. Palacio über den Jungen August mit einem besonderen Gesicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher clevere Jugenddetektiv ermittelt mit zwei Freunden auf einem Schrottplatz?', 'Justus Jonas', 'Tim Carsten', 'Emil Tischbein', 'Kalle Blomquist', 'A', 'easy', 'Justus Jonas ist der Erste Detektiv der „Drei ???“ – seine Zentrale liegt gut versteckt unter altem Gerümpel auf dem Schrottplatz von Onkel Titus.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher clevere Jugenddetektiv ermittelt mit zwei Freunden auf einem Schrottplatz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Leserichtung liest man echte japanische Mangas traditionell?', 'Von links nach rechts', 'Von rechts nach links', 'Von unten nach oben', 'Immer von der Mitte aus', 'B', 'easy', 'Weil Japanisch traditionell von rechts nach links geschrieben wird, schlägt man Mangas für europäische Augen quasi „von hinten“ auf.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Leserichtung liest man echte japanische Mangas traditionell?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine Hobbit begibt sich in J. R. R. Tolkiens Abenteuerbuch mit dreizehn Zwergen auf Schatzsuche?', 'Frodo Beutlin', 'Samweis Gamdschie', 'Bilbo Beutlin', 'Pippin Tuk', 'C', 'easy', 'In „Der Hobbit“ zieht der gemütliche Bilbo Beutlin mit Zauberer Gandalf los, um den Zwergenschatz vom Drachen Smaug zurückzuholen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine Hobbit begibt sich in J. R. R. Tolkiens Abenteuerbuch mit dreizehn Zwergen auf Schatzsuche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches jüdische Mädchen schrieb im Zweiten Weltkrieg im Amsterdamer Hinterhaus Tagebuch?', 'Judith Kerr', 'Sophie Scholl', 'Liesel Meminger', 'Anne Frank', 'D', 'easy', 'Anne Frank nannte ihr Tagebuch liebevoll „Kitty“ – ihre bewegenden Aufzeichnungen gehören heute zum UNESCO-Weltdokumentenerbe.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches jüdische Mädchen schrieb im Zweiten Weltkrieg im Amsterdamer Hinterhaus Tagebuch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der blaue Drache, der im Fantasy-Epos „Eragon“ von Christopher Paolini aus einem Stein schlüpft?', 'Saphira', 'Smaug', 'Fuchur', 'Ohnezahn', 'A', 'easy', 'Christopher Paolini begann „Eragon“ bereits mit nur 15 Jahren – der Bauernjunge Eragon wird durch Saphira zum ersten neuen Drachenreiter.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der blaue Drache, der im Fantasy-Epos „Eragon“ von Christopher Paolini aus einem Stein schlüpft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Wolfgang Herrndorf fahren zwei Außenseiter im geklauten Lada los?', 'Sonnenallee', 'Tschick', 'Crazy', 'Krabat', 'B', 'easy', 'Maik Klingenberg und sein neuer russlanddeutscher Mitschüler Tschick erleben in den Sommerferien einen unvergesslichen Roadtrip voller Freundschaft.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Wolfgang Herrndorf fahren zwei Außenseiter im geklauten Lada los?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Detektiv aus London wohnt in der Baker Street 221B und ermittelt mit Dr. Watson?', 'Hercule Poirot', 'Kommissar Maigret', 'Sherlock Holmes', 'Philip Marlowe', 'C', 'easy', 'Sir Arthur Conan Doyle erfand Sherlock Holmes 1887 – heute gibt es in London sogar ein echtes Sherlock-Holmes-Museum an dieser Adresse.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Detektiv aus London wohnt in der Baker Street 221B und ermittelt mit Dr. Watson?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die clevere kleine Schwester von Sherlock Holmes aus Nancy Springers beliebter Krimi-Reihe?', 'Clara Holmes', 'Lydia Holmes', 'Emily Holmes', 'Enola Holmes', 'D', 'easy', 'Liest man „Enola“ rückwärts, ergibt es das englische Wort „alone“ (allein) – die eigenständige junge Detektivin wurde auch durch Netflix-Filme weltbekannt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die clevere kleine Schwester von Sherlock Holmes aus Nancy Springers beliebter Krimi-Reihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche vier Buchstaben bilden den Namen der bekannten Jugenddetektiv-Bande Tim, Karl, Klößchen und Gaby?', 'TKKG-Bande', 'Fünf Freunde', 'Die drei ???', 'Pfefferkörner', 'A', 'easy', 'Die Buch- und Hörspielreihe von Stefan Wolf spielt in einer namenlosen Millionenstadt und begleitet die vier Internatsschüler seit 1979.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche vier Buchstaben bilden den Namen der bekannten Jugenddetektiv-Bande Tim, Karl, Klößchen und Gaby?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der sprechende, kommunistische Mitbewohner in Marc-Uwe Klings Kult-Hörbüchern und Romanen?', 'Der Pinguin', 'Das Känguru', 'Der Koala', 'Der Waschbär', 'B', 'easy', 'Das Känguru zieht einfach bei Marc-Uwe ein, liebt Schnapspralinen und stellt in Berlin-Kreuzberg herrlich schräge philosophische Fragen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der sprechende, kommunistische Mitbewohner in Marc-Uwe Klings Kult-Hörbüchern und Romanen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Manga begleitet Monkey D. Ruffy und seine Piratencrew auf Schatzsuche?', 'Naruto', 'Dragon Ball', 'One Piece', 'Bleach', 'C', 'easy', 'One Piece erscheint seit 1997 und ist mit über 500 Millionen verkauften Bänden die erfolgreichste Manga-Reihe aller Zeiten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Manga begleitet Monkey D. Ruffy und seine Piratencrew auf Schatzsuche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Erich Kästner wird einem Jungen im Zug nach Berlin sein Geld gestohlen?', 'Das doppelte Lottchen', 'Pünktchen und Anton', 'Das fliegende Klassenzimmer', 'Emil und die Detektive', 'D', 'easy', 'In „Emil und die Detektive“ (1929) helfen Berliner Kinder mit „Parole Emil!“ dabei, den fiesen Dieb Herrn Grundeis quer durch die Stadt zu jagen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Erich Kästner wird einem Jungen im Zug nach Berlin sein Geld gestohlen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der tiefbegabte Junge in Andreas Steinhöfels preisgekröntem Berlin-Krimi?', 'Rico Doretti', 'Oskar Müller', 'Emil Tischbein', 'Timo Berger', 'A', 'easy', 'Rico lebt in der Dieffenbachstraße in Berlin-Kreuzberg und bildet mit dem hochbegabten Oskar, der immer einen Schutzhelm trägt, ein unschlagbares Detektiv-Duo.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der tiefbegabte Junge in Andreas Steinhöfels preisgekröntem Berlin-Krimi?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Grusel-Buchreihe von R. L. Stine lehrte schon Millionen Kinder das Gruseln?', 'Fear Street', 'Gänsehaut', 'Schattenwald', 'Nachtmahr', 'B', 'easy', '„Gänsehaut“ (Goosebumps) umfasst hunderte Gruselgeschichten von lebenden Bauchrednerpuppen bis zu verfluchten Masken.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Grusel-Buchreihe von R. L. Stine lehrte schon Millionen Kinder das Gruseln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Roald Dahl führt fünf Kinder mit Goldenen Karten in eine Süßigkeitenfabrik?', 'Matilda und die geheime Magie', 'Hexen hexen im großen Hotel', 'Charlie und die Schokoladenfabrik', 'Der fantastische Mr. Fox im Bau', 'C', 'easy', 'Der arme Junge Charlie Bucket gewinnt die letzte Goldene Karte und trifft den exzentrischen Chocolatier Willy Wonka und die Oompa-Loompas.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Roald Dahl führt fünf Kinder mit Goldenen Karten in eine Süßigkeitenfabrik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Dystopie“ als beliebtes Genre in Jugendbüchern wie „Die Tribute von Panem“?', 'Eine ideale, perfekte Traumwelt', 'Eine wahre historische Lebensgeschichte', 'Eine lustige Schulgeschichte im Comicstil', 'Eine düstere, bedrohliche Zukunftswelt', 'D', 'easy', 'Dystopien warnen vor Gefahren wie Diktatur, Überwachung oder Umweltzerstörung – das positive Gegenteil ist eine „Utopie“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Dystopie“ als beliebtes Genre in Jugendbüchern wie „Die Tribute von Panem“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die chaotische Heldin mit der indischen Blockflöte in Alice Pantermüllers Comic-Romanen?', 'Lotta Petermann', 'Conni Klawitter', 'Hanni und Nanni', 'Lola Veloso', 'A', 'easy', 'In „Mein Lotta-Leben“ kämpft Lotta gegen ihre peinliche indische Blockflöte, ihre frechen Brüder und die eingebildeten „Glämmer-Girls“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die chaotische Heldin mit der indischen Blockflöte in Alice Pantermüllers Comic-Romanen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Abenteuerklassiker von R. L. Stevenson handelt von Jim Hawkins und Long John Silver?', 'Robinson Crusoe', 'Die Schatzinsel', 'Moby-Dick', 'Der rote Korsar', 'B', 'easy', '„Die Schatzinsel“ (1883) prägte fast alle heutigen Piraten-Klischees: Schatzkarten mit rotem X, Holzbein, Papagei auf der Schulter und einsame Inseln.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Abenteuerklassiker von R. L. Stevenson handelt von Jim Hawkins und Long John Silver?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche junge Friedensnobelpreisträgerin schrieb eine Welt-Biografie über ihr Recht auf Bildung?', 'Greta Thunberg', 'Anne Frank', 'Malala Yousafzai', 'Rosa Parks', 'C', 'easy', 'Malala kämpfte mutig für das Recht von Mädchen auf Schulbildung und wurde 2014 mit nur 17 Jahren die jüngste Friedensnobelpreisträgerin aller Zeiten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche junge Friedensnobelpreisträgerin schrieb eine Welt-Biografie über ihr Recht auf Bildung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher zwölfjährige Meisterverbrecher aus Eoin Colfers Reihe trickst das Volk der Elfen aus?', 'Percy Jackson', 'Alex Rider', 'Ender Wiggin', 'Artemis Fowl', 'D', 'easy', 'Artemis Fowl verbindet klassische irische Feen-Mythologie mit moderner Hightech, Spionage und viel britischem Humor.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher zwölfjährige Meisterverbrecher aus Eoin Colfers Reihe trickst das Volk der Elfen aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher eitle Skelett-Detektiv ermittelt in Derek Landys Reihe zusammen mit Walküre Unruh?', 'Skulduggery Pleasant', 'Lockwood & Co. Team', 'Dschinn Bartimäus', 'Jack Skellington', 'A', 'easy', 'Skulduggery Pleasant ist ein wortgewandter, ziemlich eitler Zauberer-Detektiv, der nach seinem Tod einfach als sprechendes Skelett weiterermittelt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher eitle Skelett-Detektiv ermittelt in Derek Landys Reihe zusammen mit Walküre Unruh?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man einen langen Comic in Buchform, der eine tiefgründige Geschichte wie ein Roman erzählt?', 'Manga-Heft', 'Graphic Novel', 'Bilderbogen', 'Cartoon-Strip', 'B', 'easy', 'Graphic Novels behandeln oft ernste Themen wie Geschichte, Identität oder Flucht (z. B. „Maus“ oder „Persepolis“) mit ausdrucksstarken Zeichnungen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man einen langen Comic in Buchform, der eine tiefgründige Geschichte wie ein Roman erzählt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher große Wettbewerb des Deutschen Buchhandels findet jedes Jahr in allen 6. Klassen statt?', 'Lesekönig-Pokal', 'Buch-Olympiade', 'Vorlesewettbewerb', 'Jugend liest', 'C', 'easy', 'Der Vorlesewettbewerb des Deutschen Buchhandels existiert seit 1959 – jedes Jahr machen rund 600.000 Sechstklässlerinnen und Sechstklässler mit.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher große Wettbewerb des Deutschen Buchhandels findet jedes Jahr in allen 6. Klassen statt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Jugendbuch von Louis Sachar schickt Stanley Yelnats zum Graben in ein Wüstencamp?', 'Sand', 'Wüste', 'Schatten', 'Löcher', 'D', 'easy', 'In „Löcher“ (Holes) müssen Jugendliche in Camp Green Lake jeden Tag ein anderthalb Meter tiefes Loch graben – angeblich zur Charakterbildung, doch dahinter steckt ein Geheimnis!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Jugendbuch von Louis Sachar schickt Stanley Yelnats zum Graben in ein Wüstencamp?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Judith Kerr schildert die Flucht einer jüdischen Familie 1933 aus Berlin?', 'Als Hitler das rosa Kaninchen stahl', 'Das Tagebuch der jungen Anne Frank', 'Der Junge im gestreiften Pyjama', 'Damals war es mein Freund Friedrich', 'A', 'easy', 'Judith Kerr verarbeitete ihre eigene Kindheitsflucht über die Schweiz und Frankreich nach London in einem der bewegendsten deutschen Jugendbücher.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Judith Kerr schildert die Flucht einer jüdischen Familie 1933 aus Berlin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Andy Weir baut Astronaut Mark Watney allein auf dem Mars Kartoffeln an?', 'Der Astronaut', 'Der Marsianer', 'Die Mars-Chroniken', 'Roter Planet', 'B', 'easy', 'Mit jeder Menge Humor, Botanik und Physik kämpft sich Mark Watney in „Der Marsianer“ auf dem Roten Planeten durch, bis die NASA ihn retten kann.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Andy Weir baut Astronaut Mark Watney allein auf dem Mars Kartoffeln an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher fröhliche Junge lebt in Michael Endes Klassiker auf der kleinen Insel Lummerland?', 'Momo', 'Bastian', 'Jim Knopf', 'Krabat', 'C', 'easy', 'Zusammen mit Lukas dem Lokomotivführer und der Dampflok Emma reist Jim Knopf nach Mandala, um Prinzessin Li Si zu retten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher fröhliche Junge lebt in Michael Endes Klassiker auf der kleinen Insel Lummerland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Comic-Roman-Held von Liz Pichon liebt Kekse, Zeichnen und seine Band „Dog Zombies“?', 'Greg Heffley', 'Timmy Flop', 'Big Nate', 'Tom Gates', 'D', 'easy', 'Die „Tom Gates“-Bücher sehen aus wie ein echtes, vollgekritzeltes Schüler-Notizbuch voller witziger Ausreden für vergessene Hausaufgaben.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Comic-Roman-Held von Liz Pichon liebt Kekse, Zeichnen und seine Band „Dog Zombies“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die große, magische Fantasy-Reihe von Shannon Messenger über das elfische Mädchen Sophie Foster?', 'Keeper of the Lost Cities', 'School for Good and Evil', 'The Land of Stories', 'Nevermoor und Wundergilde', 'A', 'easy', 'Sophie Foster kann Gedanken lesen und entdeckt mit zwölf Jahren, dass sie eigentlich aus der verborgenen Welt der Elfen stammt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die große, magische Fantasy-Reihe von Shannon Messenger über das elfische Mädchen Sophie Foster?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Cornelia Funke handelt von einer Straßenkinder-Bande in Venedig?', 'Tintenherz', 'Herr der Diebe', 'Drachenreiter', 'Reckless', 'B', 'easy', 'Die Brüder Prosper und Bo verstecken sich in einem alten verlassenen Kino in Venedig und erleben ein Abenteuer um ein geheimnisvolles Holzkarussell.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Cornelia Funke handelt von einer Straßenkinder-Bande in Venedig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den kurzen Einführungstext auf der Rückseite eines Buches, der Lust aufs Lesen macht?', 'Vorwort', 'Epilog', 'Klappentext', 'Impressum', 'C', 'easy', 'Der Name stammt von den umgeschlagenen Papierklappen am Schutzumschlag von Hardcover-Büchern, auf denen die Beschreibung früher stand.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den kurzen Einführungstext auf der Rückseite eines Buches, der Lust aufs Lesen macht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher junge Ninja in Orange träumt in Masashi Kishimotos Manga davon, Hokage zu werden?', 'Ruffy', 'Son Goku', 'Tanjiro', 'Naruto', 'D', 'easy', 'Naruto Uzumaki wird anfangs in seinem Dorf ausgegrenzt, gewinnt aber durch Ausdauer, Mut und Teamgeist die Herzen aller.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher junge Ninja in Orange träumt in Masashi Kishimotos Manga davon, Hokage zu werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Gruselbuch von Neil Gaiman spielt hinter einer Tür in einer Welt mit Knopfaugen?', 'Coraline', 'Nevermoor', 'Lockwood', 'Gänsehaut', 'A', 'easy', 'In der anderen Welt scheinen die „andere Mutter“ und der „andere Vater“ anfangs viel netter – bis sie Coraline für immer dabehalten wollen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Gruselbuch von Neil Gaiman spielt hinter einer Tür in einer Welt mit Knopfaugen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Morton Rhue zeigt in einem Schulexperiment, wie eine Diktatur entsteht?', 'Die Wolke', 'Die Welle', 'Der Sturm', 'Die Mauer', 'B', 'easy', '„Die Welle“ basiert auf einem echten Experiment des Geschichtslehrers Ron Jones 1967 an einer Highschool in Kalifornien.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Morton Rhue zeigt in einem Schulexperiment, wie eine Diktatur entsteht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Detektiv-Manga schrumpft ein Oberschüler durch Gift wieder zum Grundschüler?', 'Death Note', 'Spy x Family', 'Detektiv Conan', 'One Piece', 'C', 'easy', 'Shinichi Kudo löst als kleiner Conan Edogawa mit cleveren Erfindungen wie der Stimmentransformer-Fliege hunderte knifflige Kriminalfälle.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Detektiv-Manga schrumpft ein Oberschüler durch Gift wieder zum Grundschüler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Jugendbuch von Gudrun Pausewang warnte 1987 vor den Folgen eines Atomunfalls?', 'Die Welle', 'Der Nebel', 'Die Asche', 'Die Wolke', 'D', 'easy', 'Nach der Reaktorkatastrophe von Tschernobyl 1986 schrieb Pausewang „Die Wolke“ – das Buch gewann den Deutschen Jugendliteraturpreis und regte riesige Debatten an.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Jugendbuch von Gudrun Pausewang warnte 1987 vor den Folgen eines Atomunfalls?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das besondere Nachwort oder Abschlusskapitel eines Romans, das oft Jahre später spielt?', 'Epilog', 'Prolog', 'Klappe', 'Glossar', 'A', 'easy', 'Der Prolog steht ganz am Anfang vor Kapitel 1, der Epilog bildet am Ende einen runden Ausblick auf die Zukunft der Figuren.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das besondere Nachwort oder Abschlusskapitel eines Romans, das oft Jahre später spielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Jules Verne schickt Phileas Fogg auf eine schnelle Wette rund um die Erde?', 'Reise zum Mond', 'In 80 Tagen um die Welt', 'Die geheimnisvolle Insel', 'Reise zum Mittelpunkt', 'B', 'easy', 'Phileas Fogg und sein Diener Passepartout gewinnen die Wette am Ende nur dank eines genialen Tricks: Weil sie nach Osten reisten, gewannen sie an der Datumsgrenze einen ganzen Tag!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Jules Verne schickt Phileas Fogg auf eine schnelle Wette rund um die Erde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weltbekannte Comic-Cowboy von Morris zieht angeblich schneller als sein eigener Schatten?', 'Tim', 'Asterix', 'Lucky Luke', 'Spirou', 'C', 'easy', 'Lucky Luke reitet auf seinem schlauen Pferd Jolly Jumper und jagt immer wieder die vier tollpatschigen Dalton-Brüder.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weltbekannte Comic-Cowboy von Morris zieht angeblich schneller als sein eigener Schatten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Erich Kästner entdecken sich Zwillinge im Ferienheim und tauschen Rollen?', 'Pünktchen und Anton', 'Emil und die Detektive', 'Fliegendes Klassenzimmer', 'Das doppelte Lottchen', 'D', 'easy', 'Luise aus Wien und Lotte aus München tauschen kurzerhand Frisur und Wohnort, um ihre geschiedenen Eltern wieder zusammenzubringen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Erich Kästner entdecken sich Zwillinge im Ferienheim und tauschen Rollen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Meerestier ist die Verwandlungsgestalt von Tiago, dem Helden in Katja Brandis’ „Seawalkers“-Reihe?', 'Tigerhai', 'Delfin', 'Orca', 'Seelöwe', 'A', 'easy', '„Seawalkers“ ist das erfolgreiche Schwester-Abenteuer zu „Woodwalkers“ und spielt an der Blue Reef High in Florida.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Meerestier ist die Verwandlungsgestalt von Tiago, dem Helden in Katja Brandis’ „Seawalkers“-Reihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Staatspreis ehrt seit 1956 die besten Kinder- und Jugendbücher?', 'Goldener Buchpreis', 'Jugendliteraturpreis', 'Leseratten-Auszeichnung', 'Großer Kinderbuchpreis', 'B', 'easy', 'Beim Deutschen Jugendliteraturpreis gibt es neben der Kritikerjury auch eine eigene unabhängige Jugendjury, die ihren ganz eigenen Favoriten kürt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Staatspreis ehrt seit 1956 die besten Kinder- und Jugendbücher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte belgische Comic-Reporter reist mit seinem kleinen weißen Hund Struppi um die Welt?', 'Spirou', 'Asterix', 'Tim', 'Gaston', 'C', 'easy', '„Tim und Struppi“ von Hergé erschien ab 1929 und prägte den klaren europäischen Comic-Zeichenstil der „Ligne claire“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte belgische Comic-Reporter reist mit seinem kleinen weißen Hund Struppi um die Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Buch von Angie Thomas thematisiert mutig Rassismus, Zivilcourage und soziale Gerechtigkeit?', 'All die perfekten Tage', 'Tschick auf großer Tour', 'Die Welle in der Schule', 'The Hate U Give', 'D', 'easy', 'Die 16-jährige Starr Carter wird Zeugin von Polizeigewalt an ihrem besten Freund Khalil und findet in „The Hate U Give“ ihre eigene starke Stimme.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Buch von Angie Thomas thematisiert mutig Rassismus, Zivilcourage und soziale Gerechtigkeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Science-Fiction-Abenteuer von Ernest Cline spielt fast ganz in der VR-Welt „OASIS“?', 'Ready Player One', 'Ender’s Game', 'Warcross', 'Erebos', 'A', 'easy', 'In „Ready Player One“ jagt Teenager Wade Watts nach drei versteckten Schlüsseln und Easter Eggs aus der Gaming- und 80er-Popkultur.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Science-Fiction-Abenteuer von Ernest Cline spielt fast ganz in der VR-Welt „OASIS“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher beliebte Jugend-Comic von Rachel Renée Russell ist das witzige Tagebuch-Gegenstück zu Gregs Tagebuch?', 'Lotta-Leben', 'Dork Diaries', 'Tom Gates', 'Big Nate', 'B', 'easy', 'In „Dork Diaries – Nikkis Tagebuch“ erzählt Nikki Maxwell mit vielen Zeichnungen von ihrer neuen Schule, ihren Freundinnen und fiesen Zicken.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher beliebte Jugend-Comic von Rachel Renée Russell ist das witzige Tagebuch-Gegenstück zu Gregs Tagebuch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Abenteuerklassiker von Mark Twain erzählt von einer Floßfahrt auf dem Mississippi?', 'Die Schatzinsel', 'Robinson Crusoe', 'Huckleberry Finn', 'Oliver Twist', 'C', 'easy', 'Huckleberry Finn flieht gemeinsam mit dem versklavten Jim auf einem Holzfloß – das Buch gilt als Klassiker über Freiheit und Freundschaft.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Abenteuerklassiker von Mark Twain erzählt von einer Floßfahrt auf dem Mississippi?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Jack London handelt vom Haushund Buck im Goldrausch in Alaska?', 'Wolfsblut', 'Lassie', 'Black Beauty', 'Ruf der Wildnis', 'D', 'easy', 'In „Ruf der Wildnis“ (1903) muss sich Buck im eiskalten Klondike gegen Kälte, Hunger und Rivalen behaupten und folgt schließlich dem Ruf der Wölfe.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Jack London handelt vom Haushund Buck im Goldrausch in Alaska?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher junge Meisterdetektiv aus Astrid Lindgrens Krimis ermittelt in einer Kleinstadt?', 'Kalle Blomquist', 'Emil Tischbein', 'Justus Jonas', 'Kommissar Kugelblitz', 'A', 'easy', 'Zusammen mit Anders und Eva-Lotta kämpft Kalle Blomquist im „Krieg der Rosen“ und schnappt ganz nebenbei echte Juwelendiebe.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher junge Meisterdetektiv aus Astrid Lindgrens Krimis ermittelt in einer Kleinstadt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Ding sollte man laut „Per Anhalter durch die Galaxis“ im All immer dabeihaben?', 'Einen Kompass', 'Ein Handtuch', 'Einen Regenschirm', 'Eine Taschenlampe', 'B', 'easy', 'Ein Handtuch dient als Decke, Segel, Schutz vor giftigen Dämpfen und signalisiert im All sofort, dass jemand ein extrem gut organisierter Reisender ist!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Ding sollte man laut „Per Anhalter durch die Galaxis“ im All immer dabeihaben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Fantasy-Reihe von Philip Pullman hat jeder Mensch einen tierischen „Dæmon“?', 'Die Chroniken von Narnia', 'Der Herr der Ringe', 'Der Goldene Kompass', 'Das Lied der Krähen', 'C', 'easy', 'In „Der Goldene Kompass“ (His Dark Materials) reist die mutige Lyra mit ihrem gestaltwandelnden Dæmon Pantalaimon bis in den hohen Norden zu Panzerbären.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Fantasy-Reihe von Philip Pullman hat jeder Mensch einen tierischen „Dæmon“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Lois Lowry zeigt eine scheinbar perfekte Welt ganz ohne Farben und Gefühle?', 'Die Bestimmung', 'Die Auswahl', 'Die Wolke', 'The Giver', 'D', 'easy', 'In „Hüter der Erinnerung“ (The Giver) wird der zwölfjährige Jonas auserwählt, als Einziger alle echten Erinnerungen der Menschheit zu bewahren.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Lois Lowry zeigt eine scheinbar perfekte Welt ganz ohne Farben und Gefühle?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Jonathan Stroud jagen Jugendliche gefährliche Geister in London?', 'Lockwood & Co.', 'Skulduggery', 'Artemis Fowl', 'Bartimäus', 'A', 'easy', 'Die kleine Geisterjäger-Agentur von Anthony Lockwood, Lucy Carlyle und George Cubbins ermittelt mit Degen, Eisenketten und Magnesiumfackeln.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Jonathan Stroud jagen Jugendliche gefährliche Geister in London?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche dreizehnstellige Nummer auf der Buchrückseite kennzeichnet jede Ausgabe eindeutig?', 'IBAN-Nummer', 'ISBN-Nummer', 'ISSN-Nummer', 'PIN-Nummer', 'B', 'easy', 'ISBN steht für „Internationale Standardbuchnummer“ – damit findet jede Buchhandlung weltweit innerhalb von Sekunden exakt das gesuchte Buch.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche dreizehnstellige Nummer auf der Buchrückseite kennzeichnet jede Ausgabe eindeutig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Manga dreht sich um einen Spion, eine Killerin und ein gedankenlesendes Mädchen?', 'One Piece', 'Demon Slayer', 'Spy x Family', 'Detektiv Conan', 'C', 'easy', 'In „Spy x Family“ spielen Loid, Yor und die kleine Erdnuss-Liebhaberin Anya eine Scheinfamilie – und nur Anya kennt die Geheimnisse aller anderen!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Manga dreht sich um einen Spion, eine Killerin und ein gedankenlesendes Mädchen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von George Orwell prägte die Warnung „Big Brother is watching you“?', 'Fahrenheit', 'Schöne Welt', 'Tierfarm', '1984', 'D', 'easy', 'In „1984“ (erschienen 1949) überwachen Televisoren jeden Schritt der Bürger, und die Gedankenpolizei kontrolliert sogar die Sprache („Neusprech“).'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von George Orwell prägte die Warnung „Big Brother is watching you“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Fabel“ als kurze, oft sehr lehrreiche Literaturgattung?', 'Tiergeschichte mit einer Moral am Ende', 'Langes Gedicht über historische Schlachten', 'Spannender Krimi mit falschen Spuren', 'Wahre Biografie einer berühmten Person', 'A', 'easy', 'In Fabeln (wie von Äsop oder Lessing) tragen Tiere typische menschliche Eigenschaften – etwa der schlaue Fuchs oder der eitle Rabe.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Fabel“ als kurze, oft sehr lehrreiche Literaturgattung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Ray Bradbury verbrennen Feuerwehrleute verbotene Bücher?', 'Roman 1984', 'Fahrenheit 451', 'Die Wolke', 'The Giver', 'B', 'easy', '451 Grad Fahrenheit (rund 233 Grad Celsius) gilt im Roman als die Temperatur, bei der Buchpapier Feuer fängt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Ray Bradbury verbrennen Feuerwehrleute verbotene Bücher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den berühmten Erzähler-Typ, bei dem die Hauptfigur selbst in der „Ich“-Form berichtet?', 'Allwissender Erzähler', 'Neutraler Erzähler', 'Ich-Erzähler', 'Außen-Erzähler', 'C', 'easy', 'Durch einen Ich-Erzähler erlebt man Gedanken und Gefühle der Hauptfigur hautnah mit – weiß aber auch immer nur so viel wie sie selbst.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den berühmten Erzähler-Typ, bei dem die Hauptfigur selbst in der „Ich“-Form berichtet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Comic-Taschenbuchreihe sammelt seit 1967 jeden Monat Donald-Duck-Storys?', 'Micky Maus Heft', 'Fix und Foxi', 'Yps mit Gimmick', 'Lustiges Taschenbuch', 'D', 'easy', 'Das Lustige Taschenbuch (LTB) zählt inzwischen weit über 590 Bände – viele der kreativsten Entenhausen-Geschichten stammen tatsächlich aus Italien.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Comic-Taschenbuchreihe sammelt seit 1967 jeden Monat Donald-Duck-Storys?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Jugendbuch von Michael Gerard Bauer handelt witzig von Mobbing wegen eines Namens?', 'Nennt mich nicht Ismael!', 'Wunder von R. J. Palacio', 'Rico und die Tieferschatten', 'Tschick auf großer Fahrt', 'A', 'easy', 'Ismael Leseur entdeckt im Debattierclub seiner Schule, dass Schlagfertigkeit und echte Freunde die beste Waffe gegen Mobber sind.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Jugendbuch von Michael Gerard Bauer handelt witzig von Mobbing wegen eines Namens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der vorlaute, 5.000 Jahre alte Dschinn in Jonathan Strouds London-Trilogie?', 'Aladdin', 'Bartimäus', 'Skulduggery', 'Merlin', 'B', 'easy', 'Der freche Dämon Bartimäus wird vom jungen Zauberlehrling Nathanael beschworen und kommentiert das Geschehen mit urkomischen Fußnoten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der vorlaute, 5.000 Jahre alte Dschinn in Jonathan Strouds London-Trilogie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Roald Dahl handelt von einem freundlichen Riesen, der gute Träume fängt?', 'Matilda bei Dahl', 'Hexen hexen', 'Sophiechen und Riese', 'Danny der Champion', 'C', 'easy', 'Im Englischen heißt das Buch „The BFG“ (Big Friendly Giant) – der Riese bläst Kindern mit einer langen Trompete schöne Träume ins Schlafzimmer.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Roald Dahl handelt von einem freundlichen Riesen, der gute Träume fängt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Sci-Fi-Buch von H. G. Wells (1895) schickt einen Erfinder weit in die Zukunft?', 'Krieg der Welten', 'Der Unsichtbare', 'Reise zum Mond', 'Die Zeitmaschine', 'D', 'easy', 'In „Die Zeitmaschine“ begegnet der Zeitreisende im Jahr 802.701 den friedlichen Eloi an der Oberfläche und den düsteren Morlocks unter der Erde.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Sci-Fi-Buch von H. G. Wells (1895) schickt einen Erfinder weit in die Zukunft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Manga will Tanjiro nach einem Dämonenangriff seine Schwester Nezuko retten?', 'Demon Slayer', 'Attack on Titan', 'My Hero Academia', 'Jujutsu Kaisen', 'A', 'easy', '„Demon Slayer“ (Kimetsu no Yaiba) brach in Japan alle Verkaufs- und Kinorekorde und begeistert Fans mit seiner kunstvollen Optik.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Manga will Tanjiro nach einem Dämonenangriff seine Schwester Nezuko retten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine Buchsammlung aus Kurzgeschichten oder Gedichten mehrerer Autoren?', 'Trilogie', 'Anthologie', 'Biografie', 'Chronik', 'B', 'easy', 'Das griechische Wort „Anthologie“ bedeutet poetisch „Blütenlese“ – wie ein bunter Strauß aus verschiedenen Texten zu einem gemeinsamen Thema.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine Buchsammlung aus Kurzgeschichten oder Gedichten mehrerer Autoren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Bildergeschichten-Klassiker von 1865 erzählt von sieben frechen Streichen?', 'Struwwelpeter', 'Vater und Sohn', 'Max und Moritz', 'Nick Knatterton', 'C', 'easy', 'Mit seinen Bildergeschichten in Knittelversen („Dieses war der erste Streich…“) gilt Wilhelm Busch als wichtiger Vorläufer moderner Comics.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Bildergeschichten-Klassiker von 1865 erzählt von sieben frechen Streichen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von S. E. Hinton (geschrieben mit 16!) handelt von den Greasers und Socs?', 'Tschick', 'Die Welle', 'Löcher', 'Die Outsider', 'D', 'easy', '„Die Outsider“ (1967) handelt von sozialer Ungleichheit, Zusammenhalt unter Freunden und prägte das berühmte Zitat „Stay gold, Ponyboy“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von S. E. Hinton (geschrieben mit 16!) handelt von den Greasers und Socs?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man Romane, die das Erwachsenwerden und die Selbstfindung Jugendlicher zeigen?', 'Coming-of-Age', 'Science-Fiction', 'Historienroman', 'Kurzgeschichte', 'A', 'easy', 'In Coming-of-Age-Geschichten (wie „Tschick“ oder „Der Fänger im Roggen“) erleben junge Figuren erste große Entscheidungen, Freundschaften und Umbrüche.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man Romane, die das Erwachsenwerden und die Selbstfindung Jugendlicher zeigen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Junge aus Malawi baute aus Schrott ein Windrad gegen Dürre und schrieb darüber?', 'Malala Yousafzai', 'William Kamkwamba', 'Nelson Mandela', 'Wangari Maathai', 'B', 'easy', 'Mit nur 14 Jahren brachte sich William Kamkwamba das Wissen aus alten Physikbüchern der Dorfbibliothek bei und brachte seinem Dorf Strom und Wasser!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Junge aus Malawi baute aus Schrott ein Windrad gegen Dürre und schrieb darüber?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Erich Kästner erzählt von Internatsschülern vor Weihnachten?', 'Emil und die Detektive', 'Das doppelte Lottchen', 'Das fliegende Klassenzimmer', 'Pünktchen und Anton', 'C', 'easy', 'In „Das fliegende Klassenzimmer“ (1933) stehen Mut, echte Freundschaft und der herzensgute Lehrer Justus im Mittelpunkt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Erich Kästner erzählt von Internatsschülern vor Weihnachten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Krimi-Autorin erfand neben Hercule Poirot auch die kluge Miss Marple?', 'Arthur Conan Doyle', 'Edgar Allan Poe', 'Georges Simenon', 'Agatha Christie', 'D', 'easy', 'Agatha Christie ist mit über zwei Milliarden verkauften Büchern die erfolgreichste Romanautorin der gesamten Weltgeschichte.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Krimi-Autorin erfand neben Hercule Poirot auch die kluge Miss Marple?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Roman von Janne Teller ruft Pierre Anthon vom Pflaumenbaum, alles sei sinnlos?', 'Nichts – Was im Leben wichtig ist', 'Alles – Was wir heute glauben', 'Niemand – Wer wir morgen sind', 'Irgendwo – Wo die Träume leben', 'A', 'medium', 'Um Pierre Anthon vom Sinn des Lebens zu überzeugen, errichten seine Mitschüler einen „Berg aus Bedeutung“ – ein packendes Buch zum Diskutieren über Werte und Gruppendruck.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Roman von Janne Teller ruft Pierre Anthon vom Pflaumenbaum, alles sei sinnlos?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht das moderne Buchgenre „Cli-Fi“ rund um Dürren, Stürme und Umweltkrisen?', 'Classic Fiction', 'Climate Fiction', 'Click Fiction', 'Club Fiction', 'B', 'medium', 'Climate Fiction (wie „Dry“ von Neal & Jarrod Shusterman) macht den Klimawandel durch packende Überlebensgeschichten greifbar.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht das moderne Buchgenre „Cli-Fi“ rund um Dürren, Stürme und Umweltkrisen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Neal & Jarrod Shusterman versiegt in Kalifornien plötzlich alles Wasser?', 'Burn', 'Storm', 'Dry', 'Flood', 'C', 'medium', 'Nach dem sogenannten „Tap-Out“ bricht in „Dry“ innerhalb von Tagen die normale Ordnung zusammen – ein spannender Thriller über Zusammenhalt in der Klimakrise.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Neal & Jarrod Shusterman versiegt in Kalifornien plötzlich alles Wasser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Thriller von Ursula Poznanski eskaliert ein Mittelalter-Rollenspiel im Wald?', 'Erebos', 'Elanus', 'Cryptos', 'Saeculum', 'D', 'medium', 'In „Saeculum“ beginnt ein harmloses Live-Rollenspiel plötzlich unheimlich real zu werden, als ein alter Fluch und mysteriöse Unfälle die Gruppe abschneiden.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Thriller von Ursula Poznanski eskaliert ein Mittelalter-Rollenspiel im Wald?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche drei „Robotergesetze“ formulierte Sci-Fi-Autor Isaac Asimov im Jahr 1942?', 'Kein Schaden, Gehorsam, Selbstschutz', 'Lernen, Sprechen und Denken', 'Arbeiten, Sparen und Helfen', 'Prüfen, Melden und Abschalten', 'A', 'medium', 'Ein Roboter darf keinen Menschen verletzen (1), muss Befehlen gehorchen, solange sie Gesetz 1 nicht widersprechen (2), und sich selbst schützen (3).'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche drei „Robotergesetze“ formulierte Sci-Fi-Autor Isaac Asimov im Jahr 1942?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Jugendbuch von Hans Peter Richter schildert das Ende einer Freundschaft ab 1933?', 'Die Welle in der Schule', 'Damals war es Friedrich', 'Krabat in der Mühle', 'Stern ohne Himmel', 'B', 'medium', 'In kurzen, eindringlichen Kapiteln verfolgt das Buch, wie der jüdische Nachbarsjunge Friedrich Schneider ab 1933 Schritt für Schritt ausgegrenzt wird.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Jugendbuch von Hans Peter Richter schildert das Ende einer Freundschaft ab 1933?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugend-Sci-Fi-Roman von Marie Lu spielt in einer Zukunft, in der alle ein riesiges VR-Spiel spielen?', 'Ready Player One', 'Ender’s Game', 'Warcross', 'Cryptos', 'C', 'medium', 'Die junge Hackerin Emika Chen wird versehentlich weltberühmt, als sie das Eröffnungsspiel der Warcross-Meisterschaft stört, und wird nach Tokio eingeladen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugend-Sci-Fi-Roman von Marie Lu spielt in einer Zukunft, in der alle ein riesiges VR-Spiel spielen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Satire von Marc-Uwe Kling liefern Algorithmen ungefragt angebliche Wunschprodukte?', 'Känguru-Chroniken', 'Neuland', 'Algorithmia', 'QualityLand', 'D', 'medium', 'In „QualityLand“ bekommt Maschinenverschrotter Peter Arbeitsloser plötzlich einen völlig unerwünschten rosa Delfinvibrator geliefert – und das System weigert sich, einen Fehler zuzugeben!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Satire von Marc-Uwe Kling liefern Algorithmen ungefragt angebliche Wunschprodukte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine gelbe Fisch übersetzt in „Per Anhalter durch die Galaxis“ jede Sprache?', 'Babelfisch', 'Sternenfisch', 'Galaxienfisch', 'Vogonenfisch', 'A', 'medium', 'Der Babelfisch ernährt sich von Gehirnwellen und gibt direkt die übersetzte Bedeutung weiter – nach ihm wurde später sogar einer der ersten Online-Übersetzer benannt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine gelbe Fisch übersetzt in „Per Anhalter durch die Galaxis“ jede Sprache?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Thriller von Mirjam Mous erwacht ein Junge ohne jede Erinnerung in der Steppe?', 'Maze Runner', 'Boy 7', 'Erebos', 'Gone', 'B', 'medium', 'In „Boy 7“ entdeckt der namenlose Junge auf seinem Handy eine eigene Sprachnachricht an sich selbst – mit der dringenden Warnung, auf keinen Fall die Polizei zu rufen!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Thriller von Mirjam Mous erwacht ein Junge ohne jede Erinnerung in der Steppe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Fantasy-Reihe von Jessica Townsend gelangt Morrigan Crow in eine magische Stadt?', 'Lost Cities', 'Skulduggery', 'Nevermoor', 'Woodwalkers', 'C', 'medium', 'In „Nevermoor – Fluch und Wunder“ rettet der exzentrische Jupiter North Morrigan vor dem sicheren Tod und meldet sie bei der geheimnisvollen Wundergilde an.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Fantasy-Reihe von Jessica Townsend gelangt Morrigan Crow in eine magische Stadt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Spruch steht auf der Visitenkarte der Detektive von „Die drei ???“?', 'Kein Fall zu schwer', 'Wir finden jede Spur', 'Immer auf der Jagd', 'Wir übernehmen jeden Fall', 'D', 'medium', 'Auf der legendären weißen Visitenkarte stehen außerdem die drei bunten Fragezeichen (weiß, blau, rot) für das Unbekannte und Rätselhafte.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Spruch steht auf der Visitenkarte der Detektive von „Die drei ???“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jugendbuch von Scott Westerfeld werden alle mit 16 zwangsweise operiert?', 'Uglies', 'Selection', 'Scythe', 'Legend', 'A', 'medium', '„Uglies“ (Pretty – Schönheit ist eine Lüge) regt stark zum Nachdenken über Schönheitsideale, Anpassungsdruck und echte Individualität an.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jugendbuch von Scott Westerfeld werden alle mit 16 zwangsweise operiert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen bunte Digital-Comics aus Südkorea zum vertikalen Scrollen am Handy?', 'Mangas', 'Webtoons', 'Graphic Strips', 'Animes', 'B', 'medium', 'Webtoons (wie „Solo Leveling“ oder „Lore Olympus“) sind bunt, für Handybildschirme optimiert und erobern inzwischen auch gedruckt die deutschen Buchhandlungen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen bunte Digital-Comics aus Südkorea zum vertikalen Scrollen am Handy?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sci-Fi-Roman von Orson Scott Card schickt ein Wunderkind auf eine Kampfschule im All?', 'Ready Player One', 'Wüstenplanet', 'Ender’s Game', 'Red Rising', 'C', 'medium', '„Ender’s Game – Das große Spiel“ stellt tiefgründige Fragen über Krieg, Manipulation von Kindern und Empathie mit vermeintlichen Feinden.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sci-Fi-Roman von Orson Scott Card schickt ein Wunderkind auf eine Kampfschule im All?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die drei großen literarischen Hauptgattungen im Deutschunterricht?', 'Roman, Novelle, Märchen', 'Krimi, Fantasy, Sachbuch', 'Prosa, Reim, Dialog', 'Epik, Lyrik, Dramatik', 'D', 'medium', 'Epik steht für erzählende Texte (Romane, Kurzgeschichten), Lyrik für Gedichte und Dramatik für Theaterstücke.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die drei großen literarischen Hauptgattungen im Deutschunterricht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Thriller von Ursula Poznanski verbindet eine Schnitzeljagd per Geocaching mit Krimis?', 'Fünf', 'Erebos', 'Saeculum', 'Layers', 'A', 'medium', 'In „Fünf“ führt eine makabre Geocaching-Spur die Salzburger Ermittlerin Beatrice Kaspary von Versteck zu Versteck.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Thriller von Ursula Poznanski verbindet eine Schnitzeljagd per Geocaching mit Krimis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendroman von Ruta Sepetys spielt 1989 in der rumänischen Diktatur?', 'Die Bücherdiebin', 'I Must Betray You', 'Salz für die See', 'Die Welle', 'B', 'medium', 'In „I Must Betray You“ wird der 17-jährige Cristian vom Geheimdienst gezwungen, Freunde und Familie auszuspionieren – bis er selbst zurückschlägt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendroman von Ruta Sepetys spielt 1989 in der rumänischen Diktatur?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den berühmten Comic-Zeichner, der Dagobert Duck, Daniel Düsentrieb und die Panzerknacker erfand?', 'Walt Disney', 'Don Rosa', 'Carl Barks', 'Hergé', 'C', 'medium', 'Carl Barks („Der gute Zeichner“) prägte Entenhausen über Jahrzehnte – seine genialen Geschichten begeistern bis heute Kinder wie Erwachsene.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den berühmten Comic-Zeichner, der Dagobert Duck, Daniel Düsentrieb und die Panzerknacker erfand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Michael Grant verschwinden plötzlich alle Menschen über 14 Jahre?', 'Maze Runner', 'Fliegeninsel', 'Die Auswahl', 'Gone', 'D', 'medium', 'Eine riesige, undurchdringliche Kuppel schließt die Kinder und Jugendlichen in „Gone“ ein – ohne Erwachsene müssen sie plötzlich eigene Regeln finden.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Michael Grant verschwinden plötzlich alle Menschen über 14 Jahre?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von William Golding erzählt von gestrandeten Jungen auf einer einsamen Insel?', 'Herr der Fliegen', 'Die Schatzinsel', 'Robinson Crusoe', 'Die Outsider', 'A', 'medium', '„Herr der Fliegen“ (1954) ist ein weltbekanntes Gedankenexperiment über Macht, Gruppendruck und die Frage, wie stabil Zivilisation ohne Regeln ist.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von William Golding erzählt von gestrandeten Jungen auf einer einsamen Insel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Fantasy-Reihe von Rick Riordan über nordische Götter spielt in Boston und Walhall?', 'Percy Jackson', 'Magnus Chase', 'Die Kane-Chroniken', 'Helden des Olymp', 'B', 'medium', 'Magnus Chase ist übrigens der Cousin von Annabeth Chase aus „Percy Jackson“ und landet schon im ersten Kapitel in Odins Kriegerhalle Walhall!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Fantasy-Reihe von Rick Riordan über nordische Götter spielt in Boston und Walhall?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Jules Verne führt durch einen isländischen Vulkan tief ins Erdinnere?', 'In 80 Tagen um die Welt', 'Die geheimnisvolle Insel', 'Reise zum Mittelpunkt der Erde', 'Von der Erde zum Mond', 'C', 'medium', 'Tief unter der Erdkruste entdecken die Forscher einen riesigen unterirdischen Ozean und sogar lebende Urzeit-Dinosaurier.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Jules Verne führt durch einen isländischen Vulkan tief ins Erdinnere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von A. M. Dassu begleitet den syrischen Jungen Sami auf der Flucht?', 'Boy 7', 'Wunder', 'Tschick', 'Boy, Everywhere', 'D', 'medium', '„Boy, Everywhere“ zeigt, dass Flucht jeden treffen kann – der dreizehnjährige Sami spielte in Damaskus noch ganz normal Fußball und PlayStation, bevor der Krieg sein Leben veränderte.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von A. M. Dassu begleitet den syrischen Jungen Sami auf der Flucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sherlock-Holmes-Krimi spielt im nebligen Moor rund um einen gespenstischen Hund?', 'Der Hund von Baskerville', 'Eine Studie in Scharlachrot', 'Das Zeichen der Vier', 'Das Tal der Angst', 'A', 'medium', '„Der Hund von Baskerville“ (1902) verbindet schaurige Grusel-Atmosphäre mit Sherlock Holmes’ messerscharfer Logik.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sherlock-Holmes-Krimi spielt im nebligen Moor rund um einen gespenstischen Hund?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine Erzählperspektive, bei der der Erzähler alle Gedanken kennt?', 'Ich-Erzähler', 'Auktorialer Erzähler', 'Neutraler Erzähler', 'Personaler Erzähler', 'B', 'medium', 'Der allwissende (auktoriale) Erzähler schwebt quasi über dem Geschehen, kennt Vergangenheit und Zukunft und kommentiert die Handlung manchmal sogar direkt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine Erzählperspektive, bei der der Erzähler alle Gedanken kennt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Ursula Poznanski spioniert Jona mit einer Drohne Mitschüler aus?', 'Erebos', 'Saeculum', 'Elanus', 'Cryptos', 'C', 'medium', '„Elanus“ regt perfekt zum Nachdenken über Privatsphäre, digitale Überwachung und die Frage an, wie viel Macht heimliches Wissen gibt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Ursula Poznanski spioniert Jona mit einer Drohne Mitschüler aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Harper Lee zeigt aus Scouts Sicht einen mutigen Anwalt gegen Rassismus?', 'Die Outsider von Hinton', 'The Hate U Give', 'Die Früchte des Zorns', 'Wer die Nachtigall stört', 'D', 'medium', 'Atticus Finch verteidigt in „Wer die Nachtigall stört“ (To Kill a Mockingbird) trotz heftiger Anfeindungen einen unschuldig angeklagten Schwarzen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Harper Lee zeigt aus Scouts Sicht einen mutigen Anwalt gegen Rassismus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Autor erfand die witzigen „Känguru-Chroniken“ und die Dystopie „QualityLand“?', 'Marc-Uwe Kling', 'Wolfgang Herrndorf', 'Andreas Steinhöfel', 'Kai Meyer', 'A', 'medium', 'Marc-Uwe Kling begann als Poetry-Slammer und machte seine skurrilen Dialoge mit dem Känguru zu Bestsellern, Hörbüchern und Kinofilmen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Autor erfand die witzigen „Känguru-Chroniken“ und die Dystopie „QualityLand“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Worum geht es in Morton Rhues aufrüttelndem Jugendbuch „Boot Camp“?', 'Ein Camp für junge Spitzensportler', 'Ein brutales Umerziehungslager für Teens', 'Ein Sommerlager für Computer-Hacker', 'Ein Segelcamp für gestrandete Schüler', 'B', 'medium', 'In „Boot Camp“ wird der 15-jährige Garrett von seinen Eltern gegen seinen Willen in ein strenges Erziehungslager geschickt – ein Buch über Autorität und Menschenwürde.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Worum geht es in Morton Rhues aufrüttelndem Jugendbuch „Boot Camp“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Thomas Brussig erzählt humorvoll vom Jugendleben in Ost-Berlin?', 'Tschick im Sommer', 'Good Bye, Lenin!', 'Sonnenallee', 'Crazy im Internat', 'C', 'medium', 'Micha Kuppisch lebt direkt am Grenzübergang Sonnenallee, schwärmt für Miriam und schmuggelt verbotene West-Schallplatten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Thomas Brussig erzählt humorvoll vom Jugendleben in Ost-Berlin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Sci-Fi-Epos von Frank Herbert spielt auf dem Wüstenplaneten Arrakis?', 'Foundation', 'Hyperion', 'Red Rising', 'Dune', 'D', 'medium', '„Dune – Der Wüstenplanet“ (1965) handelt von Ökologie, knappen Wasserressourcen, Macht und dem jungen Paul Atreides.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Sci-Fi-Epos von Frank Herbert spielt auf dem Wüstenplaneten Arrakis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Fantasy-Reihe von Ben Aaronovitch verbindet Polizei und Magie in Großbritannien?', 'Die Flüsse von London', 'Agentur Lockwood & Co.', 'Dschinn Bartimäus', 'Skulduggery Pleasant', 'A', 'medium', 'Der junge Polizist Peter Grant wird in „Die Flüsse von London“ der erste offizielle Zauberlehrling der Londoner Polizei seit 50 Jahren.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Fantasy-Reihe von Ben Aaronovitch verbindet Polizei und Magie in Großbritannien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wen porträtiert die bekannte Jugendbuch-Reihe „Good Night Stories for Rebel Girls“?', 'Erfundene Märchenprinzessinnen', 'Echte historische und moderne Vorbilder', 'Berühmte Romanheldinnen aus Büchern', 'Antike Göttinnen aus der Mythologie', 'B', 'medium', 'Von Marie Curie über Frida Kahlo bis Malala Yousafzai erzählen die kurzen Biografien im Märchenstil von mutigen Frauen aus aller Welt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wen porträtiert die bekannte Jugendbuch-Reihe „Good Night Stories for Rebel Girls“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von H. G. Wells (1898) schildert erstmals eine Invasion dreibeiniger Marsianer?', 'Die Zeitmaschine', 'Der Marsianer', 'Krieg der Welten', 'Ender’s Game', 'C', 'medium', 'Am Ende werden die scheinbar unbesiegbaren Marsianer in „Krieg der Welten“ nicht durch Waffen besiegt, sondern durch winzige irdische Bakterien!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von H. G. Wells (1898) schildert erstmals eine Invasion dreibeiniger Marsianer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine kleine, witzige Denkblase oder einen gezackten Kasten für lautes Schreien in einem Comic?', 'Panel', 'Strip', 'Splash', 'Sprechblase', 'D', 'medium', 'Runde Blasen stehen für normales Sprechen, Wolkenblasen fürs Denken und zackige Explosionsblasen für lautes Brüllen oder Stimmen aus dem Telefon.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine kleine, witzige Denkblase oder einen gezackten Kasten für lautes Schreien in einem Comic?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Cli-Fi-Jugendbuch von Lauren James lassen Jugendliche plötzlich Pflanzen aus ihren Händen wachsen?', 'Green Rising', 'Dry', 'Die Wolke', 'Blueprint', 'A', 'medium', 'In „Green Rising“ nutzen Jugendliche weltweit diese überraschende Gabe, um gegen die Klimakrise und mächtige Konzerne aufzustehen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Cli-Fi-Jugendbuch von Lauren James lassen Jugendliche plötzlich Pflanzen aus ihren Händen wachsen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendbuch-Klassiker von Charlotte Kerner diskutiert das Klonen von Menschen?', 'Die Welle', 'Blueprint', 'Die Wolke', 'Erebos', 'B', 'medium', 'In „Blueprint – Blaupause“ lässt sich eine berühmte Pianistin klonen, damit ihr Talent weiterlebt – doch ihre Tochter Siri kämpft um ihre eigene Identität.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendbuch-Klassiker von Charlotte Kerner diskutiert das Klonen von Menschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Krimi von Agatha Christie versammelt zehn Fremde auf einer einsamen Insel?', 'Mord im Orient-Express', 'Tod auf dem Nil', 'Und dann gabs keines mehr', 'Das krumme Haus', 'C', 'medium', '„Und dann gabs keines mehr“ ist mit über 100 Millionen Exemplaren der meistverkaufte Kriminalroman aller Zeiten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Krimi von Agatha Christie versammelt zehn Fremde auf einer einsamen Insel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in einem Comic jedes einzelne umrahmte Einzelbild auf einer Seite?', 'Bubble', 'Frame-Strip', 'Gutter', 'Panel', 'D', 'medium', 'Die schmale weiße Lücke zwischen zwei Panels heißt im Fachjargon „Gutter“ – dort ergänzt unser Gehirn automatisch die Bewegung zwischen den Bildern!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in einem Comic jedes einzelne umrahmte Einzelbild auf einer Seite?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher preisgekrönte Jugendroman von Kirsten Boie spielt in den letzten Tagen des Zweiten Weltkriegs?', 'Dunkelnacht', 'Ritter Trenk', 'Möwenweg', 'Skogland', 'A', 'medium', 'Kirsten Boie erhielt für „Dunkelnacht“ (über die letzten Kriegstage 1945 in Bayern) 2022 den Deutschen Jugendliteraturpreis – sie zählt zu Deutschlands wichtigsten Jugendbuchautorinnen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher preisgekrönte Jugendroman von Kirsten Boie spielt in den letzten Tagen des Zweiten Weltkriegs?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Myron Levoy erzählt von einem geflohenen jüdischen Mädchen in New York?', 'Stern ohne Himmel', 'Der gelbe Vogel', 'Rosa Kaninchen', 'Friedrich', 'B', 'medium', 'In „Der gelbe Vogel“ (Alan and Naomi) hilft der Junge Alan seiner traumatisierten Nachbarin Naomi behutsam mit einer Handpuppe, wieder Vertrauen zu fassen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Myron Levoy erzählt von einem geflohenen jüdischen Mädchen in New York?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Thriller von Ursula Poznanski flüchten Menschen vor dem Klimawandel in VR-Welten?', 'Erebos', 'Saeculum', 'Cryptos', 'Elanus', 'C', 'medium', 'In „Cryptos“ erschafft die junge Weltendesignerin Jana virtuelle Traumwelten für die Menschheit – bis plötzlich eine Spielerin nicht mehr aufwacht.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Thriller von Ursula Poznanski flüchten Menschen vor dem Klimawandel in VR-Welten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Manga von Hajime Isayama spielt in einer Stadt hinter riesigen Mauern gegen Riesen?', 'One Piece', 'Demon Slayer', 'Naruto', 'Attack on Titan', 'D', 'medium', '„Attack on Titan“ (Shingeki no Kyojin) beginnt wie ein klassischer Überlebenskampf und entwickelt sich zu einer tiefgründigen Geschichte über Freiheit, Geschichte und Vorurteile.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Manga von Hajime Isayama spielt in einer Stadt hinter riesigen Mauern gegen Riesen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Reihe von Cornelia Funke spielt in einer düsteren Märchenwelt hinter Spiegeln?', 'Reckless', 'Tintenherz', 'Drachenreiter', 'Herr der Diebe', 'A', 'medium', 'In „Reckless – Steinernes Fleisch“ verknüpft Cornelia Funke düstere Märchenmotive der Brüder Grimm mit einer magischen Abenteuerwelt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Reihe von Cornelia Funke spielt in einer düsteren Märchenwelt hinter Spiegeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Jason Reynolds erzählt in Versen eine 60-Sekunden-Fahrt im Aufzug?', 'The Hate U Give', 'Long Way Down', 'Die Outsider', 'Wunder', 'B', 'medium', 'In „Long Way Down“ steigt auf jedem Stockwerk ein Geist aus Wills Vergangenheit in den Aufzug und stellt die ungeschriebenen Regeln der Straße infrage.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Jason Reynolds erzählt in Versen eine 60-Sekunden-Fahrt im Aufzug?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Coming-of-Age-Roman von Andreas Steinhöfel spielt in einer alten Villa namens „Visible“?', 'Rico und Oskar', 'Tschick am See', 'Die Mitte der Welt', 'Sonnenallee', 'C', 'medium', 'In „Die Mitte der Welt“ erzählt der 17-jährige Phil warmherzig und ehrlich von seiner ungewöhnlichen Familie, erster Liebe und der Suche nach sich selbst.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Coming-of-Age-Roman von Andreas Steinhöfel spielt in einer alten Villa namens „Visible“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der erste Band von J. R. R. Tolkiens berühmter „Herr der Ringe“-Trilogie?', 'Die zwei Türme', 'Der kleine Hobbit', 'Die Rückkehr des Königs', 'Die Gefährten', 'D', 'medium', 'In „Die Gefährten“ bricht eine neunköpfige Gemeinschaft aus Hobbits, Menschen, einem Elb, einem Zwerg und Gandalf auf, um den Einen Ring zu vernichten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der erste Band von J. R. R. Tolkiens berühmter „Herr der Ringe“-Trilogie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Alan Gratz verwebt Fluchtgeschichten aus 1939, 1994 und 2015?', 'Vor uns das Meer', 'Das rosa Kaninchen', 'Boy, Everywhere', 'Die Bücherdiebin', 'A', 'medium', 'Josef flieht 1939 per Schiff aus Nazi-Deutschland, Isabel 1994 auf einem Floß aus Kuba und Mahmoud 2015 aus Syrien – ihre Wege verknüpfen sich am Ende überraschend.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Alan Gratz verwebt Fluchtgeschichten aus 1939, 1994 und 2015?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Manga von Kohei Horikoshi spielt an einer Highschool für junge Superhelden?', 'One Piece', 'My Hero Academia', 'Demon Slayer', 'Dragon Ball', 'B', 'medium', 'Obwohl Izuku (Deku) in einer Welt voller Superkräfte zunächst ganz ohne eigene Gabe geboren wird, kämpft er entschlossen für seinen Traum, Menschen zu retten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Manga von Kohei Horikoshi spielt an einer Highschool für junge Superhelden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Greta Thunberg und ihrer Familie erzählt vom Start von Fridays for Future?', 'Unser blauer Planet', 'Rettet die Erde', 'Szenen aus dem Herzen', 'Klima im Wandel', 'C', 'medium', 'Später gab Greta Thunberg außerdem „Das Klima-Buch“ heraus, in dem über hundert Wissenschaftlerinnen und Wissenschaftler aus aller Welt verständlich den Stand der Forschung erklären.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Greta Thunberg und ihrer Familie erzählt vom Start von Fridays for Future?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches weltberühmte Buch von Antoine de Saint-Exupéry enthält den Satz „Man sieht nur mit dem Herzen gut“?', 'Die Möwe Jonathan', 'Momo und die Zeit', 'Der Alchimist', 'Der kleine Prinz', 'D', 'medium', 'Der Fuchs verrät dem kleinen Prinzen dieses Geheimnis – das Buch wurde in über 500 Sprachen und Dialekte übersetzt und gehört zu den meistgelesenen Werken der Welt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches weltberühmte Buch von Antoine de Saint-Exupéry enthält den Satz „Man sieht nur mit dem Herzen gut“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch schrieb Benjamin Lebert 1999 mit erst 16 Jahren über seine Internatszeit?', 'Crazy', 'Tschick', 'Wunder', 'Blueprint', 'A', 'medium', '„Crazy“ wurde ein riesiger Coming-of-Age-Erfolg über Freundschaft, Anderssein und das Erwachsenwerden im Internat.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch schrieb Benjamin Lebert 1999 mit erst 16 Jahren über seine Internatszeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Kuchen von Tante Mathilda lockt die „Drei ???“ immer zur Arbeit?', 'Apfelkuchen', 'Kirschkuchen', 'Käsekuchen', 'Pflaumenkuchen', 'B', 'medium', 'Tante Mathildas legendärer Kirschkuchen ist die einzige Bezahlung, für die die drei Detektive freiwillig alte Schränke schleppen und Metall sortieren!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Kuchen von Tante Mathilda lockt die „Drei ???“ immer zur Arbeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Astrid Lindgren handelt von zwei verfeindeten Räuberbanden im Wald?', 'Mio, mein Mio', 'Die Brüder Löwenherz', 'Ronja Räubertochter', 'Karlsson vom Dach', 'C', 'medium', 'Ronja und Birk zeigen ihren streitenden Vätern Mattis und Borka, dass Freundschaft stärker ist als alte Feindschaften.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Astrid Lindgren handelt von zwei verfeindeten Räuberbanden im Wald?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche schwarz-weiße Graphic Novel von Marjane Satrapi erzählt von ihrer Jugend im Iran?', 'Maus', 'Heartstopper', 'Nimona', 'Persepolis', 'D', 'medium', 'In „Persepolis“ schildert Marjane Satrapi mit Humor und Ernsthaftigkeit, wie sich ihr Leben als rebellische Jugendliche nach der Revolution 1979 veränderte.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche schwarz-weiße Graphic Novel von Marjane Satrapi erzählt von ihrer Jugend im Iran?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine kurze, gleichnishafte Erzählung mit tieferer Moral fürs echte Leben?', 'Parabel', 'Satire', 'Ballade', 'Novelle', 'A', 'medium', 'Parabeln (auch von Franz Kafka oder Bertolt Brecht) regen zum Nachdenken und Diskutieren an, weil sie ihre Moral nicht platt aussprechen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine kurze, gleichnishafte Erzählung mit tieferer Moral fürs echte Leben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Detektivreihe spielt in der Hamburger Speicherstadt mit jungen Teams?', 'TKKG-Detektive', 'Die Pfefferkörner', 'Die drei !!!', 'Fünf Freunde', 'B', 'medium', 'Die Pfefferkörner ermitteln seit 1999 rund um den Hamburger Hafen gegen Umweltsünder, Diebe und Betrüger.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Detektivreihe spielt in der Hamburger Speicherstadt mit jungen Teams?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher chinesische Sci-Fi-Hit von Liu Cixin beginnt mit einem geheimen Funksignal ins All?', 'Der Marsianer', 'Ender’s Game', 'Die drei Sonnen', 'Wüstenplanet', 'C', 'medium', '„Die drei Sonnen“ verbindet echte Astrophysik (das Dreikörperproblem) mit einem mysteriösen VR-Spiel und der Frage, wie die Menschheit auf Außerirdische reagieren würde.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher chinesische Sci-Fi-Hit von Liu Cixin beginnt mit einem geheimen Funksignal ins All?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Von welcher Gruppe Jugendlicher in New York erzählt Morton Rhues sozialkritisches Buch „Asphalt Tribe“?', 'Von reichen Internatsschülern', 'Von jungen Skatern in Kalifornien', 'Von einer geheimen Jugend-Band', 'Von obdachlosen Straßenkindern', 'D', 'medium', 'In „Asphalt Tribe“ kämpft eine Gruppe obdachloser Jugendlicher in New York ums Überleben und füreinander – ein eindringliches Buch über soziale Ungleichheit.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Von welcher Gruppe Jugendlicher in New York erzählt Morton Rhues sozialkritisches Buch „Asphalt Tribe“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Graphic Novel von Art Spiegelman gewann 1992 als erster Comic einen Pulitzer-Preis?', 'Maus', 'Persepolis', 'Watchmen', 'Sandman', 'A', 'hard', 'In „Maus – Die Geschichte eines Überlebenden“ erzählt Art Spiegelman die Holocaust-Erfahrungen seines Vaters, indem er Juden als Mäuse und Nazis als Katzen zeichnet.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Graphic Novel von Art Spiegelman gewann 1992 als erster Comic einen Pulitzer-Preis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Autor prägte 1984 mit „Neuromancer“ den Begriff „Cyberspace“?', 'Philip K. Dick', 'William Gibson', 'Neal Stephenson', 'Isaac Asimov', 'B', 'hard', 'William Gibson schrieb „Neuromancer“ kurioserweise noch komplett auf einer alten mechanischen Schreibmaschine – ohne je einen eigenen Computer besessen zu haben!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Autor prägte 1984 mit „Neuromancer“ den Begriff „Cyberspace“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Kultregisseur lieh den frühen „Drei ???“-Bänden seinen Namen als Mentor?', 'Steven Spielberg', 'Stanley Kubrick', 'Alfred Hitchcock', 'Billy Wilder', 'C', 'hard', 'Erfinder Robert Arthur holte sich 1964 die Erlaubnis von Kultregisseur Alfred Hitchcock – nach dem Auslaufen der Namensrechte wurde er später durch „Albert Hitfield“ ersetzt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Kultregisseur lieh den frühen „Drei ???“-Bänden seinen Namen als Mentor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Antikriegsroman von Erich Maria Remarque (1928) zeigt junge Soldaten an der Front?', 'Der Untertan', 'Berlin Alexanderplatz', 'Schachnovelle', 'Im Westen nichts Neues', 'D', 'hard', 'Die Nationalsozialisten verboten und verbrannten „Im Westen nichts Neues“ 1933 – heute gilt das Buch als eines der bedeutendsten Antikriegswerke der Weltliteratur.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Antikriegsroman von Erich Maria Remarque (1928) zeigt junge Soldaten an der Front?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Genre verbindet Fantasy-Abenteuer mit dampfbetriebener Technik des 19. Jahrhunderts?', 'Steampunk', 'Cyberpunk', 'Solarpunk', 'Biopunk', 'A', 'hard', 'Luftschiffe, Messingzahnräder, viktorianische Mode und Dampfcomputer prägen den Steampunk – das optimistische, nachhaltige Zukunfts-Gegenstück heißt „Solarpunk“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Genre verbindet Fantasy-Abenteuer mit dampfbetriebener Technik des 19. Jahrhunderts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der Unterschied zwischen „Solarpunk“ und „Cyberpunk“ in der modernen Science-Fiction?', 'Solarpunk spielt ausschließlich auf der Sonne', 'Solarpunk zeigt grüne, hoffnungsvolle Zukunft', 'Cyberpunk enthält überhaupt keine Computer', 'Beide Genres zeigen nur düstere Weltuntergänge', 'B', 'hard', 'Während Cyberpunk vor übermächtigen Konzernen und Überwachung warnt, entwirft Solarpunk bunte, ökologische Städte mit erneuerbarer Energie und Gemeinschaftssinn.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der Unterschied zwischen „Solarpunk“ und „Cyberpunk“ in der modernen Science-Fiction?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Tad Williams’ vierbändiges Sci-Fi-Epos rund um ein gigantisches VR-Netzwerk?', 'Ready Player One', 'Neuromancer', 'Otherland', 'Snow Crash', 'C', 'hard', 'Lange bevor moderne VR-Brillen existierten, entwarf Tad Williams in „Otherland“ virtuelle Welten von Troja bis ins Wunderland.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Tad Williams’ vierbändiges Sci-Fi-Epos rund um ein gigantisches VR-Netzwerk?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Klassiker von Kurt Held (1941) erzählt von einer Bande Waisenkinder in Kroatien?', 'Vorstadtkrokodile', 'Emil und Detektive', 'Krabat-Sage', 'Die rote Zora', 'D', 'hard', '„Die rote Zora und ihre Bande“ wurde im Schweizer Exil von Kurt Kläber (Pseudonym Kurt Held) geschrieben und feiert Solidarität, Mut und Gerechtigkeit.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Klassiker von Kurt Held (1941) erzählt von einer Bande Waisenkinder in Kroatien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendroman von Max von der Grün (1976) handelt von einer Bande im Ruhrgebiet?', 'Vorstadtkrokodile', 'Die rote Zora', 'Tschick', 'Rico und Oskar', 'A', 'hard', '„Vorstadtkrokodile“ brach mutig mit Vorurteilen gegenüber Menschen mit Behinderung und wurde zweimal erfolgreich verfilmt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendroman von Max von der Grün (1976) handelt von einer Bande im Ruhrgebiet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Philip K. Dick (1968) fragt, ob künstliche Menschen Empathie fühlen?', 'Ich, der Roboter', 'Träumen Androiden?', 'Die Zeitmaschine', 'Der neue Mensch', 'B', 'hard', 'Mit dem berühmten Voight-Kampff-Empathietest hinterfragt das Buch zeitlos, was eigentlich das Menschsein im Unterschied zu künstlicher Intelligenz ausmacht.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Philip K. Dick (1968) fragt, ob künstliche Menschen Empathie fühlen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sci-Fi-Roman von Neal Stephenson (1992) prägte den Begriff „Metaverse“?', 'Neuromancer', 'Ready Player One', 'Snow Crash', 'Otherland', 'C', 'hard', 'In „Snow Crash“ trägt der Pizzabote und Hacker Hiro Protagonist eine VR-Brille und taucht in das virtuelle „Metaverse“ ein – lange vor Meta und modernen VR-Headsets!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sci-Fi-Roman von Neal Stephenson (1992) prägte den Begriff „Metaverse“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der goldene Wahrheitskompass aus Philip Pullmans „Der Goldene Kompass“?', 'Astrolabium', 'Chronometer', 'Magiskop', 'Alethiometer', 'D', 'hard', 'Das Alethiometer (vom griechischen „aletheia“ = Wahrheit) zeigt 36 Symbole am Rand, die jeweils mehrere Bedeutungsebenen haben.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der goldene Wahrheitskompass aus Philip Pullmans „Der Goldene Kompass“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Thriller von Ursula Poznanski lockt eine Datenbrille obdachlose Jugendliche in eine geheime Villa?', 'Layers', 'Erebos', 'Cryptos', 'Elanus', 'A', 'hard', 'Der obdachlose Dorian entdeckt, dass die verlockende Villa voller anderer Jugendlicher und die geheime Datenbrille Teil eines eiskalten Experiments sind.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Thriller von Ursula Poznanski lockt eine Datenbrille obdachlose Jugendliche in eine geheime Villa?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von Jostein Gaarder erklärt über geheimnisvolle Briefe 3.000 Jahre Philosophie?', 'Der kleine Prinz', 'Sofies Welt', 'Momo von Ende', 'Nachtbibliothek', 'B', 'hard', 'Die 14-jährige Sofie Amundsen findet plötzlich Zettel mit den Fragen „Wer bist du?“ und „Woher kommt die Welt?“ im Briefkasten – und gerät in ein geniales Gedankenspiel.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von Jostein Gaarder erklärt über geheimnisvolle Briefe 3.000 Jahre Philosophie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die alte Magie-Sprache in „Eragon“, in der man nicht bewusst lügen kann?', 'Sindarin', 'Valyrisch', 'Alte Sprache', 'Hoch-Elfisch', 'C', 'hard', 'Wer in der Alten Sprache ein Versprechen abgibt, ist magisch daran gebunden – selbst wenn sich die Umstände später völlig ändern.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die alte Magie-Sprache in „Eragon“, in der man nicht bewusst lügen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Schweizer Autor schrieb das Moral-Drama „Der Besuch der alten Dame“?', 'Max Frisch', 'Bertolt Brecht', 'Heinrich Böll', 'Friedrich Dürrenmatt', 'D', 'hard', 'In Dürrenmatts bissiger Tragikomödie bietet eine Milliardärin einer verarmten Stadt eine Milliarde – unter einer einzigen, schrecklichen Bedingung, die alle Moral auf die Probe stellt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Schweizer Autor schrieb das Moral-Drama „Der Besuch der alten Dame“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Ursula K. Le Guin (1968) schickt den jungen Ged auf eine Zauberschule?', 'Erdsee', 'Narnia', 'Mittelerde', 'Scheibenwelt', 'A', 'hard', 'In „Der Magier der Erdsee“ lernt Ged, dass wahre Magie nicht im Kämpfen besteht, sondern im Gleichgewicht der Welt und im Annehmen des eigenen Schattens.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Ursula K. Le Guin (1968) schickt den jungen Ged auf eine Zauberschule?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welchem riesigen Tier ruht Terry Pratchetts berühmte, herrlich witzige Fantasy-„Scheibenwelt“?', 'Auf einem gigantischen Sternenwal', 'Auf vier Elefanten und Schildkröte', 'Auf den Flügeln eines Phönix', 'Auf den Schultern zweier Riesen', 'B', 'hard', 'Die Sternenschildkröte Groß-A’Tuin schwimmt durchs All und trägt vier riesige Elefanten, auf deren Rücken die flache Scheibenwelt liegt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welchem riesigen Tier ruht Terry Pratchetts berühmte, herrlich witzige Fantasy-„Scheibenwelt“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Daniel Keyes (1966) handelt von Charlie und seiner plötzlichen Hochintelligenz?', 'Der Fänger im Roggen', 'Hüter der Erinnerung', 'Blumen für Algernon', 'Die Verwandlung', 'C', 'hard', 'Die Geschichte stellt berührende Fragen darüber, ob hohe Intelligenz allein glücklich macht und wie respektvoll eine Gesellschaft mit schwächeren Menschen umgeht.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Daniel Keyes (1966) handelt von Charlie und seiner plötzlichen Hochintelligenz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der japanischen Mangakultur die Zielgruppe „Shōnen“ (z. B. One Piece, Naruto, Dragon Ball)?', 'Historische Sach-Mangas', 'Mangas für junge Frauen', 'Mangas für kleine Kinder', 'Mangas für junge Jungen', 'D', 'hard', 'Shōnen richtet sich traditionell an männliche Jugendliche (wird aber von allen gern gelesen), Shōjo an Mädchen, Seinen an erwachsene Männer und Josei an erwachsene Frauen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der japanischen Mangakultur die Zielgruppe „Shōnen“ (z. B. One Piece, Naruto, Dragon Ball)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Tamara Bach gewann 2004 den Jugendliteraturpreis über Miriam am See?', 'Marsmädchen', 'Sonnenallee', 'Tschick', 'Crazy', 'A', 'hard', 'Tamara Bach schrieb „Marsmädchen“ mit erst 25 Jahren in knapper, wunderbar echter Jugendsprache über erste Liebe und Erwachsenwerden in der Provinz.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Tamara Bach gewann 2004 den Jugendliteraturpreis über Miriam am See?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weltberühmte Preis gilt international als der „Nobelpreis der Kinder- und Jugendliteratur“?', 'Deutscher Buchpreis', 'Hans-Christian-Andersen-Preis', 'Pulitzer-Preis für Jugend', 'Büchner-Preis für Kinder', 'B', 'hard', 'Der Hans-Christian-Andersen-Preis (und ebenso der schwedische Astrid-Lindgren-Gedächtnispreis) zählt zu den höchsten internationalen Auszeichnungen für Kinder- und Jugendliteratur.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weltberühmte Preis gilt international als der „Nobelpreis der Kinder- und Jugendliteratur“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von John Boyne (2006) erzählt von einer Freundschaft an einem Lagerzaun?', 'Die junge Bücherdiebin', 'Damals war es Friedrich', 'Junge im Streifenpyjama', 'Das rosa Kaninchen', 'C', 'hard', 'Das Buch wird in Schulen viel diskutiert – auch kritisch darüber, wie realistisch historische Romane die Zeit des Holocaust darstellen sollten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von John Boyne (2006) erzählt von einer Freundschaft an einem Lagerzaun?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine Geschichte, die weitere Binnengeschichten einbettet wie „1001 Nacht“?', 'Kurzgeschichte', 'Stegreifgeschichte', 'Parallelhandlung', 'Rahmenerzählung', 'D', 'hard', 'In „Tausendundeine Nacht“ bildet Scheherazade, die jeden Abend eine neue Geschichte erzählt, die Rahmenerzählung für unzählige Binnenerzählungen wie Aladdin und Sindbad.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine Geschichte, die weitere Binnengeschichten einbettet wie „1001 Nacht“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendroman von Kevin Brooks sperrt Jugendliche grundlos in einen weißen Raum?', 'The Bunker Diary', 'The Maze Runner', 'Thriller Boy 7', 'Die Kuppel Gone', 'A', 'hard', '„The Bunker Diary“ (Das Bunker-Tagebuch) gewann die Carnegie Medal und löste heftige Diskussionen aus, wie düster Jugendliteratur sein darf.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendroman von Kevin Brooks sperrt Jugendliche grundlos in einen weißen Raum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche preisgekrönte Graphic Novel von Gene Luen Yang verwebt Identitätssuche mit dem chinesischen Affenkönig?', 'Persepolis Comic', 'American Born Chinese', 'Heartstopper Band', 'Maus Graphic Novel', 'B', 'hard', '„American Born Chinese“ verwebt geschickt drei Handlungsstränge über Vorurteile, Selbstakzeptanz und chinesische Mythologie und war als erste Graphic Novel für den National Book Award nominiert.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche preisgekrönte Graphic Novel von Gene Luen Yang verwebt Identitätssuche mit dem chinesischen Affenkönig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Malorie Blackman stehen „Nullen“ und „Kreuze“ gesellschaftlich verkehrt?', 'The Hate U Give', 'Die Bestimmung', 'Himmel und Hölle', 'Die Outsider', 'C', 'hard', 'Im Englischen heißt die wegweisende Reihe „Noughts & Crosses“ – sie spiegelt Rassismus und Privilegien in einer alternativen Welt auf extrem eindrucksvolle Weise.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Malorie Blackman stehen „Nullen“ und „Kreuze“ gesellschaftlich verkehrt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche furchtbare Strafe verhängen die Vogonen in „Per Anhalter durch die Galaxis“?', 'Endloses Steuern-Rechnen', 'Laute Presslufthammer-Musik', 'Trockenes Brot ohne Wasser', 'Vorlesen schrecklicher Gedichte', 'D', 'hard', 'Vogonische Dichtkunst gilt laut „Per Anhalter durch die Galaxis“ offiziell als die drittschlechteste im gesamten bekannten Universum!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche furchtbare Strafe verhängen die Vogonen in „Per Anhalter durch die Galaxis“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Peter Härtling (1976) erzählt von einem Jungen bei seiner strengen Großmutter?', 'Oma', 'Ben und Anna', 'Hirbel', 'Krücke', 'A', 'hard', 'Peter Härtling prägte die realistische deutsche Kinder- und Jugendliteratur ab den 1970ern, indem er erstmals offen über Trauer, Armut, Flucht und Familie schrieb.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Peter Härtling (1976) erzählt von einem Jungen bei seiner strengen Großmutter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Nils Mohl gewann 2012 den Jugendliteraturpreis über einen Sommer in Hamburg?', 'Tschick auf großer Tour', 'Es war einmal Indianerland', 'Crazy im neuen Internat', 'Am Ende der Sonnenallee', 'B', 'hard', 'In „Es war einmal Indianerland“ erlebt der siebzehnjährige Mauser einen wilden Sommer voller Boxen, erster Liebe und skurriler Begegnungen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Nils Mohl gewann 2012 den Jugendliteraturpreis über einen Sommer in Hamburg?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Elbensprachen erfand J. R. R. Tolkien komplett mit eigener Grammatik?', 'Klingonisch', 'Dothraki', 'Sindarin', 'Parsel', 'C', 'hard', 'Der Sprachprofessor Tolkien erfand seine Elbensprachen Quenya (inspiriert vom Finnischen) und Sindarin (inspiriert vom Walisischen) tatsächlich noch VOR den Geschichten!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Elbensprachen erfand J. R. R. Tolkien komplett mit eigener Grammatik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Patrick Ness handelt von Conor und einem Eibenbaum um 0:07 Uhr?', 'Der Wald der dunklen Schatten', 'Das Geheimnis der alten Eiche', 'Der Baum der vergessenen Träume', 'Sieben Minuten nach Mitternacht', 'D', 'hard', '„Sieben Minuten nach Mitternacht“ (A Monster Calls) erzählt tief berührend und ehrlich vom Umgang mit Trauer, Angst und Wahrheit.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Patrick Ness handelt von Conor und einem Eibenbaum um 0:07 Uhr?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Literatur eine zeitliche Rückblende in vergangene Ereignisse?', 'Analepse', 'Prolepse', 'Ellipse', 'Klimax', 'A', 'hard', 'Eine Analepse ist eine Rückblende (Flashback), während eine Prolepse eine Vorausdeutung auf künftige Ereignisse darstellt.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Literatur eine zeitliche Rückblende in vergangene Ereignisse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jugend-Thriller von Cory Doctorow wehrt sich der Hacker Marcus gegen Massenüberwachung?', '1984', 'Little Brother', 'QualityLand', 'Elanus', 'B', 'hard', 'Der 17-jährige Hacker Marcus nutzt in „Little Brother“ Technikwissen und freie Software, um sich gegen einen übergriffigen Überwachungsstaat zu wehren.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jugend-Thriller von Cory Doctorow wehrt sich der Hacker Marcus gegen Massenüberwachung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Robert C. O’Brien handelt von superklugen Labortieren und Frau Frisby?', 'Farm der Tiere', 'Unten am Fluss', 'Die Ratten von NIMH', 'Wind in den Weiden', 'C', 'hard', 'Die mutige Feldmaus Frau Frisby bittet die klugen Ratten von NIMH um Hilfe, um ihr krankes Kind vor dem Pflug des Bauern zu retten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Robert C. O’Brien handelt von superklugen Labortieren und Frau Frisby?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Klassiker von Richard Adams (1972) erzählt von mutigen Kaninchen auf Heimatsuche?', 'Der Wind in den Weiden', 'Farm der Tiere', 'Warrior Cats', 'Unten am Fluss', 'D', 'hard', 'In „Unten am Fluss“ (Watership Down) haben die Kaninchen sogar ihre eigene Sprache („Lapin“) und eigene Mythen rund um den Trickster-Hasen El-ahrairah.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Klassiker von Richard Adams (1972) erzählt von mutigen Kaninchen auf Heimatsuche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher historische Jugendroman von Willi Fährmann schildert die harte Flucht einer Familie im Winter 1945?', 'Das Jahr der Wölfe', 'Die dunkle Wolke', 'Damals Friedrich', 'Der gelbe Vogel', 'A', 'hard', 'In „Das Jahr der Wölfe“ schildert Willi Fährmann die harte Flucht einer ostpreußischen Familie im eisigen Winter 1945.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher historische Jugendroman von Willi Fährmann schildert die harte Flucht einer Familie im Winter 1945?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Kinderbuchpreis zeichnet seit 1922 das beste amerikanische Kinderbuch aus?', 'Pulitzer-Preis', 'Newbery Medal', 'Booker-Preis', 'Hugo Award', 'B', 'hard', 'Die Newbery Medal (benannt nach dem Buchhändler John Newbery) ging unter anderem an Klassiker wie „Löcher“ und „Hüter der Erinnerung“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Kinderbuchpreis zeichnet seit 1922 das beste amerikanische Kinderbuch aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weltberühmte Preis ehrt seit 1953 die besten Science-Fiction- und Fantasy-Romane?', 'Newbery Medal', 'Pulitzer-Preis', 'Hugo Award', 'Goncourt-Preis', 'C', 'hard', 'Benannt nach dem Sci-Fi-Pionier Hugo Gernsback ging der Hugo Award unter anderem an „Dune“, „Ender’s Game“, „Die drei Sonnen“ und „Harry Potter und der Feuerkelch“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weltberühmte Preis ehrt seit 1953 die besten Science-Fiction- und Fantasy-Romane?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Dirk Reinhardt begleitet fünf Jugendliche auf den Dächern von Güterzügen in Mexiko?', 'Vor uns das Meer', 'Boy, Everywhere', 'Asphalt Tribe', 'Train Kids', 'D', 'hard', 'Für „Train Kids“ recherchierte Dirk Reinhardt direkt vor Ort in Mexiko an den Strecken des berüchtigten Güterzugs „La Bestia“.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Dirk Reinhardt begleitet fünf Jugendliche auf den Dächern von Güterzügen in Mexiko?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Hermann Hesse (1906) kritisiert harten Leistungsdruck an Schulen?', 'Unterm Rad', 'Der Steppenwolf', 'Siddhartha', 'Demian', 'A', 'hard', 'Hesse verarbeitete in „Unterm Rad“ seine eigenen schmerzhaften Erfahrungen im strengen württembergischen Klosterseminar Maulbronn.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Hermann Hesse (1906) kritisiert harten Leistungsdruck an Schulen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das literarische Stilmittel „Buch im Buch“ wie in der Unendlichen Geschichte?', 'Parodie', 'Mise en abyme', 'Monolog', 'Persiflage', 'B', 'hard', '„Mise en abyme“ (französisch für „in den Abgrund setzen“) beschreibt das spannende Spiegeleffekt-Prinzip: ein Kunstwerk, das sich selbst im Kleinen enthält.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das literarische Stilmittel „Buch im Buch“ wie in der Unendlichen Geschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Stefanie Höfler erzählt abwechselnd aus Sicht von Niko und Sera gegen Mobbing und Vorurteile?', 'Wunder im Alltag', 'Crazy im Internat', 'Mein Sommer mit Mucks', 'Tanz der Tiefseequalle', 'D', 'hard', 'In „Tanz der Tiefseequalle“ erzählt Stefanie Höfler abwechselnd aus Sicht von Niko und der beliebten Sera eine großartige Geschichte gegen Mobbing und Vorurteile.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Stefanie Höfler erzählt abwechselnd aus Sicht von Niko und Sera gegen Mobbing und Vorurteile?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Autorin schuf „Erdsee“ und prägte die moderne Fantasy und Sci-Fi?', 'Octavia E. Butler', 'Margaret Atwood', 'Ursula K. Le Guin', 'Mary Shelley', 'C', 'hard', 'Ursula K. Le Guin hinterfragte in ihren Romanen (wie „Die linke Hand der Dunkelheit“) klassische Geschlechterrollen, Macht und Gesellschaftsformen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Autorin schuf „Erdsee“ und prägte die moderne Fantasy und Sci-Fi?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Walter Moers erzählt vom blauen Bären mit 13½ Leben in Zamonien?', 'Käpt’n Blaubär', 'Rumo der Held', 'Ensel und Krete', 'Blaubärs Reise', 'A', 'hard', 'In „Die 13½ Leben des Käpt’n Blaubär“ (und später „Die Stadt der Träumenden Bücher“) erschuf Walter Moers eine der fantasievollsten, witzigsten Buchwelten der deutschen Literatur.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Walter Moers erzählt vom blauen Bären mit 13½ Leben in Zamonien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von Walter Moers spielt in Buchhaim, einer riesigen Stadt voller Antiquariate?', 'Käpt’n Blaubär in Zamonien', 'Die Stadt der Träumenden Bücher', 'Die magischen Seiten der Welt', 'Der Schatten des Windes', 'B', 'hard', 'Der junge Lindwurm Hildegunst von Mythenmetz sucht in den tiefen Katakomben unter Buchhaim nach dem geheimnisvollen Autor eines perfekten Manuskripts.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von Walter Moers spielt in Buchhaim, einer riesigen Stadt voller Antiquariate?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Unter welchem Titel erschien Yuval Noah Hararis illustrierte Weltgeschichte für Jugendliche?', 'Kurze Zeitgeschichte', 'Entdeckung der Welt', 'Unstoppable Us', 'Weltgeschichte jung', 'C', 'hard', 'In „Unstoppable Us“ (Wie wir Menschen die Welt eroberten) erklärt Harari Jugendlichen anschaulich, wie Zusammenarbeit und gemeinsame Geschichten die Menschheit prägten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Unter welchem Titel erschien Yuval Noah Hararis illustrierte Weltgeschichte für Jugendliche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher historische Jugendroman von Ruta Sepetys beleuchtet die Schiffskatastrophe der Wilhelm Gustloff 1945?', 'Vor uns das Meer', 'Das Jahr der Wölfe', 'Dunkelnacht', 'Salz für die See', 'D', 'hard', '„Salz für die See“ (Salt to the Sea) erzählt aus vier verschiedenen Perspektiven von jugendlichen Flüchtlingen auf der vereisten Ostsee.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher historische Jugendroman von Ruta Sepetys beleuchtet die Schiffskatastrophe der Wilhelm Gustloff 1945?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die Erzählweise, bei der ungeordnete Gedanken direkt abgebildet werden?', 'Bewusstseinsstrom', 'Indirekte Rede', 'Rahmenhandlung', 'Erzählbericht', 'A', 'hard', 'Der „Stream of Consciousness“ (Bewusstseinsstrom) taucht unter anderem bei Virginia Woolf, James Joyce und in vielen modernen Jugendromanen auf.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die Erzählweise, bei der ungeordnete Gedanken direkt abgebildet werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche US-Autorin schrieb 1993 mit „Die Parabel vom Sämann“ einen visionären Klimaroman?', 'Ray Bradbury', 'Octavia E. Butler', 'Ursula K. Le Guin', 'Frank Herbert', 'B', 'hard', 'Octavia E. Butler beschrieb schon 1993 ein von Dürre, Waldbränden und sozialer Spaltung geprägtes Kalifornien in den 2020er-Jahren – erschreckend weitsichtig.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche US-Autorin schrieb 1993 mit „Die Parabel vom Sämann“ einen visionären Klimaroman?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Öko-Thriller von Frank Schätzing (2004) schlagen die Weltmeere zurück?', 'Die Wolke', 'Limit', 'Der Schwarm', 'Lautlos', 'C', 'hard', 'In „Der Schwarm“ rebellieren plötzlich Wale, Muscheln und Tiefseewürmer gegen die menschliche Ausbeutung der Ozeane.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Öko-Thriller von Frank Schätzing (2004) schlagen die Weltmeere zurück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Abenteuerbuch von Stephen und Lucy Hawking erklärt Jugendlichen schwarze Löcher?', 'Eine kurze Geschichte der Zeit', 'Das Universum in der Nussschale', 'Reise durch die Milchstraße', 'Der geheime Schlüssel zum Universum', 'D', 'hard', 'In „Der geheime Schlüssel zum Universum“ reist der junge George mithilfe des Supercomputers Cosmos durch echte physikalische Phänomene im Weltall.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Abenteuerbuch von Stephen und Lucy Hawking erklärt Jugendlichen schwarze Löcher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine Romanfigur, die sich im Verlauf der Geschichte kaum verändert?', 'Statische Figur', 'Dynamische Figur', 'Hauptfigur', 'Tragische Figur', 'A', 'hard', 'Dynamische (runde) Figuren durchleben Krisen und entwickeln sich weiter, während statische (flache) Figuren meist konstante Eigenschaften behalten.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine Romanfigur, die sich im Verlauf der Geschichte kaum verändert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Ernst H. Gombrich (1935) erzählt die Weltgeschichte spannend für Kinder?', 'Sofies große Weltreise', 'Eine kurze Weltgeschichte', 'Unstoppable Us Geschichte', 'Die Entdeckung der Welt', 'B', 'hard', 'Gombrich schrieb das Buch in nur sechs Wochen für ein befreundetes Kind – ohne trockene Jahreszahlen-Listen, sondern wie ein spannender Roman.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Ernst H. Gombrich (1935) erzählt die Weltgeschichte spannend für Kinder?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Sci-Fi-Autor schrieb den Bestseller „Das Jesus-Video“ und das Jugendbuch „Black*Out“?', 'Frank Schätzing', 'Marc Elsberg', 'Andreas Eschbach', 'Sebastian Fitzek', 'C', 'hard', 'Andreas Eschbach zählt zu den bekanntesten deutschen Science-Fiction- und Thriller-Autoren für Erwachsene wie Jugendliche.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Sci-Fi-Autor schrieb den Bestseller „Das Jesus-Video“ und das Jugendbuch „Black*Out“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die verborgene Bibliothek in Carlos Ruiz Zafóns „Der Schatten des Windes“?', 'Die Große Halle der Bücher', 'Das Archiv der Stille', 'Die Verborgene Kammer', 'Friedhof der vergessenen Bücher', 'D', 'hard', 'Jeder Besucher darf dort genau ein einziges vergessenes Buch auswählen und muss schwören, es sein Leben lang zu beschützen.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die verborgene Bibliothek in Carlos Ruiz Zafóns „Der Schatten des Windes“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher schwedische Gedenkpreis nach Astrid Lindgren ist der höchstdotierte Kinderbuchpreis der Welt?', 'ALMA-Preis', 'Andersen-Medaille', 'Newbery-Preis', 'Buxtehuder Bulle', 'A', 'hard', 'Der Astrid-Lindgren-Gedächtnispreis (ALMA) der schwedischen Regierung ist mit 5 Millionen schwedischen Kronen dotiert.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher schwedische Gedenkpreis nach Astrid Lindgren ist der höchstdotierte Kinderbuchpreis der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendbuchpreis wird seit 1971 nahe Hamburg gemeinsam von Teens und Erwachsenen gewählt?', 'Oldenburger Preis', 'Buxtehuder Bulle', 'Bremer Stadtpreis', 'Lüneburger Löwe', 'B', 'hard', 'Die Jury des Buxtehuder Bullen besteht exakt zur Hälfte aus elf Jugendlichen (14–17 Jahre) und elf Erwachsenen – der Sieger bekommt eine echte Messing-Stier-Skulptur.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendbuchpreis wird seit 1971 nahe Hamburg gemeinsam von Teens und Erwachsenen gewählt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Thriller von Marc Elsberg schildert einen europaweiten, zweiwöchigen Stromausfall?', 'Zero', 'Gier', 'Blackout', 'Helix', 'C', 'hard', 'In „Blackout – Morgen ist es zu spät“ zeigt Elsberg erschreckend konkret, wie abhängig Supermärkte, Wasserwerke, Handynetze und Krankenhäuser vom Stromnetz sind.'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Thriller von Marc Elsberg schildert einen europaweiten, zweiwöchigen Stromausfall?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt die berühmte Schreibregel „Show, don’t tell“ für spannende Geschichten?', 'Viele Bilder statt langer Kapitel drucken', 'Das Ende immer schon am Anfang zeigen', 'Gefühle nur im Nachwort kurz erklären', 'Gefühle durch Handlung sichtbar machen', 'D', 'hard', 'Statt schlicht zu schreiben „Er hatte große Angst“ zeigt man zitternde Hände, schnellen Atem und weite Augen – so entsteht echtes Kopfkino!'
FROM public.topics t WHERE t.name = 'Leseratten'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt die berühmte Schreibregel „Show, don’t tell“ für spannende Geschichten?'
);

COMMIT;
