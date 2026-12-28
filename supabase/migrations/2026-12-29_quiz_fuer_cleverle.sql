-- Neues Kids-Spezialthema: Quiz für Cleverle (100 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active)
VALUES ('Quiz für Cleverle', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Ergebnis von 12 mal 12?', '144', '124', '132', '156', 'A', 'easy', '12 mal 12 ergibt 144 – man nennt diese Menge auch ein Gros.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Ergebnis von 12 mal 12?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl setzt die Reihe fort: 2, 4, 8, 16, ___?', '24', '32', '30', '20', 'B', 'easy', 'Jede Zahl wird verdoppelt: 16 mal 2 ergibt 32.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl setzt die Reihe fort: 2, 4, 8, 16, ___?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Ecken hat ein gewöhnlicher Spielwürfel?', '6 Ecken', '12 Ecken', '8 Ecken', '4 Ecken', 'C', 'easy', 'Ein Würfel hat 6 Flächen, 12 Kanten und genau 8 Ecken.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Ecken hat ein gewöhnlicher Spielwürfel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was wird beim Abtrocknen immer nasser?', 'Ein Schwamm', 'Ein Lappen', 'Ein Eimer', 'Ein Handtuch', 'D', 'easy', 'Je mehr Wasser das Handtuch aufnimmt, desto nasser wird es selbst.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was wird beim Abtrocknen immer nasser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Kontinent ist von Menschen nicht dauerhaft besiedelt?', 'Antarktis', 'Australien', 'Südamerika', 'Nordamerika', 'A', 'easy', 'In der eisigen Antarktis leben nur Forschende auf Zeit in Forschungsstationen.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Kontinent ist von Menschen nicht dauerhaft besiedelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl steht bei römischen Ziffern für den Buchstaben L?', '10', '50', '100', '500', 'B', 'easy', 'Bei römischen Zahlen gilt: X = 10, L = 50, C = 100 und D = 500.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl steht bei römischen Ziffern für den Buchstaben L?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Grad ergeben alle drei Winkel eines Dreiecks zusammen?', '90 Grad', '360 Grad', '180 Grad', '270 Grad', 'C', 'easy', 'Egal wie spitz oder flach ein Dreieck ist – seine Innenwinkel ergeben immer genau 180 Grad.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Grad ergeben alle drei Winkel eines Dreiecks zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches rötliche Metall steckt in fast jedem Stromkabel, weil es Strom super leitet?', 'Silber', 'Eisen', 'Nickel', 'Kupfer', 'D', 'easy', 'Kupfer leitet elektrischen Strom hervorragend und ist deutlich günstiger als Silber oder Gold.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches rötliche Metall steckt in fast jedem Stromkabel, weil es Strom super leitet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Primzahl ist die einzige gerade Primzahl überhaupt?', 'Die 2', 'Die 4', 'Die 6', 'Die 8', 'A', 'easy', 'Jede größere gerade Zahl ist durch 2 teilbar – deshalb ist nur die 2 eine gerade Primzahl.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Primzahl ist die einzige gerade Primzahl überhaupt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort entsteht, wenn man „Lagerregal“ rückwärts liest?', 'Regallager', 'Lagerregal', 'Lagergeral', 'Regalgaler', 'B', 'easy', '„Lagerregal“ ist ein Palindrom – es liest sich vorwärts und rückwärts exakt gleich.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort entsteht, wenn man „Lagerregal“ rückwärts liest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Minuten vergehen in einem halben Tag?', '360 Minuten', '600 Minuten', '720 Minuten', '480 Minuten', 'C', 'easy', 'Ein halber Tag hat 12 Stunden, und 12 mal 60 Minuten ergeben genau 720 Minuten.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Minuten vergehen in einem halben Tag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Buchstabe kommt im Wort „Donaudampfschiff“ genau dreimal vor?', 'Das D', 'Das A', 'Das N', 'Das F', 'D', 'easy', 'Ein F steckt in „Dampf“ und zwei weitere F am Ende von „Schiff“.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Buchstabe kommt im Wort „Donaudampfschiff“ genau dreimal vor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist schwerer: ein Kilogramm Eisen oder ein Kilogramm Federn?', 'Beide gleich schwer', 'Das Eisen ist schwerer', 'Die Federn sind schwerer', 'Hängt vom Wetter ab', 'A', 'easy', 'Klassische Fangfrage: Ein Kilogramm bleibt immer ein Kilogramm – die Federn brauchen nur viel mehr Platz.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist schwerer: ein Kilogramm Eisen oder ein Kilogramm Federn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land hat die Form eines langen, schmalen Streifens an der Westküste Südamerikas?', 'Peru', 'Chile', 'Ecuador', 'Uruguay', 'B', 'easy', 'Chile ist über 4.200 Kilometer lang, aber im Durchschnitt weniger als 180 Kilometer breit.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land hat die Form eines langen, schmalen Streifens an der Westküste Südamerikas?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Tage hat der Monat September jedes Jahr?', '28 Tage', '29 Tage', '30 Tage', '31 Tage', 'C', 'easy', 'Mit dem Knöchel-Trick an den Fäusten lässt sich sofort abzählen, welche Monate 30 und welche 31 Tage haben.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Tage hat der Monat September jedes Jahr?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe entsteht, wenn man alle Farben des Sonnenlichts zusammenmischt?', 'Schwarz', 'Braun', 'Violett', 'Weiß', 'D', 'easy', 'Beim Mischen von Licht ergibt die Summe aller Spektralfarben strahlendes Weiß – bei Wasserfarben im Tuschkasten dagegen dunkles Braun.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe entsteht, wenn man alle Farben des Sonnenlichts zusammenmischt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den kürzesten Abstand zwischen zwei Punkten auf einer ebenen Fläche?', 'Eine Gerade', 'Eine Kurve', 'Einen Bogen', 'Einen Kreis', 'A', 'easy', 'Eine gerade Strecke verbindet zwei Punkte immer auf dem allerkürzesten Weg.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den kürzesten Abstand zwischen zwei Punkten auf einer ebenen Fläche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Stadt steht das berühmte antike Bauwerk Kolosseum?', 'Athen', 'Rom', 'Neapel', 'Venedig', 'B', 'easy', 'Im römischen Kolosseum fanden vor fast 2.000 Jahren bis zu 50.000 Zuschauer Platz.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Stadt steht das berühmte antike Bauwerk Kolosseum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine Zahl, die nur durch 1 und sich selbst teilbar ist?', 'Bruchzahl', 'Quadratzahl', 'Primzahl', 'Grundzahl', 'C', 'easy', 'Die ersten Primzahlen sind 2, 3, 5, 7, 11, 13, 17 und 19 – die 1 zählt per Definition nicht dazu.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine Zahl, die nur durch 1 und sich selbst teilbar ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Erfinder baute 1886 in Mannheim das erste Auto mit Benzinmotor?', 'Henry Ford', 'Rudolf Diesel', 'Ferdinand Porsche', 'Carl Benz', 'D', 'easy', 'Carl Benz meldete 1886 den dreirädrigen Patent-Motorwagen an – seine Frau Bertha machte damit die erste Fernfahrt.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Erfinder baute 1886 in Mannheim das erste Auto mit Benzinmotor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ergibt die Rechnung 100 geteilt durch 0,5?', '200', '50', '25', '150', 'A', 'easy', 'Durch ein Halbes (0,5) zu teilen bedeutet das Gleiche wie mit 2 malzunehmen: 100 mal 2 = 200.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ergibt die Rechnung 100 geteilt durch 0,5?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Ozean ist der größte und tiefste Ozean unserer Erde?', 'Atlantik', 'Pazifik', 'Indik', 'Nordpolarmeer', 'B', 'easy', 'Der Pazifische Ozean ist allein größer als alle Kontinente der Erde zusammengenommen.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Ozean ist der größte und tiefste Ozean unserer Erde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches ist das flächenmäßig größte Bundesland in Deutschland?', 'Hessen', 'Sachsen', 'Bayern', 'Bremen', 'C', 'easy', 'Bayern macht mit über 70.500 Quadratkilometern fast ein Fünftel der gesamten Fläche Deutschlands aus.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches ist das flächenmäßig größte Bundesland in Deutschland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Zentimeter lang ist ein halber Kilometer?', '500 Zentimeter', '5.000 Zentimeter', '500.000 Zentimeter', '50.000 Zentimeter', 'D', 'easy', 'Ein halber Kilometer sind 500 Meter – mal 100 Zentimeter pro Meter ergibt genau 50.000 Zentimeter.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Zentimeter lang ist ein halber Kilometer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Maler schuf das Bild mit der lächelnden Mona Lisa?', 'Leonardo da Vinci', 'Michelangelo', 'Vincent van Gogh', 'Pablo Picasso', 'A', 'easy', 'Leonardo da Vinci war nicht nur Maler, sondern auch genialer Erfinder, der sogar Flugmaschinen skizzierte.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Maler schuf das Bild mit der lächelnden Mona Lisa?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wenn du im Wettlauf den Zweiten überholst – auf welchem Platz bist du dann?', 'Auf dem ersten Platz', 'Auf dem zweiten Platz', 'Auf dem dritten Platz', 'Auf dem vierten Platz', 'B', 'easy', 'Du übernimmst genau den Platz des Zweiten – der Erste läuft immer noch vor dir!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wenn du im Wettlauf den Zweiten überholst – auf welchem Platz bist du dann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Gas in der Luft sorgt dafür, dass eine Kerze brennen kann?', 'Stickstoff', 'Helium', 'Sauerstoff', 'Wasserdampf', 'C', 'easy', 'Stülpt man ein Glas über eine brennende Kerze, erlischt sie, sobald der Sauerstoff verbraucht ist.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Gas in der Luft sorgt dafür, dass eine Kerze brennen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Hauptstadt von Frankreich?', 'Lyon', 'Marseille', 'Bordeaux', 'Paris', 'D', 'easy', 'Paris liegt am Fluss Seine und ist weltberühmt für den Eiffelturm und den Louvre.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Hauptstadt von Frankreich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Seiten hat ein Achteck?', '8 Seiten', '6 Seiten', '10 Seiten', '12 Seiten', 'A', 'easy', 'Das bekannteste Achteck im Alltag ist das rote Stoppschild im Straßenverkehr.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Seiten hat ein Achteck?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Kanten hat ein ganz normaler Spielwürfel?', '8 Kanten', '12 Kanten', '6 Kanten', '10 Kanten', 'B', 'easy', 'Ein Würfel hat 4 Kanten oben, 4 Kanten unten und 4 Kanten an den Seiten – zusammen genau 12.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Kanten hat ein ganz normaler Spielwürfel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die zwei Hälften, in die der Äquator unsere Erde teilt?', 'Ost- und Westhälfte', 'Tag- und Nachtseite', 'Nord- und Südhalbkugel', 'Land- und Wasserzone', 'C', 'easy', 'Wenn bei uns auf der Nordhalbkugel Sommer ist, herrscht auf der Südhalbkugel gerade Winter.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die zwei Hälften, in die der Äquator unsere Erde teilt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl ist genau die Hälfte von 150?', '65', '85', '70', '75', 'D', 'easy', 'Die Hälfte von 100 ist 50, die Hälfte von 50 ist 25 – zusammen ergibt das 75.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl ist genau die Hälfte von 150?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Spiel hat 64 schwarz-weiße Felder und 32 Figuren?', 'Schach', 'Mühle', 'Backgammon', 'Halma', 'A', 'easy', 'Beide Spieler starten beim Schach mit jeweils 16 Figuren.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Spiel hat 64 schwarz-weiße Felder und 32 Figuren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Temperatur hat gefrierendes Wasser bei normalem Luftdruck?', 'Minus 10 Grad', 'Genau 0 Grad', 'Plus 4 Grad', 'Minus 5 Grad', 'B', 'easy', 'Bei 0 Grad Celsius gefriert reines Wasser zu Eis und bei 100 Grad Celsius beginnt es zu kochen.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Temperatur hat gefrierendes Wasser bei normalem Luftdruck?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das größte Säugetier, das jemals auf der Erde gelebt hat?', 'Elefant', 'Mammut', 'Blauwal', 'T. rex', 'C', 'easy', 'Der Blauwal wird über 30 Meter lang und ist sogar größer als die größten bekannten Dinosaurier.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das größte Säugetier, das jemals auf der Erde gelebt hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was misst man mit der Einheit „Kilogramm“?', 'Die Länge', 'Die Zeit', 'Die Wärme', 'Die Masse', 'D', 'easy', 'Ein Kilogramm entspricht genau 1.000 Gramm – so viel wie ein Liter Wasser.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was misst man mit der Einheit „Kilogramm“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Monat hat in einem Schaltjahr einen zusätzlichen Tag?', 'Februar', 'Januar', 'August', 'Oktober', 'A', 'easy', 'Alle vier Jahre bekommt der Februar den 29. Februar als Schalttag dazu.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Monat hat in einem Schaltjahr einen zusätzlichen Tag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Minuten hat eine dreiviertel Stunde?', '35 Minuten', '45 Minuten', '40 Minuten', '50 Minuten', 'B', 'easy', 'Ein Viertel von 60 Minuten sind 15 Minuten – drei Viertel ergeben 3 mal 15 gleich 45 Minuten.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Minuten hat eine dreiviertel Stunde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Buchstaben hat das normale deutsche Alphabet ohne Umlaute und ß?', '24 Buchstaben', '28 Buchstaben', '26 Buchstaben', '30 Buchstaben', 'C', 'easy', 'Das lateinische Standardalphabet umfasst die 26 Buchstaben von A bis Z.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Buchstaben hat das normale deutsche Alphabet ohne Umlaute und ß?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Richtung liegt auf dem Kompass genau gegenüber von Osten?', 'Norden', 'Süden', 'Nordost', 'Westen', 'D', 'easy', 'Die Sonne geht morgens im Osten auf und abends genau gegenüber im Westen unter.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Richtung liegt auf dem Kompass genau gegenüber von Osten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl fehlt in der Fibonacci-Reihe: 1, 1, 2, 3, 5, 8, ___?', '13', '11', '12', '15', 'A', 'medium', 'Jede Zahl ist die Summe der beiden vorherigen Zahlen: 5 plus 8 ergibt 13.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl fehlt in der Fibonacci-Reihe: 1, 1, 2, 3, 5, 8, ___?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie schreibt man die Zahl 5 im Binärsystem der Computer nur mit 0 und 1?', '110', '101', '111', '100', 'B', 'medium', 'Im Binärsystem stehen die Stellen für 4, 2 und 1 – also ist 101 gleich 4 + 0 + 1 = 5.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie schreibt man die Zahl 5 im Binärsystem der Computer nur mit 0 und 1?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Ein Schneckenhaus wächst in einer Spirale. Welche Form hat ein Bienenwaben-Feld?', 'Dreieck', 'Viereck', 'Sechseck', 'Achteck', 'C', 'medium', 'Sechsecke passen lückenlos aneinander und verbrauchen dabei so wenig Bienenwachs wie möglich.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Ein Schneckenhaus wächst in einer Spirale. Welche Form hat ein Bienenwaben-Feld?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Drei Katzen fangen in drei Minuten drei Mäuse. Wie lange braucht eine Katze für eine Maus?', '1 Minute', '9 Minuten', '6 Minuten', '3 Minuten', 'D', 'medium', 'Alle drei Katzen jagen gleichzeitig – also braucht jede einzelne Katze genau 3 Minuten für ihre Maus.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Drei Katzen fangen in drei Minuten drei Mäuse. Wie lange braucht eine Katze für eine Maus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land besitzt die weltberühmten Pyramiden von Teotihuacán und Chichén Itzá?', 'Mexiko', 'Ägypten', 'Brasilien', 'Griechenland', 'A', 'medium', 'In Mittelamerika bauten Hochkulturen wie die Maya und Azteken riesige Stufenpyramiden.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land besitzt die weltberühmten Pyramiden von Teotihuacán und Chichén Itzá?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Ingenieur baute 1941 in Berlin den ersten frei programmierbaren Computer der Welt?', 'Werner Siemens', 'Konrad Zuse', 'Carl Zeiss', 'Otto Lilienthal', 'B', 'medium', 'Konrad Zuse nannte seinen bahnbrechenden Rechner „Z3“ – er arbeitete bereits im Binärsystem mit 0 und 1.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Ingenieur baute 1941 in Berlin den ersten frei programmierbaren Computer der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Satz beschreibt das Ergebnis von 2 hoch 5 richtig?', 'Es ergibt 10', 'Es ergibt 25', 'Es ergibt 32', 'Es ergibt 64', 'C', 'medium', '2 hoch 5 bedeutet 2 × 2 × 2 × 2 × 2 – und das ergibt genau 32.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Satz beschreibt das Ergebnis von 2 hoch 5 richtig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man ein Wort, das aus denselben Buchstaben eines anderen Wortes besteht wie „Mehl“ und „Helm“?', 'Palindrom', 'Synonym', 'Metapher', 'Anagramm', 'D', 'medium', 'Auch „Ampel“ und „Palme“ oder „Regal“ und „Lager“ sind lustige Anagramme.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man ein Wort, das aus denselben Buchstaben eines anderen Wortes besteht wie „Mehl“ und „Helm“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Forscher entdeckte 1895 die unsichtbaren Strahlen zum Durchleuchten von Knochen?', 'Wilhelm Röntgen', 'Albert Einstein', 'Isaac Newton', 'Galileo Galilei', 'A', 'medium', 'Das allererste Röntgenbild der Welt zeigte die Hand seiner Frau Anna Bertha samt ihrem Ehering.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Forscher entdeckte 1895 die unsichtbaren Strahlen zum Durchleuchten von Knochen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Sprache sprechen die meisten Menschen in Brasilien?', 'Spanisch', 'Portugiesisch', 'Französisch', 'Italienisch', 'B', 'medium', 'Brasilien ist das einzige große Land Südamerikas, in dem Portugiesisch statt Spanisch gesprochen wird.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Sprache sprechen die meisten Menschen in Brasilien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Ein Buch hat 100 Seiten. Wie oft kommt die Ziffer 9 in den Seitenzahlen vor?', '10-mal', '19-mal', '20-mal', '11-mal', 'C', 'medium', 'Die 9 steht zehnmal hinten (9, 19, …, 99) und zehnmal vorne (90 bis 99) – bei der 99 sogar doppelt, also genau 20-mal!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Ein Buch hat 100 Seiten. Wie oft kommt die Ziffer 9 in den Seitenzahlen vor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches chemische Element versteckt sich hinter dem Symbol Fe?', 'Gold', 'Blei', 'Zink', 'Eisen', 'D', 'medium', '„Fe“ kommt vom lateinischen Wort „Ferrum“ für Eisen – deshalb heißt ein Magnet auch ferromagnetisch.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches chemische Element versteckt sich hinter dem Symbol Fe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Kontinente liegen komplett auf der Südhalbkugel?', 'Genau 2 Kontinente', 'Genau 3 Kontinente', 'Genau 4 Kontinente', 'Genau 1 Kontinent', 'A', 'medium', 'Nur Australien und die Antarktis liegen vollständig südlich des Äquators – Afrika und Südamerika liegen auf beiden Halbkugeln.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Kontinente liegen komplett auf der Südhalbkugel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Musikinstrument hat Tasten, aber innen kleine Hämmerchen, die auf Saiten schlagen?', 'Die Orgel', 'Das Klavier', 'Die Harfe', 'Das Akkordeon', 'B', 'medium', 'Wenn du eine Klaviertaste drückst, schnellt innen ein filzbezogenes Hämmerchen gegen eine gespannte Metallsaite.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Musikinstrument hat Tasten, aber innen kleine Hämmerchen, die auf Saiten schlagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Mathematik die Zahl, die man mit sich selbst malnimmt, um 81 zu erhalten?', 'Die 7', 'Die 8', 'Die 9', 'Die 6', 'C', 'medium', 'Die Quadratwurzel aus 81 ist 9, denn 9 mal 9 ergibt genau 81.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Mathematik die Zahl, die man mit sich selbst malnimmt, um 81 zu erhalten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welchem Stoff bestehen die meisten Wolkenkratzer-Fenster und Trinkgläser hauptsächlich?', 'Aus Salz', 'Aus Kreide', 'Aus Lehm', 'Aus Sand', 'D', 'medium', 'Quarzsand wird zusammen mit Soda und Kalk bei über 1.500 Grad geschmolzen und zu durchsichtigem Glas verarbeitet.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welchem Stoff bestehen die meisten Wolkenkratzer-Fenster und Trinkgläser hauptsächlich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Entdecker schrieb ein Buch über seine lange Reise nach China im Mittelalter?', 'Marco Polo', 'Vasco da Gama', 'James Cook', 'Roald Amundsen', 'A', 'medium', 'Der Venezianer Marco Polo reiste im 13. Jahrhundert über die Seidenstraße bis an den Hof des mongolischen Herrschers Kublai Khan.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Entdecker schrieb ein Buch über seine lange Reise nach China im Mittelalter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Liter passen genau in einen Würfel mit 10 Zentimetern Kantenlänge?', '10 Liter', '1 Liter', '5 Liter', '2 Liter', 'B', 'medium', '10 cm × 10 cm × 10 cm sind 1.000 Kubikzentimeter – und das entspricht exakt einem Liter!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Liter passen genau in einen Würfel mit 10 Zentimetern Kantenlänge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land in Europa hat die meisten Vulkane und Geysire?', 'Norwegen', 'Irland', 'Island', 'Schweiz', 'C', 'medium', 'Island liegt genau auf der Grenze zweier Erdplatten, wo heißes Magma aus dem Erdinneren aufsteigt.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land in Europa hat die meisten Vulkane und Geysire?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Schaltjahr“ – welche Regel gilt für fast alle durch 4 teilbaren Jahreszahlen?', 'Es hat 364 Tage', 'Es hat 365 Tage', 'Es hat 367 Tage', 'Es hat 366 Tage', 'D', 'medium', 'Alle vier Jahre wird ein Tag eingeschoben – nur volle Jahrhunderte wie 1900 oder 2100 sind keine Schaltjahre, außer sie sind durch 400 teilbar.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Schaltjahr“ – welche Regel gilt für fast alle durch 4 teilbaren Jahreszahlen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Kraft bremst einen Fallschirmspringer in der Luft ab, damit er sanft landet?', 'Luftwiderstand', 'Magnetismus', 'Schwerkraft', 'Auftriebskraft', 'A', 'medium', 'Der große geöffnete Schirm fängt viel Luft auf und erzeugt so einen starken Luftwiderstand.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Kraft bremst einen Fallschirmspringer in der Luft ab, damit er sanft landet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Organ des Menschen filtert rund um die Uhr Giftstoffe aus dem Blut und produziert Galle?', 'Die Lunge', 'Die Leber', 'Die Milz', 'Der Magen', 'B', 'medium', 'Die Leber liegt rechts unter dem Rippenbogen und ist die größte Drüse im menschlichen Körper.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Organ des Menschen filtert rund um die Uhr Giftstoffe aus dem Blut und produziert Galle?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die imaginäre Linie auf der Erde, an der ein neuer Kalendertag beginnt?', 'Äquatorlinie', 'Wendekreis', 'Datumsgrenze', 'Polarkreis', 'C', 'medium', 'Die Datumsgrenze verläuft mitten durch den Pazifik – wer sie überquert, springt einen ganzen Tag vor oder zurück.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die imaginäre Linie auf der Erde, an der ein neuer Kalendertag beginnt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche antike Stadt in Griechenland war für ihre strengen Krieger berühmt?', 'Athen', 'Korinth', 'Delphi', 'Sparta', 'D', 'medium', 'Daher kommt heute noch das Wort „spartanisch“ für sehr einfach und ohne jeden Luxus.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche antike Stadt in Griechenland war für ihre strengen Krieger berühmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die Summe aller Zahlen von 1 bis 10 zusammengezählt?', '55', '45', '50', '60', 'A', 'medium', 'Cleverer Trick von Carl Friedrich Gauß: 1+10=11, 2+9=11, 3+8=11, 4+7=11, 5+6=11 – also 5 mal 11 gleich 55!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die Summe aller Zahlen von 1 bis 10 zusammengezählt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Forscher fand 1911 als erster Mensch den geografischen Südpol?', 'Robert Falcon Scott', 'Roald Amundsen', 'Ernest Shackleton', 'Fridtjof Nansen', 'B', 'medium', 'Der Norweger Roald Amundsen nutzte Schlittenhunde und erreichte den Südpol einen Monat vor seinem britischen Rivalen Scott.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Forscher fand 1911 als erster Mensch den geografischen Südpol?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Planet unseres Sonnensystems dreht sich am schnellsten um die eigene Achse?', 'Merkur', 'Saturn', 'Jupiter', 'Neptun', 'C', 'medium', 'Obwohl Jupiter der größte Planet ist, dauert ein ganzer Tag dort nicht einmal zehn Stunden!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Planet unseres Sonnensystems dreht sich am schnellsten um die eigene Achse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches europäische Gebirge ist das höchste Gebirge auf unserem Kontinent?', 'Die Alpen', 'Die Pyrenäen', 'Die Karpaten', 'Der Kaukasus', 'D', 'medium', 'Der Elbrus im Kaukasus ist 5.642 Meter hoch – und damit noch höher als der Mont Blanc in den Alpen (4.805 Meter).'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches europäische Gebirge ist das höchste Gebirge auf unserem Kontinent?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Winkel liegt genau um 3 Uhr zwischen dem großen und dem kleinen Zeiger einer Uhr?', '90 Grad', '60 Grad', '120 Grad', '45 Grad', 'A', 'medium', 'Der ganze Kreis hat 360 Grad – ein Viertel davon ist genau ein rechter Winkel von 90 Grad.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Winkel liegt genau um 3 Uhr zwischen dem großen und dem kleinen Zeiger einer Uhr?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine Gruppe von Sternen, die zusammen ein Muster am Himmel bilden?', 'Galaxie', 'Sternbild', 'Nebel', 'Komet', 'B', 'medium', 'Insgesamt teilen Astronomen den gesamten Nachthimmel offiziell in 88 verschiedene Sternbilder ein.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine Gruppe von Sternen, die zusammen ein Muster am Himmel bilden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Ein Teich verdoppelt jeden Tag seine Seerosen-Fläche. Nach 20 Tagen ist er voll. Wann war er halb voll?', 'Nach 10 Tagen', 'Nach 15 Tagen', 'Nach 19 Tagen', 'Nach 18 Tagen', 'C', 'hard', 'Wenn sich die Fläche jeden Tag verdoppelt, muss sie genau einen Tag vor dem 20. Tag – also am 19. Tag – genau halb voll gewesen sein!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Ein Teich verdoppelt jeden Tag seine Seerosen-Fläche. Nach 20 Tagen ist er voll. Wann war er halb voll?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl ergibt die römische Schreibweise „XLIV“?', '64', '46', '54', '44', 'D', 'hard', 'XL steht für 50 minus 10 gleich 40, und IV steht für 5 minus 1 gleich 4 – zusammen also 44.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl ergibt die römische Schreibweise „XLIV“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches ist die einzige Zahl, die weder positiv noch negativ ist?', 'Die Null', 'Die Eins', 'Die Zwei', 'Die Zehn', 'A', 'hard', 'Die 0 liegt genau in der Mitte des Zahlenstrahls zwischen den positiven und den negativen Zahlen.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches ist die einzige Zahl, die weder positiv noch negativ ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Ball und Schläger kosten zusammen 1,10 Euro. Der Schläger kostet 1 Euro mehr. Was kostet der Ball?', '10 Cent', '5 Cent', '15 Cent', '20 Cent', 'B', 'hard', 'Fiese Kopfnuss! Kostet der Ball 5 Cent, kostet der Schläger 1,05 Euro – zusammen genau 1,10 Euro (bei 10 Cent wären es 1,20 Euro!).'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Ball und Schläger kosten zusammen 1,10 Euro. Der Schläger kostet 1 Euro mehr. Was kostet der Ball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Minuten früher oder später geht die Sonne auf, wenn du eine Zeitzone nach Osten reist?', '30 Minuten später', '60 Minuten später', '60 Minuten früher', '30 Minuten früher', 'C', 'hard', 'Da sich die Erde von West nach Ost dreht, geht die Sonne weiter im Osten immer früher auf.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Minuten früher oder später geht die Sonne auf, wenn du eine Zeitzone nach Osten reist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Flächen hat ein reguläres Dodekaeder aus der Geometrie?', '8 Flächen', '10 Flächen', '20 Flächen', '12 Flächen', 'D', 'hard', '„Dodeka“ ist Griechisch für zwölf – ein Dodekaeder besteht aus zwölf gleichmäßigen Fünfecken.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Flächen hat ein reguläres Dodekaeder aus der Geometrie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl entsteht, wenn man alle Zahlen von 0 bis 9 miteinander multipliziert?', 'Genau 0', 'Genau 362.880', 'Genau 45', 'Genau 900', 'A', 'hard', 'Sobald eine einzige Null in einer Mal-Aufgabe vorkommt, wird das gesamte Ergebnis sofort zu 0!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl entsteht, wenn man alle Zahlen von 0 bis 9 miteinander multipliziert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche antike Stadt in Italien wurde im Jahr 79 nach Christus vom Vulkan Vesuv verschüttet?', 'Venedig', 'Pompeji', 'Florenz', 'Mailand', 'B', 'hard', 'Unter der meterdicken Ascheschicht blieben Straßen, Häuser und sogar Wandmalereien von Pompeji fast 2.000 Jahre erhalten.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche antike Stadt in Italien wurde im Jahr 79 nach Christus vom Vulkan Vesuv verschüttet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Im Dunkeln liegen 10 schwarze und 10 weiße Socken. Wie viele musst du mindestens für ein Paar ziehen?', '11 Socken', '2 Socken', '3 Socken', '4 Socken', 'C', 'hard', 'Bei nur zwei Farben hast du spätestens mit der dritten Socke garantiert zwei Socken derselben Farbe!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Im Dunkeln liegen 10 schwarze und 10 weiße Socken. Wie viele musst du mindestens für ein Paar ziehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl fehlt in dieser kniffligen Reihe: 1, 4, 9, 16, 25, ___?', '30', '32', '35', '36', 'D', 'hard', 'Das sind die Quadratzahlen: 1×1, 2×2, 3×3, 4×4, 5×5 – als Nächstes kommt also 6×6 = 36.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl fehlt in dieser kniffligen Reihe: 1, 4, 9, 16, 25, ___?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land in Mittelamerika hat gar keine eigene Armee?', 'Costa Rica', 'Argentinien', 'Australien', 'Portugal', 'A', 'hard', 'Costa Rica schaffte sein Militär bereits 1948 ab und steckte das gesparte Geld in Schulen und Nationalparks.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land in Mittelamerika hat gar keine eigene Armee?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele kleine Würfel ergeben einen großen 3×3×3-Würfel?', '9 Würfel', '27 Würfel', '18 Würfel', '24 Würfel', 'B', 'hard', '3 × 3 × 3 ergibt genau 27 kleine Würfel – genau wie ein Zauberwürfel (allerdings hat der in der Mitte einen Drehmechanismus).'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele kleine Würfel ergeben einen großen 3×3×3-Würfel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher griechische Mathematiker rief der Legende nach „Heureka!“, als er in der Badewanne das Prinzip des Auftriebs entdeckte?', 'Pythagoras', 'Euklid', 'Archimedes', 'Aristoteles', 'C', 'hard', '„Heureka!“ bedeutet auf Altgriechisch „Ich habe es gefunden!“.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher griechische Mathematiker rief der Legende nach „Heureka!“, als er in der Badewanne das Prinzip des Auftriebs entdeckte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der folgenden Brüche ist am größten: 1/2, 2/3, 3/5 oder 5/8?', '1/2', '3/5', '5/8', '2/3', 'D', 'hard', 'Als Dezimalzahl: 1/2 = 0,50, 3/5 = 0,60, 5/8 = 0,625 und 2/3 ≈ 0,667 – damit ist 2/3 am größten!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der folgenden Brüche ist am größten: 1/2, 2/3, 3/5 oder 5/8?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleinste Land der gesamten Erde nach Fläche und Einwohnerzahl?', 'Vatikanstadt', 'Monaco', 'San Marino', 'Liechtenstein', 'A', 'hard', 'Die Vatikanstadt mitten in Rom ist nicht einmal einen halben Quadratkilometer groß.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleinste Land der gesamten Erde nach Fläche und Einwohnerzahl?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Element macht über 70 Prozent der Masse unserer Sonne aus?', 'Sauerstoff', 'Wasserstoff', 'Stickstoff', 'Kohlenstoff', 'B', 'hard', 'Im glühenden Kern der Sonne verschmilzt Wasserstoff zu Helium – dabei entsteht das Licht und die Wärme für die Erde.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Element macht über 70 Prozent der Masse unserer Sonne aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die Wahrscheinlichkeit, mit einem normalen sechsseitigen Würfel eine gerade Zahl zu würfeln?', 'Ein Drittel', 'Ein Sechstel', 'Die Hälfte', 'Zwei Drittel', 'C', 'hard', 'Die drei geraden Zahlen 2, 4 und 6 sind genau 3 von 6 möglichen Ergebnissen – also 50 Prozent.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die Wahrscheinlichkeit, mit einem normalen sechsseitigen Würfel eine gerade Zahl zu würfeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Schrift aus erhabenen Punkten, die blinde Menschen mit den Fingern lesen können?', 'Keilschrift', 'Morseschrift', 'Runenschrift', 'Brailleschrift', 'D', 'hard', 'Der blinde Franzose Louis Braille entwickelte diese geniale Punktschrift bereits im Alter von nur 15 Jahren!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Schrift aus erhabenen Punkten, die blinde Menschen mit den Fingern lesen können?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Naturforscher segelte mit dem Schiff „Beagle“ zu den Galápagos-Inseln?', 'Charles Darwin', 'Isaac Newton', 'Louis Pasteur', 'Nikola Tesla', 'A', 'hard', 'Dort beobachtete Charles Darwin die verschiedenen Schnabelformen der Finken und entwickelte seine Evolutionstheorie.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Naturforscher segelte mit dem Schiff „Beagle“ zu den Galápagos-Inseln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Buchstabe ist in deutschen Texten statistisch gesehen der allerhäufigste?', 'Das A', 'Das E', 'Das N', 'Das S', 'B', 'hard', 'Ungefähr jeder sechste Buchstabe in einem normalen deutschen Text ist ein E – deshalb ist es beim Galgenmännchen ein super erster Tipp!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Buchstabe ist in deutschen Texten statistisch gesehen der allerhäufigste?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land hat mehr natürliche Seen als alle anderen Länder der Erde zusammen?', 'Finnland', 'Russland', 'Kanada', 'Schweden', 'C', 'hard', 'In Kanada gibt es über 800.000 größere Seen – mehr als die Hälfte aller natürlichen Seen weltweit!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land hat mehr natürliche Seen als alle anderen Länder der Erde zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die einzige gerade Zahl zwischen 10 und 20, die durch 3 und durch 4 teilbar ist?', 'Die 16', 'Die 18', 'Die 14', 'Die 12', 'D', 'hard', '12 geteilt durch 3 ist 4, und 12 geteilt durch 4 ist 3 – keine andere Zahl zwischen 10 und 20 schafft beides.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die einzige gerade Zahl zwischen 10 und 20, die durch 3 und durch 4 teilbar ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den berühmten Satz des Pythagoras für rechtwinklige Dreiecke?', 'a² + b² = c²', 'a + b = c', 'a × b = c²', 'a² − b² = c', 'A', 'hard', 'Die beiden Kathetenquadrate (a² und b²) ergeben zusammen exakt das Quadrat über der längsten Seite c (Hypotenuse).'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den berühmten Satz des Pythagoras für rechtwinklige Dreiecke?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Nullen hat eine Billion im Deutschen?', '9 Nullen', '12 Nullen', '15 Nullen', '10 Nullen', 'B', 'hard', 'Eine Million hat 6 Nullen, eine Milliarde hat 9 Nullen und eine Billion hat 12 Nullen!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Nullen hat eine Billion im Deutschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches historische Reich baute die riesige Tempelstadt Angkor Wat im heutigen Kambodscha?', 'Das Inkareich', 'Das Römerreich', 'Das Khmer-Reich', 'Das Perserreich', 'C', 'hard', 'Die Khmer errichteten Angkor Wat im 12. Jahrhundert – es ist die größte religiöse Tempelanlage der Welt.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches historische Reich baute die riesige Tempelstadt Angkor Wat im heutigen Kambodscha?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die berühmte Kreiszahl, die mit 3,14159 beginnt?', 'Sigma', 'Omega', 'Alpha', 'Pi', 'D', 'hard', 'Pi hat unendlich viele Nachkommastellen ohne festes Muster – am 14. März (3/14) feiern Mathefans sogar den Pi-Tag!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die berühmte Kreiszahl, die mit 3,14159 beginnt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, '5 Maschinen bauen in 5 Minuten 5 Spielzeuge. Wie lange brauchen 100 Maschinen für 100 Spielzeuge?', '5 Minuten', '100 Minuten', '20 Minuten', '1 Minute', 'A', 'hard', 'Jede Maschine baut unabhängig von den anderen ein Spielzeug in 5 Minuten – also schaffen 100 Maschinen gleichzeitig 100 Spielzeuge in genau 5 Minuten!'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = '5 Maschinen bauen in 5 Minuten 5 Spielzeuge. Wie lange brauchen 100 Maschinen für 100 Spielzeuge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Code aus Punkten und Strichen wurde 1837 für die frühe Telegrafie erfunden?', 'Binärcode', 'Morsecode', 'Caesar-Code', 'QR-Code', 'B', 'hard', 'Samuel Morse entwickelte das Morsealphabet – der wohl bekannteste Funkspruch darin ist SOS (··· ––– ···).'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Code aus Punkten und Strichen wurde 1837 für die frühe Telegrafie erfunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Gas sorgt in Sprudelwasser und Limonade für die prickelnden Bläschen?', 'Sauerstoff', 'Stickstoff', 'Kohlendioxid', 'Wasserstoff', 'C', 'hard', 'Kohlendioxid wird unter Druck im Wasser gelöst – beim Öffnen der Flasche perlt es als feine Bläschen wieder heraus.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Gas sorgt in Sprudelwasser und Limonade für die prickelnden Bläschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele verschiedene Ergebnisse sind möglich, wenn du zwei Münzen gleichzeitig wirfst?', '2 Ergebnisse', '3 Ergebnisse', '6 Ergebnisse', '4 Ergebnisse', 'D', 'hard', 'Es gibt vier mögliche Kombinationen: Kopf-Kopf, Kopf-Zahl, Zahl-Kopf und Zahl-Zahl.'
FROM public.topics t WHERE t.name = 'Quiz für Cleverle'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele verschiedene Ergebnisse sind möglich, wenn du zwei Münzen gleichzeitig wirfst?'
);
COMMIT;
