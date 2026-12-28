-- Neues Spezialthema: König Fußball (100 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active)
VALUES ('König Fußball', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn ein Spieler drei Tore in einer Halbzeit erzielt?', 'Hattrick', 'Doppelpack', 'Volltreffer', 'Traumtor', 'A', 'easy', 'Bei einem lupenreinen Hattrick erzielt derselbe Spieler drei Tore in einer Halbzeit, ohne dass jemand anderes dazwischen trifft.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn ein Spieler drei Tore in einer Halbzeit erzielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lange dauert die normale Halbzeitpause in einem Profispiel?', '10 Minuten', '15 Minuten', '20 Minuten', '25 Minuten', 'B', 'easy', 'Nach 45 Minuten gehen die Teams für maximal 15 Minuten in die Kabine, bevor die zweite Halbzeit beginnt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lange dauert die normale Halbzeitpause in einem Profispiel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der wichtigste europäische Pokalwettbewerb für Vereinsmannschaften?', 'Europa League', 'Conference League', 'Champions League', 'Nations League', 'C', 'easy', 'Die UEFA Champions League gilt als prestigeträchtigster Vereinswettbewerb der Welt und wird mit dem berühmten Henkelpott belohnt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der wichtigste europäische Pokalwettbewerb für Vereinsmannschaften?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Verein ist der Rekordmeister der deutschen Fußball-Bundesliga?', 'Borussia Dortmund', 'Werder Bremen', 'Hamburger SV', 'FC Bayern München', 'D', 'easy', 'Der FC Bayern München gewann die Deutsche Meisterschaft über 30-mal und dominiert die ewige Tabelle der Bundesliga.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Verein ist der Rekordmeister der deutschen Fußball-Bundesliga?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den Ballwurf von der Seitenlinie zurück ins Spielfeld?', 'Einwurf', 'Abstoß', 'Eckstoß', 'Anstoß', 'A', 'easy', 'Beim Einwurf müssen beide Füße am Boden bleiben und der Ball mit beiden Händen über den Kopf geworfen werden.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den Ballwurf von der Seitenlinie zurück ins Spielfeld?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Minuten dauert eine reguläre Verlängerung im K.-o.-Spiel insgesamt?', '20 Minuten', '30 Minuten', '40 Minuten', '15 Minuten', 'B', 'easy', 'Die Verlängerung besteht aus zwei Halbzeiten zu je 15 Minuten – fällt dann keine Entscheidung, folgt das Elfmeterschießen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Minuten dauert eine reguläre Verlängerung im K.-o.-Spiel insgesamt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Fußballverein trägt seine Heimspiele im berühmten Signal Iduna Park aus?', 'FC Schalke 04', 'Eintracht Frankfurt', 'Borussia Dortmund', 'VfB Stuttgart', 'C', 'easy', 'Das Dortmunder Stadion ist mit über 81.000 Plätzen das größte Fußballstadion Deutschlands – berühmt für die Gelbe Wand.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Fußballverein trägt seine Heimspiele im berühmten Signal Iduna Park aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man einen Spieler, der spät eingewechselt wird und sofort ein Tor schießt?', 'Kapitän', 'Libero', 'Knipser', 'Joker', 'D', 'easy', 'Ein erfolgreicher Einwechselspieler wird im Fußball als „Joker“ oder „Edeljoker“ bezeichnet.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man einen Spieler, der spät eingewechselt wird und sofort ein Tor schießt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die große, runde Trophäe für den Deutschen Fußballmeister?', 'Meisterschale', 'Goldpokal', 'Henkelpott', 'Siegerkranz', 'A', 'easy', 'Die silberne Meisterschale wird seit 1949 vergeben und wiegt rund elf Kilogramm.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die große, runde Trophäe für den Deutschen Fußballmeister?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welchem Land stammt Fußball-Superstar Lionel Messi?', 'Brasilien', 'Argentinien', 'Uruguay', 'Spanien', 'B', 'easy', 'Lionel Messi wurde in Rosario geboren und führte Argentinien 2022 in Katar zum Weltmeistertitel.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welchem Land stammt Fußball-Superstar Lionel Messi?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das weltberühmte Fußballstadion in London?', 'Camp Nou', 'San Siro', 'Wembley', 'Bernabéu', 'C', 'easy', 'Das Wembley-Stadion bietet 90.000 Zuschauern Platz und ist die Heimat der englischen Nationalmannschaft.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das weltberühmte Fußballstadion in London?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher portugiesische Superstar ist berühmt für seinen Torjubel mit dem Ruf „Siuuu“?', 'Luís Figo', 'Bruno Fernandes', 'Rafael Leão', 'Cristiano Ronaldo', 'D', 'easy', 'Cristiano Ronaldo gehört mit über 900 Pflichtspieltoren zu den erfolgreichsten Torjägern der Fußballgeschichte.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher portugiesische Superstar ist berühmt für seinen Torjubel mit dem Ruf „Siuuu“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man ein Spiel zwischen zwei benachbarten und rivalisierenden Vereinen?', 'Derby', 'Finale', 'Duell', 'Turnier', 'A', 'easy', 'Bekannte Derbys sind das Revierderby zwischen Dortmund und Schalke oder das Hamburger Stadtderby.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man ein Spiel zwischen zwei benachbarten und rivalisierenden Vereinen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was pfeift der Schiedsrichter, wenn ein Verteidiger den Ball über die eigene Torauslinie lenkt?', 'Abstoß', 'Eckball', 'Einwurf', 'Freistoß', 'B', 'easy', 'Bei einem Eckball darf die angreifende Mannschaft den Ball von der Eckfahne direkt vor das Tor schlagen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was pfeift der Schiedsrichter, wenn ein Verteidiger den Ball über die eigene Torauslinie lenkt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berühmte deutsche „Kaiser“, der als Spieler und Trainer Weltmeister wurde?', 'Lothar Matthäus', 'Sepp Maier', 'Franz Beckenbauer', 'Günter Netzer', 'C', 'easy', 'Franz Beckenbauer gewann die WM 1974 als Kapitän und 1990 als Teamchef der deutschen Nationalmannschaft.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berühmte deutsche „Kaiser“, der als Spieler und Trainer Weltmeister wurde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „DFB“ im deutschen Fußball?', 'Deutsche Fußball-Börse', 'Deutscher Fan-Bund', 'Deutsche Freizeit-Ballliga', 'Deutscher Fußball-Bund', 'D', 'easy', 'Der Deutsche Fußball-Bund wurde im Jahr 1900 in Leipzig gegründet und ist der mitgliederstärkste nationale Sportfachverband der Welt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „DFB“ im deutschen Fußball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher spanische Klub ist der Rekordsieger der UEFA Champions League?', 'Real Madrid', 'FC Barcelona', 'Atlético Madrid', 'FC Sevilla', 'A', 'easy', 'Real Madrid gewann den wichtigsten europäischen Vereinswettbewerb bereits 15-mal – mehr als doppelt so oft wie der Zweitplatzierte AC Mailand.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher spanische Klub ist der Rekordsieger der UEFA Champions League?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Schützen treten beim Elfmeterschießen zunächst pro Mannschaft an?', '3 Schützen', '5 Schützen', '7 Schützen', '4 Schützen', 'B', 'easy', 'Steht es nach jeweils fünf Schützen immer noch unentschieden, geht es im K.-o.-Modus Schütze gegen Schütze weiter.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Schützen treten beim Elfmeterschießen zunächst pro Mannschaft an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der langjährige deutsche Nationaltorwart, der 2014 Weltmeister wurde?', 'Oliver Kahn', 'Jens Lehmann', 'Manuel Neuer', 'Bodo Illgner', 'C', 'easy', 'Manuel Neuer prägte mit seinen mutigen Ausflügen weit vor den Strafraum das moderne Torwartspiel.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der langjährige deutsche Nationaltorwart, der 2014 Weltmeister wurde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Schwalbe“ auf dem Fußballplatz?', 'Ein hoher Kopfball', 'Eine weite Flanke', 'Ein harter Fernschuss', 'Ein vorgetäuschtes Foul', 'D', 'easy', 'Lässt sich ein Spieler ohne gegnerische Berührung theatralisch fallen, droht dafür die Gelbe Karte.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Schwalbe“ auf dem Fußballplatz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das große, traditionelle Stadion des FC Barcelona?', 'Camp Nou', 'Mestalla', 'San Mamés', 'Bernabéu', 'A', 'easy', '„Camp Nou“ bedeutet auf Katalanisch einfach „Neues Feld“ und wurde 1957 eröffnet.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das große, traditionelle Stadion des FC Barcelona?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Auswechslungen sind pro Mannschaft in einem normalen Profispiel seit 2020 erlaubt?', '3 Wechsel', '5 Wechsel', '7 Wechsel', '2 Wechsel', 'B', 'easy', 'Die fünf Wechsel dürfen während der regulären Spielzeit allerdings auf maximal drei Unterbrechungen verteilt werden.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Auswechslungen sind pro Mannschaft in einem normalen Profispiel seit 2020 erlaubt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man einen akrobatischen Schuss rückwärts über den eigenen Kopf?', 'Seitfallzieher', 'Flugkopfball', 'Fallrückzieher', 'Hackentrick', 'C', 'easy', 'Im Englischen heißt dieser spektakuläre Schuss „bicycle kick“ – Fahrradtritt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man einen akrobatischen Schuss rückwärts über den eigenen Kopf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land hat die Nationalmannschaft mit den berühmten gelben Trikots namens „Seleção“?', 'Kolumbien', 'Schweden', 'Ecuador', 'Brasilien', 'D', 'easy', 'Die brasilianische Nationalmannschaft ist das einzige Team der Welt, das an jeder einzelnen Fußball-WM teilgenommen hat.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land hat die Nationalmannschaft mit den berühmten gelben Trikots namens „Seleção“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den Pfosten ganz oben am Fußballtor?', 'Latte', 'Stange', 'Balken', 'Kante', 'A', 'easy', 'Seitlich stehen die beiden Pfosten, oben quer darüber liegt die Querlatte – zusammen nennt man sie das „Aluminium“.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den Pfosten ganz oben am Fußballtor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „FIFA“ im Weltfußball?', 'Fußball-Bund für Alle', 'Weltfußballverband', 'Europäische Fußballunion', 'Deutscher Fußballrat', 'B', 'easy', 'Die französische Abkürzung steht für „Fédération Internationale de Football Association“ mit Sitz in Zürich.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „FIFA“ im Weltfußball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die höchste englische Fußballliga der Herren?', 'First League', 'Super League', 'Premier League', 'Master League', 'C', 'easy', 'Die Premier League wurde 1992 gegründet und gilt als die wirtschaftlich stärkste Fußballliga der Welt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die höchste englische Fußballliga der Herren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Stadt findet jedes Jahr das Finale des DFB-Pokals statt?', 'München', 'Hamburg', 'Frankfurt', 'Berlin', 'D', 'easy', 'Seit 1985 wird das Endspiel um den DFB-Pokal der Herren jedes Jahr im Berliner Olympiastadion ausgetragen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Stadt findet jedes Jahr das Finale des DFB-Pokals statt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kleidungsstück tragen Fußballspieler unter den Stutzen zum Schutz der Beine?', 'Schienbeinschoner', 'Knieschützer', 'Fußgelenkbänder', 'Wadenwärmer', 'A', 'easy', 'Schienbeinschoner gehören zur zwingenden Pflichtausrüstung – ohne sie darf niemand mitspielen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kleidungsstück tragen Fußballspieler unter den Stutzen zum Schutz der Beine?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den Spielbereich direkt vor dem Tor, in dem der Torwart den Ball mit der Hand nehmen darf?', 'Mittelkreis', 'Strafraum', 'Torlinie', 'Eckzone', 'B', 'easy', 'Der Strafraum wird wegen seiner Tiefe von 16,5 Metern auch kurz „Sechzehner“ genannt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den Spielbereich direkt vor dem Tor, in dem der Torwart den Ball mit der Hand nehmen darf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Fußball-Legende aus Brasilien gewann als einziger Spieler dreimal die Weltmeisterschaft?', 'Ronaldo', 'Ronaldinho', 'Pelé', 'Neymar', 'C', 'easy', 'Pelé (Edson Arantes do Nascimento) wurde 1958, 1962 und 1970 Weltmeister – beim ersten Titel war er erst 17 Jahre alt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Fußball-Legende aus Brasilien gewann als einziger Spieler dreimal die Weltmeisterschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Vereine spielen in einer Saison in der 1. Fußball-Bundesliga?', '16 Vereine', '20 Vereine', '14 Vereine', '18 Vereine', 'D', 'easy', 'Jede Mannschaft spielt zweimal gegen jeden anderen Verein – das ergibt genau 34 Spieltage pro Saison.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Vereine spielen in einer Saison in der 1. Fußball-Bundesliga?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn ein Spieler den Ball frech zwischen den Beinen des Gegners durchspielt?', 'Tunnel', 'Brücke', 'Bogen', 'Kreisel', 'A', 'easy', '„Einen Beinschuss“ oder „Tunnel“ kassiert kein Verteidiger gerne – im Englischen heißt der Trick „Nutmeg“.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn ein Spieler den Ball frech zwischen den Beinen des Gegners durchspielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land richtete die Fußball-Europameisterschaft der Herren im Sommer 2024 aus?', 'Frankreich', 'Deutschland', 'Italien', 'England', 'B', 'easy', 'Die EM 2024 fand in zehn deutschen Stadien statt – das Finale im Berliner Olympiastadion gewann Spanien mit 2:1 gegen England.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land richtete die Fußball-Europameisterschaft der Herren im Sommer 2024 aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher englische Kultverein spielt im legendären Stadion an der Anfield Road?', 'FC Arsenal', 'FC Chelsea', 'FC Liverpool', 'Aston Villa', 'C', 'easy', 'Vor jedem Heimspiel des FC Liverpool singen zehntausende Fans gemeinsam die berühmte Hymne „You’ll Never Walk Alone“.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher englische Kultverein spielt im legendären Stadion an der Anfield Road?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat die Karte, die der Schiedsrichter bei einer ersten Verwarnung zeigt?', 'Grüne Karte', 'Blaue Karte', 'Weiße Karte', 'Gelbe Karte', 'D', 'easy', 'Gelbe und Rote Karten wurden erstmals bei der WM 1970 eingesetzt – inspiriert von den Farben einer Verkehrsampel.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat die Karte, die der Schiedsrichter bei einer ersten Verwarnung zeigt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die Zeit, die der Schiedsrichter nach 45 oder 90 Minuten wegen Unterbrechungen anhängt?', 'Nachspielzeit', 'Verlängerung', 'Zusatzrunde', 'Pausezeit', 'A', 'easy', 'Der vierte Offizielle zeigt die Mindestzahl der Nachspielminuten auf einer leuchtenden Tafel am Spielfeldrand an.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die Zeit, die der Schiedsrichter nach 45 oder 90 Minuten wegen Unterbrechungen anhängt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Stürmer schoss im WM-Finale 2014 gegen Argentinien das entscheidende Siegtor?', 'Thomas Müller', 'Mario Götze', 'Miroslav Klose', 'Lukas Podolski', 'B', 'easy', 'In der 113. Minute nahm Mario Götze eine Flanke von André Schürrle mit der Brust an und traf direkt aus der Luft zum 1:0.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Stürmer schoss im WM-Finale 2014 gegen Argentinien das entscheidende Siegtor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Begriff beschreibt ein Tor, das mit dem Kopf statt mit dem Fuß erzielt wird?', 'Heber', 'Abstauber', 'Kopfballtor', 'Distanzschuss', 'C', 'easy', 'Besonders bei Ecken und Flanken fallen viele Kopfballtore.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Begriff beschreibt ein Tor, das mit dem Kopf statt mit dem Fuß erzielt wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher zweite italienische Topklub nutzt wie der AC das Stadion San Siro?', 'AS Rom', 'SSC Neapel', 'Lazio Rom', 'Inter Mailand', 'D', 'easy', 'Das Stadion heißt offiziell Stadio Giuseppe Meazza und ist Schauplatz des Mailänder Stadtderbys.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher zweite italienische Topklub nutzt wie der AC das Stadion San Siro?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr gewann Deutschland beim „Wunder von Bern“ seinen ersten Weltmeistertitel?', '1954', '1950', '1958', '1962', 'A', 'medium', 'Im Finale am 4. Juli 1954 drehte die deutsche Elf ein 0:2 gegen den haushohen Favoriten Ungarn noch in ein 3:2.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr gewann Deutschland beim „Wunder von Bern“ seinen ersten Weltmeistertitel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die goldene Auszeichnung für den weltbesten Fußballer des Jahres, vergeben von „France Football“?', 'Goldener Schuh', 'Ballon d’Or', 'Welttorjäger', 'Silberner Ball', 'B', 'medium', 'Rekordgewinner des Ballon d’Or ist Lionel Messi mit acht Auszeichnungen vor Cristiano Ronaldo mit fünf.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die goldene Auszeichnung für den weltbesten Fußballer des Jahres, vergeben von „France Football“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das berühmte Duell zwischen Real Madrid und dem FC Barcelona?', 'Der Klassiker', 'Superclásico', 'El Clásico', 'La Finalissima', 'C', 'medium', 'El Clásico zählt zu den weltweit meistgesehenen Vereinsspielen überhaupt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das berühmte Duell zwischen Real Madrid und dem FC Barcelona?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „VAR“ im modernen Fußball?', 'Vereins-Aufsichtsrat', 'Vorwärts-Angriffsregel', 'Verbands-Auswahlrunde', 'Video-Assistent', 'D', 'medium', 'VAR steht für „Video Assistant Referee“ – er greift bei klaren Fehlentscheidungen zu Toren, Elfmetern, Roten Karten und Spielerverwechslungen ein.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „VAR“ im modernen Fußball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher argentinische Superstar schoss bei der WM 1986 gegen England das legendäre Tor mit der „Hand Gottes“?', 'Diego Maradona', 'Gabriel Batistuta', 'Mario Kempes', 'Carlos Tévez', 'A', 'medium', 'Nur vier Minuten nach dem Handtor erzielte Maradona im selben Spiel nach einem Solo über das halbe Feld das „Tor des Jahrhunderts“.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher argentinische Superstar schoss bei der WM 1986 gegen England das legendäre Tor mit der „Hand Gottes“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches legendäre Ergebnis erzielte Deutschland im WM-Halbfinale 2014 gegen Gastgeber Brasilien?', '5:0', '7:1', '6:2', '4:0', 'B', 'medium', 'In Belo Horizonte lag Deutschland bereits nach 29 Minuten unglaubliche 5:0 in Führung.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches legendäre Ergebnis erzielte Deutschland im WM-Halbfinale 2014 gegen Gastgeber Brasilien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Trophäe, die der beste Torschütze der deutschen Bundesliga am Saisonende erhält?', 'Goldener Stiefel', 'Meisterschale', 'Torjägerkanone', 'Torschützenpokal', 'C', 'medium', 'Die Torjägerkanone wird seit 1966 jedes Jahr vom Fachmagazin „kicker“ verliehen – Gerd Müller und Robert Lewandowski gewannen sie je siebenmal.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Trophäe, die der beste Torschütze der deutschen Bundesliga am Saisonende erhält?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr startete die erste Saison der deutschen Fußball-Bundesliga?', '1954', '1970', '1958', '1963', 'D', 'medium', 'Am 24. August 1963 rollte erstmals der Ball in der Bundesliga – der allererste Meister wurde 1964 der 1. FC Köln.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr startete die erste Saison der deutschen Fußball-Bundesliga?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man einen extrem frechen Elfmeter, bei dem der Ball sanft in die Tormitte gelupft wird?', 'Panenka', 'Rabona', 'Trivela', 'Elastico', 'A', 'medium', 'Benannt nach Antonín Panenka, der mit genau diesem Lupfer 1976 das EM-Finale gegen Deutschland entschied.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man einen extrem frechen Elfmeter, bei dem der Ball sanft in die Tormitte gelupft wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land ist mit vier Titeln alleiniger Rekord-Europameister der Herren?', 'Deutschland', 'Spanien', 'Italien', 'Frankreich', 'B', 'medium', 'Mit dem Triumph bei der EM 2024 in Deutschland zog Spanien mit seinem vierten Titel an Deutschland (3 Titel) vorbei.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land ist mit vier Titeln alleiniger Rekord-Europameister der Herren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Verein blieb 2023/24 erstmals eine ganze Bundesliga-Saison ungeschlagen?', 'FC Bayern München', 'Borussia Dortmund', 'Bayer 04 Leverkusen', 'VfB Stuttgart', 'C', 'medium', 'Unter Trainer Xabi Alonso gewann Bayer Leverkusen 28 Spiele, spielte 6-mal unentschieden und holte zudem den DFB-Pokal.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Verein blieb 2023/24 erstmals eine ganze Bundesliga-Saison ungeschlagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Stürmer hält mit 16 Treffern den ewigen WM-Torrekord?', 'Gerd Müller', 'Jürgen Klinsmann', 'Rudi Völler', 'Miroslav Klose', 'D', 'medium', 'Miroslav Klose überholte beim 7:1 gegen Brasilien 2014 den bisherigen Rekordhalter Ronaldo (15 WM-Tore).'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Stürmer hält mit 16 Treffern den ewigen WM-Torrekord?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnete im Fußball die inzwischen abgeschaffte Regel „Golden Goal“?', 'Das erste Tor in der Verlängerung beendet das Spiel sofort', 'Ein Tor aus über 30 Metern zählt doppelt so viel', 'Ein direkt verwandelter Eckball entscheidet sofort', 'Der Sieger erhält zusätzlich einen goldenen Ball', 'A', 'medium', 'Oliver Bierhoff schoss Deutschland 1996 im EM-Finale gegen Tschechien mit dem allerersten Golden Goal eines großen Turniers zum Titel.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnete im Fußball die inzwischen abgeschaffte Regel „Golden Goal“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das berühmte Stadtderby in Schottland zwischen Celtic Glasgow und den Glasgow Rangers?', 'Superclásico', 'Old Firm', 'Nordderby', 'Big Match', 'B', 'medium', 'Das Old Firm gehört seit über 130 Jahren zu den traditionsreichsten und hitzigsten Derbys im Weltfußball.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das berühmte Stadtderby in Schottland zwischen Celtic Glasgow und den Glasgow Rangers?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf dem Fußballplatz eine „Falsche Neun“?', 'Ein gesperrter Mittelstürmer', 'Ein offensiver Torhüter', 'Ein hängender Mittelstürmer', 'Ein verdeckter Freistoßtrick', 'C', 'medium', 'Eine Falsche Neun lässt sich aus der Sturmspitze tief ins Mittelfeld fallen, um Verteidiger herauszulocken und Räume für Flügelspieler zu öffnen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf dem Fußballplatz eine „Falsche Neun“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Fußball-WM ging 2006 als „Sommermärchen“ in die Geschichte ein?', 'Die Frauen-WM', 'Die U21-WM', 'Die Klub-WM', 'Die Herren-WM', 'D', 'medium', 'Bei der Heim-WM 2006 unter Trainer Jürgen Klinsmann begeisterte das DFB-Team das ganze Land und belegte am Ende Platz drei.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Fußball-WM ging 2006 als „Sommermärchen“ in die Geschichte ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür sorgt die „Torlinientechnik“ in modernen Profistadien?', 'Sie zeigt an, ob der Ball komplett im Tor war', 'Sie misst das Tempo jedes harten Freistoßes', 'Sie erkennt Abseits direkt beim Abspiel', 'Sie zählt alle Ecken und Schüsse fürs TV', 'A', 'medium', 'Hochgeschwindigkeitskameras senden innerhalb einer Sekunde ein Vibrationssignal an die Uhr des Schiedsrichters.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür sorgt die „Torlinientechnik“ in modernen Profistadien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Trainer prägte in Dortmund und Liverpool das berühmte „Gegenpressing“?', 'Jupp Heynckes', 'Jürgen Klopp', 'Ottmar Hitzfeld', 'Felix Magath', 'B', 'medium', 'Beim Gegenpressing jagt die Mannschaft den Ball sofort nach einem Ballverlust im Kollektiv zurück.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Trainer prägte in Dortmund und Liverpool das berühmte „Gegenpressing“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Finale von 1966 ist wegen eines bis heute umstrittenen Treffers als „Wembley-Tor“ berühmt?', 'England gegen Frankreich', 'England gegen Italien', 'England gegen Deutschland', 'England gegen Brasilien', 'C', 'medium', 'Geoff Hursts Schuss prallte von der Unterkante der Latte auf die Linie – der Schiedsrichter gab das 3:2, und England wurde Weltmeister.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Finale von 1966 ist wegen eines bis heute umstrittenen Treffers als „Wembley-Tor“ berühmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Verein gewann 1964 die allererste Saison der neu gegründeten Fußball-Bundesliga?', 'FC Bayern München', 'Borussia Dortmund', 'Eintracht Frankfurt', '1. FC Köln', 'D', 'medium', 'Der 1. FC Köln sicherte sich die erste Bundesligameisterschaft mit sechs Punkten Vorsprung vor dem Meidericher SV.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Verein gewann 1964 die allererste Saison der neu gegründeten Fußball-Bundesliga?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet im Fußball ein „Triple“ für einen europäischen Spitzenverein?', 'Meisterschaft, Pokal und Champions League', 'Drei Champions-League-Titel hintereinander', 'Drei Tore desselben Stürmers im Endspiel', 'Drei Deutsche Meisterschaften in Folge', 'A', 'medium', 'Als bisher einzigem deutschen Verein gelang dem FC Bayern München das historische Triple – und zwar gleich zweimal (2013 und 2020).'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet im Fußball ein „Triple“ für einen europäischen Spitzenverein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Rückennummer trugen klassischerweise Spielmacher wie Pelé, Maradona und Messi?', 'Die Nummer 7', 'Die Nummer 10', 'Die Nummer 9', 'Die Nummer 11', 'B', 'medium', 'Die „Zehn“ gilt weltweit als die prestigeträchtigste Rückennummer für kreative Ausnahmespieler.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Rückennummer trugen klassischerweise Spielmacher wie Pelé, Maradona und Messi?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Rekordnationalspieler absolvierte unglaubliche 150 Länderspiele für Deutschland?', 'Franz Beckenbauer', 'Philipp Lahm', 'Lothar Matthäus', 'Bastian Schweinsteiger', 'C', 'medium', 'Lothar Matthäus nahm als erster Feldspieler überhaupt an fünf verschiedenen Fußball-Weltmeisterschaften teil (1982 bis 1998).'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Rekordnationalspieler absolvierte unglaubliche 150 Länderspiele für Deutschland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn ein Spieler den Ball beim Schuss mit gekreuzten Beinen hinter dem Standbein trifft?', 'Panenka', 'Volley', 'Heber', 'Rabona', 'D', 'medium', 'Der spektakuläre Trick heißt „Rabona“ und wird oft für überraschende Flanken oder Kunstschüsse genutzt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn ein Spieler den Ball beim Schuss mit gekreuzten Beinen hinter dem Standbein trifft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Fußballerin ist mit 214 Länderspielen die deutsche Rekordnationalspielerin?', 'Birgit Prinz', 'Alexandra Popp', 'Nadine Angerer', 'Silvia Neid', 'A', 'medium', 'Birgit Prinz wurde dreimal Weltfußballerin des Jahres, zweimal Weltmeisterin und fünfmal Europameisterin.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Fußballerin ist mit 214 Länderspielen die deutsche Rekordnationalspielerin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die Entscheidungsspiele zwischen Platz 16 der 1. Liga und Platz 3 der 2. Liga?', 'Playoffs', 'Relegation', 'Qualifikation', 'Finalrunde', 'B', 'medium', 'In Hin- und Rückspiel kämpfen beide Teams um den letzten freien Platz in der Bundesliga.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die Entscheidungsspiele zwischen Platz 16 der 1. Liga und Platz 3 der 2. Liga?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher polnische Weltklassestürmer schoss 2015 für den FC Bayern unglaubliche fünf Tore in nur neun Minuten?', 'Erling Haaland', 'Harry Kane', 'Robert Lewandowski', 'Aubameyang', 'C', 'medium', 'Nach seiner Einwechslung zur Pause gegen den VfL Wolfsburg drehte Lewandowski das Spiel zwischen der 51. und 60. Minute komplett allein.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher polnische Weltklassestürmer schoss 2015 für den FC Bayern unglaubliche fünf Tore in nur neun Minuten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land gewann die allererste Fußball-Weltmeisterschaft der Frauen im Jahr 1991?', 'Deutschland', 'Norwegen', 'Schweden', 'USA', 'D', 'medium', 'Die US-Nationalmannschaft ist mit vier WM-Titeln bis heute Rekordweltmeister im Frauenfußball.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land gewann die allererste Fußball-Weltmeisterschaft der Frauen im Jahr 1991?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das historische Stadion in Rio de Janeiro, in dem die WM-Endspiele 1950 und 2014 stattfanden?', 'Maracanã', 'Bombonera', 'Aztekenstadion', 'Monumental', 'A', 'medium', 'Beim WM-Finale 1950 zwischen Brasilien und Uruguay drängten sich fast 200.000 Zuschauer ins Maracanã.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das historische Stadion in Rio de Janeiro, in dem die WM-Endspiele 1950 und 2014 stattfanden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Mittelfeldstar gewann sechsmal die Champions League und beendete 2024 seine Karriere?', 'Thomas Müller', 'Toni Kroos', 'İlkay Gündoğan', 'Mesut Özil', 'B', 'medium', 'Toni Kroos holte die Champions League einmal mit dem FC Bayern München und fünfmal mit Real Madrid.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Mittelfeldstar gewann sechsmal die Champions League und beendete 2024 seine Karriere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche exakten Innenmaße hat ein reguläres Fußballtor laut offiziellen FIFA-Regeln?', '7,00 m breit und 2,50 m hoch', '7,50 m breit und 2,40 m hoch', '7,32 m breit und 2,44 m hoch', '6,80 m breit und 2,30 m hoch', 'C', 'hard', 'Die krummen Metermaße stammen aus England: genau 8 Yards breit und 8 Fuß hoch!'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche exakten Innenmaße hat ein reguläres Fußballtor laut offiziellen FIFA-Regeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land richtete 1930 die allererste Fußball-Weltmeisterschaft der Herren aus und gewann sie auch?', 'Brasilien', 'Argentinien', 'Italien', 'Uruguay', 'D', 'hard', 'Uruguay besiegte im Finale von Montevideo Nachbar Argentinien mit 4:2.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land richtete 1930 die allererste Fußball-Weltmeisterschaft der Herren aus und gewann sie auch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchen drei Spielfortsetzungen ist die Abseitsregel im Fußball grundsätzlich aufgehoben?', 'Bei Einwurf, Abstoß und Eckstoß', 'Bei Freistoß, Anstoß und Elfmeter', 'Bei Einwurf, Freistoß und Anstoß', 'Bei Eckstoß, Elfmeter und Freistoß', 'A', 'hard', 'Direkt aus einem Einwurf, Abstoß oder Eckball kann kein Spieler im Abseits stehen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchen drei Spielfortsetzungen ist die Abseitsregel im Fußball grundsätzlich aufgehoben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer erzielte am 24. August 1963 nach nur 58 Sekunden das allererste Tor der Bundesliga-Geschichte?', 'Uwe Seeler', 'Timo Konietzka', 'Helmut Rahn', 'Fritz Walter', 'B', 'hard', 'Friedhelm „Timo“ Konietzka traf für Borussia Dortmund gegen Werder Bremen – leider existiert kein einziges Foto oder Video von dem Tor!'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer erzielte am 24. August 1963 nach nur 58 Sekunden das allererste Tor der Bundesliga-Geschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Tore erzielte Robert Lewandowski in seiner Rekord-Bundesligasaison 2020/21?', '38 Tore', '40 Tore', '41 Tore', '43 Tore', 'C', 'hard', 'Am allerletzten Spieltag traf Lewandowski in der 90. Minute gegen Augsburg und brach damit Gerd Müllers 49 Jahre alten Rekord von 40 Toren.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Tore erzielte Robert Lewandowski in seiner Rekord-Bundesligasaison 2020/21?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was veränderte die 1992 eingeführte „Rückpassregel“ im Fußball grundlegend?', 'Verteidiger dürfen nicht in die eigene Hälfte passen', 'Rückpässe zum Torwart gehen nur noch per Kopf', 'Torwarte dürfen nicht über die Mittellinie schießen', 'Torwarte dürfen Fuß-Rückpässe nicht in die Hand nehmen', 'D', 'hard', 'Die Rückpassregel beendete das endlose Zeitspiel früherer Jahrzehnte und machte den Fußball schlagartig schneller und attraktiver.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was veränderte die 1992 eingeführte „Rückpassregel“ im Fußball grundlegend?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das unabhängige Gremium, das seit 1886 weltweit über alle Fußballregeln entscheidet?', 'IFAB', 'UEFA', 'CAS', 'IOC', 'A', 'hard', 'Im International Football Association Board sitzen die vier britischen Verbände (England, Schottland, Wales, Nordirland) zusammen mit der FIFA.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das unabhängige Gremium, das seit 1886 weltweit über alle Fußballregeln entscheidet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Franzose schoss bei der WM 1958 den ewigen Rekord von 13 Toren?', 'Michel Platini', 'Just Fontaine', 'Zinédine Zidane', 'Thierry Henry', 'B', 'hard', 'Just Fontaine brauchte für seine 13 Treffer bei der WM 1958 in Schweden gerade einmal sechs Spiele.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Franzose schoss bei der WM 1958 den ewigen Rekord von 13 Toren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher englische Klub von 1857 gilt als ältester Fußballverein der Welt?', 'Notts County', 'Aston Villa', 'Sheffield FC', 'FC Fulham', 'C', 'hard', 'Der Sheffield FC wurde 1857 gegründet und spielt heute im englischen Amateurfußball – Notts County (1862) ist der älteste Profiklub.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher englische Klub von 1857 gilt als ältester Fußballverein der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der entscheidende Unterschied zwischen einem direkten und einem indirekten Freistoß?', 'Indirekte Freistöße erlauben keine Mauer', 'Indirekte Freistöße starten an der Mittellinie', 'Der Ball muss mindestens 20 Meter fliegen', 'Ein zweiter Spieler muss den Ball berühren', 'D', 'hard', 'Der Schiedsrichter signalisiert einen indirekten Freistoß durch einen senkrecht nach oben gestreckten Arm.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der entscheidende Unterschied zwischen einem direkten und einem indirekten Freistoß?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bewirkte das berühmte „Bosman-Urteil“ des Europäischen Gerichtshofs im Jahr 1995?', 'Ablösefreie Wechsel nach Vertragsende', 'Einführung der Drei-Punkte-Wertung', 'Erlaubnis für Brust-Trikotwerbung', 'Freier Vereinswechsel im laufenden Spiel', 'A', 'hard', 'Der belgische Profi Jean-Marc Bosman erstritt das Urteil, das den europäischen Transfermarkt für immer revolutionierte.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bewirkte das berühmte „Bosman-Urteil“ des Europäischen Gerichtshofs im Jahr 1995?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie weit müssen Gegenspieler bei einem Freistoß mindestens vom Ball entfernt stehen?', '8,50 Meter', '9,15 Meter', '10,00 Meter', '11,00 Meter', 'B', 'hard', 'Auch diese krumme Zahl kommt aus dem englischen Maßsystem: genau 10 Yards entsprechen 9,15 Metern.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie weit müssen Gegenspieler bei einem Freistoß mindestens vom Ball entfernt stehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Spieler hält mit 602 Einsätzen den ewigen Rekord für die meisten Bundesliga-Spiele?', 'Oliver Kahn', 'Manfred Kaltz', 'Charly Körbel', 'Claudio Pizarro', 'C', 'hard', 'Karl-Heinz „Charly“ Körbel absolvierte alle seine 602 Bundesligaspiele für einen einzigen Verein – Eintracht Frankfurt!'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Spieler hält mit 602 Einsätzen den ewigen Rekord für die meisten Bundesliga-Spiele?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land gewann 1992 als Nachrücker völlig sensationell die Europameisterschaft?', 'Griechenland', 'Tschechien', 'Kroatien', 'Dänemark', 'D', 'hard', 'Dänemark rückte kurz vor Turnierbeginn für das ausgeschlossene Jugoslawien nach und schlug im Finale Deutschland mit 2:0.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land gewann 1992 als Nachrücker völlig sensationell die Europameisterschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie tief ist der Strafraum von der Torlinie bis zur Strafraumlinie gemessen?', '16,50 Meter', '18,00 Meter', '15,00 Meter', '14,50 Meter', 'A', 'hard', '16,50 Meter entsprechen exakt 18 englischen Yards – der kleinere Torraum ist 5,50 Meter (6 Yards) tief.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie tief ist der Strafraum von der Torlinie bis zur Strafraumlinie gemessen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Trainer holte 2004 mit Griechenland überraschend den EM-Titel?', 'Jupp Heynckes', 'Otto Rehhagel', 'Udo Lattek', 'Erich Ribbeck', 'B', 'hard', 'In Griechenland verehrte man Otto Rehhagel nach dem 1:0-Finalsieg über Gastgeber Portugal liebevoll als „König Otto“.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Trainer holte 2004 mit Griechenland überraschend den EM-Titel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Spieler braucht ein Team mindestens auf dem Feld, damit nicht abgebrochen wird?', 'Mindestens 8 Spieler', 'Mindestens 9 Spieler', 'Mindestens 7 Spieler', 'Mindestens 6 Spieler', 'C', 'hard', 'Sobald eine Mannschaft durch Platzverweise oder Verletzungen weniger als sieben Spieler (inklusive Torwart) hat, wird das Spiel abgebrochen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Spieler braucht ein Team mindestens auf dem Feld, damit nicht abgebrochen wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Außenseiter gewann 2015/16 völlig überraschend die englische Premier League?', 'Nottingham Forest', 'Blackburn Rovers', 'Leeds United', 'Leicester City', 'D', 'hard', 'Unter Trainer Claudio Ranieri und mit Torjäger Jamie Vardy sorgte Leicester City für eines der größten Fußballmärchen der Neuzeit.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Außenseiter gewann 2015/16 völlig überraschend die englische Premier League?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der erste WM-Pokal, den Brasilien nach dem dritten Titel 1970 behalten durfte?', 'Coupe Jules Rimet', 'Henri-Delaunay-Pokal', 'Copa Libertadores', 'Victoria-Trophäe', 'A', 'hard', 'Tragisch: Die originale goldene Jules-Rimet-Trophäe wurde 1983 in Rio de Janeiro gestohlen und vermutlich eingeschmolzen.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der erste WM-Pokal, den Brasilien nach dem dritten Titel 1970 behalten durfte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Torwart gewann 1963 als bisher einziger Torhüter der Fußballgeschichte den Ballon d’Or?', 'Dino Zoff', 'Lew Jaschin', 'Gianluigi Buffon', 'Iker Casillas', 'B', 'hard', 'Der sowjetische Torhüter Lew Jaschin („Schwarze Spinne“) hielt in seiner Karriere über 150 Elfmeter – heute ist die Torwart-Trophäe nach ihm benannt.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Torwart gewann 1963 als bisher einziger Torhüter der Fußballgeschichte den Ballon d’Or?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lange darf ein Torwart den Ball nach den Regeln höchstens in den Händen halten?', 'Maximal 12 Sekunden', 'Maximal 10 Sekunden', 'Maximal 6 Sekunden', 'Maximal 15 Sekunden', 'C', 'hard', 'Überschreitet der Torwart die 6-Sekunden-Grenze deutlich, droht ein indirekter Freistoß (2025/26 testete das IFAB zudem eine 8-Sekunden-Regel mit Eckball).'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lange darf ein Torwart den Ball nach den Regeln höchstens in den Händen halten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land schaffte es, drei große Titel in Serie zu gewinnen (EM 2008, WM 2010 und EM 2012)?', 'Frankreich', 'Deutschland', 'Italien', 'Spanien', 'D', 'hard', 'Mit seinem legendären Kurzpassspiel („Tiki-Taka“) prägte Spanien um Xavi und Andrés Iniesta eine ganze Fußball-Ära.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land schaffte es, drei große Titel in Serie zu gewinnen (EM 2008, WM 2010 und EM 2012)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die „Auswärtstorregel“, die die UEFA 2021 im Europapokal nach 56 Jahren abschaffte?', 'Mehr Auswärtstore entschieden bei Gleichstand', 'Auswärtssiege brachten vier statt drei Punkte', 'Gäste begannen immer beim Elfmeterschießen', 'Auswärtstore zählten in 90 Minuten doppelt', 'A', 'hard', 'Seit 2021 geht es bei Torgleichheit nach Hin- und Rückspiel unabhängig von den Auswärtstoren direkt in die Verlängerung.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die „Auswärtstorregel“, die die UEFA 2021 im Europapokal nach 56 Jahren abschaffte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Verein wurde 1998 direkt als Aufsteiger Deutscher Fußballmeister?', 'VfL Wolfsburg', '1. FC Kaiserslautern', 'Eintracht Braunschweig', '1. FC Nürnberg', 'B', 'hard', 'Unter Trainer Otto Rehhagel stürmte der 1. FC Kaiserslautern 1997/98 direkt aus der 2. Liga an die Bundesligaspitze.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Verein wurde 1998 direkt als Aufsteiger Deutscher Fußballmeister?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Runde der WM 1974 besiegte die DDR die Bundesrepublik mit 1:0?', 'Das Endspiel in München', 'Das Halbfinale in Frankfurt', 'Das Gruppenspiel in Hamburg', 'Das Viertelfinale in Berlin', 'C', 'hard', 'Es war das einzige Länderspiel zwischen BRD und DDR – die Bundesrepublik kam trotzdem weiter und wurde am Ende Weltmeister.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Runde der WM 1974 besiegte die DDR die Bundesrepublik mit 1:0?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Spieler teilen sich den Rekord für das schnellste Bundesliga-Tor nach nur neun Sekunden?', 'Roy Makaay und Claudio Pizarro', 'Giovane Élber und Stefan Kießling', 'Ulf Kirsten und Mario Gómez', 'Kevin Volland und Karim Bellarabi', 'D', 'hard', 'Sowohl Karim Bellarabi (2014 für Leverkusen) als auch Kevin Volland (2015 für Hoffenheim) trafen exakt neun Sekunden nach dem Anpfiff!'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Spieler teilen sich den Rekord für das schnellste Bundesliga-Tor nach nur neun Sekunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das UEFA-Regelwerk gegen dauerhafte Überschuldung von Vereinen?', 'Financial Fairplay', 'Salary Cap', 'Budget-Limit', 'Transfer-Stopp', 'A', 'hard', 'Das Financial Fairplay (inzwischen als UEFA-Regeln für finanzielle Nachhaltigkeit weiterentwickelt) soll Überschuldung verhindern.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das UEFA-Regelwerk gegen dauerhafte Überschuldung von Vereinen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Regel schützt Vereine vor einer Übernahme durch Investoren?', 'Die 49-Prozent-Sperre', 'Die 50+1-Regel', 'Das Vereins-Veto', 'Die Mitglieder-Klausel', 'B', 'hard', 'Durch 50+1 behält der Stammverein stets mindestens 50 Prozent plus eine Stimme – Ausnahmen gibt es nur für historisch gewachsene Werksklubs.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Regel schützt Vereine vor einer Übernahme durch Investoren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land verlor dreimal ein WM-Finale, ohne jemals Weltmeister zu werden?', 'Ungarn', 'Schweden', 'Niederlande', 'Kroatien', 'C', 'hard', 'Die niederländische „Elftal“ gewann zwar 1988 in Deutschland die Europameisterschaft, wartet aber bis heute auf den ersten WM-Titel.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land verlor dreimal ein WM-Finale, ohne jemals Weltmeister zu werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Olympisches Tor“ im Fußball?', 'Ein Tor im Finale bei Olympia', 'Ein Tor aus der eigenen Hälfte', 'Ein Tor nach fünf Doppelpässen', 'Ein direkt verwandelter Eckball', 'D', 'hard', 'Der Name entstand 1924, als der Argentinier Cesáreo Onzari gegen den frischen Olympiasieger Uruguay direkt per Eckstoß traf.'
FROM public.topics t WHERE t.name = 'König Fußball'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Olympisches Tor“ im Fußball?'
);
COMMIT;
