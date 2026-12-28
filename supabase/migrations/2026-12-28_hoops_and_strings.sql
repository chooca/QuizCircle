-- Neues Spezialthema: Hoops & Strings (100 Fragen)
-- Klammer-Hinweise nur in der richtigen Antwort wurden direkt nach explanation verschoben.

BEGIN;
INSERT INTO public.topics (name, is_active)
VALUES ('Hoops & Strings', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Punkte zählt ein erfolgreicher Freiwurf im Basketball?', '1 Punkt', '2 Punkte', '3 Punkte', '4 Punkte', 'A', 'easy', 'Freiwürfe werden nach Fouls von der Freiwurflinie ohne Gegenspieler geworfen und bringen jeweils genau einen Punkt.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Punkte zählt ein erfolgreicher Freiwurf im Basketball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den spektakulären Korberfolg, bei dem ein Spieler hochspringt und den Ball direkt von oben durch den Ring stopft?', 'Layup', 'Slam Dunk', 'Hookshot', 'Fadeaway', 'B', 'easy', 'Beim Slam Dunk („Stopfen“) greift der Spieler oft kurz an den Metallring, was in der Halle für riesigen Jubel sorgt. (Dunking)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den spektakulären Korberfolg, bei dem ein Spieler hochspringt und den Ball direkt von oben durch den Ring stopft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die berühmteste und stärkste Basketball-Profiliga der Welt in Nordamerika?', 'NFL', 'NHL', 'NBA', 'MLB', 'C', 'easy', 'In der NBA spielen 30 Mannschaften – 29 aus den USA und ein Team aus Kanada (Toronto Raptors). (National Basketball Association)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die berühmteste und stärkste Basketball-Profiliga der Welt in Nordamerika?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Basketball-Superstar trug bei den Chicago Bulls die legendäre Rückennummer 23 und gewann sechs NBA-Titel?', 'Kobe Bryant', 'Magic Johnson', 'Larry Bird', 'Michael Jordan', 'D', 'easy', 'Michael Jordan („Air Jordan“) gewann mit den Chicago Bulls in den 1990er-Jahren zweimal drei Meisterschaften in Folge.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Basketball-Superstar trug bei den Chicago Bulls die legendäre Rückennummer 23 und gewann sechs NBA-Titel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das regelmäßige Aufprellen des Basketballs auf dem Boden während des Laufens?', 'Dribbeln', 'Pritschen', 'Baggern', 'Kicken', 'A', 'easy', 'Wer mit dem Ball in der Hand mehr als zwei Schritte läuft, ohne zu dribbeln, begeht einen Schrittfehler.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das regelmäßige Aufprellen des Basketballs auf dem Boden während des Laufens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das weiße oder durchsichtige Brett direkt hinter dem Basketballring?', 'Torwand', 'Backboard', 'Bande', 'Schild', 'B', 'easy', 'Das kleine aufgemalte Rechteck auf dem Backboard dient Spielern als perfekte Zielhilfe für Korbleger und Bankshots. (Korbbrett)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das weiße oder durchsichtige Brett direkt hinter dem Basketballring?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man im Basketball den Kampf um den abprallenden Ball nach einem fehlgeschlagenen Korbwurf?', 'Assist', 'Steal', 'Rebound', 'Block', 'C', 'easy', 'Man unterscheidet zwischen Offensiv-Rebound (für das angreifende Team) und Defensiv-Rebound (für die Verteidigung).'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man im Basketball den Kampf um den abprallenden Ball nach einem fehlgeschlagenen Korbwurf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit beginnt jedes reguläre Basketballspiel genau in der Mitte des Spielfelds?', 'Mit einem Einwurf von der Seitenlinie', 'Mit einem Freiwurf', 'Mit einem Münzwurf wie beim Fußball', 'Mit dem Sprungball', 'D', 'easy', 'Beim Tip-off wirft der Schiedsrichter den Ball zwischen den beiden Centern senkrecht hoch, und beide versuchen ihn zu ihrem Team zu tippen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit beginnt jedes reguläre Basketballspiel genau in der Mitte des Spielfelds?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Basketball-Superstar trägt den Spitznamen „The King“ und erzielte als erster Spieler der Geschichte über 40.000 Punkte in der NBA?', 'LeBron James', 'Kevin Durant', 'Stephen Curry', 'James Harden', 'A', 'easy', 'LeBron James gewann NBA-Meisterschaften mit drei verschiedenen Teams: Miami Heat, Cleveland Cavaliers und Los Angeles Lakers.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Basketball-Superstar trägt den Spitznamen „The King“ und erzielte als erster Spieler der Geschichte über 40.000 Punkte in der NBA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man im Basketball einen perfekten Korbwurf, bei dem der Ball sauber durch das Netz rauscht, ohne Ring oder Brett zu berühren?', 'Airball', 'Swish', 'Brick', 'Alley-oop', 'B', 'easy', 'Der Name „Swish“ ahmt genau das typische Raschelgeräusch der Netzschnüre nach. („Nothing but net“)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man im Basketball einen perfekten Korbwurf, bei dem der Ball sauber durch das Netz rauscht, ohne Ring oder Brett zu berühren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Airball“ im Basketball?', 'Ein besonders hoher Pass', 'Ein Dunk im Flug', 'Ein Fehlwurf, der weder den Ring noch das Korbbrett berührt', 'Ein Ball mit zu wenig Luft', 'C', 'easy', 'Bei einem Airball rufen gegnerische Fans in der Halle oft spöttisch im Chor „Air-ball! Air-ball!“.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Airball“ im Basketball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Farbe haben die Heimtrikots der Los Angeles Lakers traditionell?', 'Grün und Weiß', 'Rot und Schwarz', 'Blau und Orange', 'Goldgelb und Violett', 'D', 'easy', 'Die Lakers sind neben den Boston Celtics das erfolgreichste Team der NBA-Geschichte. („Purple and Gold“)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Farbe haben die Heimtrikots der Los Angeles Lakers traditionell?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher NBA-Superstar der Golden State Warriors gilt als der beste Dreierschütze der Basketballgeschichte?', 'Stephen Curry', 'Shaquille O’Neal', 'Giannis Antetokounmpo', 'Kawhi Leonard', 'A', 'easy', 'Stephen Curry revolutionierte mit seinen extrem weiten Dreipunktewürfen das gesamte moderne Basketballspiel.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher NBA-Superstar der Golden State Warriors gilt als der beste Dreierschütze der Basketballgeschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man im Basketball eine direkte Korbvorlage (Pass), nach der der Mitspieler sofort punktet?', 'Steal', 'Assist', 'Turnover', 'Rebound', 'B', 'easy', 'Aufbauspieler (Point Guards) sammeln in der Regel die meisten Assists ihres Teams.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man im Basketball eine direkte Korbvorlage (Pass), nach der der Mitspieler sofort punktet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele reguläre Spielabschnitte (Viertel) hat ein Basketballspiel?', '2 Halbzeiten ohne Viertel', '3 Drittel', '4 Viertel', '5 Sätze', 'C', 'easy', 'Nach dem zweiten Viertel gibt es die längere Halbzeitpause, in der die Mannschaften die Körbe wechseln.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele reguläre Spielabschnitte (Viertel) hat ein Basketballspiel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert im Basketball, wenn es am Ende der regulären Spielzeit unentschieden steht?', 'Das Spiel endet einfach unentschieden', 'Es gibt sofort ein Freiwurfschießen', 'Das Team mit den meisten Dreiern gewinnt', 'Es wird eine 5-minütige Verlängerung (Overtime) gespielt, bis ein Sieger feststeht', 'D', 'easy', 'Im Basketball gibt es kein Unentschieden – falls nötig, folgen mehrere Verlängerungen hintereinander.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert im Basketball, wenn es am Ende der regulären Spielzeit unentschieden steht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Basketball-Showtruppe aus den USA begeistert seit 1926 weltweit mit Tricks, Humor und Kunstwürfen?', 'Harlem Globetrotters', 'Boston Celtics', 'Dream Team', 'New York Knicks', 'A', 'easy', 'Die Harlem Globetrotters treten meist gegen die „Washington Generals“ an und verbinden Basketball mit Akrobatik und Comedy.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Basketball-Showtruppe aus den USA begeistert seit 1926 weltweit mit Tricks, Humor und Kunstwürfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man im Basketball den einfachen Wurf aus dem Lauf dicht am Korb, bei dem der Ball sanft über das Brett abgelegt wird?', 'Slam Dunk', 'Korbleger', 'Fadeaway', 'Skyhook', 'B', 'easy', 'Der Korbleger ist einer der sichersten Würfe im Basketball und wird meist im Zweier-Rhythmus angesetzt. (Layup)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man im Basketball den einfachen Wurf aus dem Lauf dicht am Korb, bei dem der Ball sanft über das Brett abgelegt wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die höchste Basketball-Spielklasse der Herren in Deutschland?', 'NBA Deutschland', 'DEL', 'BBL', 'HBL', 'C', 'easy', 'Die Basketball-Bundesliga wurde 1966 gegründet – zu den bekanntesten Vereinen zählen ALBA Berlin, FC Bayern München und ratiopharm ulm.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die höchste Basketball-Spielklasse der Herren in Deutschland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches typische Merkmal hat ein klassischer Basketball auf seiner orangefarbenen Oberfläche?', 'Glatte, glänzende Seide', 'Kleine runde Dellen wie beim Golfball', 'Genähte Fünfecke wie beim Fußball', 'Tausende kleine Noppen und schwarze Rillen für optimalen Griff', 'D', 'easy', 'Die feinen Noppen („Pebbles“) und schwarzen Kanäle sorgen dafür, dass der Ball beim Dribbeln und Werfen nicht aus der Hand rutscht.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches typische Merkmal hat ein klassischer Basketball auf seiner orangefarbenen Oberfläche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was nennt man im Basketball einen „Steal“?', 'Wenn ein Verteidiger dem Gegner sauber den Ball abnimmt oder einen Pass abfängt', 'Wenn ein Spieler den Ball über das Brett wirft', 'Wenn ein Trainer eine Auszeit nimmt', 'Wenn der Ball im Netz hängen bleibt', 'A', 'easy', 'Nach einem Steal folgt häufig ein schneller Gegenangriff (Fast Break) auf den gegnerischen Korb.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was nennt man im Basketball einen „Steal“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den letzten entscheidenden Wurf, der genau mit oder kurz vor der Schlusssirene durch den Korb fällt?', 'Airball', 'Buzzer Beater', 'Tip-in', 'Fast Break', 'B', 'easy', 'Solange der Ball die Hand des Werfers verlässt, bevor die rote LED-Leiste am Brett aufleuchtet und die Sirene (Buzzer) ertönt, zählt der Treffer!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den letzten entscheidenden Wurf, der genau mit oder kurz vor der Schlusssirene durch den Korb fällt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche NBA-Star war Kapitän der deutschen Weltmeister-Mannschaft 2023 und wurde zum MVP (wertvollsten Spieler) der WM gewählt?', 'Dirk Nowitzki', 'Detlef Schrempf', 'Dennis Schröder', 'Daniel Theis', 'C', 'easy', 'Dennis Schröder führte das DBB-Team 2023 in Manila zum historischen Weltmeistertitel und war 2024 auch deutscher Fahnenträger bei Olympia in Paris.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche NBA-Star war Kapitän der deutschen Weltmeister-Mannschaft 2023 und wurde zum MVP (wertvollsten Spieler) der WM gewählt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Basketball-Legende der Los Angeles Lakers trug den Spitznamen „Black Mamba“ und spielte seine gesamte 20-jährige Karriere für die Lakers?', 'Magic Johnson', 'Shaquille O’Neal', 'Kareem Abdul-Jabbar', 'Kobe Bryant', 'D', 'easy', 'Kobe Bryant gewann fünf NBA-Meisterschaften und ist der einzige Spieler, bei dem ein NBA-Team gleich zwei Rückennummern (8 und 24) gesperrt hat.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Basketball-Legende der Los Angeles Lakers trug den Spitznamen „Black Mamba“ und spielte seine gesamte 20-jährige Karriere für die Lakers?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die schnelle Streetball-Variante auf nur einen Korb, die seit 2021 auch olympisch ist?', '3x3-Basketball', 'Mini-Basket', 'Beach-Basketball', 'Half-Court-Cup', 'A', 'easy', 'Beim 3x3 spielen drei gegen drei auf einen Korb – ein Spiel dauert nur 10 Minuten oder bis ein Team 21 Punkte erreicht.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die schnelle Streetball-Variante auf nur einen Korb, die seit 2021 auch olympisch ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Sekunden hat eine Mannschaft im Basketball (NBA und FIBA) für einen kompletten Angriff bis zum Korbwurf Zeit?', '10 Sekunden', '24 Sekunden', '45 Sekunden', '60 Sekunden', 'B', 'easy', 'Die sogenannte „Shot Clock“ (Wurfuhr) über dem Korb sorgt dafür, dass kein Team den Ball einfach ewig festhalten kann.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Sekunden hat eine Mannschaft im Basketball (NBA und FIBA) für einen kompletten Angriff bis zum Korbwurf Zeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die professionelle Frauen-Basketballliga in den USA, das Gegenstück zur NBA?', 'NBA Women', 'FIBA Ladies', 'WNBA', 'USBL', 'C', 'easy', 'Die WNBA wurde 1996 gegründet – unter anderem spielten dort auch die deutschen Nationalspielerinnen Satou und Nyara Sabally. (Women’s National Basketball Association)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die professionelle Frauen-Basketballliga in den USA, das Gegenstück zur NBA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im Basketball ein „Block“?', 'Eine Pause zwischen den Vierteln', 'Ein besonders harter Pass', 'Ein Foul an der Seitenlinie', 'Das regelkonforme Abwehren oder Wegschlagen eines gegnerischen Korbwurfs in der Luft', 'D', 'easy', 'Wichtig: Der Ball darf beim Blocken noch nicht auf dem Weg nach unten zum Korb sein, sonst ist es verbotenes „Goaltending“.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im Basketball ein „Block“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Sportschuh-Marke entstand 1984/85 in Zusammenarbeit von Nike mit dem jungen Superstar der Chicago Bulls?', 'Air Jordan', 'Air Force One', 'Superstar', 'Chuck Taylor', 'A', 'easy', 'Das bekannte „Jumpman“-Logo zeigt Michael Jordans Silhouette beim spektakulären Sprung zum Dunk.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Sportschuh-Marke entstand 1984/85 in Zusammenarbeit von Nike mit dem jungen Superstar der Chicago Bulls?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kleidungsstück fehlt bei Basketball-Trikots im Vergleich zu Fußballtrikots fast immer?', 'Die Rückennummer', 'Ärmel', 'Der Teamname', 'Ein Kragen', 'B', 'easy', 'Ärmellose Trikots geben den Spielern beim Werfen und Rebounden maximale Bewegungsfreiheit an den Schultern. (Basketball-Jerseys sind klassischerweise ärmellos)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kleidungsstück fehlt bei Basketball-Trikots im Vergleich zu Fußballtrikots fast immer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem bekannten Kinofilm von 1996 spielt Michael Jordan gemeinsam mit Bugs Bunny und den Looney Tunes ein Basketballspiel gegen Außerirdische?', 'White Men Can’t Jump', 'Coach Carter', 'Space Jam', 'Hoosiers', 'C', 'easy', '2021 erschien mit „Space Jam: A New Legacy“ eine Fortsetzung mit LeBron James in der Hauptrolle.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem bekannten Kinofilm von 1996 spielt Michael Jordan gemeinsam mit Bugs Bunny und den Looney Tunes ein Basketballspiel gegen Außerirdische?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher 2,16 Meter große, extrem kräftige NBA-Center wurde unter dem Spitznamen „Shaq“ weltberühmt und riss sogar ganze Korbanlagen aus der Verankerung?', 'Yao Ming', 'Tim Duncan', 'Patrick Ewing', 'Shaquille O’Neal', 'D', 'easy', 'Nach Shaquille O’Neals wuchtigen Dunks Anfang der 1990er-Jahre musste die NBA die Halterungen der Körbe extra verstärken lassen!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher 2,16 Meter große, extrem kräftige NBA-Center wurde unter dem Spitznamen „Shaq“ weltberühmt und riss sogar ganze Korbanlagen aus der Verankerung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Alley-oop“ im Basketball?', 'Ein hoher Pass in Richtung Korb, den ein Mitspieler noch im Sprung in der Luft fängt und direkt in den Korb stopft oder ablegt', 'Ein Wurf von der eigenen Grundlinie', 'Ein Trick-Dribbling durch die Beine', 'Ein Fehlwurf auf die Kante des Bretts', 'A', 'easy', 'Der Name stammt vom französischen Zirkus-Ausruf „Allez-hop!“ bei akrobatischen Sprüngen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Alley-oop“ im Basketball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das klassische Rechteck-Gebiet unter dem Korb zwischen Grundlinie und Freiwurflinie, das oft farbig markiert ist?', 'Strafraum', 'Zone', 'Mittelkreis', 'Endzone', 'B', 'easy', 'Angreifer dürfen sich im Basketball nicht länger als drei Sekunden am Stück in der gegnerischen Zone aufhalten. (engl. „The Paint“ oder „The Key“)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das klassische Rechteck-Gebiet unter dem Korb zwischen Grundlinie und Freiwurflinie, das oft farbig markiert ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Spieler auf dem Basketballfeld ist in der Regel der größte im Team und spielt meist direkt unter dem Korb?', 'Point Guard', 'Shooting Guard', 'Center', 'Small Forward', 'C', 'easy', 'Die fünf klassischen Positionen im Basketball sind Point Guard, Shooting Guard, Small Forward, Power Forward und Center.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Spieler auf dem Basketballfeld ist in der Regel der größte im Team und spielt meist direkt unter dem Korb?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Mannschaft gewann bei den Olympischen Spielen 2024 in Paris völlig sensationell die Goldmedaille im 3x3-Basketball?', 'Die deutschen 3x3-Herren', 'Die deutsche U18-Auswahl', 'Das gemischte 3x3-Team', 'Die deutsche 3x3-Frauen-Nationalmannschaft', 'D', 'easy', 'Svenja Brunckhorst, Sonja Greinacher, Elisa Mevius und Marie Reichert besiegten im Finale auf der Place de la Concorde Spanien mit 17:16!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Mannschaft gewann bei den Olympischen Spielen 2024 in Paris völlig sensationell die Goldmedaille im 3x3-Basketball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Berliner Brüder spielten gemeinsam in der deutschen Weltmeister-Mannschaft 2023 und zusammen beim NBA-Team Orlando Magic?', 'Franz und Moritz Wagner', 'Dennis und David Schröder', 'Dirk und Silke Nowitzki', 'Maodo und Lamine Lô', 'A', 'easy', 'Beide wuchsen in Berlin auf und begannen ihre Basketball-Karriere in der Jugend von ALBA Berlin.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Berliner Brüder spielten gemeinsam in der deutschen Weltmeister-Mannschaft 2023 und zusammen beim NBA-Team Orlando Magic?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man einen unabsichtlichen Ballverlust der angreifenden Mannschaft (z. B. durch Fehlpass, Schrittfehler oder Ball im Aus)?', 'Rebound', 'Turnover', 'Fadeaway', 'Screen', 'B', 'easy', 'Wenig Turnovers zu produzieren ist eines der wichtigsten Geheimnisse erfolgreicher Basketballteams.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man einen unabsichtlichen Ballverlust der angreifenden Mannschaft (z. B. durch Fehlpass, Schrittfehler oder Ball im Aus)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches grüne Kleeblatt-Team aus Massachusetts teilt sich mit den Los Angeles Lakers die legendärste Rivalität der NBA?', 'Chicago Bulls', 'New York Knicks', 'Boston Celtics', 'Miami Heat', 'C', 'easy', 'Mit ihrem Triumph 2024 zogen die Boston Celtics auf 18 NBA-Meisterschaften vor die Lakers (17) davon.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches grüne Kleeblatt-Team aus Massachusetts teilt sich mit den Los Angeles Lakers die legendärste Rivalität der NBA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Darf man im Basketball den Ball während des Spiels absichtlich mit dem Fuß treten, um ihn weiterzupassen?', 'Ja, aber nur in der eigenen Hälfte', 'Ja, beim Fast Break', 'Ja, wenn der Gegner foult', 'Nein – absichtliches Fußspiel ist ein Regelverstoß und führt zu Ballbesitz für den Gegner', 'D', 'easy', 'Trifft der Ball hingegen völlig unabsichtlich den Fuß oder das Bein eines Spielers, läuft das Spiel einfach weiter.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Darf man im Basketball den Ball während des Spiels absichtlich mit dem Fuß treten, um ihn weiterzupassen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer erfand das Basketballspiel im Dezember 1891 im amerikanischen Springfield (Massachusetts) als Hallensport für den Winter?', 'Dr. James Naismith', 'William G. Morgan', 'Abner Doubleday', 'Walter Camp', 'A', 'medium', 'Nach ihm ist heute die weltberühmte Basketball Hall of Fame in Springfield benannt (William G. Morgan erfand übrigens vier Jahre später Volleyball). (ein kanadischer Sportlehrer)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer erfand das Basketballspiel im Dezember 1891 im amerikanischen Springfield (Massachusetts) als Hallensport für den Winter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche ungewöhnlichen Behälter nagelte James Naismith 1891 beim allerersten Basketballspiel als Körbe an die Balkone der Turnhalle?', 'Alte Metalleimer', 'Zwei hölzerne Pfirsichkörbe', 'Weiden-Wäschekörbe', 'Fischernetze an Fahrradfelgen', 'B', 'medium', 'Weil die Pfirsichkörbe anfangs noch einen festen Boden hatten, musste nach jedem Treffer der Hausmeister mit einer Leiter den Ball wieder herausholen! (die unten anfangs noch geschlossen waren!)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche ungewöhnlichen Behälter nagelte James Naismith 1891 beim allerersten Basketballspiel als Körbe an die Balkone der Turnhalle?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im Basketball ein „Triple-Double“?', 'Drei Dreier hintereinander in einem Viertel', 'Ein Sieg mit mindestens 30 Punkten Vorsprung', 'Wenn ein Spieler in einem Spiel in drei statistischen Kategorien (meist Punkte, Rebounds und Assists) zweistellige Werte erreicht', 'Wenn drei Spieler desselben Teams genau 20 Punkte erzielen', 'C', 'medium', 'Russell Westbrook und Nikola Jokić gehören zu den berühmtesten Triple-Double-Maschinen der NBA-Geschichte.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im Basketball ein „Triple-Double“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Nach wie vielen persönlichen Fouls muss ein Spieler im FIBA-Basketball (z. B. Bundesliga, WM, Olympia) das Spielfeld endgültig verlassen – und wie viele sind es in der NBA?', '3 Fouls (FIBA) / 4 Fouls (NBA)', '4 Fouls (FIBA) / 5 Fouls (NBA)', '6 Fouls (FIBA) / 7 Fouls (NBA)', '5 Fouls (FIBA) / 6 Fouls (NBA)', 'D', 'medium', 'Da ein NBA-Spiel 48 Minuten dauert (statt 40 Minuten bei der FIBA), darf jeder NBA-Spieler ein persönliches Foul mehr begehen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Nach wie vielen persönlichen Fouls muss ein Spieler im FIBA-Basketball (z. B. Bundesliga, WM, Olympia) das Spielfeld endgültig verlassen – und wie viele sind es in der NBA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre NBA-Spieler lieferte 1969 die Vorlage für die weltberühmte weiße Silhouette im rot-weiß-blauen NBA-Logo?', 'Jerry West', 'Michael Jordan', 'Wilt Chamberlain', 'Kareem Abdul-Jabbar', 'A', 'medium', 'Designer Alan Siegel nutzte ein Foto der Lakers-Legende Jerry West beim Dribbeln – obwohl die NBA es offiziell nie formell bestätigte, nennt ihn jeder „The Logo“.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre NBA-Spieler lieferte 1969 die Vorlage für die weltberühmte weiße Silhouette im rot-weiß-blauen NBA-Logo?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß das legendäre US-Basketballteam bei den Olympischen Spielen 1992 in Barcelona, in dem erstmals aktive NBA-Superstars wie Jordan, Magic Johnson und Larry Bird gemeinsam spielten?', 'The Redeem Team', 'The Dream Team', 'The Fantastic Twelve', 'The Golden Squad', 'B', 'medium', 'Das Dream Team gewann 1992 in Barcelona alle acht Spiele mit einem durchschnittlichen Vorsprung von fast 44 Punkten – Trainer Chuck Daly nahm im gesamten Turnier keine einzige Auszeit!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß das legendäre US-Basketballteam bei den Olympischen Spielen 1992 in Barcelona, in dem erstmals aktive NBA-Superstars wie Jordan, Magic Johnson und Larry Bird gemeinsam spielten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im Basketball der klassische Spielzug „Pick and Roll“?', 'Ein Einwurf direkt von der Grundlinie', 'Das Werfen aus der Drehung heraus', 'Ein Mitspieler stellt dem Verteidiger des Ballführers einen Block („Pick“) und dreht sich anschließend frei Richtung Korb ab', 'Das schnelle Auswechseln aller fünf Spieler', 'C', 'medium', 'John Stockton und Karl Malone perfektionierten das Pick and Roll bei den Utah Jazz wie kaum ein zweites Duo der Geschichte. („Roll“)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im Basketball der klassische Spielzug „Pick and Roll“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte deutsche Basketball-Pionier spielte ab 1985 als erster Deutscher langfristig in der NBA und wurde dreimal NBA-All-Star?', 'Uwe Blab', 'Christian Welp', 'Henning Harnisch', 'Detlef Schrempf', 'D', 'medium', 'Detlef Schrempf spielte 16 Jahre in der NBA (u. a. für Dallas, Indiana und Seattle) und gewann zweimal die Auszeichnung als bester sechster Mann (Sixth Man of the Year).'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte deutsche Basketball-Pionier spielte ab 1985 als erster Deutscher langfristig in der NBA und wurde dreimal NBA-All-Star?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Basketball-Begriff bezeichnet das verbotene „Rückspiel“ im Angriff?', 'Wenn das angreifende Team den Ball bereits über die Mittellinie ins Vorfeld gebracht hat und ihn dann wieder zurück in die eigene Spielhälfte spielt', 'Wenn ein Spieler rückwärts dribbelt', 'Wenn ein Pass durch die Beine gespielt wird', 'Wenn der Ball vom Korbbrett zurückprallt', 'A', 'medium', 'Nach dem Überqueren der Mittellinie muss der Ball im Vorfeld bleiben (Backcourt Violation).'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Basketball-Begriff bezeichnet das verbotene „Rückspiel“ im Angriff?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr gewann die deutsche Herren-Nationalmannschaft unter Trainer Svetislav Pešić sensationell ihren allerersten großen Titel bei der Europameisterschaft im eigenen Land (Finale in München gegen Russland)?', '1989', '1993', '1998', '2005', 'B', 'medium', 'Center Christian Welp traf im EM-Finale 1993 in der Münchner Olympiahalle wenige Sekunden vor Schluss den legendären Dunk mit Foul zum 71:70-Sieg!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr gewann die deutsche Herren-Nationalmannschaft unter Trainer Svetislav Pešić sensationell ihren allerersten großen Titel bei der Europameisterschaft im eigenen Land (Finale in München gegen Russland)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher unnachahmliche Sprungwurf aus dem Rückwärtsfallen auf einem Bein wurde zum weltberühmten Markenzeichen von Dirk Nowitzki?', 'Skyhook', 'Eurostep', 'Einbeiniger Fadeaway', 'Tear Drop', 'C', 'medium', 'Dirk Nowitzkis zurücklehnender Sprungwurf auf einem Bein war aufgrund seiner Körpergröße von 2,13 m praktisch unblockbar und wurde sogar als Statue vor der Arena in Dallas verewigt. („Flamingo-Wurf“)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher unnachahmliche Sprungwurf aus dem Rückwärtsfallen auf einem Bein wurde zum weltberühmten Markenzeichen von Dirk Nowitzki?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Sekunden hat eine angreifende Mannschaft nach einem Defensiv-Rebound oder Einwurf im eigenen Feld Zeit, den Ball über die Mittellinie ins gegnerische Feld zu bringen?', '3 Sekunden', '5 Sekunden', '12 Sekunden', '8 Sekunden', 'D', 'medium', 'Gelingt das Überqueren der Mittellinie nicht innerhalb von acht Sekunden, wechselt der Ballbesitz an den Gegner.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Sekunden hat eine angreifende Mannschaft nach einem Defensiv-Rebound oder Einwurf im eigenen Feld Zeit, den Ball über die Mittellinie ins gegnerische Feld zu bringen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der wichtigste europäische Vereinswettbewerb im Herren-Basketball (das Basketball-Gegenstück zur Fußball-Champions-League)?', 'EuroLeague', 'EuroBasket', 'NBA Europe', 'FIBA Cup', 'A', 'medium', 'In der EuroLeague spielen die europäischen Topklubs wie Real Madrid, Olympiakos Piräus, Panathinaikos Athen oder FC Bayern München.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der wichtigste europäische Vereinswettbewerb im Herren-Basketball (das Basketball-Gegenstück zur Fußball-Champions-League)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Basketball-Star aus Griechenland trägt den Spitznamen „The Greek Freak“ und führte die Milwaukee Bucks 2021 zum NBA-Titel?', 'Nikola Jokić', 'Giannis Antetokounmpo', 'Luka Dončić', 'Domantas Sabonis', 'B', 'medium', 'Giannis Antetokounmpo gewann zweimal den NBA-MVP-Award und erzielte im entscheidenden sechsten Finalspiel 2021 unglaubliche 50 Punkte.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Basketball-Star aus Griechenland trägt den Spitznamen „The Greek Freak“ und führte die Milwaukee Bucks 2021 zum NBA-Titel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den beliebten Ausweichschritt beim Zug zum Korb, bei dem der Spieler den ersten Schritt in eine Richtung macht und den zweiten abrupt in die andere Richtung setzt?', 'Cross-Over', 'Jab Step', 'Eurostep', 'Spin Move', 'C', 'medium', 'Seinen Namen erhielt der Eurostep, weil europäische Spieler wie Šarūnas Marčiulionis und später Manu Ginóbili ihn in der NBA populär machten.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den beliebten Ausweichschritt beim Zug zum Korb, bei dem der Spieler den ersten Schritt in eine Richtung macht und den zweiten abrupt in die andere Richtung setzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher serbische Center der Denver Nuggets mit dem Spitznamen „The Joker“ gewann in den 2020er-Jahren gleich dreimal den NBA-MVP-Titel und 2023 die Meisterschaft?', 'Vlade Divac', 'Bogdan Bogdanović', 'Peja Stojaković', 'Nikola Jokić', 'D', 'medium', 'Nikola Jokić wurde im NBA-Draft 2014 erst an 41. Stelle – während einer Taco-Bell-Werbung im Fernsehen – ausgewählt und zählt heute zu den genialsten Passgebern aller Zeiten.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher serbische Center der Denver Nuggets mit dem Spitznamen „The Joker“ gewann in den 2020er-Jahren gleich dreimal den NBA-MVP-Titel und 2023 die Meisterschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im Basketball ein „And-One“?', 'Ein Spieler wird beim erfolgreichen Korbwurf gefoult – der Korb zählt und er erhält zusätzlich einen Bonus-Freiwurf', 'Wenn ein Team genau einen Punkt in Führung liegt', 'Eine Verlängerung von genau einer Minute', 'Wenn ein Spieler nur noch ein Foul frei hat', 'A', 'medium', 'Ein erfolgreicher Zweier plus verwandelter Bonus-Freiwurf nennt sich auch „Three-Point Play“ – bei einem gefoulten Dreier ist sogar ein seltenes „Four-Point Play“ möglich.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im Basketball ein „And-One“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das weltberühmte K.-o.-Turnier im US-amerikanischen College-Basketball, das jeden Frühling die gesamte USA im Basketballfieber hält?', 'Spring Jam', 'March Madness', 'College Bowl', 'April Frenzy', 'B', 'medium', 'Bei March Madness treten 68 College-Teams in einem gnadenlosen K.-o.-System an – Millionen Fans tippen jedes Jahr ihren Turnierbaum („Bracket“). (NCAA-Turnier)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das weltberühmte K.-o.-Turnier im US-amerikanischen College-Basketball, das jeden Frühling die gesamte USA im Basketballfieber hält?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher 2,24 Meter große französische Ausnahme-Center mit gigantischer Armspannweite wurde 2023 als Nummer-1-Pick von den San Antonio Spurs gedraftet?', 'Rudy Gobert', 'Tony Parker', 'Victor Wembanyama', 'Evan Fournier', 'C', 'medium', 'Victor Wembanyama („Wemby“) vereint die Größe eines klassischen Centers mit dem Dribbling und Dreierwurf eines Guards.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher 2,24 Meter große französische Ausnahme-Center mit gigantischer Armspannweite wurde 2023 als Nummer-1-Pick von den San Antonio Spurs gedraftet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man im Basketball unter einem „Fast Break“?', 'Eine besonders kurze Halbzeitpause', 'Eine schnelle Auszeit des Trainers', 'Ein hartes Foul an der Mittellinie', 'Einen blitzschnellen Gegenangriff nach Ballgewinn, bevor die gegnerische Verteidigung sich sortieren kann', 'D', 'medium', 'Die Los Angeles Lakers der 1980er-Jahre unter Magic Johnson machten den spektakulären Fast Break als „Showtime“ berühmt.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man im Basketball unter einem „Fast Break“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre NBA-Center mit Schutzbrille hielt fast 39 Jahre lang (bis 2023) den ewigen NBA-Punkterekord und machte den „Skyhook“ unvergessen?', 'Kareem Abdul-Jabbar', 'Wilt Chamberlain', 'Bill Russell', 'Hakeem Olajuwon', 'A', 'medium', 'Kareem Abdul-Jabbar erzielte 38.387 Punkte in der NBA – erst LeBron James überholte ihn im Februar 2023.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre NBA-Center mit Schutzbrille hielt fast 39 Jahre lang (bis 2023) den ewigen NBA-Punkterekord und machte den „Skyhook“ unvergessen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Trainer führte die deutsche Herren-Nationalmannschaft 2023 in Manila zum ersten WM-Titel der Geschichte?', 'Dirk Bauermann', 'Gordon Herbert', 'Henrik Rödl', 'Svetislav Pešić', 'B', 'medium', 'Der gebürtige Kanadier Gordon Herbert formte das Team ab 2021 mit festem Dreijahres-Bekenntnis der Spieler zu einer verschworenen Einheit.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Trainer führte die deutsche Herren-Nationalmannschaft 2023 in Manila zum ersten WM-Titel der Geschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im Basketball ein „Double Dribble“ (Doppeldribbling)?', 'Wenn zwei Spieler gleichzeitig dribbeln', 'Wenn der Ball zweimal gegen das Brett springt', 'Ein Regelverstoß, wenn ein Spieler nach dem Aufnehmen des Balls mit beiden Händen erneut zu dribbeln beginnt', 'Ein besonders schnelles Dribbling hinter dem Rücken', 'C', 'medium', 'Sobald der Spieler sein Dribbling beendet und den Ball fängt, darf er nur noch passen oder werfen. (oder mit beiden Händen gleichzeitig prellt)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im Basketball ein „Double Dribble“ (Doppeldribbling)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Nationalspielerin (geboren in New York, aufgewachsen in Berlin) zählt zu den größten Stars der WNBA und gewann dort 2023 den Award „Most Improved Player“?', 'Leonie Fiebich', 'Marie Gülich', 'Svenja Brunckhorst', 'Satou Sabally', 'D', 'medium', 'Satou Sabally spielte 2024 gemeinsam mit ihrer jüngeren Schwester Nyara Sabally für Deutschland bei den Olympischen Spielen in Paris.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Nationalspielerin (geboren in New York, aufgewachsen in Berlin) zählt zu den größten Stars der WNBA und gewann dort 2023 den Award „Most Improved Player“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie weit ist die Dreipunktelinie im internationalen FIBA-Basketball (z. B. Bundesliga und WM) vom Mittelpunkt des Korbes entfernt (an der weitesten Stelle)?', '6,75 Meter', '5,00 Meter', '8,50 Meter', '10,00 Meter', 'A', 'medium', 'In der NBA liegt die Dreierlinie sogar noch weiter weg – nämlich bei 7,24 Metern (23 Fuß 9 Zoll). (in den Ecken 6,60 Meter)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie weit ist die Dreipunktelinie im internationalen FIBA-Basketball (z. B. Bundesliga und WM) vom Mittelpunkt des Korbes entfernt (an der weitesten Stelle)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher slowenische NBA-Superstar (u. a. Dallas Mavericks und Los Angeles Lakers) gewann bereits mit 19 Jahren die EuroLeague und den EuroLeague-MVP-Titel mit Real Madrid?', 'Goran Dragić', 'Luka Dončić', 'Nikola Vučević', 'Dario Šarić', 'B', 'medium', 'Luka Dončić gilt als eines der größten basketballerischen Ausnahmetalente der europäischen Geschichte.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher slowenische NBA-Superstar (u. a. Dallas Mavericks und Los Angeles Lakers) gewann bereits mit 19 Jahren die EuroLeague und den EuroLeague-MVP-Titel mit Real Madrid?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an der Punktewertung beim olympischen 3x3-Basketball im Vergleich zum normalen 5-gegen-5?', 'Jeder Korb zählt 5 Punkte', 'Es gibt überhaupt keine Freiwürfe', 'Würfe innerhalb des Bogens zählen 1 Punkt und Würfe von außerhalb des Bogens zählen 2 Punkte', 'Dunks zählen automatisch 3 Punkte', 'C', 'medium', 'Dadurch sind Distanzwürfe im 3x3 im Verhältnis sogar doppelt so viel wert wie Korbleger – was das Spiel extrem dynamisch macht.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an der Punktewertung beim olympischen 3x3-Basketball im Vergleich zum normalen 5-gegen-5?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die berühmte große Meisterschaftstrophäe der NBA, die nach einem ehemaligen Liga-Commissioner benannt ist?', 'Stanley Cup', 'Vince Lombardi Trophy', 'Naismith Shield', 'Larry O’Brien Championship Trophy', 'D', 'medium', 'Die vergoldete Trophäe zeigt einen Basketball in Originalgröße, der gerade dabei ist, durch ein Netz zu fallen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die berühmte große Meisterschaftstrophäe der NBA, die nach einem ehemaligen Liga-Commissioner benannt ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Verein ist mit 14 deutschen Meisterschaften (vor allem in den 1970er- bis 1990er-Jahren) bis heute Rekordmeister der Basketball-Bundesliga?', 'TSV Bayer 04 Leverkusen', 'ALBA Berlin', 'Brose Bamberg', 'FC Bayern München', 'A', 'medium', 'ALBA Berlin folgt auf Platz 2 mit elf Meisterschaften, Brose Bamberg kommt auf neun Titel. (Bayer Giants Leverkusen)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Verein ist mit 14 deutschen Meisterschaften (vor allem in den 1970er- bis 1990er-Jahren) bis heute Rekordmeister der Basketball-Bundesliga?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die begehrte Auszeichnung „MVP“ im Basketball?', 'Most Vertical Player', 'Most Valuable Player', 'Maximum Victory Points', 'Major Varsity Pro', 'B', 'medium', 'In der NBA gibt es sowohl den MVP der regulären Saison als auch den Finals-MVP für die Finalserie. (wertvollster Spieler)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die begehrte Auszeichnung „MVP“ im Basketball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre NBA-Center erzielte am 2. März 1962 in einem einzigen Spiel für die Philadelphia Warriors den bis heute unerreichten Rekord von 100 Punkten?', 'Kobe Bryant (81 Punkte)', 'Michael Jordan', 'Wilt Chamberlain', 'Elgin Baylor', 'C', 'hard', 'Kurios: Von Wilt Chamberlains 100-Punkte-Spiel gegen die New York Knicks in Hershey existiert keine einzige Fernsehaufnahme – nur Radio-Mitschnitte und das berühmte Foto mit dem „100“-Zettel.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre NBA-Center erzielte am 2. März 1962 in einem einzigen Spiel für die Philadelphia Warriors den bis heute unerreichten Rekord von 100 Punkten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Spieler der Boston Celtics hält mit unglaublichen 11 NBA-Meisterschaftsringen (zwischen 1957 und 1969) den ewigen Titelrekord der NBA?', 'Larry Bird', 'Bob Cousy', 'John Havlicek', 'Bill Russell', 'D', 'hard', 'Bill Russell gewann sogar mehr Ringe als Finger an beiden Händen – zu seinen Ehren sperrte die gesamte NBA 2022 ligaweit die Rückennummer 6.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Spieler der Boston Celtics hält mit unglaublichen 11 NBA-Meisterschaftsringen (zwischen 1957 und 1969) den ewigen Titelrekord der NBA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im Basketball der Regelverstoß „Goaltending“?', 'Wenn ein Verteidiger einen Wurf blockt oder berührt, nachdem der Ball bereits seinen höchsten Punkt überschritten hat und auf dem Weg nach unten zum Korb ist', 'Wenn ein Spieler länger als fünf Sekunden an der Freiwurflinie steht', 'Wenn ein Spieler das Netz beim Dunking abreißt', 'Wenn der Trainer das Spielfeld betritt', 'A', 'hard', 'Die Folge von Goaltending ist eindeutig: Der Korb wird dem werfenden Team sofort gutgeschrieben, als hätte der Ball getroffen. (oder sich im Zylinder über dem Ring befindet)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im Basketball der Regelverstoß „Goaltending“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche taktische Strategie in der NBA wurde nach Shaquille O’Neal „Hack-a-Shaq“ genannt?', 'Ihn immer mit drei Spielern gleichzeitig zu verteidigen', 'Einen schlechten Freiwurfschützen absichtlich abseits des Balls zu foulen, damit er an die Freiwurflinie muss, statt sicher aus dem Feld zu punkten', 'Ihm den Ball beim Einwurf aus der Hand zu schlagen', 'Ihn durch schnelle Konter müde zu laufen', 'B', 'hard', 'Erfunden wurde die Taktik von Trainer Don Nelson ursprünglich gegen Dennis Rodman – später passte die NBA die Regeln in den letzten zwei Minuten dagegen an.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche taktische Strategie in der NBA wurde nach Shaquille O’Neal „Hack-a-Shaq“ genannt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das äußerst seltene Kunststück, wenn ein Spieler in einem einzigen Spiel in gleich vier Kategorien (z. B. Punkte, Rebounds, Assists, Blocks) zweistellige Werte erreicht?', 'Super-Triple', 'Grand Slam', 'Quadruple-Double', 'Four-Way-Sweep', 'C', 'hard', 'In der gesamten NBA-Geschichte gelang offiziell erst vier Spielern ein Quadruple-Double: Nate Thurmond, Alvin Robertson, Hakeem Olajuwon und David Robinson.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das äußerst seltene Kunststück, wenn ein Spieler in einem einzigen Spiel in gleich vier Kategorien (z. B. Punkte, Rebounds, Assists, Blocks) zweistellige Werte erreicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Rekord für die beste reguläre NBA-Saison aller Zeiten stellten die Golden State Warriors 2015/16 auf (und übertrafen damit die 72-10-Marke der Chicago Bulls von 1995/96)?', '75 Siege und 7 Niederlagen', '80 Siege und 2 Niederlagen', '71 Siege und 11 Niederlagen', '73 Siege und 9 Niederlagen', 'D', 'hard', 'Bittere Ironie der Geschichte: Trotz der 73-9-Rekordsaison verloren die Warriors 2016 das NBA-Finale nach 3:1-Führung noch mit 3:4 gegen LeBron James’ Cleveland Cavaliers.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Rekord für die beste reguläre NBA-Saison aller Zeiten stellten die Golden State Warriors 2015/16 auf (und übertrafen damit die 72-10-Marke der Chicago Bulls von 1995/96)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum heißt die berühmte Basketball-Mannschaft aus Los Angeles eigentlich „Lakers“ (Seebewohner), obwohl es in Los Angeles kaum große Seen gibt?', 'Weil das Team ursprünglich in Minneapolis im US-Bundesstaat Minnesota („Land der 10.000 Seen“) gegründet wurde und 1960 seinen Namen beim Umzug nach L.A. behielt', 'Nach dem Gründer namens Thomas Lake', 'Weil die erste Halle an einem Stausee lag', 'Wegen des nahen Pazifischen Ozeans', 'A', 'hard', 'Ganz ähnlich verhält es sich bei den „Utah Jazz“, die ursprünglich in der Jazz-Metropole New Orleans gegründet wurden.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum heißt die berühmte Basketball-Mannschaft aus Los Angeles eigentlich „Lakers“ (Seebewohner), obwohl es in Los Angeles kaum große Seen gibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr wurde die Dreipunktelinie erstmals in der NBA eingeführt?', '1954', '1979', '1968', '1992', 'B', 'hard', 'Zuvor hatte bereits die Konkurrenzliga ABA die Dreierlinie erfolgreich getestet – die FIBA übernahm sie 1984 für den internationalen Basketball. (zur Saison 1979/80)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr wurde die Dreipunktelinie erstmals in der NBA eingeführt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Spieler war mit gerade einmal 1,60 Metern Körpergröße der kleinste Spieler der gesamten NBA-Geschichte und spielte dennoch 14 Jahre lang erfolgreich in der Liga?', 'Spud Webb (1,68 m)', 'Earl Boykins (1,65 m)', 'Muggsy Bogues (1,60 m)', 'Isaiah Thomas (1,75 m)', 'C', 'hard', 'Tyrone „Muggsy“ Bogues war blitzschnell, ein hervorragender Verteidiger und blockte in seiner NBA-Karriere tatsächlich 39 Würfe deutlich größerer Gegner!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Spieler war mit gerade einmal 1,60 Metern Körpergröße der kleinste Spieler der gesamten NBA-Geschichte und spielte dennoch 14 Jahre lang erfolgreich in der Liga?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land beendete bei den Olympischen Spielen 2004 in Athen die jahrzehntelange US-Dominanz und gewann mit Manu Ginóbili und Luis Scola Olympiagold im Herren-Basketball?', 'Spanien', 'Litauen', 'Serbien', 'Argentinien', 'D', 'hard', 'Argentinien besiegte 2004 im Halbfinale die USA und im Finale Italien – es war der größte Triumph der argentinischen „Generación Dorada“.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land beendete bei den Olympischen Spielen 2004 in Athen die jahrzehntelange US-Dominanz und gewann mit Manu Ginóbili und Luis Scola Olympiagold im Herren-Basketball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches wichtige Regel-Instrument wurde 1954 in der NBA eingeführt (erfunden von Danny Biasone), weil Spiele zuvor oft durch endloses Ballhalten mit extrem niedrigen Ergebnissen wie 19:18 endeten?', 'Die 24-Sekunden-Wurfuhr', 'Die Dreipunktelinie', 'Das Rückspiel-Verbot', 'Der Videobeweis', 'A', 'hard', 'Danny Biasone berechnete: Ein spannendes Spiel braucht etwa 120 Würfe in 48 Minuten (2.880 Sekunden geteilt durch 120 = genau 24 Sekunden!). (Shot Clock)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches wichtige Regel-Instrument wurde 1954 in der NBA eingeführt (erfunden von Danny Biasone), weil Spiele zuvor oft durch endloses Ballhalten mit extrem niedrigen Ergebnissen wie 19:18 endeten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher NBA-Coach gewann als Trainer die meisten NBA-Meisterschaften aller Zeiten (insgesamt 11 Titel – sechs mit den Chicago Bulls und fünf mit den Los Angeles Lakers)?', 'Gregg Popovich', 'Phil Jackson', 'Red Auerbach', 'Pat Riley', 'B', 'hard', 'Zusammen mit seinen zwei Titeln als Spieler bei den New York Knicks besitzt Phil Jackson insgesamt 13 NBA-Meisterschaftsringe. („Zen Master“)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher NBA-Coach gewann als Trainer die meisten NBA-Meisterschaften aller Zeiten (insgesamt 11 Titel – sechs mit den Chicago Bulls und fünf mit den Los Angeles Lakers)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Basketball-Begriff beschreibt eine taktische Offensiv-Formation („Dreiecks-Angriff“), mit der Phil Jackson, Michael Jordan und Kobe Bryant ihre großen Dynastien prägten?', 'Motion Offense', 'Princeton Offense', 'Triangle Offense', 'Zone Press', 'C', 'hard', 'Entwickelt wurde die Triangle Offense maßgeblich von Assistenztrainer Tex Winter – drei Spieler bilden dabei auf einer Feldseite stets ein variables Pass-Dreieck.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Basketball-Begriff beschreibt eine taktische Offensiv-Formation („Dreiecks-Angriff“), mit der Phil Jackson, Michael Jordan und Kobe Bryant ihre großen Dynastien prägten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche exakte Größe (Umfang bzw. offizielle Ballgröße) hat ein regulärer Herren-Basketball im Unterschied zum Damen-Basketball?', 'Größe 5 (Herren) / Größe 4 (Damen)', 'Größe 8 (Herren) / Größe 7 (Damen)', 'Beide spielen mit exakt demselben Ball der Größe 6', 'Größe 7 bei den Herren (ca. 75 cm Umfang) und Größe 6 bei den Damen (ca. 72 cm Umfang)', 'D', 'hard', 'Kurios beim 3x3-Basketball: Dort wird ein spezieller Ball verwendet, der die kompakte Größe 6 hat, aber das Gewicht eines Größe-7-Balls besitzt, damit er im Wind draußen stabiler fliegt.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche exakte Größe (Umfang bzw. offizielle Ballgröße) hat ein regulärer Herren-Basketball im Unterschied zum Damen-Basketball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher NBA-Star gewann 1986 im Alter von 22 Jahren mit gerade einmal 1,68 Metern Körpergröße völlig überraschend den NBA Slam Dunk Contest?', 'Spud Webb', 'Nate Robinson', 'Dominique Wilkins', 'Allen Iverson', 'A', 'hard', 'Spud Webb hatte eine Sprungkraft von weit über einem Meter und besiegte im Finale sogar seinen berühmten Teamkollegen Dominique Wilkins.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher NBA-Star gewann 1986 im Alter von 22 Jahren mit gerade einmal 1,68 Metern Körpergröße völlig überraschend den NBA Slam Dunk Contest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man im Basketball den seltenen statistischen Erfolg „5×5“ (Five-by-Five)?', 'Fünf Spiele in fünf Tagen gewinnen', 'In einem Spiel in allen fünf positiven Hauptkategorien (Punkte, Rebounds, Assists, Steals und Blocks) jeweils mindestens 5 zu erreichen', 'Fünf Dreier aus fünf verschiedenen Ecken treffen', 'Fünf verschiedene Spieler erzielen je 25 Punkte', 'B', 'hard', 'Hakeem Olajuwon schaffte das extrem vielseitige 5×5 in der NBA-Geschichte sechsmal – 2024 gelang es auch dem jungen Victor Wembanyama.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man im Basketball den seltenen statistischen Erfolg „5×5“ (Five-by-Five)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das historische Basketballspiel von 1936, bei dem Basketball erstmals olympisch war – und unter welchen ungewöhnlichen Bedingungen fand das Finale zwischen den USA und Kanada (19:8) statt?', 'In einem Schwimmbad in London', 'Auf einem Flugzeugträger', 'In Berlin unter freiem Himmel auf einem aufgeweichten Sand- und Tennisplatz bei strömendem Regen', 'Bei Minusgraden in einer Eishalle', 'C', 'hard', 'Bei den Olympischen Spielen 1936 in Berlin überreichte sogar Basketball-Erfinder James Naismith persönlich die Medaillen. (sodass der Ball kaum noch prellte)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das historische Basketballspiel von 1936, bei dem Basketball erstmals olympisch war – und unter welchen ungewöhnlichen Bedingungen fand das Finale zwischen den USA und Kanada (19:8) statt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Zentimeter beträgt der exakte Innendurchmesser eines offiziellen Basketballrings (im Vergleich zum Durchmesser eines Herren-Basketballs von ca. 24 cm)?', '30 Zentimeter', '35 Zentimeter', '60 Zentimeter', '45 Zentimeter', 'D', 'hard', 'Obwohl der Ring fast doppelt so breit ist wie der Ball, kommt es beim Wurf auf den perfekten Einfallswinkel (idealerweise rund 45 Grad) an. (genau 18 Zoll = 45,7 cm – theoretisch passen fast zwei Bälle nebeneinander hinein)'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Zentimeter beträgt der exakte Innendurchmesser eines offiziellen Basketballrings (im Vergleich zum Durchmesser eines Herren-Basketballs von ca. 24 cm)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Basketball-Star der San Antonio Spurs trug den Spitznamen „The Big Fundamental“ und gewann fünf NBA-Meisterschaften unter Trainer Gregg Popovich?', 'Tim Duncan', 'Manu Ginóbili', 'David Robinson', 'Kawhi Leonard', 'A', 'hard', 'Tim Duncan war berühmt für seinen unspektakulären, aber extrem effektiven Bankshot (Wurf übers Brett) und perfekte Grundlagen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Basketball-Star der San Antonio Spurs trug den Spitznamen „The Big Fundamental“ und gewann fünf NBA-Meisterschaften unter Trainer Gregg Popovich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches ungewöhnliche Spielergebnis sorgte im Basketball-Finale der Olympischen Spiele 1972 in München für eine der größten Kontroversen der Sportgeschichte?', 'Das Spiel wurde wegen Stromausfalls abgebrochen', 'Die letzten drei Sekunden wurden nach Protesten insgesamt dreimal wiederholt, bis die Sowjetunion mit dem Schlusspfiff 51:50 gegen die USA gewann – die US-Spieler nahmen ihre Silbermedaillen nie an', 'Beide Teams bekamen gemeinsam Gold', 'Das Spiel ging erst nach sieben Verlängerungen zu Ende', 'B', 'hard', 'Es war die allererste olympische Niederlage einer US-Basketballmannschaft seit 1936 – die unbeanspruchten Silbermedaillen liegen bis heute in einem Tresor in Lausanne.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches ungewöhnliche Spielergebnis sorgte im Basketball-Finale der Olympischen Spiele 1972 in München für eine der größten Kontroversen der Sportgeschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der NBA die sogenannte „Shot-Clock-Reset“-Regel (seit 2018) nach einem Offensiv-Rebound?', 'Die Uhr läuft einfach ohne Unterbrechung weiter', 'Die Uhr wird wieder voll auf 24 Sekunden zurückgesetzt', 'Die Wurfuhr wird nach einem Offensiv-Rebound nicht mehr auf 24, sondern nur noch auf 14 Sekunden zurückgesetzt', 'Das angreifende Team hat nur noch 5 Sekunden Zeit', 'C', 'hard', 'Auch die FIBA führte den 14-Sekunden-Reset ein, um das Spieltempo in den letzten Minuten noch schneller und attraktiver zu machen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der NBA die sogenannte „Shot-Clock-Reset“-Regel (seit 2018) nach einem Offensiv-Rebound?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher NBA-Rekordhalter hält bis heute den unangefochtenen All-Time-Rekord für die meisten Assists (15.806) und die meisten Steals (3.265) der NBA-Geschichte?', 'Magic Johnson', 'Chris Paul', 'Jason Kidd', 'John Stockton', 'D', 'hard', 'John Stockton spielte 19 Saisons für die Utah Jazz und verpasste in seiner gesamten Karriere lediglich 22 Spiele.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher NBA-Rekordhalter hält bis heute den unangefochtenen All-Time-Rekord für die meisten Assists (15.806) und die meisten Steals (3.265) der NBA-Geschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Basketballklub gewann 2023 als Siebtplatzierter der Hauptrunde überraschend nach Playoff-Siegen gegen Berlin, München und Bonn erstmals die Deutsche Meisterschaft?', 'ratiopharm ulm', 'MHP RIESEN Ludwigsburg', 'EWE Baskets Oldenburg', 'Würzburg Baskets', 'A', 'hard', 'ratiopharm ulm schaltete 2023 nacheinander Titelverteidiger ALBA Berlin, den FC Bayern München und im Finale die Telekom Baskets Bonn aus.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Basketballklub gewann 2023 als Siebtplatzierter der Hauptrunde überraschend nach Playoff-Siegen gegen Berlin, München und Bonn erstmals die Deutsche Meisterschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man im Basketball als „Flopping“?', 'Einen besonders flachen Pass über den Boden', 'Das schauspielerische Fallenlassen oder Übertreiben eines Körperkontakts, um ein Foul des Gegners vorzutäuschen', 'Einen Fehlwurf auf die Kante des Rings', 'Das Wechseln der Verteidigung von Mann- auf Zonenverteidigung', 'B', 'hard', 'Sowohl die FIBA als auch die NBA bestrafen offensichtliches Flopping inzwischen streng mit technischen Fouls oder Geldstrafen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man im Basketball als „Flopping“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Basketball-Spieler (2,31 m groß, aus dem heutigen Südsudan) teilte sich mit dem Rumänen Gheorghe Mureșan den Rekord als größter Spieler der NBA-Geschichte?', 'Yao Ming (2,29 m)', 'Shawn Bradley (2,29 m)', 'Manute Bol (2,31 m)', 'Tacko Fall (2,29 m)', 'C', 'hard', 'Manute Bol ist der einzige Spieler der NBA-Geschichte, der in seiner Karriere mehr Würfe blockte (2.086) als er selbst Punkte erzielte (1.599)!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Basketball-Spieler (2,31 m groß, aus dem heutigen Südsudan) teilte sich mit dem Rumänen Gheorghe Mureșan den Rekord als größter Spieler der NBA-Geschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man in der NBA unter dem „Salary Cap“?', 'Eine spezielle Mütze für das Meisterteam', 'Den Mindestpreis für Eintrittskarten in den Playoffs', 'Das maximale Alter eines NBA-Rookies', 'Eine Gehaltsobergrenze für die gesamte Spielergehaltssumme eines Teams, um sportliche Ausgeglichenheit zwischen kleinen und großen Märkten zu fördern', 'D', 'hard', 'Da die NBA einen „Soft Cap“ nutzt, dürfen Teams die Grenze unter bestimmten Ausnahmen überschreiten, müssen dann aber eine hohe Luxussteuer zahlen.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man in der NBA unter dem „Salary Cap“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche ungewöhnliche Technik verbirgt sich hinter dem legendären „Granny Shot“ beim Freiwurf, der NBA-Legende Rick Barry zu einer Trefferquote von fast 90 Prozent verhalf?', 'Beidhändiger Unterhandwurf von unten nach oben', 'Wurf mit geschlossenen Augen', 'Wurf über das Korbbrett aus dem Stand', 'Einhändiger Hakenwurf von der Freiwurflinie', 'A', 'hard', 'Physikalisch sorgt der Unterhandwurf für eine weichere Flugkurve und mehr Rückwärtsdrall – trotzdem nutzen ihn heute kaum Profis, weil er vielen zu „uncool“ aussieht.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche ungewöhnliche Technik verbirgt sich hinter dem legendären „Granny Shot“ beim Freiwurf, der NBA-Legende Rick Barry zu einer Trefferquote von fast 90 Prozent verhalf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Teams aus den beiden Conferences (Eastern und Western Conference) qualifizieren sich in der NBA nach der regulären Saison (inklusive Play-in-Turnier) für die eigentlichen Playoffs?', '8 Teams (4 pro Conference)', '16 Teams (8 pro Conference)', '12 Teams (6 pro Conference)', '20 Teams (10 pro Conference)', 'B', 'hard', 'Alle vier Playoff-Runden in der NBA werden im Modus „Best of Seven“ gespielt – wer zuerst vier Spiele gewinnt, kommt weiter.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Teams aus den beiden Conferences (Eastern und Western Conference) qualifizieren sich in der NBA nach der regulären Saison (inklusive Play-in-Turnier) für die eigentlichen Playoffs?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche historische Basketball-Regel aus James Naismiths ursprünglichen 13 Regeln von 1891 wurde erst Jahre später abgeschafft, weil sie das Spiel heute völlig unvorstellbar machen würde?', 'Es durften nur Frauen spielen', 'Man durfte nur mit der linken Hand werfen', 'Dribbeln war ursprünglich gar nicht vorgesehen – der Ball durfte nur aus dem Stand weitergepasst oder geworfen werden', 'Ein Spiel dauerte exakt drei Stunden', 'C', 'hard', 'Einige findige Spieler begannen irgendwann, sich selbst den Ball nach vorne auf den Boden zu „passen“ – und erfanden so das Dribbeln!'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche historische Basketball-Regel aus James Naismiths ursprünglichen 13 Regeln von 1891 wurde erst Jahre später abgeschafft, weil sie das Spiel heute völlig unvorstellbar machen würde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Basketballer spielte 2023 in der WM-Finalpartie gegen Serbien mit 19 Punkten eine Schlüsselrolle und wurde ins All-Tournament-Team der WM (zusammen mit Dennis Schröder) gewählt?', 'Andreas Obst', 'Johannes Voigtmann', 'Isaac Bonga', 'Franz Wagner', 'D', 'hard', 'Trotz einer Knöchelverletzung im Auftaktspiel kehrte Franz Wagner rechtzeitig zur K.-o.-Phase zurück und war gemeinsam mit Dennis Schröder der überragende deutsche Scorer.'
FROM public.topics t WHERE t.name = 'Hoops & Strings'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Basketballer spielte 2023 in der WM-Finalpartie gegen Serbien mit 19 Punkten eine Schlüsselrolle und wurde ins All-Tournament-Team der WM (zusammen mit Dennis Schröder) gewählt?'
);
COMMIT;
