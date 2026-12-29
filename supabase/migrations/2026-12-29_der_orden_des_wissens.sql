-- Neues Spezialthema: Der Orden des Wissens (200 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Der Orden des Wissens', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Straße wächst Harry Potter bei seinen Verwandten, den Dursleys, auf?', 'Ligusterweg', 'Eichenstraße', 'Buchenallee', 'Ahornweg', 'A', 'easy', 'Die Dursleys wohnen im Ligusterweg Nummer 4 in Little Whinging, wo Harry anfangs im Schrank unter der Treppe schläft.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Straße wächst Harry Potter bei seinen Verwandten, den Dursleys, auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Von welchem geheimen Gleis in London fährt der Hogwarts-Express ab?', 'Gleis 7½', 'Gleis 9¾', 'Gleis 10¼', 'Gleis 8¾', 'B', 'easy', 'Um auf Gleis 9¾ am Bahnhof King’s Cross zu gelangen, muss man mutig durch die Absperrung zwischen Gleis 9 und 10 laufen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Von welchem geheimen Gleis in London fährt der Hogwarts-Express ab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Zaubererwelt Menschen ohne magische Fähigkeiten?', 'Squibs', 'Kobolde', 'Muggel', 'Gnome', 'C', 'easy', 'Muggel sind nichtmagische Menschen – ein Kind aus einer Zaubererfamilie ohne Magie heißt dagegen Squib.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Zaubererwelt Menschen ohne magische Fähigkeiten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Narbe trägt Harry Potter gut sichtbar mitten auf seiner Stirn?', 'Einen Stern', 'Einen Mond', 'Ein Kreuz', 'Einen Blitz', 'D', 'easy', 'Die blitzförmige Narbe entstand, als Harry als Baby den Todesfluch von Lord Voldemort überlebte.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Narbe trägt Harry Potter gut sichtbar mitten auf seiner Stirn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher freundliche Halbriese holt Harry an seinem elften Geburtstag ab und bringt ihn nach Hogwarts?', 'Rubeus Hagrid', 'Argus Filch', 'Remus Lupin', 'Arthur Weasley', 'A', 'easy', 'Hagrid ist Wildhüter und Schlüsselbewahrer von Hogwarts und schenkt Harry auch seine Eule Hedwig.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher freundliche Halbriese holt Harry an seinem elften Geburtstag ab und bringt ihn nach Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher magische Gegenstand entscheidet am ersten Abend, in welches Hogwarts-Haus ein Kind kommt?', 'Der Zauberspiegel', 'Der Sprechende Hut', 'Der Feuerkelch', 'Der Zauberstab', 'B', 'easy', 'Der Sprechende Hut gehörte einst Godric Gryffindor und liest die Gedanken und Stärken jedes Erstklässlers.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher magische Gegenstand entscheidet am ersten Abend, in welches Hogwarts-Haus ein Kind kommt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wappentier ziert das Haus Slytherin?', 'Ein Adler', 'Ein Dachs', 'Eine Schlange', 'Ein Löwe', 'C', 'easy', 'Die Schlange steht für Ehrgeiz, List und die Fähigkeit des Gründers Salazar Slytherin, Parsel zu sprechen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wappentier ziert das Haus Slytherin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Harry Potters rothaariger bester Freund aus einer großen Zaubererfamilie?', 'Neville Longbottom', 'Seamus Finnigan', 'Dean Thomas', 'Ron Weasley', 'D', 'easy', 'Ron ist der sechste von sieben Weasley-Kindern und lernt Harry direkt im Hogwarts-Express kennen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Harry Potters rothaariger bester Freund aus einer großen Zaubererfamilie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die kluge, sehr belesene beste Freundin von Harry und Ron?', 'Hermine Granger', 'Ginny Weasley', 'Luna Lovegood', 'Cho Chang', 'A', 'easy', 'Hermine stammt aus einer Muggel-Zahnarztfamilie und gilt als begabteste Hexe ihres Jahrgangs.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die kluge, sehr belesene beste Freundin von Harry und Ron?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der weise Schulleiter von Hogwarts mit dem langen silbernen Bart?', 'Horace Slughorn', 'Albus Dumbledore', 'Gellert Grindelwald', 'Gilderoy Lockhart', 'B', 'easy', 'Albus Dumbledore gilt als der mächtigste Zauberer seiner Zeit und liebt Zitronenbrausebonbons.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der weise Schulleiter von Hogwarts mit dem langen silbernen Bart?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die berühmte Einkaufsstraße für Zauberer mitten in London?', 'Nokturngasse', 'Zaubermeile', 'Winkelgasse', 'Koboldgasse', 'C', 'easy', 'Den Eingang zur Winkelgasse erreicht man durch eine verzauberte Ziegelmauer im Hinterhof des Tropfenden Kessels.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die berühmte Einkaufsstraße für Zauberer mitten in London?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die große Zaubererbank in der Winkelgasse, die von Kobolden geleitet wird?', 'Ollivanders', 'Borgin & Burkes', 'Florean Fortescue', 'Gringotts', 'D', 'easy', 'Die tiefen Verliese von Gringotts gelten neben Hogwarts als der sicherste Ort der Zaubererwelt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die große Zaubererbank in der Winkelgasse, die von Kobolden geleitet wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchem bekannten Händler kauft Harry in der Winkelgasse seinen ersten Zauberstab?', 'Ollivander', 'Malkin', 'Slug & Jiggers', 'Zonko', 'A', 'easy', 'Bei Ollivanders gilt die goldene Regel: Nicht der Zauberer wählt den Stab, sondern der Zauberstab wählt den Zauberer.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchem bekannten Händler kauft Harry in der Winkelgasse seinen ersten Zauberstab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine, treue Hauself wird von Harry im zweiten Band mithilfe einer Socke befreit?', 'Kreacher', 'Dobby', 'Winky', 'Hokey', 'B', 'easy', 'Harry steckt seine Socke in Tom Riddles Tagebuch, das Lucius Malfoy achtlos an Dobby weitergibt – damit ist Dobby ein freier Elf!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine, treue Hauself wird von Harry im zweiten Band mithilfe einer Socke befreit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Harrys blonder Erzrivale aus dem Haus Slytherin?', 'Vincent Crabbe', 'Gregory Goyle', 'Draco Malfoy', 'Blaise Zabini', 'C', 'easy', 'Draco Malfoy stammt aus einer reichen Reinblutfamilie und ist vom ersten Schultag an Harrys Gegenspieler.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Harrys blonder Erzrivale aus dem Haus Slytherin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Zauberspruch lässt an der Spitze des Zauberstabs sofort helles Licht aufleuchten?', 'Nox', 'Accio', 'Alohomora', 'Lumos', 'D', 'easy', '„Lumos“ schaltet das Licht am Zauberstab ein, der Gegenzauber „Nox“ löscht es wieder.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Zauberspruch lässt an der Spitze des Zauberstabs sofort helles Licht aufleuchten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Mit welchem bekannten Zauberspruch öffnet man verschlossene Türen und Schlösser?', 'Alohomora', 'Expelliarmus', 'Wingardium', 'Stupor', 'A', 'easy', 'Hermine nutzt „Alohomora“ schon im ersten Schuljahr, um eine verbotene Tür im dritten Stock zu öffnen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Mit welchem bekannten Zauberspruch öffnet man verschlossene Türen und Schlösser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Position spielt Harry Potter in der Quidditch-Mannschaft von Gryffindor?', 'Jäger', 'Sucher', 'Treiber', 'Hüter', 'B', 'easy', 'Harry wird schon im ersten Schuljahr als jüngster Sucher seit einem Jahrhundert ins Team aufgenommen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Position spielt Harry Potter in der Quidditch-Mannschaft von Gryffindor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der winzige, goldene Ball mit Flügeln, der ein Quidditch-Spiel sofort beendet?', 'Quaffel', 'Klatscher', 'Schnatz', 'Komet', 'C', 'easy', 'Das Fangen des Goldenen Schnatzes bringt der Mannschaft auf einen Schlag 150 Punkte ein.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der winzige, goldene Ball mit Flügeln, der ein Quidditch-Spiel sofort beendet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der strenge, schwarz gekleidete Zaubertranklehrer in Hogwarts?', 'Quirinus Quirrell', 'Remus Lupin', 'Alastor Moody', 'Severus Snape', 'D', 'easy', 'Severus Snape ist Hauslehrer von Slytherin und eine der vielschichtigsten Figuren der gesamten Reihe.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der strenge, schwarz gekleidete Zaubertranklehrer in Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welches Tier kann sich Professor Minerva McGonagall jederzeit verwandeln?', 'In eine Katze', 'In eine Eule', 'In einen Hund', 'In einen Fuchs', 'A', 'easy', 'Als Animagus verwandelt sich McGonagall in eine getigerte Katze mit Brillenmuster um die Augen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welches Tier kann sich Professor Minerva McGonagall jederzeit verwandeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das berüchtigte Zauberergefängnis mitten im kalten Meer?', 'Nurmengard', 'Askaban', 'Durmstrang', 'Beauxbatons', 'B', 'easy', 'Askaban wird jahrelang von den schrecklichen Dementoren bewacht, die Gefangenen jedes Glücksgefühl aussaugen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das berüchtigte Zauberergefängnis mitten im kalten Meer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das einzige reine Zaubererdorf Großbritanniens ganz in der Nähe von Hogwarts?', 'Godric’s Hollow', 'Little Hangleton', 'Hogsmeade', 'Ottery St Catchpole', 'C', 'easy', 'Ab dem dritten Schuljahr dürfen Hogwarts-Schüler mit Erlaubnis der Eltern an Wochenenden nach Hogsmeade.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das einzige reine Zaubererdorf Großbritanniens ganz in der Nähe von Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte, schaumige Getränk trinken die Schüler am liebsten im Pub „Drei Besen“?', 'Kürbissaft', 'Feuerwhisky', 'Gillywasser', 'Butterbier', 'D', 'easy', 'Warmes Butterbier schmeckt süß nach Karamell und Butterscotch und wärmt nach einem kalten Wintertag perfekt auf.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte, schaumige Getränk trinken die Schüler am liebsten im Pub „Drei Besen“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, dreiköpfige Hund, der im ersten Band eine Falltür bewacht?', 'Fluffy', 'Fang', 'Norbert', 'Aragog', 'A', 'easy', 'Fluffy gehört Hagrid und hat eine große Schwäche: Sobald Musik erklingt, schläft er sofort friedlich ein.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, dreiköpfige Hund, der im ersten Band eine Falltür bewacht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher magische Umhang macht Harry Potter für alle anderen komplett unsichtbar?', 'Zauberumhang', 'Tarnumhang', 'Schattenmantel', 'Nebelumhang', 'B', 'easy', 'Harry erhält den Tarnumhang im ersten Jahr zu Weihnachten – er gehörte einst seinem Vater James Potter.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher magische Umhang macht Harry Potter für alle anderen komplett unsichtbar?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der leuchtend rote Phönix, der im Büro von Albus Dumbledore lebt?', 'Pigwidgeon', 'Errol', 'Fawkes', 'Krummbein', 'C', 'easy', 'Phönixtränen haben starke Heilkräfte – außerdem geht Fawkes regelmäßig in Flammen auf und entsteht aus der Asche neu.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der leuchtend rote Phönix, der im Büro von Albus Dumbledore lebt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wappentier steht für das Hogwarts-Haus Hufflepuff?', 'Ein Fuchs', 'Ein Bär', 'Ein Wolf', 'Ein Dachs', 'D', 'easy', 'Hufflepuff steht für Fleiß, Treue, Geduld und Fairness – seine Hausfarben sind Gelb und Schwarz.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wappentier steht für das Hogwarts-Haus Hufflepuff?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wappentier gehört in den Büchern zum Hogwarts-Haus Ravenclaw?', 'Ein Adler', 'Ein Falke', 'Eine Eule', 'Ein Schwan', 'A', 'easy', 'Obwohl „Raven“ Rabe heißt, ist das offizielle Wappentier von Ravenclaw in den Büchern ein bronzefarbener Adler auf blauem Grund.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wappentier gehört in den Büchern zum Hogwarts-Haus Ravenclaw?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Harrys Pate, der sich in einen großen schwarzen Hund verwandeln kann?', 'Peter Pettigrew', 'Sirius Black', 'Remus Lupin', 'James Potter', 'B', 'easy', 'Sirius Black saß zwölf Jahre unschuldig in Askaban und wurde für Harry zu einer wichtigen Vaterfigur.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Harrys Pate, der sich in einen großen schwarzen Hund verwandeln kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches riesige Monster haust im zweiten Band in der geheimen Kammer des Schreckens?', 'Ein Drache', 'Ein Troll', 'Ein Basilisk', 'Ein Werwolf', 'C', 'easy', 'Der Basilisk ist der König der Schlangen – wer ihm direkt in die gelben Augen blickt, stirbt sofort.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches riesige Monster haust im zweiten Band in der geheimen Kammer des Schreckens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Mit welchem Zauberspruch entwaffnet Harry seine Gegner besonders häufig?', 'Riddikulus', 'Petrificus', 'Incendio', 'Expelliarmus', 'D', 'easy', '„Expelliarmus“ schleudert dem Gegner den Zauberstab aus der Hand und wird zu Harrys persönlichem Markenzeichen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Mit welchem Zauberspruch entwaffnet Harry seine Gegner besonders häufig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das gemütliche, leicht schiefe Wohnhaus der Familie Weasley?', 'Der Fuchsbau', 'Das Muschelhaus', 'Die Heulende Hütte', 'Der Tropfende Kessel', 'A', 'easy', 'Der Fuchsbau scheint laut Harry nur durch Magie zusammengehalten zu werden und ist für ihn wie ein echtes Zuhause.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das gemütliche, leicht schiefe Wohnhaus der Familie Weasley?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die geheimnisvolle Karte, die jeden Winkel von Hogwarts und die Schritte aller Personen anzeigt?', 'Karte der Weisen', 'Karte des Rumtreibers', 'Karte der Gründer', 'Karte des Ordens', 'B', 'easy', 'Man aktiviert die Karte des Rumtreibers mit den Worten „Ich schwöre feierlich, ich bin ein Tunichtgut“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die geheimnisvolle Karte, die jeden Winkel von Hogwarts und die Schritte aller Personen anzeigt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der fröhliche, aber etwas schusselige Kater von Hermine Granger?', 'Krätze', 'Mrs Norris', 'Krummbein', 'Trevor', 'C', 'easy', 'Der plattnasige rote Kater Krummbein ist zur Hälfte ein magischer Kniesel und durchschaut sofort, dass mit Rons Ratte etwas nicht stimmt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der fröhliche, aber etwas schusselige Kater von Hermine Granger?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Wesen aus dem dritten Band ist halb Pferd, halb riesiger Adler und heißt Seidenschnabel?', 'Ein Zentaur', 'Ein Greif', 'Ein Thestral', 'Ein Hippogreif', 'D', 'easy', 'Vor einem Hippogreif muss man sich stets respektvoll verbeugen – erst wenn er sich zurückverbeugt, darf man ihn berühren.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Wesen aus dem dritten Band ist halb Pferd, halb riesiger Adler und heißt Seidenschnabel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Zauberspruch, mit dem man sich gegen die eiskalten Dementoren schützt?', 'Expecto Patronum', 'Wingardium Leviosa', 'Obliviate', 'Protego Maxima', 'A', 'easy', 'Für einen starken Patronus muss man sich mit aller Kraft auf seine allerschönste Erinnerung konzentrieren.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Zauberspruch, mit dem man sich gegen die eiskalten Dementoren schützt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Gestalt hat der silberne Patronus von Harry Potter?', 'Eine Eule', 'Ein Hirsch', 'Ein Löwe', 'Ein Wolf', 'B', 'easy', 'Der stolze Hirsch ist zugleich die Animagus-Gestalt von Harrys Vater James Potter („Krone“).'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Gestalt hat der silberne Patronus von Harry Potter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die beiden zu Streichen aufgelegten Zwillingsbrüder von Ron Weasley?', 'Bill und Charlie', 'Percy und Arthur', 'Fred und George', 'Crabbe und Goyle', 'C', 'easy', 'Fred und George eröffnen später in der Winkelgasse ihren riesigen Scherzartikelladen „Weasleys Zauberhafte Zauberscherze“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die beiden zu Streichen aufgelegten Zwillingsbrüder von Ron Weasley?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Zaubertrank verwandelt den Trinkenden für eine Stunde in einen anderen Menschen?', 'Felix Felicis', 'Veritaserum', 'Amortentia', 'Vielsafttrank', 'D', 'easy', 'Für den Vielsafttrank braucht man unter anderem ein Haar der Person, in die man sich verwandeln möchte – und er schmeckt scheußlich.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Zaubertrank verwandelt den Trinkenden für eine Stunde in einen anderen Menschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das große magische Turnier im vierten Band, bei dem drei Zauberschulen gegeneinander antreten?', 'Trimagisches Turnier', 'Großes Zauberturnier', 'Hogwarts-Meisterschaft', 'Dreiländer-Pokal', 'A', 'easy', 'Am Trimagischen Turnier nehmen Hogwarts, Beauxbatons aus Frankreich und Durmstrang aus dem Norden teil.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das große magische Turnier im vierten Band, bei dem drei Zauberschulen gegeneinander antreten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die große, meist schwebende Tageszeitung der britischen Zaubererwelt?', 'Der Klitterer', 'Der Tagesprophet', 'Die Hexenwoche', 'Der Zauberbote', 'B', 'easy', 'Im Tagespropheten bewegen sich alle Fotos – die Zeitung wird morgens in der Großen Halle per Eulenpost zugestellt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die große, meist schwebende Tageszeitung der britischen Zaubererwelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zauberer-Süßigkeit gibt es in wirklich jedem Geschmack – sogar Ohrenschmalz?', 'Schokofrösche', 'Zischende Wissbies', 'Bertie Botts Bohnen', 'Kürbispasteten', 'C', 'easy', 'Albus Dumbledore hat in seiner Jugend leider eine Bohne mit Erbrochenem-Geschmack erwischt und mochte sie danach nicht mehr.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zauberer-Süßigkeit gibt es in wirklich jedem Geschmack – sogar Ohrenschmalz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Sprache kann Harry Potter sprechen, weil ein Teil von Voldemorts Seele in ihm lebt?', 'Koboldgack', 'Meermenschisch', 'Trollisch', 'Parsel', 'D', 'easy', 'Parsel ist die seltene Sprache der Schlangen – Harry entdeckt seine Gabe im zweiten Jahr im Duellierclub.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Sprache kann Harry Potter sprechen, weil ein Teil von Voldemorts Seele in ihm lebt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der versteckte Raum in Hogwarts, der immer genau dann erscheint, wenn jemand ihn dringend braucht?', 'Raum der Wünsche', 'Raum der Geheimnisse', 'Raum der Schatten', 'Raum der Wunder', 'A', 'easy', 'Im fünften Band nutzt Dumbledores Armee den Raum der Wünsche als geheimes Trainingszimmer für Verteidigung gegen die dunklen Künste.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der versteckte Raum in Hogwarts, der immer genau dann erscheint, wenn jemand ihn dringend braucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher magische Zaubertrank heißt auch „Flüssiges Glück“ und lässt einen Tag lang alles gelingen?', 'Amortentia', 'Felix Felicis', 'Wolfsbanntrank', 'Skelettwachs', 'B', 'easy', 'Harry gewinnt ein kleines Fläschchen Felix Felicis im sechsten Schuljahr im Zaubertrankunterricht bei Professor Slughorn.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher magische Zaubertrank heißt auch „Flüssiges Glück“ und lässt einen Tag lang alles gelingen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die Gegenstände, in denen Voldemort Teile seiner Seele versteckt?', 'Heiligtümer', 'Portschlüssel', 'Horkruxe', 'Amulette', 'C', 'easy', 'Erst wenn alle Horkruxe zerstört sind, ist Lord Voldemort wieder sterblich.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die Gegenstände, in denen Voldemort Teile seiner Seele versteckt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleine, rothaarige Schwester von Ron Weasley wird später Harry Potters Ehefrau?', 'Molly Weasley', 'Fleur Delacour', 'Cho Chang', 'Ginny Weasley', 'D', 'easy', 'Ginny wird eine gefeierte Quidditch-Spielerin bei den Holyhead Harpies und später Sportreporterin beim Tagespropheten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleine, rothaarige Schwester von Ron Weasley wird später Harry Potters Ehefrau?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Mit welchem Zauberspruch lässt man im Unterricht im ersten Band eine Feder schweben?', 'Wingardium Leviosa', 'Lumos Maxima', 'Reparo Totalis', 'Locomotor Mortis', 'A', 'easy', 'Hermines legendärer Tipp an Ron lautet: „Es heißt Levi-O-sa, nicht Levio-SA!“'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Mit welchem Zauberspruch lässt man im Unterricht im ersten Band eine Feder schweben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das grüne Zauberpulver, mit dem man blitzschnell durch Kamine reisen kann?', 'Zauberstaub', 'Flohpulver', 'Feenpulver', 'Funkenpulver', 'B', 'easy', 'Beim Reisen mit Flohpulver muss man sein Ziel klar und deutlich aussprechen – sonst landet man wie Harry versehentlich in der Nokturngasse.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das grüne Zauberpulver, mit dem man blitzschnell durch Kamine reisen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches geheimnisvolle Buch schreibt Antworten zurück, als Harry im zweiten Band hinein schreibt?', 'Zaubertrankbuch', 'Monsterbuch', 'Tom Riddles Tagebuch', 'Quidditch-Chronik', 'C', 'easy', 'Tom Riddles Tagebuch ist in Wahrheit einer von Lord Voldemorts Horkruxen und öffnet die Kammer des Schreckens.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches geheimnisvolle Buch schreibt Antworten zurück, als Harry im zweiten Band hinein schreibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das verzauberte fliegende Auto der Familie Weasley im zweiten Band?', 'VW Käfer', 'Mini Cooper', 'Opel Kadett', 'Ford Anglia', 'D', 'easy', 'Nachdem Harry und Ron damit in die Peitschende Weide krachen, verwildert der blaue Ford Anglia im Verbotenen Wald.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das verzauberte fliegende Auto der Familie Weasley im zweiten Band?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der unfreundliche, katzenliebende Hausmeister von Hogwarts?', 'Argus Filch', 'Mundungus Fletcher', 'Cornelius Fudge', 'Rufus Scrimgeour', 'A', 'easy', 'Argus Filch ist ein Squib und streift gemeinsam mit seiner Katze Mrs Norris durch die Gänge von Hogwarts.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der unfreundliche, katzenliebende Hausmeister von Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bunte, dreistöckige Zaubererbus sammelt in der Not gestrandete Hexen und Zauberer ein?', 'Der Zauber-Express', 'Der Fahrende Ritter', 'Der Nachtgleiter', 'Der Blitzbus', 'B', 'easy', 'Der Fahrende Ritter rast mit rasender Geschwindigkeit durch London und quetscht sich sogar zwischen zwei normale Busse.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bunte, dreistöckige Zaubererbus sammelt in der Not gestrandete Hexen und Zauberer ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die verträumte Ravenclaw-Schülerin mit den Radieschen-Ohrringen und der spektakulären Brille?', 'Cho Chang', 'Lavender Brown', 'Luna Lovegood', 'Padma Patil', 'C', 'easy', 'Luna Lovegood glaubt fest an Nargel und Schrumpfhörnige Schnarchkackler und wird eine von Harrys treuesten Freundinnen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die verträumte Ravenclaw-Schülerin mit den Radieschen-Ohrringen und der spektakulären Brille?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher gefährliche Baum auf dem Hogwarts-Gelände schlägt wild um sich?', 'Die Flüsternde Eiche', 'Die Greifende Buche', 'Die Tobende Birke', 'Die Peitschende Weide', 'D', 'easy', 'Die Peitschende Weide wurde gepflanzt, um den geheimen Geheimgang zur Heulenden Hütte zu bewachen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher gefährliche Baum auf dem Hogwarts-Gelände schlägt wild um sich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, sprechende Riesenspinnen-Freund von Hagrid im Verbotenen Wald?', 'Aragog', 'Norbert', 'Grawp', 'Fang', 'A', 'easy', 'Hagrid zog die Acromantula Aragog einst heimlich aus einem Ei in einem Schrank in Hogwarts auf.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, sprechende Riesenspinnen-Freund von Hagrid im Verbotenen Wald?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Wesen verwandelt sich immer genau in das, wovor sein Gegenüber am meisten Angst hat?', 'Ein Dementor', 'Ein Irrwicht', 'Ein Thestral', 'Ein Wichtel', 'B', 'easy', 'Einen Irrwicht besiegt man mit dem Zauberspruch „Riddikulus“ und herzhaftem Lachen, indem man ihn albern aussehen lässt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Wesen verwandelt sich immer genau in das, wovor sein Gegenüber am meisten Angst hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die kleine Kröte von Neville Longbottom, die ihm ständig wegläuft?', 'Krätze', 'Arnold', 'Trevor', 'Pig', 'C', 'easy', 'Nevilles Großonkel Algie schenkte ihm Trevor als Belohnung dafür, dass Neville seinen Brief aus Hogwarts erhielt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die kleine Kröte von Neville Longbottom, die ihm ständig wegläuft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Schulfach unterrichtet Professor Pomona Sprout in den Gewächshäusern von Hogwarts?', 'Zaubertränke', 'Verwandlung', 'Wahrsagen', 'Kräuterkunde', 'D', 'easy', 'Im zweiten Jahr topfen die Schüler dort schreiende Alraunen um – natürlich nur mit dicken Ohrenschützern!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Schulfach unterrichtet Professor Pomona Sprout in den Gewächshäusern von Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Hausgeist von Gryffindor mit dem fast abgetrennten Kopf?', 'Fast Kopfloser Nick', 'Blutiger Baron', 'Fetter Mönch', 'Graue Dame', 'A', 'easy', 'Sein voller Name lautet Sir Nicholas de Mimsy-Porpington – leider fehlt ihm ein winziges Stück Haut für die Jagd der Kopflosen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Hausgeist von Gryffindor mit dem fast abgetrennten Kopf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Zauberspruch zieht entfernte Gegenstände blitzschnell zu sich heran?', 'Reparo', 'Accio', 'Stupor', 'Diffindo', 'B', 'easy', 'Harry nutzt den Aufrufezauber „Accio Feuerblitz!“ im Trimagischen Turnier, um seinen Besen gegen den Drachen zu rufen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Zauberspruch zieht entfernte Gegenstände blitzschnell zu sich heran?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche riesige Schlange begleitet Lord Voldemort fast überallhin und ist zugleich ein Horkrux?', 'Basilisk', 'Norberta', 'Nagini', 'Salazar', 'C', 'easy', 'Nagini wird in der Schlacht von Hogwarts schließlich von Neville Longbottom mit dem Schwert von Gryffindor besiegt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche riesige Schlange begleitet Lord Voldemort fast überallhin und ist zugleich ein Horkrux?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die grausam-rosa gekleidete Ministeriumsbeamtin, die im fünften Band in Hogwarts unterrichtet?', 'Rita Kimmkorn', 'Bellatrix Lestrange', 'Sybill Trelawney', 'Dolores Umbridge', 'D', 'easy', 'Dolores Umbridge liebt rosa Strickjacken, Kätzchen-Teller und unzählige strenge Ausbildungserlasse.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die grausam-rosa gekleidete Ministeriumsbeamtin, die im fünften Band in Hogwarts unterrichtet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, liebevolle Süßwarenladen in Hogsmeade mit zischenden Wissbies und Lakritzstäben?', 'Honigtopf', 'Zuckerkessel', 'Zonkos Laden', 'Eberkopf', 'A', 'easy', 'Vom dritten Stock in Hogwarts führt sogar ein geheimer Gang hinter einer Statue der einäugigen Hexe direkt in den Keller des Honigtopfs.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, liebevolle Süßwarenladen in Hogsmeade mit zischenden Wissbies und Lakritzstäben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen besonderen Gegenstand bekommt Hermine im dritten Band, um gleichzeitig mehrere Kurse zu besuchen?', 'Einen Portschlüssel', 'Einen Zeitumkehrer', 'Ein Erinnermich', 'Ein Denkarium', 'B', 'easy', 'Mit dem goldenen Zeitumkehrer reisen Harry und Hermine am Ende des dritten Bandes zurück, um Seidenschnabel und Sirius zu retten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen besonderen Gegenstand bekommt Hermine im dritten Band, um gleichzeitig mehrere Kurse zu besuchen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berühmte bürgerliche Geburtsname von Lord Voldemort?', 'Tom Marvolo Gaunt', 'Tom Salazar Black', 'Tom Vorlost Riddle', 'Tom Morfin Riddle', 'C', 'easy', 'In der deutschen Übersetzung ergibt „Tom Vorlost Riddle“ das Anagramm „Ist Lord Voldemort“ – im Englischen „Tom Marvolo Riddle“ = „I am Lord Voldemort“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berühmte bürgerliche Geburtsname von Lord Voldemort?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher magische Spiegel in Hogwarts zeigt jedem Menschen den tiefsten und sehnlichsten Wunsch seines Herzens?', 'Spiegel der Wahrheit', 'Spiegel der Zeit', 'Spiegel der Seele', 'Spiegel Nerhegeb', 'D', 'easy', 'Liest man „Nerhegeb“ rückwärts, ergibt es das Wort „Begehren“ – im Englischen heißt er entsprechend „Mirror of Erised“ (Desire).'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher magische Spiegel in Hogwarts zeigt jedem Menschen den tiefsten und sehnlichsten Wunsch seines Herzens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Besen ist im dritten Band das schnellste und teuerste Rennbesen-Modell der Welt?', 'Feuerblitz', 'Nimbus 2000', 'Sauberwisch 7', 'Komet 260', 'A', 'easy', 'Sirius Black schenkt Harry zu Weihnachten den nagelneuen Feuerblitz, nachdem die Peitschende Weide seinen Nimbus 2000 zerstört hat.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Besen ist im dritten Band das schnellste und teuerste Rennbesen-Modell der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der treue, etwas ängstliche Freund von Harry, der im siebten Band zum echten Helden wird?', 'Dean Thomas', 'Neville Longbottom', 'Seamus Finnigan', 'Colin Creevey', 'B', 'easy', 'Neville führt den Widerstand in Hogwarts an und zieht im entscheidenden Moment das Schwert von Gryffindor aus dem Sprechenden Hut.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der treue, etwas ängstliche Freund von Harry, der im siebten Band zum echten Helden wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchem magischen Brettspiel zertrümmern sich die Figuren gegenseitig?', 'Koboldstein', 'Snape-Karten', 'Zauberschach', 'Drachenmühle', 'C', 'easy', 'Ron Weasley ist ein echter Meister im Zauberschach und gewinnt im ersten Band die riesige lebensgroße Schachpartie.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchem magischen Brettspiel zertrümmern sich die Figuren gegenseitig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die beiden Eltern von Harry Potter, die ihr Leben gaben, um ihn zu schützen?', 'Arthur und Molly', 'Frank und Alice', 'Lucius und Narzissa', 'James und Lily', 'D', 'easy', 'Lily Potters liebevolles Opfer hinterließ einen uralten magischen Schutz, an dem Voldemorts Todesfluch abprallte.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die beiden Eltern von Harry Potter, die ihr Leben gaben, um ihn zu schützen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche geflügelten Pferde sehen nur Menschen, die schon einmal den Tod sahen?', 'Thestrale', 'Hippogreife', 'Zentauren', 'Einhörner', 'A', 'easy', 'Thestrale ziehen die Kutschen von Hogsmeade nach Hogwarts und haben einen hervorragenden Orientierungssinn.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche geflügelten Pferde sehen nur Menschen, die schon einmal den Tod sahen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Lehrer für Verteidigung gegen die dunklen Künste im dritten Band ist heimlich ein Werwolf?', 'Gilderoy Lockhart', 'Remus Lupin', 'Quirinus Quirrell', 'Alastor Moody', 'B', 'easy', 'Remus Lupin gilt unter den Schülern als der beste Lehrer dieses Fachs – und trägt als Rumtreiber den Spitznamen „Moony“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Lehrer für Verteidigung gegen die dunklen Künste im dritten Band ist heimlich ein Werwolf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Fach unterrichtet Professor Sybill Trelawney hoch oben in einem nebligen Turmzimmer?', 'Arithmantik', 'Astronomie', 'Wahrsagen', 'Alte Runen', 'C', 'easy', 'In Trelawneys Unterricht lesen die Schüler Teeblätter und Kristallkugeln – Hermine findet das Fach irgendwann so unsinnig, dass sie aussteigt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Fach unterrichtet Professor Sybill Trelawney hoch oben in einem nebligen Turmzimmer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, berühmte Gasthof in London, der als Eingang zur Winkelgasse dient?', 'Die Drei Besen', 'Der Eberkopf', 'Zum Goldenen Kessel', 'Der Tropfende Kessel', 'D', 'easy', 'Muggel laufen in der Charing Cross Road einfach achtlos am Tropfenden Kessel vorbei, ohne ihn überhaupt zu bemerken.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, berühmte Gasthof in London, der als Eingang zur Winkelgasse dient?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der verwöhnte, oft gemeine Cousin von Harry Potter?', 'Dudley Dursley', 'Vernon Dursley', 'Piers Polkiss', 'Malcolm Dursley', 'A', 'easy', 'Später im siebten Band verabschiedet sich Dudley überraschend versöhnlich von Harry und sagt ihm, er halte ihn nicht für eine Platzverschwendung.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der verwöhnte, oft gemeine Cousin von Harry Potter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die große, prunkvolle Halle in Hogwarts, in der alle vier Häuser gemeinsam essen?', 'Die Goldene Halle', 'Die Große Halle', 'Die Sternenhalle', 'Die Zauberhalle', 'B', 'easy', 'Die Decke der Großen Halle ist verzaubert und spiegelt stets exakt den echten Himmel über dem Schloss wider.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die große, prunkvolle Halle in Hogwarts, in der alle vier Häuser gemeinsam essen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine rote Brief-Wunder, das beim Öffnen wütend losbrüllt und sich dann selbst zerfetzt?', 'Ein Schrei-Brief', 'Ein Donnerbrief', 'Ein Heuler', 'Ein Knallbrief', 'C', 'easy', 'Ron bekommt im zweiten Band nach der wilden Autofahrt nach Hogwarts einen unvergesslichen Heuler von seiner Mutter Molly.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine rote Brief-Wunder, das beim Öffnen wütend losbrüllt und sich dann selbst zerfetzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Zauberspruch repariert zerbrochene Brillen oder zerdepperte Vasen im Nu?', 'Alohomora', 'Lumos', 'Accio', 'Reparo', 'D', 'easy', '„Oculus Reparo“ ist einer der allerersten Zauber, mit denen Hermine Harrys kaputte Brille im Zug richtet.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Zauberspruch repariert zerbrochene Brillen oder zerdepperte Vasen im Nu?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die drei berühmten „Heiligtümer des Todes“?', 'Elderstab, Stein der Auferstehung, Tarnumhang', 'Elderstab, Stein der Weisen, Zeitumkehrer', 'Schwert von Gryffindor, Tarnumhang, Denkarium', 'Feuerkelch, Stein der Auferstehung, Elderstab', 'A', 'medium', 'Im Märchen von den drei Brüdern (aus „Die Märchen von Beedle dem Barden“) gelten die drei Heiligtümer zusammen als Schlüssel zum „Gebieter über den Tod“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die drei berühmten „Heiligtümer des Todes“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der unvergessliche Spruch, mit dem man die Karte des Rumtreibers wieder löscht?', 'Zauber vorbei', 'Missetat begangen', 'Spuren verwischt', 'Geheimnis gewahrt', 'B', 'medium', 'Sobald man „Missetat begangen“ sagt und auf das Pergament tippt, verschwindet die Tinte spurlos.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der unvergessliche Spruch, mit dem man die Karte des Rumtreibers wieder löscht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Kern teilen sich sowohl Harry Potters als auch Lord Voldemorts Zauberstab?', 'Einhornhaar', 'Drachenfaser', 'Phönixfeder', 'Veela-Haar', 'C', 'medium', 'Dumbledores Phönix Fawkes gab genau zwei Schwanzfedern ab – eine für Tom Riddle und eine für Harry Potter.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Kern teilen sich sowohl Harry Potters als auch Lord Voldemorts Zauberstab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der drei Unverzeihlichen Flüche zwingt das Opfer unter den fremden Willen des Zauberers?', 'Cruciatus-Fluch', 'Avada Kedavra', 'Sectumsempra', 'Imperius-Fluch', 'D', 'medium', 'Die drei Unverzeihlichen Flüche sind der Todesfluch (Avada Kedavra), der Folterfluch (Crucio) und der Kontrollfluch (Imperio).'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der drei Unverzeihlichen Flüche zwingt das Opfer unter den fremden Willen des Zauberers?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Gestalt hat der silberne Patronus von Hermine Granger?', 'Ein Otter', 'Ein Hase', 'Ein Fuchs', 'Eine Katze', 'A', 'medium', 'J. K. Rowling wählte den Otter als Hermines Patronus, weil Otter zu ihren Lieblingstieren gehören – Rons Patronus ist ein Jack-Russell-Terrier.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Gestalt hat der silberne Patronus von Hermine Granger?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher mächtige Liebestrank riecht für jeden Menschen genau nach den Dingen, die er am meisten liebt?', 'Veritaserum', 'Amortentia', 'Felix Felicis', 'Vielsafttrank', 'B', 'medium', 'Für Hermine riecht Amortentia nach frisch gemähtem Gras, neuem Pergament – und nach Rons Haaren!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher mächtige Liebestrank riecht für jeden Menschen genau nach den Dingen, die er am meisten liebt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher eitle Autor unterrichtet im zweiten Band Verteidigung gegen die dunklen Künste?', 'Horace Slughorn', 'Quirinus Quirrell', 'Gilderoy Lockhart', 'Barty Crouch', 'C', 'medium', 'Lockhart stahl die Heldentaten anderer Zauberer und löschte deren Gedächtnis mit „Obliviate“, bis der Zauber nach hinten losging.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher eitle Autor unterrichtet im zweiten Band Verteidigung gegen die dunklen Künste?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die versteckte, düstere Seitengasse der Winkelgasse, in der man dunkle Artefakte kaufen kann?', 'Schattengasse', 'Krähengasse', 'Nebelgasse', 'Nokturngasse', 'D', 'medium', 'In der Nokturngasse befindet sich der berüchtigte Laden „Borgin & Burkes“, in dem einst auch der junge Tom Riddle arbeitete.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die versteckte, düstere Seitengasse der Winkelgasse, in der man dunkle Artefakte kaufen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher geheimnisvolle Lehrer erweist sich im sechsten Band tatsächlich als der „Halbblutprinz“?', 'Severus Snape', 'Albus Dumbledore', 'Horace Slughorn', 'Remus Lupin', 'A', 'medium', 'Snapes Mutter hieß mit Mädchennamen Eileen Prince und sein Vater war der Muggel Tobias Snape – daraus entstand sein Spitzname „Halbblutprinz“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher geheimnisvolle Lehrer erweist sich im sechsten Band tatsächlich als der „Halbblutprinz“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Haus in London, das dem Orden des Phönix als geheimes Hauptquartier dient?', 'Ligusterweg 4', 'Grimmauldplatz 12', 'Spinner’s End', 'Godric’s Hollow 7', 'B', 'medium', 'Der Grimmauldplatz 12 ist das alte Elternhaus von Sirius Black und durch den Fidelius-Zauber für Außenstehende unsichtbar.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Haus in London, das dem Orden des Phönix als geheimes Hauptquartier dient?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bulgarische Quidditch-Star tritt im vierten Band für Durmstrang an?', 'Cedric Diggory', 'Igor Karkaroff', 'Viktor Krum', 'Oliver Wood', 'C', 'medium', 'Viktor Krum fängt bei der Quidditch-Weltmeisterschaft zwar den Schnatz, doch Irland gewinnt das Finale trotzdem nach Punkten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bulgarische Quidditch-Star tritt im vierten Band für Durmstrang an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die französische Zauberschule, aus der Champion Fleur Delacour stammt?', 'Durmstrang', 'Ilvermorny', 'Mahoutokoro', 'Beauxbatons', 'D', 'medium', 'Die Schüler von Beauxbatons reisen in einer riesigen hellblauen Kutsche an, die von zwölf geflügelten Pferden gezogen wird.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die französische Zauberschule, aus der Champion Fleur Delacour stammt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher starke Wahrheitstrank zwingt den Trinkenden dazu, auf jede Frage die reine Wahrheit zu sagen?', 'Veritaserum', 'Amortentia', 'Skelettwachs', 'Wolfsbanntrank', 'A', 'medium', 'Bereits drei Tropfen des völlig klaren und geruchlosen Veritaserums reichen aus, um tiefste Geheimnisse preiszugeben.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher starke Wahrheitstrank zwingt den Trinkenden dazu, auf jede Frage die reine Wahrheit zu sagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die unheimliche, steinerne Schale in Dumbledores Büro, in der man fremde Erinnerungen ansehen kann?', 'Erinnermich', 'Denkarium', 'Spiegelbecken', 'Gedankenkelch', 'B', 'medium', 'Zauberer ziehen überschüssige Gedanken als silbrige Fäden mit dem Zauberstab aus ihrer Schläfe und lagern sie im Denkarium.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die unheimliche, steinerne Schale in Dumbledores Büro, in der man fremde Erinnerungen ansehen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der vier Hogwarts-Gründer schuf die geheime Kammer des Schreckens?', 'Godric Gryffindor', 'Rowena Ravenclaw', 'Salazar Slytherin', 'Helga Hufflepuff', 'C', 'medium', 'Salazar Slytherin wollte nur Kinder aus reinblütigen Familien unterrichten und verließ Hogwarts nach einem Streit mit den anderen Gründern.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der vier Hogwarts-Gründer schuf die geheime Kammer des Schreckens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, etwas tollpatschige Drache, den Hagrid im ersten Band in seiner Hütte ausbrütet?', 'Fawkes', 'Seidenschnabel', 'Fluffy', 'Norbert', 'D', 'medium', 'Später stellt Charlie Weasley in Rumänien fest, dass der Norwegische Stachelbuckel Norbert in Wahrheit ein Weibchen ist und nennt ihn „Norberta“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, etwas tollpatschige Drache, den Hagrid im ersten Band in seiner Hütte ausbrütet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Gestalt hat der silberne Patronus von Severus Snape – genau wie der von Lily Potter?', 'Eine Hirschkuh', 'Eine Schlange', 'Ein Rabe', 'Ein Wolf', 'A', 'medium', 'Auf Dumbledores erstaunte Frage „Nach all dieser Zeit?“ antwortet Snape mit dem berühmtesten Wort der Reihe: „Immer.“'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Gestalt hat der silberne Patronus von Severus Snape – genau wie der von Lily Potter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der mürrische, alte Hauself der Familie Black am Grimmauldplatz 12?', 'Dobby', 'Kreacher', 'Winky', 'Hokey', 'B', 'medium', 'Als Harry Kreacher später das falsche Medaillon seines geliebten Meisters Regulus schenkt, wird Kreacher zu einem treuen Verbündeten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der mürrische, alte Hauself der Familie Black am Grimmauldplatz 12?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bösartige Poltergeist in Hogwarts treibt vor allem Hausmeister Argus Filch regelmäßig in den Wahnsinn?', 'Sir Nicholas', 'Maulende Myrte', 'Peeves', 'Blutiger Baron', 'C', 'medium', 'Peeves taucht nur in den Büchern auf – der Einzige, vor dem der freche Poltergeist wirklich Respekt hat, ist der Blutige Baron.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bösartige Poltergeist in Hogwarts treibt vor allem Hausmeister Argus Filch regelmäßig in den Wahnsinn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Zauberspruch löscht oder verändert gezielt das Gedächtnis eines Menschen?', 'Stupor', 'Confundo', 'Legilimens', 'Obliviate', 'D', 'medium', 'Hermine wendet „Obliviate“ im siebten Band schweren Herzens bei ihren eigenen Eltern an, um sie vor den Todessern zu schützen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Zauberspruch löscht oder verändert gezielt das Gedächtnis eines Menschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches flauschige, maulwurfartige Tierwesen liebt glänzende Goldmünzen und Schmuck über alles?', 'Niffler', 'Bowtruckle', 'Kniesel', 'Mondkalb', 'A', 'medium', 'Niffler sind flauschige, maulwurfartige Schatzsucher mit einer unwiderstehlichen Vorliebe für Gold und Schmuck.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches flauschige, maulwurfartige Tierwesen liebt glänzende Goldmünzen und Schmuck über alles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Zauberei-Krankenhaus in London, das hinter dem verlassenen Kaufhaus „Purge & Dowse“ liegt?', 'St. Mungo-Heim', 'St.-Mungo-Hospital', 'St.-Merlin-Klinik', 'St.-Godric-Spital', 'B', 'medium', 'Um ins St.-Mungo-Hospital für Magische Krankheiten und Verletzungen zu gelangen, muss man mit einer Schaufensterpuppe sprechen und durchs Glas treten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Zauberei-Krankenhaus in London, das hinter dem verlassenen Kaufhaus „Purge & Dowse“ liegt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche seltsame Zeitschrift voller Verschwörungstheorien gibt Luna Lovegoods Vater Xenophilius heraus?', 'Der Tagesprophet', 'Die Hexenwoche', 'Der Klitterer', 'Der Zauberbote', 'C', 'medium', 'Im fünften Band druckt „Der Klitterer“ als einziges Blatt Harrys wahres Interview über Lord Voldemorts Rückkehr ab.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche seltsame Zeitschrift voller Verschwörungstheorien gibt Luna Lovegoods Vater Xenophilius heraus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, gutmütige Halbbruder von Hagrid, den er heimlich im Verbotenen Wald versteckt?', 'Karkus', 'Golgomath', 'Aragog', 'Grawp', 'D', 'medium', 'Grawp ist für einen Riesen eher klein (nur rund fünf Meter hoch) und kämpft in der Schlacht von Hogwarts tapfer mit.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, gutmütige Halbbruder von Hagrid, den er heimlich im Verbotenen Wald versteckt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher geheime Schüler-Club trainiert im fünften Band heimlich im Raum der Wünsche?', 'Dumbledores Armee', 'Orden des Phönix', 'Gryffindors Garde', 'Slughorns Club', 'A', 'medium', 'Cho Changs Freundin schlägt „Verteidigungsvereinigung“ vor, doch Ginny Weasley macht daraus den legendären Namen „Dumbledores Armee“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher geheime Schüler-Club trainiert im fünften Band heimlich im Raum der Wünsche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der magische Ball im Quidditch, mit dem die Jäger durch die drei Ringe Tore werfen?', 'Klatscher', 'Quaffel', 'Schnatz', 'Komet', 'B', 'medium', 'Ein Tor mit dem roten Quaffel bringt der Mannschaft jeweils zehn Punkte ein.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der magische Ball im Quidditch, mit dem die Jäger durch die drei Ringe Tore werfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher dunkle Zauberspruch von Severus Snape verursacht tiefe, schwer heilbare Schnittwunden?', 'Crucio', 'Diffindo', 'Sectumsempra', 'Confringo', 'C', 'medium', 'Harry findet „Sectumsempra“ mit der Notiz „Für Feinde“ im alten Zaubertrankbuch des Halbblutprinzen und setzt ihn ahnungslos gegen Draco Malfoy ein.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher dunkle Zauberspruch von Severus Snape verursacht tiefe, schwer heilbare Schnittwunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Rons langjährige Hausratte, die sich im dritten Band als Peter Pettigrew entpuppt?', 'Trevor', 'Krummbein', 'Pigwidgeon', 'Krätze', 'D', 'medium', 'Krätze lebte zwölf Jahre lang unerkannt bei den Weasleys und fiel erst dadurch auf, dass ihr eine Zehe fehlte.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Rons langjährige Hausratte, die sich im dritten Band als Peter Pettigrew entpuppt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Zauberer stellt im ersten Band den legendären Stein der Weisen her?', 'Nicolas Flamel', 'Albus Dumbledore', 'Gellert Grindelwald', 'Ollivander', 'A', 'medium', 'Der Alchemist Nicolas Flamel lebte dank des Elixiers des Lebens über 665 Jahre lang – und existierte im Mittelalter in Paris tatsächlich!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Zauberer stellt im ersten Band den legendären Stein der Weisen her?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine, geheimnisvolle Dorf, in dem Harry Potter geboren wurde und seine Eltern starben?', 'Little Hangleton', 'Godric’s Hollow', 'Hogsmeade', 'Little Whinging', 'B', 'medium', 'Godric’s Hollow ist nach Godric Gryffindor benannt – auch die Familie Dumbledore lebte einst dort.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine, geheimnisvolle Dorf, in dem Harry Potter geboren wurde und seine Eltern starben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die winzige, quirlige Eule, die Ron im dritten Band von Sirius bekommt?', 'Errol', 'Hermes', 'Pigwidgeon', 'Hedwig', 'C', 'medium', 'Ginny gab der winzigen, hyperaktiven Eule den Namen Pigwidgeon – Ron nennt sie meist genervt einfach nur „Pig“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die winzige, quirlige Eule, die Ron im dritten Band von Sirius bekommt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Fach nutzt Hermine im dritten Band als Lieblingsfach für die Bedeutung von Zahlen?', 'Alte Runen', 'Astronomie', 'Wahrsagen', 'Arithmantik', 'D', 'medium', 'In Arithmantik analysieren Hexen und Zauberer magische Eigenschaften von Zahlen und berechnen Zukunftstendenzen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Fach nutzt Hermine im dritten Band als Lieblingsfach für die Bedeutung von Zahlen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die drei offiziellen Münzarten in der britischen Zaubererwelt?', 'Galleone, Sickel, Knut', 'Krone, Taler, Groschen', 'Galleone, Gulden, Taler', 'Sickel, Silberling, Knut', 'A', 'medium', 'Umrechnung für Profis: 29 bronzene Knuts ergeben einen silbernen Sickel, und 17 Sickel ergeben eine goldene Galleone!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die drei offiziellen Münzarten in der britischen Zaubererwelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Lehrer für Zauberkunst ist winzig klein, war früher Duelliermeister und ist Hauslehrer von Ravenclaw?', 'Horace Slughorn', 'Filius Flitwick', 'Cuthbert Binns', 'Silvanus Kettleburn', 'B', 'medium', 'Professor Flitwick steht beim Unterrichten oft auf einem Stapel Bücher, um über das Pult zu sehen, und hat etwas Koboldblut in seinen Ahnen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Lehrer für Zauberkunst ist winzig klein, war früher Duelliermeister und ist Hauslehrer von Ravenclaw?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der unheimliche Geist eines Lehrers, der in Hogwarts Geschichte der Zauberei unterrichtet?', 'Professor Quirrell', 'Professor Slughorn', 'Professor Binns', 'Professor Quirinus', 'C', 'medium', 'Cuthbert Binns schlief eines Tages im Lehrerzimmer vor dem Kamin ein, stand morgens einfach ohne seinen Körper auf und unterrichtete stur weiter!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der unheimliche Geist eines Lehrers, der in Hogwarts Geschichte der Zauberei unterrichtet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Pflanze rettet Harry bei der zweiten Aufgabe des Trimagischen Turniers unter Wasser das Leben?', 'Alraune', 'Teufelsschlinge', 'Wiggenbaum', 'Dianthuskraut', 'D', 'medium', 'Nachdem Harry das schleimige Dianthuskraut (im Englischen Gillyweed) geschluckt hat, wachsen ihm für eine Stunde Kiemen und Schwimmhäute.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Pflanze rettet Harry bei der zweiten Aufgabe des Trimagischen Turniers unter Wasser das Leben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche fanatische Todesserin wird im siebten Band von Molly Weasley besiegt?', 'Bellatrix Lestrange', 'Narzissa Malfoy', 'Alecto Carrow', 'Rita Kimmkorn', 'A', 'medium', 'Als Bellatrix Ginny Weasley angreift, ruft Molly Weasley den legendären Satz: „Nicht meine Tochter, du Schlampe!“'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche fanatische Todesserin wird im siebten Band von Molly Weasley besiegt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher unheimliche Geist spukt in der Mädchentoilette im zweiten Stock von Hogwarts?', 'Die Graue Dame', 'Die Maulende Myrte', 'Die Fette Dame', 'Der Blutige Baron', 'B', 'medium', 'Myrte starb fünfzig Jahre zuvor durch den Blick des Basilisken genau am Eingang zur Kammer des Schreckens.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher unheimliche Geist spukt in der Mädchentoilette im zweiten Stock von Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher gewöhnliche Alltagsgegenstand dient im vierten Band als Portschlüssel zur Quidditch-Weltmeisterschaft?', 'Eine alte Teekanne', 'Ein kaputter Besen', 'Ein alter Gummistiefel', 'Eine rostige Kette', 'C', 'medium', 'Portschlüssel sind bewusst unauffälliger Müll, damit kein Muggel sie zufällig aufhebt und wegteleportiert wird.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher gewöhnliche Alltagsgegenstand dient im vierten Band als Portschlüssel zur Quidditch-Weltmeisterschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Zaubertrank, den Remus Lupin vor jedem Vollmond trinkt, um als Werwolf friedlich zu bleiben?', 'Veritaserum', 'Vielsafttrank', 'Skelettwachs', 'Wolfsbanntrank', 'D', 'medium', 'Der extrem komplizierte Wolfsbanntrank verhindert zwar nicht die Verwandlung, erhält dem Werwolf aber seinen menschlichen Verstand.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Zaubertrank, den Remus Lupin vor jedem Vollmond trinkt, um als Werwolf friedlich zu bleiben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Zentaur aus dem Verbotenen Wald übernimmt im fünften Band den Wahrsage-Unterricht in Hogwarts?', 'Firenze', 'Bane', 'Ronan', 'Magorian', 'A', 'medium', 'Weil Firenze für Menschen arbeitet, wird er von seiner eigenen Zentauren-Herde verstoßen – erst nach der Schlacht von Hogwarts nehmen sie ihn wieder auf.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Zentaur aus dem Verbotenen Wald übernimmt im fünften Band den Wahrsage-Unterricht in Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der bekannte Pub in Hogsmeade, den Albus Dumbledores Bruder Aberforth betreibt?', 'Die Drei Besen', 'Der Eberkopf', 'Der Tropfende Kessel', 'Zum Goldenen Hirsch', 'B', 'medium', 'Im eher zwielichtigen Eberkopf gründet Harry im fünften Band Dumbledores Armee – und dort hängt auch das Porträt von Ariana Dumbledore.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der bekannte Pub in Hogsmeade, den Albus Dumbledores Bruder Aberforth betreibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die neugierige Klatschreporterin, die mit ihrer Flotte-Schreibe-Feder skandalöse Artikel schreibt?', 'Dolores Umbridge', 'Madam Pomfrey', 'Rita Kimmkorn', 'Madam Rosmerta', 'C', 'medium', 'Hermine findet heraus, dass Rita Kimmkorn ein nicht registrierter Animagus ist und sich heimlich in einen kleinen Käfer verwandelt!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die neugierige Klatschreporterin, die mit ihrer Flotte-Schreibe-Feder skandalöse Artikel schreibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte Zauberspruch schockt den Gegner und schleudert ihn zurück?', 'Expelliarmus', 'Protego', 'Impedimenta', 'Stupor', 'D', 'medium', 'Der Schockzauber „Stupor“ (im Englischen „Stupefy“) schießt als roter Lichtstrahl aus dem Zauberstab.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte Zauberspruch schockt den Gegner und schleudert ihn zurück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Wesen besitzt ein goldenes Nest und kann extrem schwere Lasten mühelos durch die Luft tragen?', 'Ein Phönix', 'Ein Hippogreif', 'Ein Thestral', 'Ein Niffler', 'A', 'medium', 'Im zweiten Band fliegt Fawkes Harry, Ron, Ginny und Lockhart gemeinsam aus der tiefen Kammer des Schreckens hinauf.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Wesen besitzt ein goldenes Nest und kann extrem schwere Lasten mühelos durch die Luft tragen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Krankenschwester, die im Krankenflügel von Hogwarts arbeitet?', 'Madam Hooch', 'Madam Pomfrey', 'Madam Pince', 'Madam Malkin', 'B', 'medium', 'Poppy Pomfrey schimpft zwar oft über zu viele Besucher, hat aber für fast jede magische Verletzung sofort den passenden Trank parat.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Krankenschwester, die im Krankenflügel von Hogwarts arbeitet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gegenstand aus dem vierten Band wählt die Champions für das Trimagische Turnier aus?', 'Der Sprechende Hut', 'Das alte Denkarium', 'Der Feuerkelch', 'Der Goldene Becher', 'C', 'medium', 'Dumbledore zog eine Alterslinie um den Feuerkelch – doch Barty Crouch junior verzauberte ihn mit einem Verwechslungszauber.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gegenstand aus dem vierten Band wählt die Champions für das Trimagische Turnier aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche vier Spitznamen trugen die „Rumtreiber“ (James, Sirius, Remus und Peter) in ihrer Schulzeit?', 'Löwe, Hund, Wolf und Maus', 'Hirsch, Bär, Mond und Ratte', 'Adler, Fuchs, Wolf und Dachs', 'Krone, Tatze, Moony und Wurmschwanz', 'D', 'medium', 'James war Krone, Sirius war Tatze, Remus war Moony und Peter Pettigrew war Wurmschwanz.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche vier Spitznamen trugen die „Rumtreiber“ (James, Sirius, Remus und Peter) in ihrer Schulzeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die furchtlose Aurorin mit den ständig wechselnden Haarfarben, die Remus Lupin heiratet?', 'Nymphadora Tonks', 'Fleur Delacour', 'Amelia Bones', 'Emmeline Vance', 'A', 'medium', 'Tonks ist eine geborene Metamorphmagus, kann ihr Aussehen nach Belieben verändern – und hasst ihren Vornamen Nymphadora.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die furchtlose Aurorin mit den ständig wechselnden Haarfarben, die Remus Lupin heiratet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Zaubereiminister leugnet im fünften Band hartnäckig Voldemorts Rückkehr?', 'Rufus Scrimgeour', 'Cornelius Fudge', 'Pius Thicknesse', 'Kingsley Shacklebolt', 'B', 'medium', 'Erst als Cornelius Fudge Lord Voldemort am Ende des fünften Bandes mit eigenen Augen im Ministerium sieht, muss er zurücktreten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Zaubereiminister leugnet im fünften Band hartnäckig Voldemorts Rückkehr?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche schreckliche Pflanze im ersten Band erwürgt jeden, der sich in ihren Ranken wehrt – hasst aber Licht?', 'Alraunenwurzel', 'Peitschende Weide', 'Teufelsschlinge', 'Venomous Tentacula', 'C', 'medium', 'Wer sich entspannt, rutscht einfach hindurch – oder man verjagt die Teufelsschlinge wie Hermine mit einem hellen Feuerzauber.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche schreckliche Pflanze im ersten Band erwürgt jeden, der sich in ihren Ranken wehrt – hasst aber Licht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher alte Freund von Dumbledore wird im sechsten Band neuer Zaubertranklehrer?', 'Alastor Moody', 'Remus Lupin', 'Gilderoy Lockhart', 'Horace Slughorn', 'D', 'medium', 'Horace Slughorn sammelt gern begabte und berühmte Schüler in seinem „Slug-Klub“ und besitzt eine entscheidende Erinnerung an Tom Riddle.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher alte Freund von Dumbledore wird im sechsten Band neuer Zaubertranklehrer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das magische Wesen, das wie ein großer, bösartiger Gartenkobold im Garten der Weasleys wühlt?', 'Gartengnom', 'Hauself', 'Wichtel', 'Kobold', 'A', 'medium', 'Um den Garten zu entgnomen, schleudert man die kleinen Gartengnome so lange im Kreis, bis ihnen schwindelig ist, und wirft sie über die Hecke.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das magische Wesen, das wie ein großer, bösartiger Gartenkobold im Garten der Weasleys wühlt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Schwert erscheint jedem wahren Gryffindor in höchster Not direkt aus dem Sprechenden Hut?', 'Schwert von Merlin', 'Schwert von Gryffindor', 'Schwert von Excalibur', 'Schwert von Hogwarts', 'B', 'medium', 'Da das von Kobolden geschmiedete Silberschwert nur aufnimmt, was es stärker macht, ist es seit dem zweiten Band mit tödlichem Basiliskengift getränkt!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Schwert erscheint jedem wahren Gryffindor in höchster Not direkt aus dem Sprechenden Hut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die streng wirkende Bibliothekarin von Hogwarts, die Bücher wie ihre eigenen Kinder beschützt?', 'Madam Pomfrey', 'Madam Hooch', 'Madam Pince', 'Madam Malkin', 'C', 'medium', 'Irma Pince wacht besonders streng über die Verbotene Abteilung der Schulbibliothek.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die streng wirkende Bibliothekarin von Hogwarts, die Bücher wie ihre eigenen Kinder beschützt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berüchtigte, narbengesichtige Ex-Auror mit dem magischen, blau rotierenden Auge?', 'Kingsley Shacklebolt', 'Rufus Scrimgeour', 'Arthur Weasley', 'Alastor Moody', 'D', 'medium', '„Mad-Eye“ Moodys berühmtestes Lebensmotto lautet: „Ständige Wachsamkeit!“'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berüchtigte, narbengesichtige Ex-Auror mit dem magischen, blau rotierenden Auge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier bewacht in Gringotts tief unter der Erde die allerhöchsten Sicherheitsverliese?', 'Ein blinder Drache', 'Ein dreiköpfiger Hund', 'Eine Riesenspinne', 'Ein Basilisk', 'A', 'medium', 'Im siebten Band befreien Harry, Ron und Hermine den Ukrainischen Eisenbauch aus Gringotts und fliegen auf seinem Rücken direkt durch das Bankdach davon!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier bewacht in Gringotts tief unter der Erde die allerhöchsten Sicherheitsverliese?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das große Fest, das im vierten Band zu Weihnachten in Hogwarts steigt?', 'Zauberball', 'Weihnachtsball', 'Wintergala', 'Gründerball', 'B', 'medium', 'Auf dem Weihnachtsball sorgt Hermine im blauen Festkleid an der Seite von Viktor Krum für staunende Blicke – besonders bei Ron!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das große Fest, das im vierten Band zu Weihnachten in Hogwarts steigt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche wichtige Rolle spielt die Organisation „B.ELFE.R.“, die Hermine im vierten Band gründet?', 'Schutz für magische Drachen', 'Hilfe für verfolgte Kobolde', 'Rechte für unterdrückte Hauselfen', 'Nachhilfe für schwache Schüler', 'C', 'medium', '„Bund für Elfenrechte“ kämpft für faire Bezahlung und Urlaub für Hauselfen – leider sind fast alle Hauselfen selbst anfangs entsetzt über Hermines Mützen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche wichtige Rolle spielt die Organisation „B.ELFE.R.“, die Hermine im vierten Band gründet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine, runde Glas-Kügelchen, das sich rot verfärbt, wenn man etwas vergessen hat?', 'Denkarium', 'Spickoskop', 'Zeitumkehrer', 'Erinnermich', 'D', 'medium', 'Neville bekommt ein Erinnermich von seiner Großmutter – das einzige Problem: Es verrät ihm leider nicht, WAS er vergessen hat!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine, runde Glas-Kügelchen, das sich rot verfärbt, wenn man etwas vergessen hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der vollständige, prunkvolle Name von Schulleiter Albus Dumbledore?', 'Albus Percival Wulfric Brian Dumbledore', 'Albus Aberforth Wulfric Brian Dumbledore', 'Albus Percival Godric Brian Dumbledore', 'Albus Cornelius Wulfric Brian Dumbledore', 'A', 'hard', 'Besonders den sehr bodenständigen vierten Vornamen „Brian“ mitten zwischen all den klangvollen Namen finden viele Fans herrlich charmant.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der vollständige, prunkvolle Name von Schulleiter Albus Dumbledore?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer verbirgt sich hinter den geheimnisvollen Initialen „R.A.B.“ im falschen Medaillon?', 'Rufus Albert Black', 'Regulus Arcturus Black', 'Remus Arthur Black', 'Rodolphus Antonin Black', 'B', 'hard', 'Sirius’ jüngerer Bruder Regulus wandte sich heimlich von Voldemort ab und opferte sein Leben in der Höhle, um das echte Medaillon auszutauschen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer verbirgt sich hinter den geheimnisvollen Initialen „R.A.B.“ im falschen Medaillon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lateinische Schulmotto steht auf dem offiziellen Wappen von Hogwarts?', 'Per aspera ad astra magica', 'Sapere aude in omnibus rebus', 'Draco dormiens nunquam titillandus', 'Scientia et magia potentia est', 'C', 'hard', 'Übersetzt lautet das herrlich pragmatische Motto von Hogwarts: „Kitzle niemals einen schlafenden Drachen.“'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lateinische Schulmotto steht auf dem offiziellen Wappen von Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Zahlencode wählt man in der roten Telefonzelle für das Zaubereiministerium?', '4-2-7-7-9', '9-3-4-0-0', '7-1-3-8-2', '6-2-4-4-2', 'D', 'hard', 'Auf einer klassischen Telefontastatur ergeben die Ziffern 6-2-4-4-2 genau das englische Wort „M-A-G-I-C“!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Zahlencode wählt man in der roten Telefonzelle für das Zaubereiministerium?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet das allererste Passwort, das Harry im ersten Band vor dem Porträt der Fetten Dame hört?', 'Caput Draconis', 'Schweineschnauze', 'Zitronenbrause', 'Flimmerflam', 'A', 'hard', '„Caput Draconis“ ist Lateinisch für „Drachenkopf“ – im weiteren Verlauf wechseln die Passwörter regelmäßig (u. a. Schweineschnauze oder Mimbulus Mimbletonia).'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet das allererste Passwort, das Harry im ersten Band vor dem Porträt der Fetten Dame hört?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Nummer trägt das Gringotts-Verlies mit dem Stein der Weisen?', 'Verlies 687', 'Verlies 713', 'Verlies 512', 'Verlies 934', 'B', 'hard', 'Verlies 687 ist Harrys eigenes Familienverlies – das geheimnisvolle Verlies 713 hatte nicht einmal ein Schlüsselloch und öffnete sich nur durch Berührung eines Kobolds.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Nummer trägt das Gringotts-Verlies mit dem Stein der Weisen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welchem Holz besteht Harry Potters erster Zauberstab von Ollivander?', 'Eibe', 'Weide', 'Stechpalme', 'Esche', 'C', 'hard', 'Harrys Zauberstab ist elf Zoll lang, aus Stechpalme (Holly) und geschmeidig – Voldemorts Stab besteht hingegen aus 13½ Zoll langer Eibe.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welchem Holz besteht Harry Potters erster Zauberstab von Ollivander?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Hausgeist von Ravenclaw, die Tochter der Gründerin Rowena?', 'Die Weiße Frau', 'Die Stille Dame', 'Die Blaue Dame', 'Helena Ravenclaw', 'D', 'hard', 'Helena Ravenclaw („Die Graue Dame“) stahl einst das Diadem ihrer Mutter und versteckte es in einem hohlen Baum in Albanien, bevor der Blutige Baron sie tötete.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Hausgeist von Ravenclaw, die Tochter der Gründerin Rowena?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'An welchem genauen Datum hat Harry Potter (genau wie seine Erfinderin J. K. Rowling) Geburtstag?', 'Am 31. Juli', 'Am 1. September', 'Am 31. Oktober', 'Am 19. September', 'A', 'hard', 'Harry wurde am 31. Juli 1980 geboren – der 19. September ist Hermines Geburtstag, der 31. Oktober der Todestag von Harrys Eltern.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'An welchem genauen Datum hat Harry Potter (genau wie seine Erfinderin J. K. Rowling) Geburtstag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die geheimnisvolle, stumme Schwester von Albus und Aberforth Dumbledore?', 'Kendra Dumbledore', 'Ariana Dumbledore', 'Bathilda Dumbledore', 'Merope Dumbledore', 'B', 'hard', 'Ariana starb tragisch bei einem dreiseitigen Duell zwischen Albus, Aberforth und Gellert Grindelwald – ihre Mutter hieß Kendra.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die geheimnisvolle, stumme Schwester von Albus und Aberforth Dumbledore?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß Lord Voldemorts Mutter aus einer verarmten Reinblutfamilie?', 'Bathilda Bagshot', 'Hepzibah Smith', 'Merope Gaunt', 'Ariadne Gaunt', 'C', 'hard', 'Merope Gaunt verliebte sich in den Muggel Tom Riddle senior und starb kurz nach der Geburt ihres Sohnes in einem Londoner Waisenhaus.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß Lord Voldemorts Mutter aus einer verarmten Reinblutfamilie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sieben Horkruxe Lord Voldemorts wurde von ihm völlig unabsichtlich erschaffen?', 'Der Becher von Hufflepuff', 'Das Diadem von Ravenclaw', 'Der Ring von Vorlost Gaunt', 'Harry Potter selbst', 'D', 'hard', 'Als Voldemorts Todesfluch 1981 auf ihn selbst zurückprallte, riss ein Stück seiner instabilen Seele ab und heftete sich an das einzige lebende Wesen im Raum: Baby Harry.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sieben Horkruxe Lord Voldemorts wurde von ihm völlig unabsichtlich erschaffen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welchem besonderen Material besteht der Kern des mächtigen Elderstabs?', 'Thestralschweifhaar', 'Phönixschwanzfeder', 'Drachenherzfaser', 'Basiliskenzahnstaub', 'A', 'hard', 'Der Elderstab besteht aus Holunderholz (engl. Elder) und enthält als Kern ein Haar aus dem Schweif eines Thestrals.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welchem besonderen Material besteht der Kern des mächtigen Elderstabs?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Hauselfe von Barty Crouch senior aus dem vierten Band?', 'Hokey', 'Winky', 'Kreacher', 'Dobby', 'B', 'hard', 'Winky verkraftet ihre Entlassung nur sehr schwer und tröstet sich in den Küchen von Hogwarts mit viel zu viel Butterbier.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Hauselfe von Barty Crouch senior aus dem vierten Band?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche genaue Drachenart muss Harry Potter bei der ersten Aufgabe des Trimagischen Turniers überlisten?', 'Norwegischer Stachelbuckel', 'Chinesischer Feuerball', 'Ungarischer Hornschwanz', 'Schwedischer Kurzschnäuzler', 'C', 'hard', 'Der Ungarische Hornschwanz gilt als der gefährlichste und aggressivste aller Drachen – Harry zog ihn ausgerechnet aus dem kleinen Beutel.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche genaue Drachenart muss Harry Potter bei der ersten Aufgabe des Trimagischen Turniers überlisten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Metallgerät von Dumbledore saugt das Licht von Straßenlaternen auf?', 'Lichtfänger', 'Schattenklicker', 'Finsterling', 'Deluminator', 'D', 'hard', 'Im siebten Band vererbt Dumbledore den Deluminator an Ron Weasley – er führt Ron später sogar sicher zu Harry und Hermine zurück.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Metallgerät von Dumbledore saugt das Licht von Straßenlaternen auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche exakte magische Substanz zerstört im siebten Band das Diadem von Rowena Ravenclaw im Raum der Wünsche?', 'Dämonsfeuer', 'Basiliskengift', 'Drachenblut', 'Phönixfeuer', 'A', 'hard', 'Vincent Crabbe entfacht im Raum der Wünsche das unkontrollierbare Dämonsfeuer (Fiendfyre), das neben ihm selbst auch das verfluchte Diadem vernichtet.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche exakte magische Substanz zerstört im siebten Band das Diadem von Rowena Ravenclaw im Raum der Wünsche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte dunkle Zauberer verlor 1945 im legendären Duell gegen Albus Dumbledore den Elderstab?', 'Salazar Slytherin', 'Gellert Grindelwald', 'Antonin Dolohow', 'Igor Karkaroff', 'B', 'hard', 'In ihrer Jugend waren Albus Dumbledore und Gellert Grindelwald enge Freunde, die gemeinsam nach den Heiligtümern des Todes suchten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte dunkle Zauberer verlor 1945 im legendären Duell gegen Albus Dumbledore den Elderstab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land gewann 1994 das Finale der Quidditch-WM trotz Viktor Krums Schnatzfang?', 'Bulgarien', 'England', 'Irland', 'Schottland', 'C', 'hard', 'Irlands Jäger lagen bereits mit 170:10 vorn, sodass Irland trotz Krums 150 Punkten für den Schnatz mit 170:160 gewann!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land gewann 1994 das Finale der Quidditch-WM trotz Viktor Krums Schnatzfang?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Zauberspruch von Snape verhindert, dass Umstehende ein Gespräch belauschen?', 'Silencio', 'Protego', 'Confundo', 'Muffliato', 'D', 'hard', '„Muffliato“ wurde wie „Sectumsempra“ von Severus Snape erfunden und füllt die Ohren aller Personen in der Nähe mit einem unverständlichen Summen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Zauberspruch von Snape verhindert, dass Umstehende ein Gespräch belauschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Gefängnis, das Gellert Grindelwald einst selbst erbaute?', 'Nurmengard', 'Askaban', 'Durmstrang', 'Godricburg', 'A', 'hard', 'Über dem Eingang von Nurmengard stand Grindelwalds eigener Wahlspruch eingemeißelt: „Für das größere Wohl“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Gefängnis, das Gellert Grindelwald einst selbst erbaute?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die drei Brüder aus dem Märchen von den Heiligtümern des Todes mit Nachnamen?', 'Gaunt', 'Peverell', 'Black', 'Flamel', 'B', 'hard', 'Antioch, Cadmus und Ignotus Peverell – Harry Potter stammt direkt vom jüngsten Bruder Ignotus ab, Lord Voldemort hingegen von Cadmus!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die drei Brüder aus dem Märchen von den Heiligtümern des Todes mit Nachnamen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die geheimnisvolle, alte Historikerin aus Godric’s Hollow, die „Geschichte der Zauberei“ schrieb?', 'Augusta Longbottom', 'Elphias Doge', 'Bathilda Bagshot', 'Arabella Figg', 'C', 'hard', 'Bathilda Bagshot war eine Großtante von Gellert Grindelwald – im siebten Band benutzt Voldemort ihren Körper als Falle mit Nagini.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die geheimnisvolle, alte Historikerin aus Godric’s Hollow, die „Geschichte der Zauberei“ schrieb?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berühmte Scherzartikelladen von Fred und George in der Winkelgasse?', 'Weasleys Zauberecke', 'Weasleys Scherzkiste', 'Weasleys Lachfabrik', 'Weasleys Zauberscherze', 'D', 'hard', 'Den vollständigen Namen „Weasleys Zauberhafte Zauberscherze“ finanzierte Harry heimlich mit seinem 1.000-Galleonen-Preisgeld vom Trimagischen Turnier.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berühmte Scherzartikelladen von Fred und George in der Winkelgasse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet das erste Passwort zu Dumbledores Büro im zweiten Band?', 'Zitronensorbet', 'Schokofrosch', 'Säurelutschbonbon', 'Kakerlakenhaufen', 'A', 'hard', 'Dumbledore benutzt fast immer seine Lieblingssüßigkeiten als Passwort für den Wasserspeier vor seinem Büro – im zweiten Band „Zitronensorbet“ (später auch Kakerlakenhaufen).'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet das erste Passwort zu Dumbledores Büro im zweiten Band?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Treppen gibt es laut dem ersten Band insgesamt in Schloss Hogwarts?', 'Genau 99 Treppen', 'Genau 142 Treppen', 'Genau 210 Treppen', 'Genau 77 Treppen', 'B', 'hard', 'In Hogwarts gibt es 142 Treppen: manche sind breit und prächtig, andere schmal und klapprig, manche führen freitags woanders hin und manche haben eine fehlende Stufe!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Treppen gibt es laut dem ersten Band insgesamt in Schloss Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Hausgeist des Hauses Hufflepuff?', 'Blutiger Baron', 'Sir Nicholas', 'Der Fette Mönch', 'Die Graue Dame', 'C', 'hard', 'Der gutmütige Fette Mönch ist der einzige Geist in Hogwarts, der sogar für den frechen Poltergeist Peeves immer eine zweite Chance fordert.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Hausgeist des Hauses Hufflepuff?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Fach unterrichtet Professor Charity Burbage, bevor sie im siebten Band von Voldemort getötet wird?', 'Alte Runen', 'Arithmantik', 'Astronomie', 'Muggelkunde', 'D', 'hard', 'Charity Burbage setzte sich in einem Artikel im Tagespropheten für Freundschaft mit Muggeln ein, wofür Voldemort sie grausam bestrafte.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Fach unterrichtet Professor Charity Burbage, bevor sie im siebten Band von Voldemort getötet wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die magische Kunst, tief in fremde Gedanken einzudringen?', 'Legilimentik', 'Okklumentik', 'Metamorphmagie', 'Apparieren', 'A', 'hard', 'Legilimentik ist das Eindringen in fremde Gedanken – die Kunst, den eigenen Geist dagegen abzuschirmen, heißt hingegen Okklumentik.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die magische Kunst, tief in fremde Gedanken einzudringen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Für welche chronisch erfolglose Quidditch-Mannschaft schwärmt Ron Weasley voller Stolz?', 'Holyhead Harpies', 'Chudley Cannons', 'Puddlemere United', 'Wimbourne Wasps', 'B', 'hard', 'Die knallorangen Chudley Cannons haben seit 1892 keine Meisterschaft mehr gewonnen – Ron hängt trotzdem voller Stolz ihr Poster ins Zimmer!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Für welche chronisch erfolglose Quidditch-Mannschaft schwärmt Ron Weasley voller Stolz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die beiden ältesten Brüder von Ron Weasley?', 'Percy und Charlie', 'Fred und George', 'Bill und Charlie', 'Arthur und Bill', 'C', 'hard', 'Bill arbeitet als Fluchbrecher für Gringotts in Ägypten, und Charlie erforscht in Rumänien wilde Drachen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die beiden ältesten Brüder von Ron Weasley?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche seltene magische Pflanze von Neville spritzt bei Berührung sofort grünen Stinksaft?', 'Teufelsschlinge', 'Schreiende Alraune', 'Venomous Tentacula', 'Mimbulus Mimbletonia', 'D', 'hard', 'Neville bekommt die kleine kaktusartige Mimbulus Mimbletonia von seinem Großonkel Algie geschenkt – ihr Abwehrmechanismus spritzt sofort grünen Stinksaft durch das Zugabteil!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche seltene magische Pflanze von Neville spritzt bei Berührung sofort grünen Stinksaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher seltene Effekt entsteht, wenn zwei Zauberstäbe mit Zwillingskernen kämpfen?', 'Priori Incantatem', 'Fidelius-Zauber', 'Unbrechbarer Schwur', 'Imperius-Echo', 'A', 'hard', 'Bei Priori Incantatem verbindet ein goldener Lichtstrahl beide Stäbe, und der besiegte Stab gibt Echos seiner letzten Zauber rückwärts frei.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher seltene Effekt entsteht, wenn zwei Zauberstäbe mit Zwillingskernen kämpfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die reiche Sammlerin, der Tom Riddle Hufflepuffs Becher stahl?', 'Bathilda Bagshot', 'Hepzibah Smith', 'Arabella Figg', 'Millicent Bulstrode', 'B', 'hard', 'Die reiche Sammlerin Hepzibah Smith zeigte dem charmanten jungen Tom Riddle ihre Schätze – und er schob den Mord ihrer unschuldigen Hauselfe Hokey unter.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die reiche Sammlerin, der Tom Riddle Hufflepuffs Becher stahl?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer wird nach dem Sturz Lord Voldemorts im siebten Band neuer Zaubereiminister?', 'Arthur Weasley', 'Rufus Scrimgeour', 'Kingsley Shacklebolt', 'Percy Weasley', 'C', 'hard', 'Kingsley Shacklebolt reformiert das Zaubereiministerium gründlich – später übernimmt übrigens Hermine Granger selbst das Amt!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer wird nach dem Sturz Lord Voldemorts im siebten Band neuer Zaubereiminister?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was braucht man, um durch die Tür zum Ravenclaw-Gemeinschaftsraum zu gelangen?', 'Einen lateinischen Spruch', 'Den Namen des Hausgeistes', 'Das Motto von Hogwarts', 'Die Lösung eines Rätsels', 'D', 'hard', 'Der bronzene Türklopfer in Adlerform stellt jedem Besucher vor der Tür ein kluges Rätsel – wer es nicht löst, muss warten, bis jemand anderes die Antwort weiß.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was braucht man, um durch die Tür zum Ravenclaw-Gemeinschaftsraum zu gelangen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Schutzzauber, bei dem nur ein Geheimniswahrer einen Ort verraten kann?', 'Fidelius-Zauber', 'Protego Horribilis', 'Repello Muggletum', 'Cave Inimicum', 'A', 'hard', 'Die Potters machten in letzter Sekunde heimlich Peter Pettigrew statt Sirius Black zu ihrem Geheimniswahrer – ein tödlicher Fehler.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Schutzzauber, bei dem nur ein Geheimniswahrer einen Ort verraten kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was zeigt laut dem ersten Band die besondere Narbe über Dumbledores linkem Knie?', 'Eine Karte von Hogwarts', 'Den Londoner U-Bahn-Plan', 'Das Symbol der Heiligtümer', 'Den Grundriss der Winkelgasse', 'B', 'hard', 'Dumbledore erklärt Professor McGonagall vergnügt, die exakte Karte der Londoner U-Bahn über seinem linken Knie sei manchmal sehr praktisch!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was zeigt laut dem ersten Band die besondere Narbe über Dumbledores linkem Knie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer war der wahre Gebieter des Elderstabs, bevor Harry ihn im siebten Band entwaffnete?', 'Severus Snape', 'Lord Voldemort', 'Draco Malfoy', 'Lucius Malfoy', 'C', 'hard', 'Da Draco Malfoy Albus Dumbledore auf dem Astronomieturm entwaffnet hatte, gehörte der Elderstab ihm – und ging dann unbemerkt auf Harry über!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer war der wahre Gebieter des Elderstabs, bevor Harry ihn im siebten Band entwaffnete?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die drei Kinder von Harry Potter und Ginny Weasley im Epilog „Neunzehn Jahre später“?', 'James, Remus und Lily', 'Albus, Sirius und Rose', 'Hugo, Albus und Lily', 'James, Albus und Lily', 'D', 'hard', 'James Sirius, Albus Severus und Lily Luna Potter – benannt nach den wichtigsten Menschen in Harrys Leben.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die drei Kinder von Harry Potter und Ginny Weasley im Epilog „Neunzehn Jahre später“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem goldenen Erbstück Dumbledores war der Stein der Auferstehung versteckt?', 'Sein allererster Schnatz', 'Sein kaputtes Erinnermich', 'Eine goldene Galleone', 'Ein kleiner Zeitumkehrer', 'A', 'hard', 'Auf dem Schnatz erscheint die Inschrift „Ich öffne mich zum Schluss“ – erst als Harry bereit ist zu sterben, drückt er ihn an seine Lippen und er springt auf.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem goldenen Erbstück Dumbledores war der Stein der Auferstehung versteckt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Regalreihe der Mysteriumsabteilung lag die Prophezeiung über Harry?', 'Reihe 42', 'Reihe 97', 'Reihe 13', 'Reihe 64', 'B', 'hard', 'In Reihe 97 der Halle der Prophezeiungen finden Harry und seine Freunde die staubige Glaskugel mit dem Etikett „S.P.T. an A.P.W.B.D.“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Regalreihe der Mysteriumsabteilung lag die Prophezeiung über Harry?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher mächtige Explosionsfluch lässt das getroffene Ziel sofort in Flammen aufgehen?', 'Lacarnum', 'Incendio', 'Flagrate', 'Confringo', 'D', 'hard', '„Confringo“ (der Explosionsfluch) lässt das getroffene Ziel in Flammen explodieren – „Flagrate“ zeichnet hingegen nur feurige Linien in die Luft.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher mächtige Explosionsfluch lässt das getroffene Ziel sofort in Flammen aufgehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der faire Hufflepuff-Champion im vierten Band?', 'Ernie Macmillan', 'Justin Finch-Fletchley', 'Cedric Diggory', 'Zacharias Smith', 'C', 'hard', 'Cedric Diggorys sinnloser Tod auf dem Friedhof von Little Hangleton markiert den düsteren Wendepunkt der gesamten Harry-Potter-Reihe.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der faire Hufflepuff-Champion im vierten Band?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Zauberer-Musikband spielt im vierten Band auf dem Weihnachtsball in Hogwarts live?', 'Die Zauberhaften Drei', 'Die Magischen Raben', 'Die Tanzenden Kobolde', 'Die Schwestern des Schicksals', 'D', 'hard', 'Im Englischen heißt die Kult-Rockband „The Weird Sisters“ – im vierten Film spielen dort tatsächlich Musiker von Pulp und Radiohead mit!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Zauberer-Musikband spielt im vierten Band auf dem Weihnachtsball in Hogwarts live?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Fach unterrichtet Professor Aurora Sinistra hoch oben auf dem höchsten Turm von Hogwarts?', 'Astronomie', 'Wahrsagen', 'Alte Runen', 'Verwandlung', 'A', 'hard', 'Astronomie ist das einzige Pflichtfach in Hogwarts, das mitten in der Nacht mit Teleskopen stattfindet.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Fach unterrichtet Professor Aurora Sinistra hoch oben auf dem höchsten Turm von Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der unheimliche Steinbogen in der Mysteriumsabteilung, durch den Sirius Black fällt?', 'Tor der Schatten', 'Der Schleier des Todes', 'Bogen der Stille', 'Portal der Seelen', 'B', 'hard', 'Nur Menschen, die den Tod bereits erlebt oder gesehen haben (wie Harry und Luna), hören aus dem flatternden Schleier leise Stimmen flüstern.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der unheimliche Steinbogen in der Mysteriumsabteilung, durch den Sirius Black fällt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit teilte Hermine den Mitgliedern von Dumbledores Armee geheime Treffpunkte mit?', 'Verzauberte Eulenfedern', 'Unsichtbare Pergamente', 'Falsche Galleonen-Münzen', 'Flüsternde Spiegelstücke', 'C', 'hard', 'Inspiriert vom Dunklen Mal der Todesser belegte Hermine falsche Galleonen mit dem Proteus-Zauber – änderte Harry die Zahl am Rand, erwärmten sich alle Münzen gleichzeitig!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit teilte Hermine den Mitgliedern von Dumbledores Armee geheime Treffpunkte mit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der osteuropäische Zauberstabmacher, der einst den Elderstab besaß?', 'Florean Fortescue', 'Garrick Ollivander', 'Mundungus Fletcher', 'Mykew Gregorovitsch', 'D', 'hard', 'Gregorovitsch war ein berühmter osteuropäischer Zauberstabmacher – er fertigte unter anderem auch Viktor Krums Zauberstab an.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der osteuropäische Zauberstabmacher, der einst den Elderstab besaß?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Haus am Meer von Bill und Fleur, bei dem Dobby begraben liegt?', 'Shell Cottage', 'Fuchsbau', 'Spinner’s End', 'Grimmauldplatz', 'A', 'hard', 'Im Deutschen heißt das kleine Haus am Meer „Shell Cottage“ (Muschelhäuschen) – auf Dobbys Grabstein meißelt Harry „Hier ruht Dobby, ein freier Elf“.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Haus am Meer von Bill und Fleur, bei dem Dobby begraben liegt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche zwei besonderen Fähigkeiten verleiht der extrem seltene „Trank der Lebenden Toten“ seinem Opfer?', 'Unsichtbarkeit und Flugkraft', 'Einen tiefen, todesähnlichen Schlaf', 'Unendliches Glück für einen Tag', 'Völlige Wahrheit bei jeder Frage', 'B', 'hard', 'Der Trank der Lebenden Toten ist die erste knifflige Aufgabe im sechsten Band – dank der Randnotizen des Halbblutprinzen (Bohne zerdrücken statt schneiden!) gewinnt Harry.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche zwei besonderen Fähigkeiten verleiht der extrem seltene „Trank der Lebenden Toten“ seinem Opfer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der offizielle Name des geheimnisvollen, tödlichen Waldes direkt neben Hogwarts?', 'Der Dunkle Wald', 'Der Verwunschene Wald', 'Der Verbotene Wald', 'Der Graue Wald', 'C', 'hard', 'Obwohl Schülern das Betreten streng verboten ist, muss Harry schon im ersten Jahr ausgerechnet dort seine Strafarbeit ableisten.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der offizielle Name des geheimnisvollen, tödlichen Waldes direkt neben Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gryffindor-Schüler ist für seine legendären Quidditch-Kommentare berühmt?', 'Dean Thomas', 'Seamus Finnigan', 'Colin Creevey', 'Lee Jordan', 'D', 'hard', 'Professor McGonagall muss Lee Jordan während der Spiele ständig ermahnen, weil er über Slytherin schimpft oder von den Firebolts schwärmt.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gryffindor-Schüler ist für seine legendären Quidditch-Kommentare berühmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der zweite Vorname von Hermine Granger, der in Dumbledores Testament verlesen wird?', 'Jean', 'Jane', 'Rose', 'Anne', 'A', 'hard', 'Hermine Jean Granger – im siebten Band verliest Zaubereiminister Rufus Scrimgeour ihren vollständigen Namen bei Dumbledores Testament.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der zweite Vorname von Hermine Granger, der in Dumbledores Testament verlesen wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der grausame Anführer der Werwölfe auf Lord Voldemorts Seite?', 'Antonin Dolohow', 'Fenrir Greyback', 'Corban Yaxley', 'Walden Macnair', 'B', 'hard', 'Fenrir Greyback biss einst auch den kleinen Remus Lupin, um sich an dessen Vater zu rächen.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der grausame Anführer der Werwölfe auf Lord Voldemorts Seite?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche zweite Hausfarbe hat Ravenclaw in den Büchern neben Blau?', 'Silber', 'Gold', 'Bronze', 'Weiß', 'C', 'hard', 'In den Büchern sind die Farben von Ravenclaw Blau und Bronze mit einem Adler – in den Filmen wurden daraus Blau und Silber mit einem Raben.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche zweite Hausfarbe hat Ravenclaw in den Büchern neben Blau?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer unterrichtete Pflege magischer Geschöpfe in Hogwarts direkt vor Hagrid?', 'Wilhelmina Raue-Pritsche', 'Cuthbert Binns', 'Horace Slughorn', 'Silvanus Kettleburn', 'D', 'hard', 'Professor Kettleburn ging in den Ruhestand, um laut Dumbledore „noch etwas Zeit mit seinen verbliebenen Gliedmaßen zu verbringen“!'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer unterrichtete Pflege magischer Geschöpfe in Hogwarts direkt vor Hagrid?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Straße in der heruntergekommenen Industriestadt, in der Severus Snapes Elternhaus steht?', 'Spinner’s End', 'Ligusterweg', 'Grimmauldplatz', 'Winkelgasse', 'A', 'hard', 'In Spinner’s End leistet Snape zu Beginn des sechsten Bandes vor Narzissa Malfoy und Bellatrix Lestrange den Unbrechbaren Schwur.'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Straße in der heruntergekommenen Industriestadt, in der Severus Snapes Elternhaus steht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Zauberspruch erweckt im siebten Band die Ritterrüstungen von Hogwarts?', 'Protego Maxima', 'Piertotum Locomotor', 'Fianto Duri', 'Repello Inimicum', 'B', 'hard', 'Professor McGonagall zaubert „Piertotum Locomotor!“ und bemerkt danach sichtlich begeistert: „Ich wollte diesen Zauber schon immer mal anwenden!“'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Zauberspruch erweckt im siebten Band die Ritterrüstungen von Hogwarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches allerletzte Wort steht ganz am Ende des siebten und letzten Harry-Potter-Bandes?', 'Immer', 'Hogwarts', 'Gut', 'Narbe', 'C', 'hard', 'Der berühmte letzte Satz lautet: „Die Narbe hatte Harry seit neunzehn Jahren nicht mehr geschmerzt. Alles war gut.“'
FROM public.topics t WHERE t.name = 'Der Orden des Wissens'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches allerletzte Wort steht ganz am Ende des siebten und letzten Harry-Potter-Bandes?'
);

COMMIT;
