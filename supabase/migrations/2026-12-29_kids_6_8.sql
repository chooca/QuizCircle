-- Neue Kinder-Spezialkategorie: Kids 6-8 J. (200 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Kids 6-8 J.', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier gibt uns die Wolle für warme Winterpullover?', 'Das Schaf', 'Das Schwein', 'Das Pferd', 'Das Huhn', 'A', 'easy', 'Im Frühling wird den Schafen ihr dickes Fell vorsichtig geschoren, damit ihnen im Sommer nicht zu heiß wird. Aus dieser Wolle spinnt man weiche Fäden für Pullover und Mützen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier gibt uns die Wolle für warme Winterpullover?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe entsteht, wenn du Rot und Gelb miteinander mischst?', 'Violett', 'Orange', 'Braun', 'Rosa', 'B', 'easy', 'Rot und Gelb sind Grundfarben im Tuschkasten. Wenn du beide mit dem Pinsel verrührst, entsteht ein leuchtendes Orange wie bei einer Mandarine.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe entsteht, wenn du Rot und Gelb miteinander mischst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welchem weißen Streifenmuster dürfen Fußgänger sicher über die Straße gehen?', 'Auf dem Radweg', 'Auf dem Parkplatz', 'Auf dem Zebrastreifen', 'Auf dem Gehweg', 'C', 'easy', 'Der Zebrastreifen heißt so, weil seine weißen Streifen auf dem dunklen Asphalt aussehen wie das Fell eines Zebras. Autos müssen dort anhalten, wenn du hinübergehen möchtest.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welchem weißen Streifenmuster dürfen Fußgänger sicher über die Straße gehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier legt die Frühstückseier auf dem Bauernhof?', 'Die Ziege', 'Die Kuh', 'Die Katze', 'Die Henne', 'D', 'easy', 'Die weiblichen Hühner nennt man Hennen, und sie legen fast jeden Tag ein Ei. Aus einem Ei schlüpft aber nur dann ein Küken, wenn es vorher von der Henne ausgebrütet wurde.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier legt die Frühstückseier auf dem Bauernhof?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Beruf hilft kranken Hunden, Katzen und Kaninchen wieder gesund zu werden?', 'Tierarzt', 'Bäcker', 'Gärtner', 'Tischler', 'A', 'easy', 'Tierärztinnen und Tierärzte kennen sich mit ganz vielen verschiedenen Tieren aus. Sie untersuchen Pfoten, Ohren und Zähne und geben Medizin, wenn ein Tier Schmerzen hat.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Beruf hilft kranken Hunden, Katzen und Kaninchen wieder gesund zu werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Frucht ist außen gelb, hat eine weiche Schale und muss vor dem Essen geschält werden?', 'Die Kirsche', 'Die Banane', 'Die Traube', 'Die Pflaume', 'B', 'easy', 'Bananen wachsen in warmen Ländern an riesigen Pflanzen in großen Büscheln. Sie liefern schnelle Energie und sind deshalb ein super Snack für die Schulpause.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Frucht ist außen gelb, hat eine weiche Schale und muss vor dem Essen geschält werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Fahrzeug hat eine lange Drehleiter und ein blaues Blinklicht auf dem Dach?', 'Der Müllwagen', 'Der Reisebus', 'Der Löschwagen', 'Der Traktor', 'C', 'easy', 'Wenn es brennt oder jemand in Not ist, fährt die Feuerwehr mit Blaulicht und Martinshorn los. Über die lange Leiter können die Feuerwehrleute sogar Menschen aus hohen Häusern retten.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Fahrzeug hat eine lange Drehleiter und ein blaues Blinklicht auf dem Dach?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ziehen Kinder an, wenn es draußen kräftig regnet und tiefe Pfützen auf dem Weg sind?', 'Sandalen', 'Hausschuhe', 'Turnschuhe', 'Gummistiefel', 'D', 'easy', 'Gummistiefel sind komplett wasserdicht, weil Gummi keinen einzigen Tropfen durchlässt. So bleiben deine Socken und Füße selbst beim wildesten Pfützenspringen trocken.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ziehen Kinder an, wenn es draußen kräftig regnet und tiefe Pfützen auf dem Weg sind?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine Baby einer Kuh auf dem Bauernhof?', 'Kalb', 'Ferkel', 'Fohlen', 'Küken', 'A', 'easy', 'Ein neugeborenes Kalb ist schon ziemlich groß und schwer und trinkt am Anfang die Milch seiner Mutter. Später frisst es genau wie die großen Kühe am liebsten frisches Gras und Heu.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine Baby einer Kuh auf dem Bauernhof?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat ein reifer, roter Marienkäfer auf seinen Flügeldecken als kleine Punkte?', 'Gelb', 'Schwarz', 'Blau', 'Grün', 'B', 'easy', 'Der bekannteste Marienkäfer bei uns ist der Siebenpunkt-Marienkäfer mit sieben schwarzen Punkten. Übrigens zeigen die Punkte nicht sein Alter an, sondern zu welcher Art er gehört.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat ein reifer, roter Marienkäfer auf seinen Flügeldecken als kleine Punkte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit lenkst du ein Fahrrad nach links oder rechts?', 'Mit den Pedalen', 'Mit dem Sattel', 'Mit dem Lenker', 'Mit der Kette', 'C', 'easy', 'Der Lenker ist direkt mit dem Vorderrad verbunden. Am Lenker sitzen außerdem die Bremsgriffe und die Klingel, damit du rechtzeitig anhalten und warnen kannst.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit lenkst du ein Fahrrad nach links oder rechts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Jahreszeit ist bei uns die kälteste, in der oft Schnee fällt?', 'Frühling', 'Sommer', 'Herbst', 'Winter', 'D', 'easy', 'Im Winter steht die Sonne bei uns tief am Himmel und die Tage sind sehr kurz. Deshalb wird es draußen frostig kalt, und viele Bäume haben keine Blätter mehr.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Jahreszeit ist bei uns die kälteste, in der oft Schnee fällt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Beruf backt früh am Morgen frische Brötchen, Brot und Brezeln?', 'Bäcker', 'Maler', 'Pilot', 'Koch', 'A', 'easy', 'Bäckerinnen und Bäcker stehen oft schon mitten in der Nacht auf, wenn alle anderen noch schlafen. So duftet es morgens in der Bäckerei schon herrlich nach warmen Brötchen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Beruf backt früh am Morgen frische Brötchen, Brot und Brezeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat einen langen, buschigen roten Schwanz und schleicht nachts durch den Wald?', 'Der Dachs', 'Der Fuchs', 'Der Igel', 'Der Biber', 'B', 'easy', 'Der Rotfuchs hat ein feines Gehör und eine super Nase, mit der er sogar Mäuse unter dem Schnee riechen kann. In vielen Märchen gilt der Fuchs als besonders schlau.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat einen langen, buschigen roten Schwanz und schleicht nachts durch den Wald?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit schützt du deinen Kopf, wenn du mit dem Fahrrad oder Roller fährst?', 'Mit einer Mütze', 'Mit einem Hut', 'Mit einem Helm', 'Mit einer Kappe', 'C', 'easy', 'Ein Fahrradhelm hat innen eine feste Schaumschicht, die einen Sturz gut abfedert. Wichtig ist, dass der Helm gerade sitzt und der Gurt unterm Kinn richtig geschlossen ist.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit schützt du deinen Kopf, wenn du mit dem Fahrrad oder Roller fährst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches runde Gemüse macht beim Schneiden oft, dass deine Augen anfangen zu tränen?', 'Die Gurke', 'Die Erbse', 'Die Bohne', 'Die Zwiebel', 'D', 'easy', 'Wenn man eine Zwiebel aufschneidet, steigt ein unsichtbarer, scharfer Stoff in die Luft. Deine Augen bilden sofort Tränen, um diesen Stoff schnell wieder wegzuspülen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches runde Gemüse macht beim Schneiden oft, dass deine Augen anfangen zu tränen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Finger hast du an beiden Händen zusammen?', '10 Finger', '8 Finger', '12 Finger', '5 Finger', 'A', 'easy', 'An jeder Hand hast du fünf Finger: Daumen, Zeigefinger, Mittelfinger, Ringfinger und kleiner Finger. Fünf plus fünf ergibt genau zehn!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Finger hast du an beiden Händen zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große Tier lebt im Wasser, hat ein riesiges Maul und liebt Schlammbäder?', 'Die Giraffe', 'Das Nilpferd', 'Das Zebra', 'Der Gepard', 'B', 'easy', 'Nilpferde heißen auch Flusspferde und verbringen den heißen Tag am liebsten im kühlen Fluss. Erst am Abend gehen sie an Land, um riesige Mengen Gras zu fressen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große Tier lebt im Wasser, hat ein riesiges Maul und liebt Schlammbäder?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine, fröhliche gelbe Bär aus dem Hundertmorgenwald liebt Honig über alles?', 'Paddington', 'Balu', 'Pu der Bär', 'Bruno', 'C', 'easy', 'Pu der Bär erlebt zusammen mit seinen Freunden Ferkel, Tigger und I-Aah viele gemütliche Abenteuer. Wenn sein Bauch knurrt, sucht er am liebsten sofort nach einem Honigtopf.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine, fröhliche gelbe Bär aus dem Hundertmorgenwald liebt Honig über alles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was musst du tun, bevor du bei einer grünen Fußgängerampel losläufst?', 'Laut in die Hände klatschen', 'So schnell wie möglich rennen', 'Die Augen kurz schließen', 'Trotzdem nach Autos schauen', 'D', 'easy', 'Auch wenn die Ampel Grün zeigt, könnte ein Auto abbiegen oder dich übersehen. Ein kurzer Blick nach links und rechts macht deinen Schulweg viel sicherer.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was musst du tun, bevor du bei einer grünen Fußgängerampel losläufst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welchem süßen Stoff machen Bienen in ihrem Stock die wabenförmigen Vorräte?', 'Blütennektar', 'Regenwasser', 'Baumrinde', 'Gartenerde', 'A', 'easy', 'Bienen saugen den süßen Nektar aus vielen bunten Blüten und bringen ihn in den Bienenstock. Dort trocknen sie ihn mit ihren Flügeln, bis goldener Honig entsteht.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welchem süßen Stoff machen Bienen in ihrem Stock die wabenförmigen Vorräte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das lustige Geräusch, das eine Katze macht, wenn sie gestreichelt wird und glücklich ist?', 'Bellen', 'Schnurren', 'Quaken', 'Wiehern', 'B', 'easy', 'Beim Schnurren vibriert der ganze kleine Körper der Katze ganz sanft. Katzen schnurren nicht nur, wenn sie sich wohlfühlen, sondern manchmal auch, um sich selbst zu beruhigen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das lustige Geräusch, das eine Katze macht, wenn sie gestreichelt wird und glücklich ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Form hat ein normales rundes Fahrrad-Rad?', 'Dreieck', 'Quadrat', 'Kreis', 'Stern', 'C', 'easy', 'Ein Kreis hat keine einzige Ecke und rollt deshalb ganz sanft und gleichmäßig über die Straße. Mit eckigen Rädern würde jede Fahrt fürchterlich holpern!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Form hat ein normales rundes Fahrrad-Rad?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Tag kommt in der Woche direkt nach dem Freitag?', 'Montag', 'Mittwoch', 'Sonntag', 'Samstag', 'D', 'easy', 'Nach dem Freitag beginnt endlich das Wochenende mit dem Samstag und dem Sonntag. Viele Kinder mögen den Samstag besonders, weil man ausschlafen und spielen kann.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Tag kommt in der Woche direkt nach dem Freitag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Tier webt hauchdünne, klebrige Netze zwischen Ästen?', 'Die Spinne', 'Die Ameise', 'Die Wespe', 'Die Raupe', 'A', 'easy', 'Spinnen produzieren in ihrem Hinterleib superfeine, aber extrem reißfeste Seidenfäden. Mit ihren Netzen fangen sie Mücken und Fliegen und helfen uns so im Sommer.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Tier webt hauchdünne, klebrige Netze zwischen Ästen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche leckere Frucht wächst an einem hohen Baum und fällt im Herbst oft ins Gras?', 'Die Erdbeere', 'Der Apfel', 'Die Melone', 'Die Ananas', 'B', 'easy', 'Äpfel gibt es in Rot, Gelb und Grün, und sie schmecken mal süß und mal knackig sauer. Aus Äpfeln kann man auch Apfelmus, Apfelsaft und leckeren Apfelkuchen machen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche leckere Frucht wächst an einem hohen Baum und fällt im Herbst oft ins Gras?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große Fahrzeug fährt auf dem Wasser und bringt Menschen oder Container über das Meer?', 'Der Zug', 'Der Bus', 'Das Schiff', 'Der Kran', 'C', 'easy', 'Es gibt kleine Segelboote, riesige Kreuzfahrtschiffe und gigantische Frachtschiffe. Der Chef an Bord eines Schiffes heißt Kapitänin oder Kapitän.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große Fahrzeug fährt auf dem Wasser und bringt Menschen oder Container über das Meer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit kannst du im Winter auf einem verschneiten Hügel besonders schnell hinuntersausen?', 'Mit dem Roller', 'Mit dem Fahrrad', 'Mit dem Skateboard', 'Mit dem Schlitten', 'D', 'easy', 'Ein Schlitten hat zwei glatte Kufen, die wunderbar über festen Schnee gleiten. Zum Bremsen drückt man einfach beide Fersen fest in den Schnee.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit kannst du im Winter auf einem verschneiten Hügel besonders schnell hinuntersausen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine Baby eines Schweins auf dem Bauernhof?', 'Ferkel', 'Lamm', 'Kitz', 'Kalb', 'A', 'easy', 'Ferkel sind super neugierig und spielen gerne miteinander im Stroh. Schweine wälzen sich übrigens im Schlamm, weil sie nicht schwitzen können und sich so abkühlen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine Baby eines Schweins auf dem Bauernhof?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Musikinstrument hat schwarze und weiße Tasten zum Drücken?', 'Die Flöte', 'Das Klavier', 'Die Trommel', 'Die Geige', 'B', 'easy', 'Ein großes Klavier hat insgesamt 88 Tasten – 52 weiße und 36 schwarze. Links klingen die Töne ganz tief und brummig, rechts dagegen ganz hell und hoch.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Musikinstrument hat schwarze und weiße Tasten zum Drücken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was brauchst du morgens und abends zusammen mit der Zahnbürste für saubere Zähne?', 'Seife', 'Creme', 'Zahnpasta', 'Shampoo', 'C', 'easy', 'Zahnpasta entfernt Essensreste und klebrige Bakterien von deinen Zähnen. Das Fluorid darin macht den harten Zahnschmelz extra stark gegen Karies.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was brauchst du morgens und abends zusammen mit der Zahnbürste für saubere Zähne?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher große Vogel schwimmt elegant auf Seen und hat einen sehr langen weißen Hals?', 'Der Spatz', 'Die Amsel', 'Die Taube', 'Der Schwan', 'D', 'easy', 'Mit seinem langen Hals kann der Schwan tief ins Wasser tauchen und Wasserpflanzen vom Boden zupfen. Übrigens sind junge Schwäne am Anfang noch gar nicht weiß, sondern grau.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher große Vogel schwimmt elegant auf Seen und hat einen sehr langen weißen Hals?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher lustige rote Hund aus der Serie „PAW Patrol“ fährt das Feuerwehrauto?', 'Marshall', 'Chase', 'Rubble', 'Rocky', 'A', 'easy', 'Marshall ist ein Dalmatiner-Welpe, der manchmal etwas tollpatschig ist, aber im Einsatz immer mutig mit seiner Feuerwehrleiter hilft.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher lustige rote Hund aus der Serie „PAW Patrol“ fährt das Feuerwehrauto?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat das Licht einer Ampel, wenn Autos anhalten müssen?', 'Grün', 'Rot', 'Blau', 'Weiß', 'B', 'easy', 'Rot bedeutet überall im Straßenverkehr „Stopp!“. Das gilt für Autos genauso wie für Fahrräder und Fußgänger.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat das Licht einer Ampel, wenn Autos anhalten müssen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wo wächst die leckere Erdbeere im Garten?', 'Hoch oben im Baum', 'Tief unter der Erde', 'Nah am Boden am Strauch', 'Im flachen Gartenteich', 'C', 'easy', 'Erdbeeren wachsen an kleinen grünen Pflanzen ganz dicht über der Erde. Deshalb legen Gärtner oft Stroh darunter, damit die Früchte sauber bleiben.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wo wächst die leckere Erdbeere im Garten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier kann über weite Strecken hüpfen und hat ganz besonders lange Ohren?', 'Der Maulwurf', 'Der Biber', 'Der Igel', 'Der Hase', 'D', 'easy', 'Mit seinen langen Ohren hört der Feldhase selbst das leiseste Rascheln im Gras. Und dank seiner kräftigen Hinterbeine kann er blitzschnell Haken schlagen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier kann über weite Strecken hüpfen und hat ganz besonders lange Ohren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die Zahl, die genau zwischen 7 und 9 liegt?', 'Die 8', 'Die 6', 'Die 10', 'Die 5', 'A', 'easy', 'Wenn du der Reihe nach zählst – 6, 7, 8, 9, 10 – steht die 8 genau in der Mitte zwischen 7 und 9.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die Zahl, die genau zwischen 7 und 9 liegt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Körperteile brauchst du, um ein schönes Lied im Radio zu hören?', 'Die Augen', 'Die Ohren', 'Die Nase', 'Die Knie', 'B', 'easy', 'Deine Ohren fangen die unsichtbaren Schallwellen aus der Luft auf und leiten sie ins Innere weiter. Dein Gehirn erkennt dann sofort, welche Melodie gerade spielt.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Körperteile brauchst du, um ein schönes Lied im Radio zu hören?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Tier kriecht sehr langsam und hinterlässt eine glitzernde Spur?', 'Die Ameise', 'Der Käfer', 'Die Schnecke', 'Die Biene', 'C', 'easy', 'Der feuchte Schleim hilft der Schnecke, ganz sanft über spitze Steine und raue Blätter zu gleiten, ohne sich ihren weichen Bauch zu verletzen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Tier kriecht sehr langsam und hinterlässt eine glitzernde Spur?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Jahreszeit bringt bunte fallende Blätter und oft viel Wind zum Drachensteigen?', 'Frühling', 'Sommer', 'Winter', 'Herbst', 'D', 'easy', 'Im Herbst verfärben sich die Blätter gelb, orange und rot, und viele Kastanien und Eicheln fallen auf den Boden. Der frische Herbstwind ist perfekt für bunte Flugdrachen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Jahreszeit bringt bunte fallende Blätter und oft viel Wind zum Drachensteigen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit öffnest du eine verschlossene Haustür?', 'Mit einem Schlüssel', 'Mit einem Löffel', 'Mit einem Stift', 'Mit einem Stein', 'A', 'easy', 'Jeder Schlüssel hat ganz eigene kleine Zacken, die genau zu den Stiften im Schloss passen. Deshalb passt dein Haustürschlüssel auch nicht beim Nachbarn.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit öffnest du eine verschlossene Haustür?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große gelbe Fahrzeug gräbt auf einer Baustelle mit einer Schaufel tiefe Löcher?', 'Der Bus', 'Der Bagger', 'Der Zug', 'Das Taxi', 'B', 'easy', 'Mit seinem starken beweglichen Arm hebt ein Bagger riesige Mengen Erde und Steine auf einmal weg. Das spart den Bauarbeitern jede Menge schwere Schaufelarbeit.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große gelbe Fahrzeug gräbt auf einer Baustelle mit einer Schaufel tiefe Löcher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was scheint tagsüber hell am Himmel und wärmt unsere Erde?', 'Der Mond', 'Die Wolke', 'Die Sonne', 'Der Blitz', 'C', 'easy', 'Ohne das Licht und die Wärme der Sonne wäre es auf der Erde stockdunkel und eisig kalt. Pflanzen, Tiere und Menschen brauchen die Sonne zum Leben.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was scheint tagsüber hell am Himmel und wärmt unsere Erde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große, graue Tier im Zoo trägt ein spitzes Horn vorn auf der Nase?', 'Der Tiger', 'Das Zebra', 'Der Löwe', 'Das Nashorn', 'D', 'easy', 'Nashörner sind riesige, schwere Pflanzenfresser aus Afrika und Asien. Obwohl sie so dick und schwer wirken, können sie im Sprint ziemlich schnell rennen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große, graue Tier im Zoo trägt ein spitzes Horn vorn auf der Nase?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was trinkst du am besten, wenn du nach dem Toben richtig großen Durst hast?', 'Klares Wasser', 'Süße Sahne', 'Heißes Öl', 'Salziges Meerwasser', 'A', 'easy', 'Wasser ist der beste Durstlöscher für deinen Körper und enthält keinen Zucker. Beim Spielen und Schwitzen verlierst du viel Flüssigkeit, die Wasser sofort wieder auffüllt.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was trinkst du am besten, wenn du nach dem Toben richtig großen Durst hast?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches grüne Tier sitzt gern am Teich und ruft laut „Quak, quak“?', 'Die Ente', 'Der Frosch', 'Der Fisch', 'Der Schwan', 'B', 'easy', 'Frösche haben kräftige Hinterbeine zum Springen und Schwimmhäute zwischen den Zehen. Im Frühling geben die Froschmännchen am Teich richtige kleine Quak-Konzerte.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches grüne Tier sitzt gern am Teich und ruft laut „Quak, quak“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches runde Spielgerät schießt man beim Fußball ins gegnerische Tor?', 'Den Puck', 'Den Ring', 'Den Ball', 'Den Würfel', 'C', 'easy', 'Ein Fußball ist innen mit Luft gefüllt und springt deshalb gut über den Rasen. Alle Spieler außer dem Torwart spielen ihn mit den Füßen oder dem Kopf.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches runde Spielgerät schießt man beim Fußball ins gegnerische Tor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Beruf bringt jeden Tag Briefe und Pakete bis an deine Haustür?', 'Polizist', 'Lehrer', 'Gärtner', 'Postbote', 'D', 'easy', 'Postbotinnen und Postboten sortieren morgens alle Briefe nach Straßen und Hausnummern. Danach sind sie bei Sonne, Regen und Schnee zu Fuß, mit dem Fahrrad oder dem Auto unterwegs.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Beruf bringt jeden Tag Briefe und Pakete bis an deine Haustür?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe entsteht, wenn du Rot und Weiß miteinander mischst?', 'Rosa', 'Grün', 'Braun', 'Gelb', 'A', 'easy', 'Weiß macht jede kräftige Farbe ein Stück heller. Aus dunklem Rot und hellem Weiß entsteht deshalb ein schönes, zartes Rosa.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe entsteht, wenn du Rot und Weiß miteinander mischst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Beine hat ein Hund oder eine Katze?', '2 Beine', '4 Beine', '6 Beine', '8 Beine', 'B', 'easy', 'Hunde und Katzen laufen auf allen vier Pfoten und können dadurch sehr schnell rennen und springen. Weiche Ballen unter ihren Pfoten federn jeden Schritt ab.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Beine hat ein Hund oder eine Katze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches weiße, kalte Wetter fällt im Winter in Millionen kleinen Flocken vom Himmel?', 'Regen', 'Nebel', 'Schnee', 'Hagel', 'C', 'easy', 'Schneeflocken entstehen hoch oben in eiskalten Wolken aus winzigen Eiskristallen. Wenn du eine Flocke unter der Lupe anschaust, siehst du, dass fast jede ein sechsstrahliger Stern ist.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches weiße, kalte Wetter fällt im Winter in Millionen kleinen Flocken vom Himmel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Figur trägt im bekannten Märchen einen gläsernen Schuh zum königlichen Ball?', 'Rotkäppchen', 'Rapunzel', 'Schneewittchen', 'Aschenputtel', 'D', 'easy', 'Aschenputtel muss bei ihrer strengen Stiefmutter hart arbeiten, doch mit Hilfe von Tauben oder einer guten Fee bekommt sie ein wunderschönes Ballkleid und besondere Schuhe.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Figur trägt im bekannten Märchen einen gläsernen Schuh zum königlichen Ball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat einen langen Rüssel, mit dem es Wasser aufsaugen und sich abduschen kann?', 'Der Elefant', 'Das Kamel', 'Der Bär', 'Der Affe', 'A', 'easy', 'Der Rüssel eines Elefanten ist Nase und Oberlippe zugleich und besteht aus tausenden Muskeln. Damit kann der Elefant schwere Baumstämme heben, aber auch einen einzelnen Grashalm greifen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat einen langen Rüssel, mit dem es Wasser aufsaugen und sich abduschen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was benutzt du im Kunstunterricht, um ein Blatt Papier genau in zwei Teile zu trennen?', 'Den Kleber', 'Die Schere', 'Den Pinsel', 'Den Radierer', 'B', 'easy', 'Eine Schere hat zwei scharfe Metallklingen, die beim Zusammendrücken eng aneinander vorbeigleiten. Für Kinder gibt es Bastelscheren mit abgerundeter Spitze, damit man sich nicht piekst.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was benutzt du im Kunstunterricht, um ein Blatt Papier genau in zwei Teile zu trennen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleine, rote Sommerfrucht hat innen genau einen einzigen harten Kern?', 'Die Banane', 'Die Traube', 'Die Kirsche', 'Die Birne', 'C', 'easy', 'Kirschen gehören zum Steinobst, genau wie Pflaumen und Pfirsiche. Im Sommer machen Kinder aus zwei zusammenhängenden Kirschen gerne lustige Ohrringe.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleine, rote Sommerfrucht hat innen genau einen einzigen harten Kern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Fahrzeug fliegt mit großen Flügeln hoch über den Wolken in andere Länder?', 'Der Schnellzug', 'Das Segelboot', 'Der Reisebus', 'Das Flugzeug', 'D', 'easy', 'Flugzeuge starten auf einer langen Startbahn am Flughafen und steigen rund zehn Kilometer hoch in den Himmel. Von oben sehen Häuser, Straßen und Wälder aus wie winziges Spielzeug.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Fahrzeug fliegt mit großen Flügeln hoch über den Wolken in andere Länder?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier lebt im Wald, trägt ein großes Geweih auf dem Kopf und heißt im Märchen Bambi?', 'Der Hirsch', 'Der Wolf', 'Der Dachs', 'Der Fuchs', 'A', 'easy', 'Nur die männlichen Hirsche tragen ein großes Geweih aus Knochen. Jedes Jahr im Frühjahr werfen sie ihr altes Geweih ab, und bis zum Sommer wächst ein noch größeres nach.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier lebt im Wald, trägt ein großes Geweih auf dem Kopf und heißt im Märchen Bambi?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit kannst du im Dunkeln einen hellen Lichtstrahl an die Wand oder auf den Weg werfen?', 'Mit einer Kerze', 'Mit einer Lampe', 'Mit einem Spiegel', 'Mit einer Brille', 'B', 'easy', 'Eine Taschenlampe hat innen kleine Batterien und eine helle LED-Leuchte. Bei einer Nachtwanderung oder beim Lesen unter der Bettdecke ist sie ein super Begleiter.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit kannst du im Dunkeln einen hellen Lichtstrahl an die Wand oder auf den Weg werfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat ein reifes, saftiges Salatblatt im Garten?', 'Rot', 'Blau', 'Grün', 'Gelb', 'C', 'easy', 'Pflanzenblätter sind durch einen besonderen Naturfarbstoff namens Chlorophyll so schön grün. Mit seiner Hilfe fangen die Blätter das Sonnenlicht ein, um zu wachsen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat ein reifes, saftiges Salatblatt im Garten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier schwimmt im Meer, ist grau, super klug und springt gern aus den Wellen?', 'Der Hai', 'Der Krebs', 'Der Aal', 'Der Delfin', 'D', 'easy', 'Delfine leben in fröhlichen Gruppen zusammen und unterhalten sich mit Klick- und Pfeiftönen. Sie spielen gern in den Wellen, die große Schiffe hinter sich herziehen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier schwimmt im Meer, ist grau, super klug und springt gern aus den Wellen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Ecken hat ein ganz normales Dreieck?', '3 Ecken', '4 Ecken', '5 Ecken', '6 Ecken', 'A', 'easy', 'Der Name verrät es schon: Ein Dreieck hat immer drei Ecken und drei gerade Seiten. Viele Verkehrsschilder, die dich vor Gefahren warnen, haben die Form eines Dreiecks.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Ecken hat ein ganz normales Dreieck?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine, bunte Vogel lebt bei uns im Garten und hat eine knallrote Brust?', 'Die Amsel', 'Das Rotkehlchen', 'Die Elster', 'Der Spatz', 'B', 'easy', 'Das Rotkehlchen ist überhaupt nicht scheu und hüpft oft neugierig in der Nähe herum, wenn im Garten gegraben wird. Dort sucht es nach kleinen Würmern und Insekten.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine, bunte Vogel lebt bei uns im Garten und hat eine knallrote Brust?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was musst du tun, wenn du eine kleine Blume auf der Fensterbank lange frisch halten willst?', 'Sie in den Schrank stellen', 'Sie mit Seife abwaschen', 'Sie regelmäßig gießen', 'Sie im Kühlschrank lagern', 'C', 'easy', 'Pflanzen trinken Wasser über ihre Wurzeln in der Erde und brauchen außerdem viel helles Sonnenlicht. Wenn die Erde ganz trocken ist, lässt die Blume traurig die Blätter hängen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was musst du tun, wenn du eine kleine Blume auf der Fensterbank lange frisch halten willst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das fröhliche Fest im Frühling, bei dem Kinder bunte Eier im Garten suchen?', 'Weihnachten', 'Silvester', 'Fasching', 'Ostern', 'D', 'easy', 'Zu Ostern bemalen viele Familien Eier mit bunten Farben und verstecken kleine Nester im Gras. Der Osterhase ist das bekannteste Symbol für dieses Frühlingsfest.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das fröhliche Fest im Frühling, bei dem Kinder bunte Eier im Garten suchen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Beruf hilft Menschen im Straßenverkehr und sorgt dafür, dass alle sicher sind?', 'Polizist', 'Tischler', 'Friseur', 'Bäcker', 'A', 'easy', 'Polizistinnen und Polizisten helfen bei Unfällen, regeln den Verkehr und fangen Diebe. Wenn du dringend die Polizei brauchst, lautet die Notrufnummer in Deutschland 110.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Beruf hilft Menschen im Straßenverkehr und sorgt dafür, dass alle sicher sind?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche runde, weiße Kugel bauen Kinder im Winter aus frischem Schnee zusammen?', 'Sandburg', 'Schneemann', 'Vogelhaus', 'Baumhaus', 'B', 'easy', 'Für einen Schneemann rollt man drei unterschiedlich große Schneekugeln und setzt sie übereinander. Mit einer Möhre als Nase, Steinen als Augen und einem Schal sieht er richtig lustig aus.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche runde, weiße Kugel bauen Kinder im Winter aus frischem Schnee zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Tier macht ein lautes Summen und kann stechen, wenn man es ärgert?', 'Der Käfer', 'Die Ameise', 'Die Wespe', 'Die Fliege', 'C', 'easy', 'Wespen lieben im Spätsommer süßen Kuchen und Limonade. Wenn eine Wespe um dich herumfliegt, bleibst du am besten ganz ruhig sitzen und pustest sie nicht an, denn das macht sie wütend.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Tier macht ein lautes Summen und kann stechen, wenn man es ärgert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ziehst du dir im Sommer an, wenn die Sonne sehr hell vom Himmel blendet?', 'Einen Schal', 'Handschuhe', 'Eine Regenjacke', 'Eine Sonnenbrille', 'D', 'easy', 'Eine gute Sonnenbrille hat getönte Gläser mit UV-Schutz. Sie schützt deine empfindlichen Augen vor den starken Sonnenstrahlen, genau wie Sonnencreme deine Haut schützt.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ziehst du dir im Sommer an, wenn die Sonne sehr hell vom Himmel blendet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl kommt heraus, wenn du 5 plus 5 zusammenzählst?', '10', '8', '12', '15', 'A', 'easy', 'Das kannst du ganz einfach mit deinen beiden Händen überprüfen: fünf Finger links plus fünf Finger rechts ergeben zusammen genau zehn!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl kommt heraus, wenn du 5 plus 5 zusammenzählst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier lebt im hohen Norden im Schnee und hat ein dickes, weißes Fell?', 'Der Braunbär', 'Der Eisbär', 'Der Pandabär', 'Der Schwarzbär', 'B', 'easy', 'Der Eisbär lebt in der eiskalten Arktis rund um den Nordpol. Er ist ein hervorragender Schwimmer und trägt unter seinem dicken Fell eine warme Fettschicht.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier lebt im hohen Norden im Schnee und hat ein dickes, weißes Fell?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Beruf schneidet und frisiert den Menschen die Haare?', 'Schneider', 'Schuster', 'Friseur', 'Maler', 'C', 'easy', 'Friseurinnen und Friseure arbeiten mit besonders scharfen Scheren, Kämmen und Föhns. Weil Haare im Monat ungefähr einen Zentimeter wachsen, gehen wir alle paar Wochen wieder hin.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Beruf schneidet und frisiert den Menschen die Haare?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches runde, gelbe Obst schmeckt besonders sauer und liefert viel Vitamin C?', 'Die Birne', 'Die Banane', 'Der Pfirsich', 'Die Zitrone', 'D', 'easy', 'Zitronen wachsen an kleinen Bäumen in sonnigen Ländern wie Italien und Spanien. Pur sind sie so sauer, dass man sofort das Gesicht verzieht, aber mit Wasser und etwas Honig ergeben sie tolle Limonade.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches runde, gelbe Obst schmeckt besonders sauer und liefert viel Vitamin C?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wo wohnen in Deutschland die meisten wilden Fische?', 'In Flüssen und Seen', 'In hohen Bäumen', 'In trockenen Wüsten', 'In kalten Höhlen', 'A', 'easy', 'Fische können nur unter Wasser leben, weil sie durch ihre Kiemen Sauerstoff aus dem Wasser atmen. Bei uns schwimmen zum Beispiel Karpfen, Forellen und Hechte in Flüssen, Bächen und Seen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wo wohnen in Deutschland die meisten wilden Fische?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große Fahrzeug sammelt jede Woche die vollen Mülltonnen vor den Häusern ein?', 'Der Kranwagen', 'Der Müllwagen', 'Der Traktor', 'Der Bagger', 'B', 'easy', 'Hinten am Müllwagen hebt ein starker Greifarm die Tonnen hoch und kippt den Abfall hinein. Innen drückt eine große Presse den Müll zusammen, damit ganz viel hineinpasst.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große Fahrzeug sammelt jede Woche die vollen Mülltonnen vor den Häusern ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe entsteht, wenn du Rot und Blau im Tuschkasten mischst?', 'Grün', 'Orange', 'Lila', 'Gelb', 'C', 'easy', 'Wenn du viel Rot und wenig Blau nimmst, wird das Lila eher rötlich wie eine Pflaume. Nimmst du mehr Blau, wird es ein dunkles Violett wie bei einer Aubergine.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe entsteht, wenn du Rot und Blau im Tuschkasten mischst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat einen langen, gestreiften Schwanz und eine dunkle Maske im Gesicht?', 'Das Eichhörnchen', 'Der Maulwurf', 'Der Feldhase', 'Der Waschbär', 'D', 'easy', 'Waschbären sind super geschickt mit ihren kleinen Vorderpfoten und können sogar Klinken oder Mülleimer öffnen. Ihren Namen haben sie, weil sie ihr Futter im Wasser genau abtasten.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat einen langen, gestreiften Schwanz und eine dunkle Maske im Gesicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was brauchst du, um auf einer Eisbahn über das glatte Eis zu flitzen?', 'Schlittschuhe', 'Gummistiefel', 'Wanderschuhe', 'Hausschuhe', 'A', 'easy', 'Unter Schlittschuhen sitzen schmale Kufen aus glänzendem Metall. Durch das Gleiten auf den Kufen schmilzt eine winzige Wasserschicht unter dem Schuh, sodass du sanft übers Eis saust.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was brauchst du, um auf einer Eisbahn über das glatte Eis zu flitzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Geschichte erzählt von einem kleinen Holzjungen, der ein echtes Kind werden möchte?', 'Peter Pan', 'Pinocchio', 'Däumeling', 'Rumpelstilzchen', 'B', 'easy', 'Der alte Holzschnitzer Geppetto schnitzt Pinocchio aus einem Stück Holz. Immer wenn Pinocchio flunkert, wächst seine kleine Holznase sofort ein ganzes Stück länger.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Geschichte erzählt von einem kleinen Holzjungen, der ein echtes Kind werden möchte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Licht flackert auf einer Geburtstagstorte und wird beim Wünschen ausgepustet?', 'Die Lampe', 'Die Fackel', 'Die Kerze', 'Die Laterne', 'C', 'easy', 'Auf einer Geburtstagstorte steckt für jedes Lebensjahr eine Kerze. Wenn du alle Kerzen in einem einzigen Atemzug auspustest, darfst du dir heimlich etwas Schönes wünschen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Licht flackert auf einer Geburtstagstorte und wird beim Wünschen ausgepustet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier im Meer hat zwei große Scheren und läuft oft lustig seitwärts über den Sand?', 'Der Seestern', 'Die Qualle', 'Der Tintenfisch', 'Die Krabbe', 'D', 'easy', 'Krabben haben zehn Beine, wobei das vorderste Paar zu starken Greifscheren geworden ist. Wegen der Form ihrer Beingelenke können die meisten Krabben viel schneller seitwärts als vorwärts laufen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier im Meer hat zwei große Scheren und läuft oft lustig seitwärts über den Sand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben Zebras eigentlich ihre auffälligen schwarz-weißen Streifen im Fell?', 'Sie verwirren Raubtiere und Bremsen', 'Sie halten die Sonne komplett fern', 'Sie helfen beim Schwimmen im Fluss', 'Sie leuchten in der Nacht im Gras', 'A', 'medium', 'Wenn eine ganze Zebraherde losrennt, verschwimmen die vielen Streifen für Löwen zu einem wilden Muster. Außerdem mögen stechende Fliegen und Bremsen das Streifenmuster nicht und landen viel seltener darauf.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben Zebras eigentlich ihre auffälligen schwarz-weißen Streifen im Fell?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Telefonnummer wählst du in ganz Europa, wenn es brennt oder jemand schwer verletzt ist?', 'Die 110', 'Die 112', 'Die 115', 'Die 118', 'B', 'medium', 'Die 112 ist die kostenlose Notrufnummer für Feuerwehr und Rettungsdienst in ganz Europa. Ein toller Merksatz: 1 + 1 = 2, die Feuerwehr kommt schnell herbei!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Telefonnummer wählst du in ganz Europa, wenn es brennt oder jemand schwer verletzt ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die Zeit, in der manche Tiere wie der Igel den ganzen Winter tief schlafen?', 'Winterpause', 'Wintertraum', 'Winterschlaf', 'Winterreise', 'C', 'medium', 'Im Herbst fressen sich Igel ein dickes Fettpolster an und bauen sich ein warmes Nest aus Laub. Während des Winterschlafs schlägt ihr Herz ganz langsam, damit sie bis zum Frühling kaum Energie verbrauchen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die Zeit, in der manche Tiere wie der Igel den ganzen Winter tief schlafen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woraus wird eigentlich echte Butter gemacht, die wir morgens aufs Brot streichen?', 'Aus gelbem Mais', 'Aus frischem Öl', 'Aus gemahlenem Mehl', 'Aus geschlagener Sahne', 'D', 'medium', 'Wenn man fette Milch-Sahne ganz lange schüttelt oder rührt, klumpen die winzigen Fettkügelchen zusammen. Daraus entsteht feste, gelbe Butter und flüssige Buttermilch.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woraus wird eigentlich echte Butter gemacht, die wir morgens aufs Brot streichen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier kann seinen eigenen Schwanz abwerfen, wenn ein Feind es daran packt?', 'Die Eidechse', 'Die Schildkröte', 'Der Frosch', 'Die Schlange', 'A', 'medium', 'Der abgeworfene Schwanz zappelt noch eine Weile weiter und lenkt Vögel oder Katzen ab, sodass die Eidechse schnell flüchten kann. Nach einigen Wochen wächst ihr sogar ein neuer Schwanz nach!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier kann seinen eigenen Schwanz abwerfen, wenn ein Feind es daran packt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Monate hat ein ganzes Jahr von Januar bis Dezember?', '10 Monate', '12 Monate', '14 Monate', '8 Monate', 'B', 'medium', 'Ein Jahr beginnt mit dem kalten Januar und endet mit dem Dezember. Alle zwölf Monate zusammen ergeben genau 365 Tage (in einem Schaltjahr sogar 366 Tage).'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Monate hat ein ganzes Jahr von Januar bis Dezember?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat das Innere einer reifen Wassermelone meistens?', 'Gelb', 'Weiß', 'Rot', 'Blau', 'C', 'medium', 'Außen hat die Wassermelone eine dicke grüne Schale, innen ist sie knallrot und super saftig. Sie besteht zu mehr als neunzig Prozent aus Wasser und erfrischt im Sommer prima.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat das Innere einer reifen Wassermelone meistens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große Fahrzeug mit langen Rotorblättern oben kann ganz gerade nach oben starten?', 'Das Flugzeug', 'Der Heißluftballon', 'Das Luftschiff', 'Der Hubschrauber', 'D', 'medium', 'Weil ein Hubschrauber keine lange Startbahn braucht, kann er sogar auf Hausdächern von Krankenhäusern oder mitten auf einer kleinen Wiese landen. Deshalb ist er für Rettungseinsätze so wichtig.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große Fahrzeug mit langen Rotorblättern oben kann ganz gerade nach oben starten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat ein Kamel in der heißen Wüste einen oder zwei große Höcker auf dem Rücken?', 'Darin speichert es wichtiges Fett', 'Darin schwappt kaltes Trinkwasser', 'Darin versteckt es seine Jungen', 'Darin sammelt es feinen Sand', 'A', 'medium', 'Viele denken, im Kamelhöcker sei Wasser – aber in Wahrheit ist es Fett als Energievorrat für lange Wüstenwanderungen. Wenn ein Kamel lange nichts gefressen hat, wird sein Höcker sogar schlaff.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat ein Kamel in der heißen Wüste einen oder zwei große Höcker auf dem Rücken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert mit einer Pfütze auf dem Schulhof, wenn nach dem Regen die warme Sonne scheint?', 'Sie gefriert zu Eis', 'Sie verdunstet in die Luft', 'Sie wird zu dickem Sand', 'Sie bleibt für immer da', 'B', 'medium', 'Durch die Sonnenwärme verwandelt sich das flüssige Wasser in unsichtbaren Wasserdampf und steigt nach oben. Hoch am Himmel bilden sich aus diesem Dampf später wieder neue Wolken.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert mit einer Pfütze auf dem Schulhof, wenn nach dem Regen die warme Sonne scheint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher mutige Junge aus dem berühmten Kinderbuch wächst im indischen Dschungel bei Wölfen auf?', 'Tarzan', 'Peter Pan', 'Mogli', 'Aladdin', 'C', 'medium', 'Im „Dschungelbuch“ erlebt Mogli spannende Abenteuer zusammen mit dem gemütlichen Bären Balu und dem klugen schwarzen Panther Baghira. Nur vor dem gefährlichen Tiger Shir Khan muss er sich in Acht nehmen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher mutige Junge aus dem berühmten Kinderbuch wächst im indischen Dschungel bei Wölfen auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Minuten dauert eine ganze Stunde auf der Uhr?', '30 Minuten', '50 Minuten', '100 Minuten', '60 Minuten', 'D', 'medium', 'In einer Stunde wandert der lange Minutenzeiger einmal komplett um das ganze Zifferblatt herum. Eine halbe Stunde sind 30 Minuten, und eine Viertelstunde hat 15 Minuten.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Minuten dauert eine ganze Stunde auf der Uhr?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier baut aus tausenden kleinen Tannennadeln riesige Hügel im Wald?', 'Die Waldameise', 'Der Maulwurf', 'Der Regenwurm', 'Die Feldmaus', 'A', 'medium', 'Ein großer Ameisenhügel ist nur die Spitze einer ganzen Stadt – tief unter der Erde gibt es noch viel mehr Gänge und Kammern. Waldameisen sind extrem stark und tragen Dinge, die viel schwerer sind als sie selbst.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier baut aus tausenden kleinen Tannennadeln riesige Hügel im Wald?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woraus besteht ein echter Schneeball, wenn du ihn mit in die warme Wohnung nimmst?', 'Aus weißem Schaum', 'Aus normalem Wasser', 'Aus feinem Salz', 'Aus weicher Watte', 'B', 'medium', 'Schnee ist nichts anderes als gefrorenes Wasser mit ganz viel Luft dazwischen. Im warmen Zimmer schmilzt dein Schneeball schnell zu einer kleinen Wasserpfütze.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woraus besteht ein echter Schneeball, wenn du ihn mit in die warme Wohnung nimmst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher große Laufvogel hat die größten Augen aller Landtiere?', 'Die Eule', 'Der Adler', 'Der Strauß', 'Der Storch', 'C', 'medium', 'Ein einziges Auge eines Afrikanischen Straußes ist ungefähr so groß wie eine Billardkugel und sogar größer als sein eigenes Gehirn! Damit erkennt er Feinde in der Steppe schon aus weiter Ferne.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher große Laufvogel hat die größten Augen aller Landtiere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die Hauptzutat, aus der leckere Pommes frites und Kartoffelchips gemacht werden?', 'Aus Möhren', 'Aus Rüben', 'Aus Mais', 'Aus Kartoffeln', 'D', 'medium', 'Kartoffeln wachsen als Knollen unter der Erde an der Kartoffelpflanze. Sie kamen vor vielen hundert Jahren mit Schiffen aus Südamerika zu uns nach Europa.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die Hauptzutat, aus der leckere Pommes frites und Kartoffelchips gemacht werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte Planet in unserem Sonnensystem hat wunderschöne große Ringe um sich herum?', 'Saturn', 'Mars', 'Venus', 'Merkur', 'A', 'medium', 'Die Ringe des Saturn sind riesig breit, aber erstaunlich dünn und bestehen aus Millionen glitzernder Eis- und Steinbrocken. Mit einem Fernrohr kann man sie schon von der Erde aus gut erkennen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte Planet in unserem Sonnensystem hat wunderschöne große Ringe um sich herum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben Enten, Frösche und Schwäne dünne Häute zwischen ihren Zehen?', 'Zum besseren Klettern', 'Zum schnelleren Schwimmen', 'Zum tieferen Graben', 'Zum leiseren Schleichen', 'B', 'medium', 'Die Schwimmhäute wirken im Wasser genau wie kleine Paddel oder Taucherflossen. Wenn die Ente den Fuß nach hinten drückt, spreizen sich die Zehen und schieben sie kräftig vorwärts.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben Enten, Frösche und Schwäne dünne Häute zwischen ihren Zehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert im Mund, wenn du eine Scheibe Brot oder ein Stück Apfel ganz lange kaust?', 'Das Essen wird eiskalt', 'Die Zähne werden weich', 'Speichel macht es weich', 'Das Essen verschwindet', 'C', 'medium', 'Deine Zähne zerkleinern das Essen wie eine Mühle, und dein Speichel macht daraus einen rutschigen Brei. So kann dein Magen das Essen viel leichter verdauen – und Brot schmeckt nach langem Kauen sogar leicht süß!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert im Mund, wenn du eine Scheibe Brot oder ein Stück Apfel ganz lange kaust?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches runde Verkehrsschild mit rotem Rand und einem Fahrrad in der Mitte verbietet dort das Radfahren?', 'Ein grünes Schild', 'Ein blaues Schild', 'Ein gelbes Schild', 'Ein Verbotsschild', 'D', 'medium', 'Runde Verkehrsschilder mit rotem Rand und weißer Mitte bedeuten immer ein Verbot. Ein blaues rundes Schild mit einem weißen Fahrrad darauf zeigt dir dagegen einen echten Radweg an.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches runde Verkehrsschild mit rotem Rand und einem Fahrrad in der Mitte verbietet dort das Radfahren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Nagetier trägt im Winter dicke Backentaschen voller Körner in seinen Bau?', 'Der Hamster', 'Der Igel', 'Der Maulwurf', 'Der Frosch', 'A', 'medium', 'Hamster können ihre dehnbaren Backentaschen so vollstopfen, dass ihr Kopf plötzlich doppelt so dick aussieht! In ihrem unterirdischen Bau legen sie dann eine richtige kleine Speisekammer an.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Nagetier trägt im Winter dicke Backentaschen voller Körner in seinen Bau?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat das Blut in unseren Adern, wenn es frisch aus der Lunge voller Sauerstoff kommt?', 'Tiefblau', 'Hellrot', 'Hellgrün', 'Goldgelb', 'B', 'medium', 'Auch wenn Adern am Handgelenk durch die Haut manchmal bläulich schimmern, ist menschliches Blut immer rot. Mit viel Sauerstoff leuchtet es kräftig hellrot, mit weniger Sauerstoff wird es etwas dunkler rot.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat das Blut in unseren Adern, wenn es frisch aus der Lunge voller Sauerstoff kommt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die glitzernden Tropfen, die morgens ohne Regen auf dem Gras liegen?', 'Hagel', 'Nebel', 'Morgentau', 'Raureif', 'C', 'medium', 'In einer kühlen Nacht kühlt das Gras schneller ab als die Luft. Dann verwandelt sich die unsichtbare Feuchtigkeit aus der Luft direkt auf den Grashalmen in glitzernde kleine Wassertropfen – den Tau.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die glitzernden Tropfen, die morgens ohne Regen auf dem Gras liegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer weckt Dornröschen im berühmten Märchen nach genau hundert Jahren Schlaf wieder auf?', 'Der Jäger', 'Der Müller', 'Der König', 'Der Prinz', 'D', 'medium', 'Genau als die hundert Jahre um sind, verwandelt sich die riesige Dornenhecke um das Schloss in lauter schöne Blumen. Der Prinz findet Dornröschen im Turmzimmer und weckt alle im Schloss wieder auf.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer weckt Dornröschen im berühmten Märchen nach genau hundert Jahren Schlaf wieder auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man ein großes, riesiges Stück Eis, das im kalten Polarmeer schwimmt?', 'Eisberg', 'Eiszapfen', 'Eiswürfel', 'Eisbahn', 'A', 'medium', 'Ein Eisberg bricht von einem riesigen Gletscher ab und treibt im Meer. Das Spannendste daran ist, dass man über Wasser nur die kleine Spitze sieht – der viel größere Teil steckt versteckt unter Wasser!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man ein großes, riesiges Stück Eis, das im kalten Polarmeer schwimmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Gartentier lockert mit seinen Gängen die Erde für Pflanzen auf?', 'Die Blattlaus', 'Der Regenwurm', 'Die Mücke', 'Die Fliege', 'B', 'medium', 'Regenwürmer fressen alte Blätter und machen daraus super nährstoffreiche Erde für Blumen und Gemüse. Durch ihre kleinen Tunnel können Regenwasser und Luft viel besser zu den Pflanzenwurzeln gelangen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Gartentier lockert mit seinen Gängen die Erde für Pflanzen auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Tage hat der Monat Dezember bis zu Silvester?', '28 Tage', '30 Tage', '31 Tage', '29 Tage', 'C', 'medium', 'Am 24. Dezember ist Heiligabend, und genau eine Woche später – am 31. Dezember – feiern wir Silvester. Um Mitternacht beginnt dann der 1. Januar und ein brandneues Jahr.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Tage hat der Monat Dezember bis zu Silvester?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Instrument spielt man, indem man hineinbläst und kleine Löcher mit den Fingern zuhält?', 'Die Gitarre', 'Die Trommel', 'Das Klavier', 'Die Blockflöte', 'D', 'medium', 'Viele Kinder lernen die Blockflöte als allererstes Musikinstrument. Je mehr Löcher du mit deinen Fingern zuhältst, desto länger ist die schwingende Luftsäule in der Flöte und desto tiefer klingt der Ton.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Instrument spielt man, indem man hineinbläst und kleine Löcher mit den Fingern zuhält?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat einen langen Schnabel und fischt im flachen Wasser nach Fröschen und kleinen Fischen?', 'Der Storch', 'Der Adler', 'Die Eule', 'Der Specht', 'A', 'medium', 'Weißstörche haben lange rote Beine, mit denen sie prima durch sumpfige Wiesen staksen können. Statt zu singen, klappern sie laut mit ihrem langen Schnabel, um sich zu begrüßen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat einen langen Schnabel und fischt im flachen Wasser nach Fröschen und kleinen Fischen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum muss man im Auto auch auf ganz kurzen Fahrten immer fest angeschnallt sein?', 'Damit der Sitz warm bleibt', 'Damit man beim Bremsen sicher sitzt', 'Damit die Tür nicht aufgeht', 'Damit das Auto schneller fährt', 'B', 'medium', 'Wenn das Auto plötzlich stark bremst, würde man ohne Gurt nach vorne geschleudert werden. Der Sicherheitsgurt und dein Kindersitz halten dich dann blitzschnell und sicher fest.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum muss man im Auto auch auf ganz kurzen Fahrten immer fest angeschnallt sein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine, süße Gebäck backen viele Familien im Advent mit bunten Ausstechformen?', 'Pfannkuchen', 'Brötchen', 'Plätzchen', 'Brezeln', 'C', 'medium', 'Aus Mürbeteig werden Sterne, Tannenbäume, Herzen und Monde ausgestochen. Nach dem Backen macht das Verzieren mit Zuckerguss und bunten Streuseln am allermeisten Spaß.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine, süße Gebäck backen viele Familien im Advent mit bunten Ausstechformen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl kommt heraus, wenn du 10 minus 4 rechnest?', '4', '5', '7', '6', 'D', 'medium', 'Stell dir zehn Äpfel vor und nimm vier davon weg – dann bleiben genau sechs Äpfel übrig. Du kannst es auch rückwärts prüfen: 6 plus 4 ergibt wieder 10!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl kommt heraus, wenn du 10 minus 4 rechnest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bunte Vogel aus Südamerika hat einen riesigen, leuchtend bunten Schnabel?', 'Der Tukan', 'Der Pinguin', 'Der Strauß', 'Der Schwan', 'A', 'medium', 'Obwohl der Schnabel des Tukans riesig aussieht, ist er innen hohl wie ein leichter Schwamm und überhaupt nicht schwer. Damit pflückt der Tukan Früchte sogar von dünnen Ästen im Regenwald.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bunte Vogel aus Südamerika hat einen riesigen, leuchtend bunten Schnabel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht ein echter Vulkan, wenn er tief aus dem Erdinneren ausbricht?', 'Er sprüht kaltes Eis', 'Er spuckt heiße Lava', 'Er bläst bunten Wind', 'Er wirft grüne Blätter', 'B', 'medium', 'Tief unter der Erde ist es so unfassbar heiß, dass sogar festes Gestein zu glühendem Magma schmilzt. Wenn es an die Oberfläche tritt, nennt man es Lava – und beim Abkühlen wird daraus wieder neuer Fels.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht ein echter Vulkan, wenn er tief aus dem Erdinneren ausbricht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat keine Beine, schlängelt sich lautlos über den Boden und wechselt regelmäßig seine Haut?', 'Der Frosch', 'Die Krabbe', 'Die Schlange', 'Die Echse', 'C', 'medium', 'Weil eine Schlange wächst, aber ihre äußere Haut nicht mitwächst, wird ihr das alte Kleid irgendwann zu eng. Dann kriecht sie einfach komplett aus ihrer alten Haut heraus – wie aus einer engen Socke!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat keine Beine, schlängelt sich lautlos über den Boden und wechselt regelmäßig seine Haut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woraus wird eigentlich weißer Zucker hergestellt, der bei uns in Deutschland wächst?', 'Aus süßen Äpfeln', 'Aus gelbem Mais', 'Aus weißen Bohnen', 'Aus Zuckerrüben', 'D', 'medium', 'Zuckerrüben sehen ein bisschen aus wie dicke, helle Möhren und wachsen bei uns auf großen Feldern. In der Zuckerfabrik wird der süße Saft herausgekocht, bis feine weiße Zuckerkristalle entstehen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woraus wird eigentlich weißer Zucker hergestellt, der bei uns in Deutschland wächst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Hauptstadt unseres Nachbarlandes Österreich?', 'Wien', 'Bern', 'Prag', 'Rom', 'A', 'medium', 'Wien liegt an dem großen Fluss Donau und ist weltberühmt für sein riesiges Riesenrad im Prater, klassische Musik und leckeren Apfelstrudel.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Hauptstadt unseres Nachbarlandes Österreich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Beruf zeichnet Pläne für neue Häuser, Schulen und Spielplätze?', 'Bäcker', 'Architekt', 'Kapitän', 'Gärtner', 'B', 'medium', 'Architektinnen und Architekten überlegen ganz genau, wo Fenster, Treppen, Türen und Wände hinkommen. Erst wenn ihre Pläne fertig sind, beginnen die Bauarbeiter mit dem Bauen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Beruf zeichnet Pläne für neue Häuser, Schulen und Spielplätze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert mit einem Schatten an einem sonnigen Tag, wenn die Sonne mittags ganz hoch am Himmel steht?', 'Er wird riesengroß', 'Er wird knallbunt', 'Er wird sehr kurz', 'Er fliegt nach oben', 'C', 'medium', 'Morgens und abends steht die Sonne tief und wirft lange, riesige Schatten über die Straße. Mittags scheint sie steil von oben auf deinen Kopf, sodass dein Schatten ganz klein direkt unter deinen Füßen klebt.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert mit einem Schatten an einem sonnigen Tag, wenn die Sonne mittags ganz hoch am Himmel steht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige, stachelige Tier aus der Wüste speichert viel Wasser in seinem grünen Stamm?', 'Die Tulpe', 'Die Rose', 'Die Birke', 'Der Kaktus', 'D', 'medium', 'Kakteen haben spitze Stacheln statt breiter Blätter, damit sie in der heißen Wüste kaum Wasser verlieren und durstige Tiere sie nicht einfach anknabbern.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige, stachelige Tier aus der Wüste speichert viel Wasser in seinem grünen Stamm?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn ein Schiff über das Wasser fährt, nur weil der Wind in große weiße Tücher bläst?', 'Segeln', 'Rudern', 'Tauchen', 'Paddeln', 'A', 'medium', 'Ein Segelboot braucht gar keinen lauten Motor, sondern nutzt die Kraft des Windes. Durch geschicktes Drehen der Segel kann man sogar schräg gegen den Wind vorankommen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn ein Schiff über das Wasser fährt, nur weil der Wind in große weiße Tücher bläst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier heißt „König der Tiere“ und lebt in der offenen Savanne Afrikas?', 'Der Tiger', 'Der Löwe', 'Der Bär', 'Der Wolf', 'B', 'medium', 'Löwen leben in großen Familien, den Rudeln, in den offenen Graslandschaften Afrikas. Übrigens gehen bei den Löwen fast immer die schnellen Löwinnen gemeinsam auf die Jagd.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier heißt „König der Tiere“ und lebt in der offenen Savanne Afrikas?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was musst du tun, wenn du eine kleine Brennnessel nicht anfassen möchtest – wie erkennst du sie?', 'An roten Blüten', 'An gelben Punkten', 'An gezackten Blättern', 'An runden Früchten', 'C', 'medium', 'Brennnesseln haben dunkelgrüne, am Rand deutlich gezackte Blätter mit feinen Härchen. Viele bunte Schmetterlingsraupen wie das Tagpfauenauge lieben Brennnesseln übrigens als Lieblingsfutter!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was musst du tun, wenn du eine kleine Brennnessel nicht anfassen möchtest – wie erkennst du sie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man einen Raum voller tausender Bücher, in dem man sich Geschichten kostenlos ausleihen kann?', 'Rathaus', 'Museum', 'Theater', 'Bücherei', 'D', 'medium', 'In einer Bücherei (oder Bibliothek) gibt es nicht nur Bilderbücher und spannende Abenteuerromane, sondern oft auch Hörspiele, Comics und Gesellschaftsspiele zum Ausleihen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man einen Raum voller tausender Bücher, in dem man sich Geschichten kostenlos ausleihen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Märchen handelt von einem kleinen Mädchen, das mit sieben kleinen Männern im Wald wohnt?', 'Schneewittchen', 'Aschenputtel', 'Dornröschen', 'Rapunzel', 'A', 'medium', 'Schneewittchen flieht vor ihrer eifersüchtigen Stiefmutter in den Wald und findet das kleine Häuschen der sieben Zwerge. Am Ende rettet sie ein Prinz, als der vergiftete Apfel aus ihrem Hals rutscht.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Märchen handelt von einem kleinen Mädchen, das mit sieben kleinen Männern im Wald wohnt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat das typische dreieckige Verkehrsschild, das vor spielenden Kindern warnt?', 'Blau mit weißem Rand', 'Weiß mit rotem Rand', 'Gelb mit grünem Rand', 'Grün mit gelbem Rand', 'B', 'medium', 'Alle dreieckigen Gefahrzeichen im Straßenverkehr haben einen dicken roten Rand, eine weiße Mitte und ein schwarzes Bild darin. Sie warnen Autofahrer, sofort langsamer zu fahren.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat das typische dreieckige Verkehrsschild, das vor spielenden Kindern warnt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Organ in deinem Bauch knurrt manchmal lustig laut, wenn du großen Hunger hast?', 'Das Herz', 'Die Lunge', 'Der Magen', 'Die Leber', 'C', 'medium', 'Dein Magen ist ein muskulöser Beutel, der sich ständig bewegt, um Essen zu kneten. Wenn der Magen leer ist, drückt er einfach Luft und Flüssigkeit hin und her – und genau das hörst du als lustiges Knurren!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Organ in deinem Bauch knurrt manchmal lustig laut, wenn du großen Hunger hast?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Jahre dauert es, bis du nach deinem 7. Geburtstag deinen 10. Geburtstag feierst?', '2 Jahre', '4 Jahre', '5 Jahre', '3 Jahre', 'D', 'medium', 'Du zählst einfach weiter: 8, 9, 10 – das sind genau drei Jahre. Und die Rechnung dazu lautet 10 minus 7 gleich 3.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Jahre dauert es, bis du nach deinem 7. Geburtstag deinen 10. Geburtstag feierst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleine, fleißige Biene im Bienenstock ist die einzige, die ganz viele Eier für neue Bienen legt?', 'Die Bienenkönigin', 'Die Arbeitsbiene', 'Die Wächterbiene', 'Die Sammelbiene', 'A', 'medium', 'Die Bienenkönigin ist etwas größer als die anderen Bienen und wird von den Arbeiterinnen rund um die Uhr gefüttert und gepflegt. Im Sommer kann sie über tausend winzige Eier an einem einzigen Tag legen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleine, fleißige Biene im Bienenstock ist die einzige, die ganz viele Eier für neue Bienen legt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert mit einer Pflanze, wenn du sie für eine Woche in einen komplett dunklen Schrank stellst?', 'Sie wächst doppelt schnell', 'Sie wird blass und schwach', 'Sie bekommt bunte Blüten', 'Sie wird knallblau', 'B', 'medium', 'Pflanzen brauchen Sonnenlicht wie wir unser Frühstück, um ihre eigene Nahrung herzustellen. Ohne Licht verlieren ihre Blätter nach und nach das gesunde Grün und werden gelblich und schlapp.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert mit einer Pflanze, wenn du sie für eine Woche in einen komplett dunklen Schrank stellst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat einen langen, kräftigen Schwanz, den es beim Sitzen wie einen dritten Stuhl benutzt?', 'Der Fuchs', 'Der Hund', 'Das Känguru', 'Das Pferd', 'C', 'medium', 'Ein Känguru stützt sich beim langsamen Gehen und Fressen richtig auf seinen dicken Schwanz ab. Beim schnellen Hüpfen hilft ihm der Schwanz außerdem, das Gleichgewicht in der Luft zu halten.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat einen langen, kräftigen Schwanz, den es beim Sitzen wie einen dritten Stuhl benutzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Licht am Fahrrad muss im Dunkeln nach hinten rot leuchten?', 'Der Scheinwerfer', 'Der Blinker', 'Der Tacho', 'Das Rücklicht', 'D', 'medium', 'Vorne leuchtet das Fahrradlicht hell weiß, damit du den Weg siehst, und hinten leuchtet das Rücklicht rot, damit Autos dich von weitem erkennen. Auch die Reflektoren in den Speichen helfen dabei.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Licht am Fahrrad muss im Dunkeln nach hinten rot leuchten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer kommt abends im Fernsehen und streut den Kindern magischen Schlafsand?', 'Das Sandmännchen', 'Der Pumuckl', 'Der kleine Bär', 'Das Krümelmonster', 'A', 'medium', 'Das Sandmännchen besucht Kinder schon seit über 65 Jahren jeden Abend mit einer kurzen Gute-Nacht-Geschichte und reist dabei oft in lustigen Fahrzeugen an.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer kommt abends im Fernsehen und streut den Kindern magischen Schlafsand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Zahlen ergeben zusammengezählt genau 12?', '5 und 6', '7 und 5', '8 und 3', '9 und 4', 'B', 'medium', '7 plus 3 ergibt genau 10, und noch 2 dazu ergibt 12! Bei den anderen Aufgaben kommt 11 oder 13 heraus.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Zahlen ergeben zusammengezählt genau 12?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher riesige Wal singt unter Wasser lange, geheimnisvolle Lieder?', 'Der Weiße Hai', 'Der Clownfisch', 'Der Buckelwal', 'Der Seestern', 'C', 'medium', 'Buckelwal-Männchen singen wunderschöne, tiefe Melodien, die unter Wasser hunderte Kilometer weit zu hören sind. Jedes Jahr lernen die Wale sogar ein paar neue Töne dazu.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher riesige Wal singt unter Wasser lange, geheimnisvolle Lieder?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der Unterschied zwischen einer Brücke und einem Tunnel?', 'Brücken sind immer unter Wasser', 'Tunnel sind immer aus Holz', 'Brücken gibt es nur für Züge', 'Brücken führen drüber, Tunnel durch', 'D', 'medium', 'Eine Brücke führt hoch über einen Fluss, eine Straße oder ein tiefes Tal hinweg. Ein Tunnel gräbt sich dagegen wie ein langer Gang mitten durch einen Berg oder unter dem Wasser hindurch.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der Unterschied zwischen einer Brücke und einem Tunnel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große, runde Gemüse wird im Herbst oft zu lustigen Laternen geschnitzt?', 'Der Kürbis', 'Die Kartoffel', 'Die Gurke', 'Die Paprika', 'A', 'medium', 'Kürbisse können riesig schwer werden und sind innen voll mit Kernen und leckerem Fruchtfleisch für warme Kürbissuppe. Zu Halloween schnitzen viele Familien gruselige oder fröhliche Gesichter hinein.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große, runde Gemüse wird im Herbst oft zu lustigen Laternen geschnitzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das besondere Haus aus Schneeblöcken, das früher im eisigen Norden gebaut wurde?', 'Zelt', 'Iglu', 'Burg', 'Turm', 'B', 'medium', 'Ein Iglu sieht kalt aus, aber weil Schnee viel Luft einschließt, hält er den eisigen Wind draußen! Im Inneren wird es durch die Körperwärme der Menschen und eine kleine Lampe überraschend gemütlich.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das besondere Haus aus Schneeblöcken, das früher im eisigen Norden gebaut wurde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine schwarze TV-Tier gräbt sich mit einem fröhlichen „Ah-oi!“ aus seinem Hügel?', 'Der blaue Elefant', 'Der kleine Bär', 'Der kleine Maulwurf', 'Der kleine Igel', 'C', 'medium', 'Der kleine Maulwurf (Krtek) wurde in Tschechien erfunden und braucht fast gar keine Worte, weil alle Kinder auf der ganzen Welt seine lustigen Geräusche und Ideen sofort verstehen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine schwarze TV-Tier gräbt sich mit einem fröhlichen „Ah-oi!“ aus seinem Hügel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat ein Schiff einen großen Rettungsring an Bord?', 'Zum Spielen im Hafen', 'Als Tisch zum Essen', 'Als Lenkrad für Boote', 'Zum Retten im Wasser', 'D', 'medium', 'Ein Rettungsring besteht aus leichtem Material, das niemals untergeht, und leuchtet in kräftigem Orange-Weiß. Fällt jemand ins Wasser, kann er sich sicher daran festhalten, bis Hilfe da ist.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat ein Schiff einen großen Rettungsring an Bord?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große Raubtier in Afrika klettert mit seiner Beute hoch auf Bäume?', 'Der Leopard', 'Der Gepard', 'Die Hyäne', 'Der Löwe', 'A', 'hard', 'Leoparden haben unglaublich starke Muskeln und scharfe Krallen. Oben in den Astgabeln eines Baumes ist ihr Essen sicher vor Löwen und Hyänen, die nicht so gut klettern können.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große Raubtier in Afrika klettert mit seiner Beute hoch auf Bäume?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum sehen wir die Sterne am Tag eigentlich nicht am Himmel, obwohl sie noch genauso da sind?', 'Sie schlafen am Tag hinter Wolken', 'Die Sonne überstrahlt sie zu hell', 'Sie fliegen mittags auf die Rückseite', 'Sie gehen am Morgen einfach aus', 'B', 'hard', 'Die Sterne leuchten rund um die Uhr am Himmel – auch mittags! Aber unsere Sonne ist uns so viel näher und ihr Licht macht den Himmel so hellblau, dass wir die viel schwächeren Sterne einfach nicht sehen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum sehen wir die Sterne am Tag eigentlich nicht am Himmel, obwohl sie noch genauso da sind?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Tier trägt seine Babys wie ein lebendiger Bus sicher auf seinem eigenen Rücken spazieren?', 'Der Igel', 'Der Frosch', 'Der Skorpion', 'Der Hase', 'C', 'hard', 'Sobald kleine Skorpione geboren sind, klettern sie alle zusammen auf den Rücken ihrer Mutter. Dort bleiben sie gut geschützt, bis sie sich zum ersten Mal gehäutet haben und groß genug sind.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Tier trägt seine Babys wie ein lebendiger Bus sicher auf seinem eigenen Rücken spazieren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die besondere Superkraft eines kleinen Kolibris beim Fliegen?', 'Er fliegt schneller als ein Flugzeug', 'Er fliegt tief unter Wasser weiter', 'Er fliegt ohne seine Flügel zu bewegen', 'Er kann wie ein Hubschrauber rückwärts', 'D', 'hard', 'Kolibris schlagen ihre winzigen Flügel so rasend schnell in Form einer liegenden Acht, dass sie mitten in der Luft stehen bleiben und sogar rückwärts fliegen können, um Nektar aus Blüten zu trinken.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die besondere Superkraft eines kleinen Kolibris beim Fliegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die zwei Zeiten am Tag, wenn das Meer an der Nordsee ganz niedrig oder ganz hoch steht?', 'Ebbe und Flut', 'Wind und Welle', 'Sommer und Winter', 'Sturm und Ruhe', 'A', 'hard', 'Bei Ebbe zieht sich das Wasser der Nordsee weit zurück, sodass man im schlammigen Wattenmeer sogar spazieren gehen kann. Rund sechs Stunden später kommt das Wasser bei Flut wieder zurück.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die zwei Zeiten am Tag, wenn das Meer an der Nordsee ganz niedrig oder ganz hoch steht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Rätsel: Welche Sache hat vier Beine, kann aber trotzdem keinen einzigen Schritt laufen?', 'Ein Pferd', 'Ein Stuhl', 'Ein Käfer', 'Ein Frosch', 'B', 'hard', 'Ein Stuhl oder ein Tisch steht auf vier festen Holz- oder Metallbeinen, damit er nicht umkippt – laufen kann er natürlich nur, wenn ihn jemand hochhebt und wegträgt!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Rätsel: Welche Sache hat vier Beine, kann aber trotzdem keinen einzigen Schritt laufen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat ein Eisbär in der Arktis eigentlich gar keine weißen, sondern durchsichtige, hohle Haare?', 'Damit er im Wasser unsichtbar wird', 'Damit er leichter fliegen kann', 'Sie speichern Luft und halten super warm', 'Sie wachsen im Winter besonders kurz', 'C', 'hard', 'Die Luft in den hohlen Haaren isoliert wie eine dicke Winterjacke gegen die eisige Kälte. Weil das Licht darin vielfach gespiegelt wird, sieht das Fell für unsere Augen strahlend weiß aus!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat ein Eisbär in der Arktis eigentlich gar keine weißen, sondern durchsichtige, hohle Haare?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches schlaue Meerestier hat drei Herzen und quetscht sich durch winzige Löcher?', 'Der Blauwal', 'Der Weiße Hai', 'Der Delfin', 'Der Oktopus', 'D', 'hard', 'Weil ein Oktopus gar keine festen Knochen hat, passt sein ganzer Körper durch jede Öffnung, durch die sein harter kleiner Schnabel passt. Außerdem ist er super schlau und kann sogar Rätsel lösen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches schlaue Meerestier hat drei Herzen und quetscht sich durch winzige Löcher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert mit der Zahl, wenn du jede beliebige Zahl mit 0 malnimmst (zum Beispiel 8 mal 0)?', 'Es kommt immer 0 heraus', 'Es bleibt die gleiche Zahl', 'Die Zahl wird verdoppelt', 'Es kommt immer 1 heraus', 'A', 'hard', '8 mal 0 bedeutet: Du hast acht Tüten, aber in jeder Tüte ist gar nichts drin – also hast du am Ende genau 0 Bonbons. Die Null gewinnt beim Malnehmen also immer!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert mit der Zahl, wenn du jede beliebige Zahl mit 0 malnimmst (zum Beispiel 8 mal 0)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Kontinent ist gleichzeitig ein eigenes großes Land, umgeben von tiefen Ozeanen?', 'Afrika', 'Australien', 'Europa', 'Asien', 'B', 'hard', 'Australien ist der kleinste Kontinent der Erde und das Zuhause von Kängurus, Koalas und Schnabeltieren. Da es komplett von Meer umgeben ist, nennt man es auch den Inselkontinent.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Kontinent ist gleichzeitig ein eigenes großes Land, umgeben von tiefen Ozeanen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Tier kann sogar seine Farbe wechseln, um seine Stimmung zu zeigen?', 'Der Frosch', 'Die Kröte', 'Das Chamäleon', 'Die Schildkröte', 'C', 'hard', 'Chamäleons haben winzige Farbzellen in ihrer Haut. Wenn ihnen kalt ist, werden sie oft dunkler, um mehr Sonnenwärme einzufangen – und wenn sie wütend sind, leuchten sie plötzlich knallbunt!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Tier kann sogar seine Farbe wechseln, um seine Stimmung zu zeigen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Rätsel: Was gehört ganz allein dir, aber alle anderen Menschen benutzen es viel öfter als du?', 'Dein Fahrrad', 'Dein Rucksack', 'Dein Lieblingsstift', 'Dein Vorname', 'D', 'hard', 'Überleg mal: Du selbst sagst deinen eigenen Namen gar nicht so oft – aber deine Eltern, Freunde und Lehrer rufen dich jeden Tag dutzendmal damit!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Rätsel: Was gehört ganz allein dir, aber alle anderen Menschen benutzen es viel öfter als du?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben viele große Schiffe ganz unten am Bug einen dicken runden Wulst unter Wasser?', 'Er spart Treibstoff in Wellen', 'Er schützt Fische vor dem Schiff', 'Er speichert frisches Trinkwasser', 'Er dient als großer Ankerplatz', 'A', 'hard', 'Dieser runde Wulstbug erzeugt eine kleine eigene Welle, die die große Bugwelle des Schiffes abschwächt. Dadurch gleitet das schwere Schiff viel leichter durchs Meer und verbraucht weniger Treibstoff.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben viele große Schiffe ganz unten am Bug einen dicken runden Wulst unter Wasser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher große Fluss fließt quer durch Deutschland von den Alpen bis in die Nordsee?', 'Die Spree', 'Der Rhein', 'Die Isar', 'Die Havel', 'B', 'hard', 'Der Rhein ist der längste Fluss, der durch Deutschland fließt, und startet hoch oben in den Schweizer Alpen. Auf ihm fahren jeden Tag riesige Frachtschiffe und Ausflugsdampfer.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher große Fluss fließt quer durch Deutschland von den Alpen bis in die Nordsee?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die Wissenschaftler, die tief in der Erde nach alten Dinosaurierknochen graben?', 'Astronomen', 'Botaniker', 'Paläontologen', 'Geografen', 'C', 'hard', 'Paläontologen arbeiten mit kleinen Pinseln und feinen Werkzeugen ganz vorsichtig im Gestein. Aus versteinerten Knochen (Fossilien) setzen sie im Museum ganze Dinosaurier-Skelette zusammen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die Wissenschaftler, die tief in der Erde nach alten Dinosaurierknochen graben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl entsteht, wenn du die Zahl 7 verdoppelst?', '12', '16', '15', '14', 'D', 'hard', 'Verdoppeln bedeutet immer, eine Zahl zweimal zu nehmen: 7 plus 7 ergibt genau 14. Wenn du 14 wieder halbierst, landest du sofort wieder bei der 7!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl entsteht, wenn du die Zahl 7 verdoppelst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kluge Tier aus dem Wald versteckt im Herbst Eicheln und hilft dadurch neuen Bäumen beim Wachsen?', 'Der Eichelhäher', 'Der Kuckuck', 'Der Weißstorch', 'Der Buntspecht', 'A', 'hard', 'Der bunte Eichelhäher sammelt im Herbst tausende Eicheln als Wintervorrat und steckt sie in den Waldboden. Weil er manche Verstecke vergisst, wachsen daraus im Frühling viele kleine neue Eichenbäume!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kluge Tier aus dem Wald versteckt im Herbst Eicheln und hilft dadurch neuen Bäumen beim Wachsen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum riecht es in einer Bäckerei schon auf der Straße draußen so herrlich nach frischem Brot?', 'Die Wände bestehen aus Brotteig', 'Winzige Duftteilchen schweben in der Luft', 'Der Wind trägt kleine Krümel hinaus', 'Die Fenster sind aus dünnem Papier', 'B', 'hard', 'Alles, was duftet, gibt milliardenfach unsichtbare kleine Duftteilchen an die Luft ab. Diese winzigen Teilchen fliegen durch die offene Tür bis in deine Nase und melden deinem Gehirn: „Mmmh, frisches Brot!“'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum riecht es in einer Bäckerei schon auf der Straße draußen so herrlich nach frischem Brot?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher große Vogel kann gar nicht fliegen, aber im kalten Meer der Antarktis blitzschnell tauchen?', 'Der Albatros', 'Der Pelikan', 'Der Kaiserpinguin', 'Der Flamingo', 'C', 'hard', 'Kaiserpinguine sind die größten Pinguine der Welt und können über 500 Meter tief ins eiskalte Meer tauchen, um Fische zu fangen. Ihre Flügel sind fest und flach wie super Paddel.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher große Vogel kann gar nicht fliegen, aber im kalten Meer der Antarktis blitzschnell tauchen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Satzzeichen steht ganz am Ende eines normalen Aussagesatzes?', 'Komma', 'Strich', 'Bogen', 'Punkt', 'D', 'hard', 'Der Punkt zeigt beim Lesen an, dass ein Satz zu Ende ist und man kurz Luft holen kann. Wenn du etwas fragst, steht am Ende dagegen ein Fragezeichen, und wenn du laut rufst, ein Ausrufezeichen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Satzzeichen steht ganz am Ende eines normalen Aussagesatzes?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat den Spitznamen „Baumeister im Bach“, weil es mit seinen scharfen Zähnen Bäume fällt?', 'Der Biber', 'Der Otter', 'Der Dachs', 'Der Fuchs', 'A', 'hard', 'Die orangen Schneidezähne des Bibers sind so hart wie Meißel und wachsen ein Leben lang immer weiter nach. Mit den gefällten Ästen baut er stabile Dämme und seine gemütliche Biberburg.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat den Spitznamen „Baumeister im Bach“, weil es mit seinen scharfen Zähnen Bäume fällt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Rätsel: Was hat viele Zähne, kann aber überhaupt nicht beißen?', 'Ein Hai', 'Ein Kamm', 'Ein Wolf', 'Ein Löwe', 'B', 'hard', 'Die vielen kleinen Zinken an einem Haarkamm nennt man tatsächlich auch Zähne! Sie helfen dir morgens dabei, Knoten aus deinen Haaren zu kämmen – und beißen garantiert nicht.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Rätsel: Was hat viele Zähne, kann aber überhaupt nicht beißen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte deutsche Hafen liegt an der Elbe und ist der größte Seehafen in Deutschland?', 'Bremen', 'Rostock', 'Hamburg', 'Kiel', 'C', 'hard', 'Obwohl Hamburg gar nicht direkt am Meer liegt, fahren riesige Containerschiffe die breite Elbe hinauf bis mitten in die Stadt. Dort heben gigantische Kräne tausende bunte Container an Land.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte deutsche Hafen liegt an der Elbe und ist der größte Seehafen in Deutschland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was tragen manche Menschen vor den Augen, um unscharfe Dinge wieder klar zu sehen?', 'Fernglas', 'Spiegel', 'Prisma', 'Brille', 'D', 'hard', 'Die Gläser einer Brille sind ganz fein geschliffen und lenken die Lichtstrahlen so um, dass sie genau richtig auf die Rückseite deines Auges treffen. Schon vor über 700 Jahren trugen Menschen die ersten Brillen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was tragen manche Menschen vor den Augen, um unscharfe Dinge wieder klar zu sehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große Tier aus dem Regenwald schläft bis zu 15 Stunden am Tag kopfüber an einem Ast?', 'Das Faultier', 'Der Gorilla', 'Der Jaguar', 'Der Tapir', 'A', 'hard', 'Faultiere haben lange, gebogene Krallen wie Kleiderbügel, mit denen sie völlig entspannt am Ast hängen können, ohne herunterzufallen. Weil Blätter wenig Energie liefern, sparen sie mit ihrer Langsamkeit super Kraft.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große Tier aus dem Regenwald schläft bis zu 15 Stunden am Tag kopfüber an einem Ast?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche vier Jahreszeiten erleben wir in Deutschland jedes Jahr in genau dieser Reihenfolge?', 'Sommer, Frühling, Winter, Herbst', 'Frühling, Sommer, Herbst, Winter', 'Winter, Herbst, Sommer, Frühling', 'Herbst, Frühling, Winter, Sommer', 'B', 'hard', 'Auf den blühenden Frühling folgt der warme Sommer, danach kommt der bunte Herbst und schließlich der kalte Winter. Danach startet das ganze Karussell der Natur im Frühling wieder von vorn!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche vier Jahreszeiten erleben wir in Deutschland jedes Jahr in genau dieser Reihenfolge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat ein Igel im Garten eigentlich so viele spitze Stacheln auf dem Rücken?', 'Zum Sammeln von Äpfeln', 'Zum Graben von Tunneln', 'Zum Schutz vor Raubtieren', 'Zum schnelleren Schwimmen', 'C', 'hard', 'Wenn ein Fuchs oder Hund zu nahe kommt, rollt sich der Igel blitzschnell zu einer stacheligen Kugel zusammen. Übrigens trägt ein echter Igel gar keine Äpfel auf seinen Stacheln – das gibt es nur in Bilderbüchern!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat ein Igel im Garten eigentlich so viele spitze Stacheln auf dem Rücken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Tage hat eine ganze Woche zusammen mit einer zweiten ganzen Woche?', '10 Tage', '12 Tage', '16 Tage', '14 Tage', 'D', 'hard', 'Eine Woche hat genau 7 Tage von Montag bis Sonntag. Zwei Wochen zusammen sind also 7 plus 7 – und das ergibt genau 14 Tage.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Tage hat eine ganze Woche zusammen mit einer zweiten ganzen Woche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land in Europa ist weltberühmt für seine vielen Windmühlen, bunten Tulpenfelder und Holzschuhe?', 'Niederlande', 'Österreich', 'Portugal', 'Finnland', 'A', 'hard', 'Die Niederlande grenzen direkt im Westen an Deutschland und sind fast überall ganz flach. Früher pumpten die großen Windmühlen dort Wasser von den tiefen Feldern weg, damit man Gemüse und Blumen anbauen konnte.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land in Europa ist weltberühmt für seine vielen Windmühlen, bunten Tulpenfelder und Holzschuhe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum stehen große Windräder auf Feldern oder im Meer und drehen sich im Wind?', 'Um die Wolken weiterzuschieben', 'Um sauberen Strom herzustellen', 'Um die Luft im Sommer zu kühlen', 'Um Vögeln den Weg zu zeigen', 'B', 'hard', 'Wenn der Wind die riesigen Flügel eines Windrads dreht, treibt das oben in der Gondel einen Generator an – genau wie ein gigantischer Fahrrad-Dynamo! So entsteht umweltfreundlicher Strom für tausende Häuser.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum stehen große Windräder auf Feldern oder im Meer und drehen sich im Wind?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Meerestier spritzt bei Gefahr eine dunkle Wolke Tinte ins Wasser?', 'Der Seestern', 'Der Clownfisch', 'Der Tintenfisch', 'Die Krabbe', 'C', 'hard', 'Die dunkle Tintenwolke nimmt dem hungrigen Raubfisch plötzlich komplett die Sicht und verwirrt sogar seinen Geruchssinn. In diesem Moment saust der Tintenfisch per Rückstoß blitzschnell in Sicherheit.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Meerestier spritzt bei Gefahr eine dunkle Wolke Tinte ins Wasser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Rätsel: Welches Ding wird immer größer, je mehr man davon wegnimmt?', 'Ein Berg', 'Ein Kuchen', 'Ein Schneemann', 'Ein Loch', 'D', 'hard', 'Je mehr Sand oder Erde du mit der Schaufel aus einem Loch herausgräbst, desto größer und tiefer wird das Loch! Ein super Scherzrätsel zum Weitererzählen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Rätsel: Welches Ding wird immer größer, je mehr man davon wegnimmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches wichtige Gas geben grüne Bäume und Pflanzen jeden Tag an unsere Luft ab?', 'Sauerstoff', 'Helium', 'Wasserdampf', 'Erdgas', 'A', 'hard', 'Wälder sind wie die grüne Lunge unserer Erde: Ein einziger großer alter Baum produziert an einem sonnigen Sommertag so viel frischen Sauerstoff, wie mehrere Menschen zum Atmen brauchen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches wichtige Gas geben grüne Bäume und Pflanzen jeden Tag an unsere Luft ab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die klebrige Flüssigkeit, die aus verletzter Baumrinde tropft?', 'Nektar', 'Baumharz', 'Honigtau', 'Tauwasser', 'B', 'hard', 'Baumharz ist wie ein natürliches Pflaster für den Baum: Es verschließt Risse in der Rinde, damit keine Schädlinge oder Pilze eindringen können. Über Millionen Jahre wird altes Baumharz sogar zu goldenem Bernstein!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die klebrige Flüssigkeit, die aus verletzter Baumrinde tropft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch handelt von einer erst 127 Jahre jungen Hexe, die noch üben muss?', 'Bibi Blocksberg', 'Hexe Lilli', 'Die kleine Hexe', 'Petronella Apfelmus', 'C', 'hard', 'In Otfried Preußlers Klassiker „Die kleine Hexe“ schleicht sich die kleine Hexe trotzdem zur Walpurgisnacht. Zur Strafe muss sie ein ganzes Jahr lang üben, eine richtig gute Hexe zu werden.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch handelt von einer erst 127 Jahre jungen Hexe, die noch üben muss?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Ecken hat ein ganz normales Quadrat auf einem Blatt Papier?', '3 Ecken', '5 Ecken', '6 Ecken', '4 Ecken', 'D', 'hard', 'Ein Quadrat hat vier gerade, exakt gleich lange Seiten und vier gleich große rechte Ecken. Ein Spielwürfel besteht aus sechs solchen Quadraten, die aneinanderkleben.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Ecken hat ein ganz normales Quadrat auf einem Blatt Papier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Vogel kann beim Fliegen sogar über den höchsten Berg der Welt, den Mount Everest, hinwegfliegen?', 'Die Streifengans', 'Der Haussperling', 'Das Rotkehlchen', 'Der Buchfink', 'A', 'hard', 'Streifengänse haben ganz besonderes Blut, das selbst in eisiger, dünner Höhenluft genug Sauerstoff aufnimmt. So überqueren sie auf ihrer Reise im Herbst und Frühling tatsächlich das riesige Himalaya-Gebirge!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Vogel kann beim Fliegen sogar über den höchsten Berg der Welt, den Mount Everest, hinwegfliegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat ein Thermometer bei großer Hitze im Sommer eine höhere Zahl als im kalten Winter?', 'Weil im Sommer mehr Luft drin ist', 'Weil Flüssigkeit sich bei Wärme ausdehnt', 'Weil die Sonne das Glas zusammendrückt', 'Weil Kälte das Röhrchen länger macht', 'B', 'hard', 'Wenn es warm wird, bewegen sich die winzigen Teilchen in der Thermometer-Flüssigkeit schneller und brauchen mehr Platz. Deshalb steigt die bunte Säule im dünnen Röhrchen immer höher hinauf.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat ein Thermometer bei großer Hitze im Sommer eine höhere Zahl als im kalten Winter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher lustige Buchheld von Paul Maar hat rote Haare und blaue Wunschpunkte?', 'Der Pumuckl', 'Hotzenplotz', 'Das Sams', 'Der Grüffelo', 'C', 'hard', 'Das Sams taucht immer an einem Samstag auf und bringt das ruhige Leben von Herrn Taschenbier herrlich durcheinander. Mit jedem Wunsch, den Herr Taschenbier ausspricht, verschwindet einer der blauen Wunschpunkte.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher lustige Buchheld von Paul Maar hat rote Haare und blaue Wunschpunkte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine Gartenhelfer frisst jeden Tag dutzende Blattläuse von Rosen?', 'Der Regenwurm', 'Die Weinbergschnecke', 'Der Maikäfer', 'Der Marienkäfer', 'D', 'hard', 'Sowohl erwachsene Marienkäfer als auch ihre kleinen gefleckten Larven sind echte Blattlaus-Jäger. Deshalb freuen sich Gärtner immer riesig, wenn viele Marienkäfer im Garten unterwegs sind.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine Gartenhelfer frisst jeden Tag dutzende Blattläuse von Rosen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert, wenn du einen geriebenen Luftballon dicht an deine Haare hältst?', 'Die Haare stehen lustig ab', 'Der Ballon platzt sofort laut', 'Die Haare werden plötzlich nass', 'Der Ballon wird eiskalt', 'A', 'hard', 'Durch das Reiben lädt sich der Luftballon elektrisch auf – das nennt man statische Elektrizität. Weil sich unterschiedliche Ladungen anziehen, fliegen deine Haare wie von Zauberhand zum Ballon hoch!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert, wenn du einen geriebenen Luftballon dicht an deine Haare hältst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das große, bunte Fest in Brasilien mit Musik, Trommeln und riesigen Umzugswagen?', 'Oktoberfest', 'Karneval', 'Mittsommer', 'Erntedank', 'B', 'hard', 'Der Karneval in Rio de Janeiro ist das größte Straßenfest der Welt. Viele Sambaschulen üben das ganze Jahr lang ihre tollen Tänze und nähen farbenfrohe Kostüme mit Federn und Glitzer.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das große, bunte Fest in Brasilien mit Musik, Trommeln und riesigen Umzugswagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl kommt heraus, wenn du 3 mal 4 rechnest?', '7', '10', '12', '16', 'C', 'hard', '3 mal 4 bedeutet einfach 4 plus 4 plus 4 – und das ergibt genau 12! Du kannst dir dafür drei Hunde mit jeweils vier Beinen vorstellen: zusammen haben sie zwölf Beine.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl kommt heraus, wenn du 3 mal 4 rechnest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Waldvogel hämmert mit seinem Schnabel runde Wohnhöhlen in Baumstämme?', 'Die Amsel', 'Der Spatz', 'Die Meise', 'Der Specht', 'D', 'hard', 'Ein Specht hämmert bis zu zwanzigmal pro Sekunde gegen hartes Holz und bekommt trotzdem kein Kopfweh, weil sein Schädel wie ein super Stoßdämpfer gepolstert ist! In verlassene Spechthöhlen ziehen später gern Eulen und Eichhörnchen ein.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Waldvogel hämmert mit seinem Schnabel runde Wohnhöhlen in Baumstämme?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum sitzen die Augen bei Hasen seitlich am Kopf statt wie bei Löwen vorne?', 'Hasen sehen fast rundum Feinde', 'Hasen können nicht nach vorne sehen', 'Löwen haben viel kleinere Augen', 'Hasen sehen nur im Dunkeln gut', 'A', 'hard', 'Augen vorne helfen Jägern wie Löwen, Entfernungen genau abzuschätzen, wenn sie springen. Augen seitlich schenken Beutetieren wie Hasen einen riesigen Rundumblick, damit sich kein Fuchs von hinten anschleicht!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum sitzen die Augen bei Hasen seitlich am Kopf statt wie bei Löwen vorne?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den Vorgang, wenn ein Schmetterling sich als Raupe in eine feste Hülle einspinnt?', 'Schlüpfen', 'Verpuppen', 'Überwintern', 'Häuten', 'B', 'hard', 'Im Inneren der Puppe passiert ein echtes Wunder der Natur: Der ganze Körper der Raupe baut sich komplett um, bis nach einigen Wochen ein bunter Schmetterling mit zarten Flügeln herausschlüpft.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den Vorgang, wenn ein Schmetterling sich als Raupe in eine feste Hülle einspinnt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land hat die Hauptstadt Tokio und eine weiße Flagge mit rotem Kreis?', 'China', 'Indien', 'Japan', 'Thailand', 'C', 'hard', 'Der rote Kreis auf der japanischen Flagge stellt die aufgehende Sonne dar. Japan liegt auf vielen Inseln im Pazifik und ist berühmt für superschnelle Züge, Origami-Papierfalten und Kirschblüten.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land hat die Hauptstadt Tokio und eine weiße Flagge mit rotem Kreis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum knirscht frisch gefallener Schnee bei großer Kälte unter unseren Winterstiefeln?', 'Weil kleine Steine im Schnee liegen', 'Weil die Schuhsohlen zu hart sind', 'Weil der Wind unter den Schuhen pfeift', 'Weil Millionen winzige Eiskristalle brechen', 'D', 'hard', 'Wenn es richtig frostig kalt ist, sind die kleinen Schneekristalle trocken und hart wie winziges Glas. Bei jedem Schritt zerdrückst du tausende dieser Kristalle gleichzeitig – und das klingt wie ein lustiges Knirschen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum knirscht frisch gefallener Schnee bei großer Kälte unter unseren Winterstiefeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Halswirbel hat eine Giraffe in ihrem riesigen langen Hals – genau wie du?', 'Genau 7 Wirbel', 'Genau 20 Wirbel', 'Genau 15 Wirbel', 'Genau 30 Wirbel', 'A', 'hard', 'Obwohl der Hals einer Giraffe über zwei Meter lang ist, hat sie genau 7 Halswirbel – genauso viele wie ein Mensch oder eine winzige Maus! Nur ist jeder einzelne Giraffenwirbel so groß wie ein kleines Buch.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Halswirbel hat eine Giraffe in ihrem riesigen langen Hals – genau wie du?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Rätsel: Ein Bauer hat 10 Schafe auf der Wiese. Alle bis auf 3 laufen weg. Wie viele bleiben da?', '7 Schafe', '3 Schafe', '10 Schafe', '4 Schafe', 'B', 'hard', 'Ganz genau zuhören! „Alle bis auf 3 laufen weg“ bedeutet, dass sieben Schafe weglaufen und genau diese 3 Schafe auf der Wiese stehen bleiben.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Rätsel: Ein Bauer hat 10 Schafe auf der Wiese. Alle bis auf 3 laufen weg. Wie viele bleiben da?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das große, runde Instrument im Orchester, auf das man mit zwei dicken Schlägeln haut?', 'Die Harfe', 'Die Oboe', 'Die Pauke', 'Die Geige', 'C', 'hard', 'Eine Pauke sieht aus wie ein riesiger Kupferkessel, über den ein festes Fell gespannt ist. Mit einem Pedal unten am Fuß kann der Musiker die Spannung ändern und sogar verschiedene Tonhöhen spielen!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das große, runde Instrument im Orchester, auf das man mit zwei dicken Schlägeln haut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben fast alle modernen Schulranzen breite, glänzende Streifen aus silbernem Stoff außen dran?', 'Damit der Ranzen leichter wird', 'Damit kein Regen hineinkommt', 'Damit Bücher innen nicht rutschen', 'Damit Autos Kinder im Dunkeln sehen', 'D', 'hard', 'Diese silbernen Reflektoren werfen das Licht von Autoscheinwerfern direkt zurück wie kleine Katzenaugen. So erkennen Autofahrer dich an dunklen Wintermorgen schon aus über hundert Metern Entfernung!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben fast alle modernen Schulranzen breite, glänzende Streifen aus silbernem Stoff außen dran?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Tier leuchtet im warmen Sommerabend wie ein winziger fliegender Stern im Gebüsch?', 'Das Glühwürmchen', 'Der Marienkäfer', 'Die Honigbiene', 'Die Waldameise', 'A', 'hard', 'Glühwürmchen sind kleine Käfer, die mit einem besonderen Leuchtstoff in ihrem Bauch kaltes gelbgrünes Licht einschalten können. So finden sie in der dunklen Sommernacht ganz leicht einen Partner.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Tier leuchtet im warmen Sommerabend wie ein winziger fliegender Stern im Gebüsch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine grüne Drache aus Musik und TV lebt in Grünland?', 'Ohnezahn', 'Tabaluga', 'Kokosnuss', 'Fuchur', 'B', 'hard', 'Tabaluga wurde vom Musiker Peter Maffay und seinen Freunden erfunden. In seinen Abenteuern lernt der kleine grüne Drache, was Freundschaft, Mut und Vernunft bedeuten.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine grüne Drache aus Musik und TV lebt in Grünland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die dünne, unsichtbare Lufthülle rund um unsere gesamte Erdkugel?', 'Milchstraße', 'Gravitation', 'Atmosphäre', 'Horizont', 'C', 'hard', 'Die Atmosphäre liegt wie eine schützende Decke aus Luft um die Erde. Sie gibt uns Sauerstoff zum Atmen, hält es nachts schön warm und lässt kleine Steinchen aus dem All als Sternschnuppen verglühen.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die dünne, unsichtbare Lufthülle rund um unsere gesamte Erdkugel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl kommt heraus, wenn du 20 genau in zwei gleich große Hälften teilst?', '5', '8', '12', '10', 'D', 'hard', 'Wenn zwei Kinder sich 20 Gummibärchen ganz gerecht teilen, bekommt jedes Kind genau 10 Stück. Denn 10 plus 10 ergibt zusammen genau 20!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl kommt heraus, wenn du 20 genau in zwei gleich große Hälften teilst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier schläft im Winter kopfüber hängend in kühlen Höhlen?', 'Die Fledermaus', 'Der Feldhase', 'Das Eichhörnchen', 'Der Maulwurf', 'A', 'hard', 'Im Winter finden Fledermäuse keine fliegenden Insekten mehr. Deshalb suchen sie sich frostfreie Höhlen, hängen sich mit ihren Krallen kopfüber fest und halten einen tiefen Winterschlaf bis zum Frühling.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier schläft im Winter kopfüber hängend in kühlen Höhlen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum riecht es im Wald nach einem warmen Sommerregen oft besonders frisch und angenehm?', 'Weil die Bäume Parfüm versprühen', 'Weil Regentropfen Waldduft aufwirbeln', 'Weil der Regen nach Zitrone schmeckt', 'Weil die Blumen alle gleichzeitig blühen', 'B', 'hard', 'Auf trockener Erde und Blättern sammeln sich feine natürliche Duftstoffe. Wenn die ersten Regentropfen auf den Boden platschen, wirbeln sie winzige Luftbläschen voller herrlichem Erd- und Waldduft hoch in die Luft!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum riecht es im Wald nach einem warmen Sommerregen oft besonders frisch und angenehm?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Entdecker segelte vor über 500 Jahren mit drei Schiffen los und erreichte Amerika?', 'Marco Polo', 'James Cook', 'Christoph Kolumbus', 'Roald Amundsen', 'C', 'hard', 'Eigentlich wollte Christoph Kolumbus im Jahr 1492 einen kürzeren Seeweg nach Indien finden, indem er immer nach Westen segelte. Stattdessen landete er auf Inseln in Amerika – deshalb nannte man die Menschen dort früher fälschlich Indianer.'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Entdecker segelte vor über 500 Jahren mit drei Schiffen los und erreichte Amerika?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Meerestier versteckt sich zum Schutz in leeren Schneckenhäusern?', 'Der Seestern', 'Der Seehund', 'Der Kugelfisch', 'Der Einsiedlerkrebs', 'D', 'hard', 'Weil der Hinterleib des Einsiedlerkrebses ganz weich ist, schlüpft er in ein gefundenes Schneckenhaus. Sobald er größer wird, zieht er einfach in ein geräumigeres Haus um!'
FROM public.topics t WHERE t.name = 'Kids 6-8 J.'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Meerestier versteckt sich zum Schutz in leeren Schneckenhäusern?'
);

COMMIT;
