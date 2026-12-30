-- Neues Spezialthema: We were on a break! (250 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('We were on a break!', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher amerikanischen Metropole spielt die Kult-Sitcom „Friends“?', 'Boston City', 'Los Angeles', 'Chicago City', 'New York City', 'D', 'easy', 'Obwohl „Friends“ in Los Angeles im Studio gedreht wurde, spielt die gesamte Serie im New Yorker Stadtteil Greenwich Village.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher amerikanischen Metropole spielt die Kult-Sitcom „Friends“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Beruf übt Ross Geller in der Serie mit großer Leidenschaft aus?', 'Archäologe', 'Paläontologe', 'Astronom', 'Geologe', 'B', 'easy', 'Ross ist Paläontologe, liebt Dinosaurier über alles und unterrichtet später sogar an der New York University.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Beruf übt Ross Geller in der Serie mit großer Leidenschaft aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Phoebes weltberühmter, eigenwilliger Gitarren-Hit im Café?', 'Lazy Dog', 'Happy Bird', 'Smelly Cat', 'Crazy Fish', 'C', 'easy', '„Smelly Cat, Smelly Cat, what are they feeding you?“ – Phoebes Kultlied wird sogar als Werbejingle für Katzenstreu entdeckt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Phoebes weltberühmter, eigenwilliger Gitarren-Hit im Café?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Mit welchem legendären Flirtspruch begrüßt Joey Tribbiani fast jede Frau?', 'What’s up?', 'Hey there!', 'Nice to meet!', 'How you doin’?', 'D', 'easy', 'Joeys charmantes „How you doin’?“ (auf Deutsch: „Na, wie geht’s denn so?“) ist einer der berühmtesten Serien-Sprüche überhaupt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Mit welchem legendären Flirtspruch begrüßt Joey Tribbiani fast jede Frau?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Hauptfiguren in „Friends“ sind leibliche Geschwister?', 'Ross und Monica', 'Joey und Rachel', 'Phoebe und Ross', 'Rachel und Monica', 'A', 'easy', 'Ross und Monica Geller sind Bruder und Schwester – und liefern sich regelmäßig herrlich ehrgeizige Geschwister-Wettkämpfe.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Hauptfiguren in „Friends“ sind leibliche Geschwister?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Beruf übt Monica Geller aus, weshalb in ihrer Wohnung immer perfekt gekocht wird?', 'Bäckerin', 'Köchin', 'Kellnerin', 'Ärztin', 'B', 'easy', 'Monica arbeitet sich von kleinen Diners bis zur Chefköchin in edlen New Yorker Restaurants hoch.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Beruf übt Monica Geller aus, weshalb in ihrer Wohnung immer perfekt gekocht wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das bekannte Titellied von „Friends“ von der Band The Rembrandts?', 'Stand by Me', 'Best of Friends', 'I’ll Be There for You', 'Always Together', 'C', 'easy', 'Das viermalige Mitklatschen direkt nach der ersten Strophe von „I’ll Be There for You“ gehört für Fans fest dazu.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das bekannte Titellied von „Friends“ von der Band The Rembrandts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche markante Farbe hat die berühmte große Couch der sechs Freunde im Café?', 'Dunkelgrün', 'Knallrot', 'Himmelblau', 'Orange', 'D', 'easy', 'Das orangefarbene Sofa im Central Perk stand sogar bei einem „Reserved“-Schild fast immer wundersamerweise für die sechs Freunde frei.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche markante Farbe hat die berühmte große Couch der sechs Freunde im Café?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin verkörpert Rachel Green in allen zehn Staffeln?', 'Jennifer Aniston', 'Courteney Cox', 'Lisa Kudrow', 'Reese Witherspoon', 'A', 'easy', 'Jennifer Anistons Frisur aus den ersten Staffeln wurde als „The Rachel“ zu einem der meistkopierten Haarschnitte der 90er.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin verkörpert Rachel Green in allen zehn Staffeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Traum-Beruf verfolgt Joey Tribbiani die gesamte Serie hindurch?', 'Musiker', 'Schauspieler', 'Sportler', 'Fotograf', 'B', 'easy', 'Joey kämpft sich durch unzählige schräge Castings und feiert als Dr. Drake Ramoray seinen größten TV-Erfolg.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Traum-Beruf verfolgt Joey Tribbiani die gesamte Serie hindurch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat die berühmte Wohnungstür von Monica und Rachel mit dem gelben Rahmen?', 'Hellblau', 'Dunkelgrün', 'Lila', 'Gelb', 'C', 'easy', 'Die violette Tür mit dem goldenen Bilderrahmen rund um den Türspion ist das bekannteste Erkennungszeichen der Serie.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat die berühmte Wohnungstür von Monica und Rachel mit dem gelben Rahmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der platinblonde Café-Manager, der heimlich unsterblich in Rachel verliebt ist?', 'Richard', 'Mike', 'Paolo', 'Gunther', 'D', 'easy', 'Gunther (gespielt von James Michael Tyler) taucht in fast 150 Folgen auf – ursprünglich wurde er nur gecastet, weil er die Espressomaschine bedienen konnte!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der platinblonde Café-Manager, der heimlich unsterblich in Rachel verliebt ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen berühmten Satz wiederholt Ross immer wieder, wenn es um seine Trennung von Rachel geht?', 'We were on a break!', 'It was a misunderstanding!', 'You never called back!', 'We never really broke up!', 'A', 'easy', 'Die Frage, ob Ross und Rachel wirklich „eine Pause“ hatten, gilt als eine der berühmtesten Streitfragen der TV-Geschichte.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen berühmten Satz wiederholt Ross immer wieder, wenn es um seine Trennung von Rachel geht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche zwei ungewöhnlichen Haustiere halten Joey und Chandler gemeinsam in ihrer Wohnung?', 'Hund und Katze', 'Küken und Ente', 'Hase und Igel', 'Frosch und Maus', 'B', 'easy', 'Das Küken (später ein lauter Hahn) und die Ente werden zu festen Mitbewohnern in der Männer-WG.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche zwei ungewöhnlichen Haustiere halten Joey und Chandler gemeinsam in ihrer Wohnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Ross Gellers kleines Kapuzineräffchen in der ersten Staffel?', 'Bobo', 'Charlie', 'Marcel', 'Louie', 'C', 'easy', 'Marcel liebt den Song „The Lion Sleeps Tonight“ und wird später sogar ein berühmter Filmstar in Hollywood!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Ross Gellers kleines Kapuzineräffchen in der ersten Staffel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde teilt laut eigener eiserner Regel grundsätzlich niemals sein Essen?', 'Chandler', 'Ross', 'Monica', 'Joey', 'D', 'easy', '„Joey doesn’t share food!“ – wehe, jemand schnappt sich auch nur eine einzige Pommes von Joeys Teller!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde teilt laut eigener eiserner Regel grundsätzlich niemals sein Essen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die kleine Tochter von Rachel und Ross, die am Ende von Staffel 8 geboren wird?', 'Emma', 'Ella', 'Chloe', 'Sophie', 'A', 'easy', 'Eigentlich hatte Monica den Namen „Emma“ jahrelang für ihre eigene künftige Tochter reserviert, schenkt ihn aber großzügig ihrer besten Freundin Rachel.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die kleine Tochter von Rachel und Ross, die am Ende von Staffel 8 geboren wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Spieletisch steht statt eines normalen Esstischs bei Joey und Chandler?', 'Billardtisch', 'Kickertisch', 'Pingpongtisch', 'Airhockeytisch', 'B', 'easy', 'Der geliebte Kickertisch überlebt fast alle zehn Staffeln – bis Monica und Chandler ihn im Finale zersägen müssen, um das Küken und die Ente zu retten.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Spieletisch steht statt eines normalen Esstischs bei Joey und Chandler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Freunde heiraten in Staffel 7 und bleiben bis zum Serienende glücklich zusammen?', 'Joey und Phoebe', 'Ross und Rachel', 'Monica und Chandler', 'Chandler und Rachel', 'C', 'easy', 'Die heimliche Romanze zwischen Monica und Chandler begann 1998 auf Ross’ Hochzeit in London und wurde zum Herzstück der zweiten Serienhälfte.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Freunde heiraten in Staffel 7 und bleiben bis zum Serienende glücklich zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Job ist Rachels allererste eigene Arbeit, nachdem sie ihre Kreditkarten zerschneidet?', 'Verkäuferin', 'Sekretärin', 'Köchin', 'Kellnerin', 'D', 'easy', 'Rachel fängt als reichlich chaotische Kellnerin im Central Perk an, bevor sie später groß in der Modebranche Karriere macht.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Job ist Rachels allererste eigene Arbeit, nachdem sie ihre Kreditkarten zerschneidet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Staffeln wurden von der Kultserie „Friends“ insgesamt gedreht?', '10 Staffeln', '8 Staffeln', '12 Staffeln', '7 Staffeln', 'A', 'easy', '„Friends“ lief genau zehn Jahre lang von September 1994 bis Mai 2004 auf dem US-Sender NBC.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Staffeln wurden von der Kultserie „Friends“ insgesamt gedreht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Schauspieler spielte den sarkastischen Chandler Bing?', 'Matt LeBlanc', 'Matthew Perry', 'David Schwimmer', 'Paul Rudd', 'B', 'easy', 'Matthew Perry prägte Chandlers unverwechselbaren Sprachrhythmus („Could I BE wearing any more clothes?“) maßgeblich selbst.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Schauspieler spielte den sarkastischen Chandler Bing?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Phoebes eineiige, aber völlig gefühlskalte Zwillingsschwester?', 'Regina', 'Janice', 'Ursula', 'Mona', 'C', 'easy', 'Lisa Kudrow spielte beide Rollen – Ursula war ursprünglich schon ihre Figur in der Sitcom „Verrückt nach dir“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Phoebes eineiige, aber völlig gefühlskalte Zwillingsschwester?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Mit welchem lauten, nasalen Ausruf kündigt sich Chandlers On-off-Freundin Janice immer an?', 'No way!', 'Hey honey!', 'Surprise!', 'Oh. My. God!', 'D', 'easy', 'Sobald Janice (Maggie Wheeler) ihr legendäres „Oh. My. God!“ samt Maschinengewehr-Lache anstimmt, wissen Fans sofort Bescheid.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Mit welchem lauten, nasalen Ausruf kündigt sich Chandlers On-off-Freundin Janice immer an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem festlichen Kleid stürmt Rachel in der allerersten Folge völlig aufgelöst ins Café?', 'Im Brautkleid', 'Im Ballkleid', 'Im Abendkleid', 'Im Sommerkleid', 'A', 'easy', 'Rachel ist gerade ihrem Verlobten Barry direkt vor dem Altar davongelaufen und sucht Zuflucht bei ihrer Schulfreundin Monica.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem festlichen Kleid stürmt Rachel in der allerersten Folge völlig aufgelöst ins Café?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Modemarke ist in späteren Staffeln Rachels großer Traum-Arbeitgeber?', 'Gucci', 'Ralph Lauren', 'Versace', 'Prada', 'B', 'easy', 'Nach Stationen bei Fortunata Fashions und Bloomingdale’s steigt Rachel bei Ralph Lauren zur Führungskraft auf.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Modemarke ist in späteren Staffeln Rachels großer Traum-Arbeitgeber?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Joeys heiß geliebter Plüsch-Pinguin, ohne den er nur ungern einschläft?', 'Pingu', 'Fluffy', 'Hugsy', 'Snuggles', 'C', 'easy', 'Joey weigert sich sogar, seinen geliebten „Bedtime Penguin Pal“ Hugsy an Baby Emma abzugeben!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Joeys heiß geliebter Plüsch-Pinguin, ohne den er nur ungern einschläft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Ross’ kleiner Sohn aus seiner ersten Ehe mit Carol?', 'Jack', 'Sam', 'Max', 'Ben', 'D', 'easy', 'Ben wird am Ende der ersten Staffel geboren und später unter anderem von Kinderstar Cole Sprouse gespielt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Ross’ kleiner Sohn aus seiner ersten Ehe mit Carol?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde hat einen extremen Putz- und Ordnungsfimmel?', 'Monica', 'Phoebe', 'Joey', 'Rachel', 'A', 'easy', 'Monica sortiert sogar Handtücher in elf verschiedene Kategorien – nur ihr geheimer Schrank hinter der grünen Tür ist völlig chaotisch!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde hat einen extremen Putz- und Ordnungsfimmel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Beruf übt Phoebe Buffay die meiste Zeit der Serie aus?', 'Yogalehrerin', 'Masseurin', 'Floristin', 'Friseurin', 'B', 'easy', 'Phoebe arbeitet als Masseurin – und verheimlicht vor Rachel zeitweise, dass sie für eine große Kette arbeitet, die sie eigentlich verachtet.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Beruf übt Phoebe Buffay die meiste Zeit der Serie aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Schauspieler spielte den gutmütigen Joey Tribbiani?', 'David Schwimmer', 'Matthew Perry', 'Matt LeBlanc', 'Paul Rudd', 'C', 'easy', 'Nach dem Ende von „Friends“ bekam Matt LeBlanc als einziger der sechs Stars sogar ein eigenes Spin-off namens „Joey“.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Schauspieler spielte den gutmütigen Joey Tribbiani?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher europäischen Hauptstadt findet Ross’ zweite Hochzeit (mit Emily) statt?', 'Paris', 'Rom', 'Dublin', 'London', 'D', 'easy', 'In London passieren gleich zwei legendäre Dinge: Monica und Chandler kommen zusammen – und Ross sagt am Altar den falschen Namen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher europäischen Hauptstadt findet Ross’ zweite Hochzeit (mit Emily) statt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen falschen Namen sagt Ross aus Versehen am Altar bei seiner Hochzeit mit Emily?', 'Rachel', 'Carol', 'Monica', 'Phoebe', 'A', 'easy', '„I, Ross, take thee, Rachel…“ – einer der schockierendsten und witzigsten Cliffhanger der gesamten Fernsehgeschichte!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen falschen Namen sagt Ross aus Versehen am Altar bei seiner Hochzeit mit Emily?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort brüllt Ross immer wieder verzweifelt im engen Treppenhaus beim Sofa-Umzug?', 'Stop!', 'Pivot!', 'Push!', 'Turn!', 'B', 'easy', '„Pivot! Pivot! Pivot!“ (auf Deutsch: „Drehen!“) gehört zu den legendärsten Slapstick-Szenen der ganzen Serie.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort brüllt Ross immer wieder verzweifelt im engen Treppenhaus beim Sofa-Umzug?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin verkörperte die perfektionistische Monica Geller?', 'Lisa Kudrow', 'Jennifer Aniston', 'Courteney Cox', 'Maggie Wheeler', 'C', 'easy', 'Ursprünglich wollten die Produzenten Courteney Cox für die Rolle der Rachel – sie bestand aber selbst darauf, Monica zu spielen.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin verkörperte die perfektionistische Monica Geller?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher US-Spielerstadt heiraten Ross und Rachel in Staffel 5 versehentlich im Rausch?', 'Miami', 'Reno', 'Atlantic City', 'Las Vegas', 'D', 'easy', 'Völlig betrunken und mit Edding im Gesicht bemalt stolpern Ross und Rachel in Las Vegas frisch verheiratet aus einer kleinen Kapelle.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher US-Spielerstadt heiraten Ross und Rachel in Staffel 5 versehentlich im Rausch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Ehen lässt Ross Geller im Laufe der Serie scheiden?', 'Drei Ehen', 'Zwei Ehen', 'Vier Ehen', 'Eine Ehe', 'A', 'easy', 'Carol, Emily und Rachel – Ross’ drei Scheidungen („The Divorce Force“) sind ein ewiger Running Gag unter den Freunden.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Ehen lässt Ross Geller im Laufe der Serie scheiden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin spielte die herrlich exzentrische Phoebe Buffay?', 'Courteney Cox', 'Lisa Kudrow', 'Jennifer Aniston', 'Christina Applegate', 'B', 'easy', 'Lisa Kudrow war 1998 die allererste der sechs Hauptdarsteller, die für „Friends“ einen Emmy gewann.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin spielte die herrlich exzentrische Phoebe Buffay?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Schauspieler verkörperte den liebenswerten Paläontologen Ross Geller?', 'Matt LeBlanc', 'Matthew Perry', 'David Schwimmer', 'Hank Azaria', 'C', 'easy', 'Die Rolle des Ross wurde den Serienmachern zufolge von Anfang an speziell für David Schwimmer geschrieben – er führte auch bei zehn Folgen Regie.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Schauspieler verkörperte den liebenswerten Paläontologen Ross Geller?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher bekannten Seifenoper spielt Joey seine Paraderolle als Neurochirurg Dr. Drake Ramoray?', 'General Hospital', 'All My Children', 'Sunset Beach', 'Days of Our Lives', 'D', 'easy', '„Days of Our Lives“ (Zeit der Sehnsucht) ist eine echte US-Seifenoper – und Jennifer Anistons realer Vater John Aniston spielte dort jahrzehntelang mit!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher bekannten Seifenoper spielt Joey seine Paraderolle als Neurochirurg Dr. Drake Ramoray?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der liebevolle Pianist (gespielt von Paul Rudd), den Phoebe in der letzten Staffel heiratet?', 'Mike Hannigan', 'David Minsk', 'Richard Burke', 'Gary Polizist', 'A', 'easy', 'Joey hatte vergessen, ein Blind Date für Phoebe zu organisieren, und rief im Café einfach laut „Mike!“ – so lernte Phoebe die Liebe ihres Lebens kennen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der liebevolle Pianist (gespielt von Paul Rudd), den Phoebe in der letzten Staffel heiratet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte italienische Gericht bestellt Joey oft gleich doppelt („The Joey Special“)?', 'Zwei Lasagnen', 'Zwei Pizzen', 'Zwei Pastateller', 'Zwei Tiramisus', 'B', 'easy', '„The Joey Special“ heißt in der Pizzeria schlicht: zwei ganze Pizzen für eine Person!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte italienische Gericht bestellt Joey oft gleich doppelt („The Joey Special“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große US-Familienfest ist in fast jeder „Friends“-Staffel Anlass für eine legendäre Kultfolge?', 'Halloween', 'Osterfest', 'Thanksgiving', 'Neujahrsfest', 'C', 'easy', 'Ob der Truthahn auf dem Kopf, Football im Park oder Rachels verunglücktes Trifle – die Thanksgiving-Folgen gehören zu den beliebtesten Episoden.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große US-Familienfest ist in fast jeder „Friends“-Staffel Anlass für eine legendäre Kultfolge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welche europäische Metropole will Rachel im Serienfinale für einen Traumjob ziehen?', 'London', 'Mailand', 'Rom', 'Paris', 'D', 'easy', '„I got off the plane“ – als Rachel doch noch bei Ross vor der Tür steht, flossen bei Millionen Zuschauern weltweit die Tränen.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welche europäische Metropole will Rachel im Serienfinale für einen Traumjob ziehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den geheimnisvollen Nachbarn gegenüber von Monicas Fenster, der immer unbekleidet ist?', 'Ugly Naked Guy', 'Crazy Window Man', 'Old Neighbor Bob', 'Naked Pete', 'A', 'easy', 'Ugly Naked Guy ist ein ewiger Running Gag – später übernimmt Ross seine Wohnung (nachdem er mit ihm zusammen nackt Muffins gegessen hat!).'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den geheimnisvollen Nachbarn gegenüber von Monicas Fenster, der immer unbekleidet ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden bequemen Möbelstücke lieben Joey und Chandler in ihrem Wohnzimmer über alles?', 'Zwei Hängematten', 'Zwei Ledersessel', 'Zwei Sitzsäcke', 'Zwei Klappbetten', 'B', 'easy', 'Ihre ausklappbaren Barcalounger-Relaxsessel (darunter Joeys geliebte „Rosita“) sind für die beiden das höchste Glück auf Erden.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden bequemen Möbelstücke lieben Joey und Chandler in ihrem Wohnzimmer über alles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche riesige weiße Keramikfigur kauft Joey für seine und Chandlers Wohnung?', 'Einen weißen Löwen', 'Einen weißen Adler', 'Einen weißen Hund', 'Einen weißen Bären', 'C', 'easy', 'Der riesige weiße Keramik-Windhund („Pat the Dog“) gehörte in Wirklichkeit Jennifer Aniston, die ihn der Produktion fürs Set geliehen hatte!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche riesige weiße Keramikfigur kauft Joey für seine und Chandlers Wohnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man Chandlers berühmte Art, in unangenehmen Momenten sofort Witze zu reißen?', 'Flirten', 'Prahlen', 'Singen', 'Sarkasmus', 'D', 'easy', '„I’m not great at the advice. Can I interest you in a sarcastic comment?“ fasst Chandlers Charakter in einem Satz perfekt zusammen.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man Chandlers berühmte Art, in unangenehmen Momenten sofort Witze zu reißen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Kinder bekommen Monica und Chandler überraschend im großen Serienfinale durch Adoption?', 'Zwillinge', 'Drillinge', 'Einen Jungen', 'Ein Mädchen', 'A', 'easy', 'Leihmutter Erica bekommt völlig unerwartet Zwillinge – Monica und Chandler nennen sie Jack und Erica.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Kinder bekommen Monica und Chandler überraschend im großen Serienfinale durch Adoption?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Musikinstrument spielt Phoebe bei ihren Auftritten im Central Perk fast immer?', 'Klavier', 'Gitarre', 'Geige', 'Ukulele', 'B', 'easy', 'Lustiges Detail: Lisa Kudrow hasste das Gitarrespielen anfangs und lernte absichtlich nur ein paar einfache Akkorde – genau das passte perfekt zu Phoebe!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Musikinstrument spielt Phoebe bei ihren Auftritten im Central Perk fast immer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr lief die allererste Folge von „Friends“ im amerikanischen Fernsehen?', '1992', '1996', '1994', '1998', 'C', 'easy', 'Am 22. September 1994 startete „The One Where Monica Gets a Roommate“ auf NBC und schrieb Fernsehgeschichte.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr lief die allererste Folge von „Friends“ im amerikanischen Fernsehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die beiden Eltern von Ross und Monica Geller?', 'Frank und Lily', 'Bob und Susan', 'Paul und Nora', 'Jack und Judy', 'D', 'easy', 'Jack (Elliott Gould) und Judy Geller (Christina Pickles) behandeln Ross stets wie ein Wunderkind, während Monica es ihrer Mutter selten recht machen kann.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die beiden Eltern von Ross und Monica Geller?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der deutlich ältere Augenarzt mit Schnurrbart, in den Monica in Staffel 2 schwer verliebt ist?', 'Richard Burke', 'Pete Becker', 'Paul Stevens', 'Joshua Burgin', 'A', 'easy', 'Tom Selleck spielte Dr. Richard Burke – die Beziehung endet herzzerreißend nur deshalb, weil Monica Kinder möchte und Richard schon Großvater ist.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der deutlich ältere Augenarzt mit Schnurrbart, in den Monica in Staffel 2 schwer verliebt ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort steht im englischen Originaltitel fast jeder einzelnen „Friends“-Episode ganz am Anfang?', 'The Episode', 'The One', 'The Story', 'The Day', 'B', 'easy', 'Die Macher wollten die Folgen so nennen, wie Fans im Alltag über sie sprechen: „Die Folge, in der…“ („The One Where…“ / „The One With…“).'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort steht im englischen Originaltitel fast jeder einzelnen „Friends“-Episode ganz am Anfang?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ziehen sich Joey und Monica an Thanksgiving einmal als witzige Überraschung über den Kopf?', 'Einen Kürbis', 'Einen Kochtopf', 'Einen Truthahn', 'Eine Melone', 'C', 'easy', 'Als Monica mit einem rohen Truthahn samt gelber Sonnenbrille auf dem Kopf tanzt, rutscht Chandler erstmals ein „I love you“ heraus!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ziehen sich Joey und Monica an Thanksgiving einmal als witzige Überraschung über den Kopf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Joeys liebstes, riesiges Fleischbällchen-Brot, das er wie ein Baby beschützt?', 'Cheeseburger', 'Hotdog-Sub', 'Steak-Wrap', 'Meatball Sub', 'D', 'easy', 'Bei einer Polizeistreife mit Gary wirft sich Joey heldenhaft vor ein vermeintliches Schussgeräusch – nur um sein geliebtes Meatball Sub zu retten!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Joeys liebstes, riesiges Fleischbällchen-Brot, das er wie ein Baby beschützt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde wuchs zeitweise als Straßenkind auf, nachdem seine Mutter starb?', 'Phoebe', 'Joey', 'Chandler', 'Rachel', 'A', 'easy', 'Phoebe lebte als Jugendliche in einem ausgebrannten Buick LeSabre und überfiel sogar einmal den jungen Ross – und klaute ihm seinen Comic „Science Boy“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde wuchs zeitweise als Straßenkind auf, nachdem seine Mutter starb?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was vergessen alle fünf Freunde bei einem lustigen Ratespiel über Chandlers Beruf ständig?', 'Sein Gehalt', 'Seinen Beruf', 'Sein Büro', 'Seinen Chef', 'B', 'easy', 'Rachel tippt in der legendären Quiz-Folge verzweifelt auf „Transponster!“ – „Das ist nicht mal ein Wort!“ schreit Monica.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was vergessen alle fünf Freunde bei einem lustigen Ratespiel über Chandlers Beruf ständig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Fest feiern die sechs Freunde in Staffel 10 im verschneiten Freien vor dem Central Perk?', 'Monicas Geburtstag', 'Rachels Abschied', 'Phoebes Hochzeit', 'Neujahr 2004', 'C', 'easy', 'Wegen eines Schneesturms heiraten Phoebe und Mike spontan romantisch draußen im Schnee – und Joey traut die beiden sogar offiziell!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Fest feiern die sechs Freunde in Staffel 10 im verschneiten Freien vor dem Central Perk?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Sportart spielen die sechs Freunde in einer kultigen Thanksgiving-Folge im Park?', 'Basketball', 'Baseball', 'Volleyball', 'American Football', 'D', 'easy', 'Beim Kampf um den „Geller Cup“ (eigentlich eine alte Troll-Puppe auf einem Holzbrett!) bricht der ganze alte Geschwister-Ehrgeiz zwischen Ross und Monica wieder aus.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Sportart spielen die sechs Freunde in einer kultigen Thanksgiving-Folge im Park?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verlieren Monica und Rachel in Staffel 4 bei einer großen Wissenswette gegen Joey und Chandler?', 'Ihre große Wohnung', 'Ihr geliebtes Auto', 'Ihren Urlaubsflug', 'Ihren Fernseher', 'A', 'easy', 'Weil sie Chandlers Beruf nicht erraten, müssen Monica und Rachel ihre geliebte große Wohnung gegen die kleine Männer-WG tauschen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verlieren Monica und Rachel in Staffel 4 bei einer großen Wissenswette gegen Joey und Chandler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die erste Ehefrau von Ross, die sich in der Pilotfolge von ihm trennt?', 'Susan', 'Carol', 'Emily', 'Mona', 'B', 'easy', 'Carol Willick verliebt sich in Susan Bunch – Ross, Carol und Susan ziehen später gemeinsam ihren Sohn Ben groß.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die erste Ehefrau von Ross, die sich in der Pilotfolge von ihm trennt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land erfindet Chandler aus Verzweiflung, um seiner Ex-Freundin Janice zu entkommen?', 'Island', 'Oman', 'Jemen', 'Peru', 'C', 'easy', 'Weil Janice ihn bis ans Gate begleitet, muss Chandler tatsächlich ein Ticket nach „15 Yemen Road, Yemen“ kaufen und losfliegen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land erfindet Chandler aus Verzweiflung, um seiner Ex-Freundin Janice zu entkommen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde war als Teenager deutlich übergewichtig und trug früher eine schrille 80er-Frisur?', 'Rachel', 'Phoebe', 'Joey', 'Monica', 'D', 'easy', 'In den Rückblenden-Folgen sieht man die junge Monica, den Lockenkopf-Ross und Rachel noch vor ihrer Nasen-OP.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde war als Teenager deutlich übergewichtig und trug früher eine schrille 80er-Frisur?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin spielte als Gaststar Rachels urkomisch egoistische Schwester Amy?', 'Christina Applegate', 'Reese Witherspoon', 'Winona Ryder', 'Julia Roberts', 'A', 'easy', 'Christina Applegate gewann für ihre urkomisch egoistische Rolle als Rachels Schwester Amy Green sogar den Emmy!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin spielte als Gaststar Rachels urkomisch egoistische Schwester Amy?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche andere bekannte Oscar-Preisträgerin spielte Rachels jüngere, verwöhnte Schwester Jill?', 'Christina Applegate', 'Reese Witherspoon', 'Cameron Diaz', 'Drew Barrymore', 'B', 'easy', 'Reese Witherspoon sorgte als Jill Green für Chaos, als sie aus Trotz kurzzeitig sogar mit Ross ausging.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche andere bekannte Oscar-Preisträgerin spielte Rachels jüngere, verwöhnte Schwester Jill?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem bekannten Möbelhaus kauft Rachel heimlich Möbel, obwohl Phoebe Möbelketten hasst?', 'IKEA', 'Crate & Barrel', 'Pottery Barn', 'West Elm', 'C', 'easy', 'Rachel redet Phoebe ein, der „Apotheker-Tisch“ von Pottery Barn sei ein altes Flohmarkt-Erbstück aus längst vergangenen Tagen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem bekannten Möbelhaus kauft Rachel heimlich Möbel, obwohl Phoebe Möbelketten hasst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht Chandler im großen Serienfinale zusammen mit Monica, als die Zwillinge da sind?', 'Sie ziehen nach Paris', 'Sie ziehen nach Tulsa', 'Sie ziehen nach London', 'Sie ziehen in ein Haus', 'D', 'easy', 'Monica und Chandler kaufen ein Haus im New Yorker Vorort – inklusive einem eigenen „Joey-Zimmer“ über der Garage!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht Chandler im großen Serienfinale zusammen mit Monica, als die Zwillinge da sind?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Schlüssel legen die sechs Freunde in der allerletzten Szene symbolisch auf Monicas Küchentheke?', 'Sechs Schlüssel', 'Zwei Schlüssel', 'Vier Schlüssel', 'Drei Schlüssel', 'A', 'easy', 'Alle sechs hatten über zehn Jahre hinweg ihren eigenen Schlüssel zu Monicas Wohnung – ein Gänsehaut-Abschiedsmoment.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Schlüssel legen die sechs Freunde in der allerletzten Szene symbolisch auf Monicas Küchentheke?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen allerletzten Satz sagt Chandler Bing in der finalen Szene der gesamten Serie?', 'Sounds good!', 'Sure. Where?', 'Central Perk!', 'I’ll pay!', 'B', 'easy', 'Auf Rachels „Sollen wir noch einen Kaffee trinken gehen?“ antwortet Chandler trocken-sarkastisch: „Klar. Wo?“ – das letzte Wort der gesamten Serie!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen allerletzten Satz sagt Chandler Bing in der finalen Szene der gesamten Serie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die 2021 erschienene Sondersendung, die alle sechs Stars ans Original-Set zurückbrachte?', 'Friends Forever', 'Friends Returns', 'Friends: The Reunion', 'Friends 2021', 'C', 'easy', 'In „Friends: The Reunion“ (moderiert von James Corden) erinnerten sich alle sechs Stars emotional an gemeinsame Szenen und spielten sogar das Wohnungs-Quiz nach.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die 2021 erschienene Sondersendung, die alle sechs Stars ans Original-Set zurückbrachte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der grummelige alte Nachbar direkt unter Monica, der ständig mit dem Besen an die Decke klopft?', 'Mr. Treeger', 'Mr. Zelner', 'Mr. Waltham', 'Mr. Heckles', 'D', 'easy', 'Mr. Heckles beschwert sich über den angeblichen Lärm („You’re disturbing my oboe practice!“) und vermacht Monica und Rachel am Ende sein ganzes Gerümpel.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der grummelige alte Nachbar direkt unter Monica, der ständig mit dem Besen an die Decke klopft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde behauptet im Lebenslauf, fließend Französisch zu sprechen?', 'Joey', 'Ross', 'Chandler', 'Monica', 'A', 'easy', 'Phoebes verzweifelter Versuch, Joey „Je m’appelle Claude“ beizubringen („Mi pu pu“!), zählt zu den witzigsten Szenen der 10. Staffel!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde behauptet im Lebenslauf, fließend Französisch zu sprechen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der superfreundliche Hausmeister des Wohnhauses, mit dem Joey sogar heimlich Gesellschaftstanz übt?', 'Mr. Heckles', 'Mr. Treeger', 'Gunther', 'Eddie', 'B', 'easy', 'Um zu verhindern, dass Mr. Treeger Monica und Rachel wegen illegaler Untervermietung kündigt, wird Joey sein Tanzpartner auf dem Dach!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der superfreundliche Hausmeister des Wohnhauses, mit dem Joey sogar heimlich Gesellschaftstanz übt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriose, haarlose Katze kauft Rachel in Staffel 5 für 1.000 Dollar, obwohl das Tier sie ständig kratzt?', 'Perserkatze', 'Siamkatze', 'Sphynx-Katze', 'Bengal-Katze', 'C', 'easy', 'Joey hält die nackte Sphynx-Katze Mrs. Whiskerson entsetzt für eine auf links gedrehte normale Katze oder eine seltsame Schlange!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriose, haarlose Katze kauft Rachel in Staffel 5 für 1.000 Dollar, obwohl das Tier sie ständig kratzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Hollywood-Star spielte in Staffel 8 einen alten Schulfreund von Ross, der Rachel hasst?', 'George Clooney', 'Tom Cruise', 'Matt Damon', 'Brad Pitt', 'D', 'easy', 'Brad Pitt (damals real mit Jennifer Aniston verheiratet!) gründete als Will Colbert in der Highschool den „I Hate Rachel Green Club“.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Hollywood-Star spielte in Staffel 8 einen alten Schulfreund von Ross, der Rachel hasst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches seltsame Dessert-Experiment verdirbt Rachel an Thanksgiving durch zusammengeklebte Kochbuchseiten?', 'Trifle mit Rindfleisch', 'Kuchen mit Knoblauch', 'Torte mit Thunfisch', 'Pudding mit Zwiebeln', 'A', 'easy', 'Weil zwei Buchseiten kleben, mischt Rachel englisches Trifle mit Shepherd’s Pie (Rindfleisch, Erbsen und Zwiebeln) – nur Joey findet es köstlich!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches seltsame Dessert-Experiment verdirbt Rachel an Thanksgiving durch zusammengeklebte Kochbuchseiten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kleidungsstück von Chandler zieht Joey in Staffel 3 aus Rache komplett übereinander an?', 'Alle Schuhe', 'Alle Kleider', 'Alle Hüte', 'Alle Mäntel', 'B', 'easy', '„Could I BE wearing any more clothes?“ – Joey trägt Chandlers kompletten Kleiderschrank auf einmal und macht sogar Ausfallschritte!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kleidungsstück von Chandler zieht Joey in Staffel 3 aus Rache komplett übereinander an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Weihnachtskostüm leiht sich Ross für Ben aus, als alle Weihnachtsmann-Kostüme weg sind?', 'Osterhase', 'Schneemann', 'Gürteltier', 'Känguru', 'C', 'easy', 'Als „Holiday Armadillo“ (Weihnachtsgürteltier) will Ross seinem Sohn Ben feierlich die Geschichte von Chanukka erklären!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Weihnachtskostüm leiht sich Ross für Ben aus, als alle Weihnachtsmann-Kostüme weg sind?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Action-Star spielte in Staffel 6 Paul Stevens, den strengen Vater von Ross’ junger Freundin?', 'Arnold S.', 'Sylvester S.', 'Harrison Ford', 'Bruce Willis', 'D', 'easy', 'Bruce Willis verlor angeblich eine Wette am Set von „Keine halben Sachen“ gegen Matthew Perry und spendete seine „Friends“-Gage komplett für wohltätige Zwecke!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Action-Star spielte in Staffel 6 Paul Stevens, den strengen Vater von Ross’ junger Freundin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was essen Rachel und Chandler in Staffel 7 voller Begeisterung mit Gabeln direkt vom Hausflur-Boden?', 'Käsekuchen', 'Schokokuchen', 'Apfelstrudel', 'Erdbeertorte', 'A', 'easy', 'Der köstliche Käsekuchen von Mama’s Little Bakery aus Chicago landet auf dem Boden – und Joey zückt sofort eine eigene Gabel aus seiner Jackentasche!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was essen Rachel und Chandler in Staffel 7 voller Begeisterung mit Gabeln direkt vom Hausflur-Boden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Babys trägt Phoebe in Staffel 4 als Leihmutter für ihren Halbbruder Frank Jr. und Alice aus?', 'Zwillinge', 'Drillinge', 'Vierlinge', 'Ein Mädchen', 'B', 'easy', 'Phoebe bringt die Drillinge Frank Jr. Jr., Leslie und Chandler (obwohl sich Chandler als Mädchen entpuppt!) zur Welt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Babys trägt Phoebe in Staffel 4 als Leihmutter für ihren Halbbruder Frank Jr. und Alice aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher peinliche Kosmetik-Unfall passiert Ross vor einem wichtigen Date in einer Sonnenbank-Kabine?', 'Er verbrennt sich', 'Er schläft ein', 'Doppelte Bräune vorn', 'Seine Haare färben', 'C', 'easy', 'Weil Ross „Mississippilessly?!“ zu langsam zählt, bekommt er zweimal die volle Ladung Selbstbräuner vorne ab und bleibt hinten schneeweiß!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher peinliche Kosmetik-Unfall passiert Ross vor einem wichtigen Date in einer Sonnenbank-Kabine?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kleidungsstück kauft sich Ross für ein Date, aus dem er im Badezimmer kaum noch herauskommt?', 'Lackschuhe', 'Seidenhemd', 'Samtanzug', 'Lederhose', 'D', 'easy', 'Mit Babypuder und Lotion mischt Ross in der Hitze eine klebrige Paste und ruft verzweifelt Joey per Telefon um Hilfe!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kleidungsstück kauft sich Ross für ein Date, aus dem er im Badezimmer kaum noch herauskommt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde hat eine riesige Angst vor Hunden, obwohl er sonst cool wirkt?', 'Chandler', 'Ross', 'Joey', 'Monica', 'A', 'easy', 'Obwohl Chandler Hunde eigentlich fürchtet, muss er in Staffel 7 heimlich Phoebes süßen Gasthund Clunkers in der Wohnung verstecken.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde hat eine riesige Angst vor Hunden, obwohl er sonst cool wirkt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches besondere Talent für extrem lautes, schrilles Spielen testet Ross auf einem schottischen Instrument?', 'Trompete', 'Dudelsack', 'Posaune', 'Geige', 'B', 'easy', 'Ross übt „Celebration“ auf dem Dudelsack für Monicas und Chandlers Hochzeit – und Phoebe „singt“ lauthals mit „Eeeeeeh!“.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches besondere Talent für extrem lautes, schrilles Spielen testet Ross auf einem schottischen Instrument?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wohin wird Chandler in Staffel 9 beruflich versetzt, weil er in einem Meeting kurz eingenickt ist?', 'Dallas', 'Chicago', 'Tulsa', 'Denver', 'C', 'easy', 'Weil Chandler im Halbschlaf zu allem „Ja“ nickt, leitet er plötzlich die Filiale in Tulsa (Oklahoma) – das „Paris von Oklahoma“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wohin wird Chandler in Staffel 9 beruflich versetzt, weil er in einem Meeting kurz eingenickt ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches wichtige Dokument schreibt Rachel nach der Trennung an Ross, über dem er beim Lesen einschläft?', 'Einen Vertrag', 'Ein Gedicht', 'Eine Liste', 'Einen Brief', 'D', 'easy', '„18 Seiten – vorne und hinten!“ – als Ross trotzdem zustimmt, ohne ihn ganz gelesen zu haben, bricht der nächste Streit los.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches wichtige Dokument schreibt Rachel nach der Trennung an Ross, über dem er beim Lesen einschläft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Joeys langjährige, kettenrauchende Talent-Agentin mit der markanten rauen Stimme?', 'Estelle Leonard', 'Janice Litman', 'Judy Geller', 'Nora Bing', 'A', 'easy', 'Schauspielerin June Gable spielte neben Estelle in Staffel 1 übrigens auch noch die Krankenschwester bei Bens Geburt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Joeys langjährige, kettenrauchende Talent-Agentin mit der markanten rauen Stimme?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Hollywood-Komiker spielte in Staffel 3 spontan mit Billy Crystal eine kurze Szene im Café?', 'Jim Carrey', 'Robin Williams', 'Eddie Murphy', 'Steve Martin', 'B', 'easy', 'Robin Williams und Billy Crystal drehten zufällig nebenan einen Film, schauten vorbei und improvisierten ihren legendären Auftritt komplett aus dem Stegreif!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Hollywood-Komiker spielte in Staffel 3 spontan mit Billy Crystal eine kurze Szene im Café?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche seltsame Zahn-Panne passiert Ross vor einem Date durch übertriebenes Bleaching?', 'Ein Zahn bricht', 'Zähne werden blau', 'Sie leuchten im Dunkeln', 'Er kann nicht reden', 'C', 'easy', 'Als das Schwarzlicht im Zimmer angeht, strahlen Ross’ Zähne so grell wie Neonröhren – „Demon! Demon!“'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche seltsame Zahn-Panne passiert Ross vor einem Date durch übertriebenes Bleaching?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wessen Haare explodieren im Urlaub auf Barbados durch die Luftfeuchtigkeit zu einem riesigen Afro?', 'Rachel', 'Phoebe', 'Joey', 'Monica', 'D', 'easy', 'Durch die tropische Luftfeuchtigkeit auf Barbados explodiert Monicas Frisur zu einem gigantischen Afro, sodass sie sich am Ende sogar Cornrows flechten lässt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wessen Haare explodieren im Urlaub auf Barbados durch die Luftfeuchtigkeit zu einem riesigen Afro?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Festessen im Büro wird Ross gestohlen, woraufhin er völlig die Nerven verliert?', 'Thanksgiving-Sandwich', 'Lasagne von Monica', 'Schokokuchen-Stück', 'Käse-Nudel-Auflauf', 'A', 'easy', '„MY SANDWICH?!“ – mit der legendären saftigen Brotscheibe in der Mitte („The Moist Maker“) treibt der Diebstahl Ross fast in den Zwangsurlaub!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Festessen im Büro wird Ross gestohlen, woraufhin er völlig die Nerven verliert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher liebevolle Physiker-Freund von Phoebe zieht für ein Forschungsstipendium nach Minsk?', 'Richard', 'David', 'Mike', 'Paolo', 'B', 'easy', 'Phoebes liebevoller Physiker-Freund David (gespielt von Hank Azaria) bekommt ein Forschungsstipendium in Minsk und kehrt später noch einmal zurück.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher liebevolle Physiker-Freund von Phoebe zieht für ein Forschungsstipendium nach Minsk?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort nutzt Ross als angeblichen Karate-Zustand totaler Wachsamkeit („Lachs-Hautrolle“)?', 'Karate', 'Sensei', 'Unagi', 'Sushi', 'C', 'easy', 'Während Ross stolz auf seine Schläfe tippt und „Unagi“ verkündet, erklären ihm Rachel und Phoebe trocken, dass Unagi einfach gegrillter Süßwasseraal ist!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort nutzt Ross als angeblichen Karate-Zustand totaler Wachsamkeit („Lachs-Hautrolle“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde kann auf Fotos grundsätzlich niemals normal lächeln?', 'Joey', 'Ross', 'Phoebe', 'Chandler', 'D', 'easy', 'Sobald eine Kamera auf Chandler gerichtet wird, verzieht sich sein Gesicht in eine verkrampfte Grimasse – für das Verlobungsfoto muss Joey einspringen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde kann auf Fotos grundsätzlich niemals normal lächeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch legt Joey immer ins Gefrierfach, sobald ihm die Handlung zu gruselig wird?', 'Shining', 'Dracula', 'Frankenstein', 'Es', 'A', 'easy', 'Immer wenn Stephen Kings „Shining“ zu unheimlich wird, wandert das Buch direkt ins Eisfach – später legt Rachel dort auch „Betty und ihre Schwestern“ ab!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch legt Joey immer ins Gefrierfach, sobald ihm die Handlung zu gruselig wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Schauspieler verkörperte Phoebes Ehemann Mike Hannigan ab der neunten Staffel?', 'Cole Sprouse', 'Paul Rudd', 'Alec Baldwin', 'Ben Stiller', 'B', 'easy', 'Paul Rudd sollte eigentlich nur für zwei Folgen bleiben, kam beim Publikum aber so gut an, dass Mike bis zum Finale Teil der Clique wurde.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Schauspieler verkörperte Phoebes Ehemann Mike Hannigan ab der neunten Staffel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf der bekannten Zaubertafel (Magna Doodle) innen an Joey und Chandlers Wohnungstür ständig zu sehen?', 'Die Telefonnummern', 'Die Einkaufsliste', 'Wechselnde Zeichnungen', 'Die Hausregeln', 'C', 'easy', 'In fast jeder einzelnen Folge versteckte ein Set-Mitarbeiter auf dem Magna Doodle eine neue witzige Zeichnung oder einen Insider-Spruch!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf der bekannten Zaubertafel (Magna Doodle) innen an Joey und Chandlers Wohnungstür ständig zu sehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Hauptfiguren bilden in allen zehn Staffeln den festen Kern von „Friends“?', 'Vier Freunde', 'Fünf Freunde', 'Sieben Freunde', 'Sechs Freunde', 'D', 'easy', 'Rachel, Monica, Phoebe, Joey, Chandler und Ross – alle sechs Darsteller verhandelten ab Staffel 3 solidarisch immer exakt dieselbe Gage!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Hauptfiguren bilden in allen zehn Staffeln den festen Kern von „Friends“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen urkomischen Decknamen benutzt Phoebe ständig für Telefonstreiche und Ausreden?', 'Regina Phalange', 'Princess Consuela', 'Ursula Buffay', 'Valerie Adams', 'A', 'medium', 'Sogar im Serienfinale löst Phoebe eine kleine Flugzeug-Panik aus, indem sie Rachel vor einer angeblich fehlenden „linken Phalange“ warnt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen urkomischen Decknamen benutzt Phoebe ständig für Telefonstreiche und Ausreden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen erfundenen Männernamen nennt Joey immer als sein Alter Ego bei Flirts und Geschichten?', 'Drake Ramoray', 'Ken Adams', 'Joseph Stalin', 'Hans Ramoray', 'B', 'medium', 'Mit der Rucksack-Geschichte aus Westeuropa („Mount Tibidabo“) und dem Namen Ken Adams bringt Joey sogar Ross und Rachel zum Lachen.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen erfundenen Männernamen nennt Joey immer als sein Alter Ego bei Flirts und Geschichten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen peinlichen zweiten Vornamen trägt Chandler Bing, über den alle anderen lachen?', 'Francis', 'Eustace', 'Muriel', 'Eugene', 'C', 'medium', 'Chandler Muriel Bing – er hasst seinen Zweitnamen so sehr, dass er ihn jahrelang streng geheim hielt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen peinlichen zweiten Vornamen trägt Chandler Bing, über den alle anderen lachen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welchen absurden Namen ist die TV-Zeitschrift adressiert, die Chandler und Joey immer bekommen?', 'Mr. Chandler Bing', 'Mrs. Monica Bing', 'Mr. Joey Tribbiani', 'Miss Chanandler Bong', 'D', 'medium', 'Genau diese Frage („Actually, it’s MISS Chanandler Bong!“) kostet Rachel und Monica in Staffel 4 beim Wohnungs-Quiz fast den Sieg!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welchen absurden Namen ist die TV-Zeitschrift adressiert, die Chandler und Joey immer bekommen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Zahlen prangen über fast die gesamte Serie an den Türen von Monica und Joey?', '20 und 19', '10 und 11', '4 und 5', '24 und 25', 'A', 'medium', 'In den allerersten Folgen der 1. Staffel waren es noch 5 und 4 – die Macher änderten sie rasch auf 20 und 19, weil die Wohnungen hoch oben im Haus liegen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Zahlen prangen über fast die gesamte Serie an den Türen von Monica und Joey?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches chaotische Quiz-Spiel übt Joey in Staffel 8 mit Ross und Chandler für ein TV-Casting?', 'Pyramid', 'Bamboozled', 'Jeopardy', 'Wheel of Luck', 'B', 'medium', 'Mit „Wicked Wango Cards“, „Spin the Wheel of Mayhem“ und „Googling“ verliert sich das Trio völlig in den absurden Regeln von Bamboozled!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches chaotische Quiz-Spiel übt Joey in Staffel 8 mit Ross und Chandler für ein TV-Casting?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchen Namen lässt Phoebe ihren Namen nach der Hochzeit mit Mike kurzzeitig offiziell ändern?', 'Regina Phalange', 'Phoebe Hannigan', 'Princess Consuela', 'Lady Bananahammock', 'C', 'medium', 'Als Phoebe sich in „Princess Consuela Bananahammock“ umbenennt, kontert Mike trocken, indem er sich kurzerhand „Crap Bag“ nennen will!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchen Namen lässt Phoebe ihren Namen nach der Hochzeit mit Mike kurzzeitig offiziell ändern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der vollständige Nachname von Ross’ zweiter Ehefrau Emily aus London?', 'Waltham', 'Green', 'Willick', 'Waltham-Smith', 'A', 'medium', 'Emily Waltham ist die Nichte von Rachels Chef Mr. Waltham bei Bloomingdale’s – eigentlich sollte Rachel ihr die Oper zeigen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der vollständige Nachname von Ross’ zweiter Ehefrau Emily aus London?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde war im College mit Chandler in einer grausamen 80er-Band namens „Way, No Way“?', 'Joey', 'Ross', 'Mike', 'Gunther', 'B', 'medium', 'Mit wilden Dauerwellen, Keyboard und dem Song „Emotional Knapsack“ lebten Ross und Chandler im College ihren New-Wave-Traum aus.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde war im College mit Chandler in einer grausamen 80er-Band namens „Way, No Way“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das unheimliche, dreidimensionale Kunstwerk von Phoebe, das Rachel und Monica beide loswerden wollen?', 'Die rote Vase', 'Der weiße Hund', 'Gemälde Gladys', 'Die Holzpuppe', 'C', 'medium', 'Aus dem Rahmen von „Gladys“ krabbelt eine halbe Schaufensterpuppe heraus – und als Rachel es ablehnt, holt Phoebe prompt das noch gruseligere „Glynnis“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das unheimliche, dreidimensionale Kunstwerk von Phoebe, das Rachel und Monica beide loswerden wollen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen außergewöhnlichen Beruf hat Monicas kurzzeitiger Milliardärs-Freund Pete Becker am Ende seiner Story?', 'Astronaut', 'Rennfahrer', 'Zauberer', 'Ultimate Fighter', 'D', 'medium', 'Obwohl Pete (gespielt von Jon Favreau!) eine Software-Firma verkaufte und Monica ein Restaurant schenkt, will er unbedingt „Ultimate Fighting Champion“ werden.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen außergewöhnlichen Beruf hat Monicas kurzzeitiger Milliardärs-Freund Pete Becker am Ende seiner Story?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Satz wird zum Code, als alle heimlich von Monicas und Chandlers Affäre wissen?', 'They don’t know that we know', 'We were on a break again', 'How you doin’ my friend', 'Pivot around the corner', 'A', 'medium', '„They don’t know that we know they know we know!“ – eine der genialsten Verwirrungs-Episoden der gesamten Sitcom-Geschichte!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Satz wird zum Code, als alle heimlich von Monicas und Chandlers Affäre wissen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat der Pullover in Staffel 8, durch den Rachel den Vater ihres Babys verrät?', 'Dunkelblau', 'Kräftiges Rot', 'Tannengrün', 'Sonnengelb', 'B', 'medium', 'Zuerst halten alle den roten Pullover für Tag Jones’ Eigentum – bis Ross ihn ganz selbstverständlich an sich nimmt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat der Pullover in Staffel 8, durch den Rachel den Vater ihres Babys verrät?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Schwestern hat Joey Tribbiani in seiner großen italienisch-amerikanischen Familie?', 'Vier Schwestern', 'Fünf Schwestern', 'Sieben Schwestern', 'Drei Schwestern', 'C', 'medium', 'Gina, Tina, Dina, Mary Angela, Mary Therese, Veronica und Cookie – Chandler verwechselt sie auf einer Party prompt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Schwestern hat Joey Tribbiani in seiner großen italienisch-amerikanischen Familie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier sorgt in Staffel 1 während eines Stromausfalls in ganz New York für Panik auf Ross’ Rücken?', 'Eine Fledermaus', 'Eine Ratte', 'Eine Taube', 'Eine Katze', 'D', 'medium', 'Genau in dem Moment, als Ross Rachel auf dem Balkon seine Liebe gestehen will, springt ihm die entlaufene Katze seines späteren Rivalen Paolo ins Gesicht!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier sorgt in Staffel 1 während eines Stromausfalls in ganz New York für Panik auf Ross’ Rücken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Kultfolge von Staffel 3 spielt die gesamte Handlung in Echtzeit in nur einem Raum?', 'Keiner ist fertig', 'Der Stromausfall', 'Das große Quiz', 'Die Hochzeit', 'A', 'medium', '„The One Where No One’s Ready“ ist eine klassische Bottle Episode: Ross will pünktlich zu seiner Gala, aber niemand schafft es rechtzeitig aus dem Haus!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Kultfolge von Staffel 3 spielt die gesamte Handlung in Echtzeit in nur einem Raum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches peinliche Geheimnis steckt hinter Monicas und Ross’ geheimer Tanznummer „The Routine“ an Silvester?', 'Sie gewannen einen Pokal', 'Sie tanzen für TV-Kameras', 'Sie erfanden ihn im Urlaub', 'Joey hat ihn choreografiert', 'B', 'medium', 'Bei „Dick Clark’s New Year’s Rockin’ Eve“ holen Ross und Monica ihre unbeholfene Highschool-Choreografie aus der 8. Klasse raus, um ins Fernsehen zu kommen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches peinliche Geheimnis steckt hinter Monicas und Ross’ geheimer Tanznummer „The Routine“ an Silvester?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Puppenhaus geht in Staffel 3 durch eine vergessene Duftkerze in Flammen auf?', 'Ihr Kinderzimmer-Haus', 'Das viktorianische Haus', 'Phoebes Papp-Puppenhaus', 'Rachels Puppenhaus', 'C', 'medium', 'Monicas edles viktorianisches Puppenhaus überlebt – es ist Phoebes herrlich verrücktes Papp-Puppenhaus (mit Aromaraum und Zuckerwatte!), das durch eine Duftkerze Feuer fängt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Puppenhaus geht in Staffel 3 durch eine vergessene Duftkerze in Flammen auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der attraktive junge Assistent bei Ralph Lauren, den Rachel in Staffel 7 einstellt und datet?', 'Joshua Burgin', 'Gavin Mitchell', 'Mark Robinson', 'Tag Jones', 'D', 'medium', 'Rachel stellt Tag Jones statt einer viel qualifizierteren Bewerberin ein, trennt sich aber an ihrem 30. Geburtstag von ihm, weil er erst 24 ist.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der attraktive junge Assistent bei Ralph Lauren, den Rachel in Staffel 7 einstellt und datet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Hollywood-Star klaut Chandler in Staffel 2 aus Rache für einen Schulstreich die Kleider?', 'Julia Roberts', 'Sandra Bullock', 'Meg Ryan', 'Cameron Diaz', 'A', 'medium', 'Weil Chandler ihr in der Grundschule den Rock hochgezogen hatte („Susie Underpants“), lässt Julia Roberts ihn im Restaurant nur in Damenunterwäsche sitzen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Hollywood-Star klaut Chandler in Staffel 2 aus Rache für einen Schulstreich die Kleider?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen peinlichen Fehler macht Joey bei seinem Empfehlungsschreiben für Monica und Chandler?', 'Er vergisst ihre Namen', 'Er nutzt nur Synonyme', 'Er lobt nur sich selbst', 'Er schickt leere Seiten', 'B', 'medium', 'Aus „große Herzen“ werden dank Word-Thesaurus „großräumige Aortenpumpen“, und er unterschreibt stolz mit „Baby Känguru Tribbiani“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen peinlichen Fehler macht Joey bei seinem Empfehlungsschreiben für Monica und Chandler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher britische Star sitzt im Flugzeug nach London genervt direkt neben Rachel?', 'Rowan Atkinson', 'Ricky Gervais', 'Hugh Laurie', 'Colin Firth', 'C', 'medium', 'Hugh Laurie (später weltberühmt als „Dr. House“) gibt Rachel im Flugzeug genervt recht: „Oh, und übrigens: Ich stimme deinem Freund zu – ihr hattet eine Pause!“'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher britische Star sitzt im Flugzeug nach London genervt direkt neben Rachel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Freund steckt in Staffel 1 beim Stromausfall mit Topmodel Jill Goodacre fest?', 'Joey', 'Ross', 'Gunther', 'Chandler', 'D', 'medium', 'Chandler nuschelt vor Aufregung mit vollem Kaugummi-Mund am Telefon „I’m trapped in an ATM vestibule with Jill Goodacre!“ – und nur Joey versteht jedes Wort!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Freund steckt in Staffel 1 beim Stromausfall mit Topmodel Jill Goodacre fest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ersteigert Joey auf einer Wohltätigkeits-Auktion versehentlich für 20.000 Dollar?', 'Eine echte Segelyacht', 'Ein altes Rennpferd', 'Ein Gemälde von Picasso', 'Eine Insel in Florida', 'A', 'medium', 'Weil Joey glaubt, bei einer stillen Auktion müsse man einfach den wahren Preis erraten, kauft er aus Versehen die Yacht „Mr. Beaumont“ für 20.000 Dollar!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ersteigert Joey auf einer Wohltätigkeits-Auktion versehentlich für 20.000 Dollar?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der durchgeknallte Mitbewohner, der kurz bei Chandler einzieht, als Joey eine eigene Wohnung nimmt?', 'Gary', 'Eddie', 'Pete', 'Tag', 'B', 'medium', 'Eddie Menuek trocknet Obst im Wohnzimmer, schaut Chandler nachts beim Schlafen zu und ersetzt seinen Goldfisch durch einen Fisch-Cracker!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der durchgeknallte Mitbewohner, der kurz bei Chandler einzieht, als Joey eine eigene Wohnung nimmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Lied singt Ross auf der Bühne in einem Club, um Baby Emma zum Lachen zu bringen?', 'Smelly Cat', 'I Will Survive', 'Baby Got Back', 'Macarena', 'C', 'medium', 'Nur bei Sir Mix-a-Lots Hip-Hop-Hit „Baby Got Back“ („I like big butts…“) kichert die kleine Emma los – sehr zum Entsetzen von Rachel!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Lied singt Ross auf der Bühne in einem Club, um Baby Emma zum Lachen zu bringen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem bekannten Beruf arbeitet Chandlers Mutter Nora Tyler Bing (gespielt von Morgan Fairchild)?', 'Fernsehmoderatorin', 'Modedesignerin', 'Rechtsanwältin', 'Liebesroman-Autorin', 'D', 'medium', 'Nora Bing schreibt erfolgreiche, feurige Liebesromane und bringt Chandler durch ihre offene Art regelmäßig in Verlegenheit.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem bekannten Beruf arbeitet Chandlers Mutter Nora Tyler Bing (gespielt von Morgan Fairchild)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches teure Hochzeitskleid-Schnäppchen schnappt sich eine andere Braut vor Monica im Ausverkauf?', 'Sie tauscht es gegen Band', 'Sie näht es selbst neu', 'Rachel schenkt ihr ihres', 'Chandler kauft es teuer', 'A', 'medium', 'Um ihr Traumkleid zurückzubekommen, gibt Monica schließlich die von ihr gebuchte Swing-Band auf, die Chandler eigentlich gar nicht haben wollte!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches teure Hochzeitskleid-Schnäppchen schnappt sich eine andere Braut vor Monica im Ausverkauf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Schauspielerin spielte Rachels alte College-Verbindungsschwester Melissa in Staffel 7?', 'Julia Roberts', 'Winona Ryder', 'Charlize Theron', 'Nicole Kidman', 'B', 'medium', 'Winona Ryder spielte Melissa Warburton, mit der Rachel im College angeblich eine wilde Party-Nacht hatte.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Schauspielerin spielte Rachels alte College-Verbindungsschwester Melissa in Staffel 7?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde verliert in einem Rückblick durch ein fallendes Messer seine Zehspitze?', 'Ross', 'Joey', 'Chandler', 'Rachel', 'C', 'medium', 'Und weil Monica im Schock statt des echten Zehs versehentlich eine kleine Baby-Karotte mit ins Krankenhaus nimmt, lässt er sich nicht mehr annähen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde verliert in einem Rückblick durch ein fallendes Messer seine Zehspitze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die geduldige Frau, mit der Ross in Staffel 8 ausgeht, sie aber ständig vergisst?', 'Charlie', 'Bonnie', 'Julie', 'Mona', 'D', 'medium', 'Mona ist extrem geduldig – selbst als sie erfährt, dass Rachel schwanger von Ross ist und Ross ihr sogar seinen Wohnungsschlüssel wieder wegnimmt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die geduldige Frau, mit der Ross in Staffel 8 ausgeht, sie aber ständig vergisst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches ungewöhnliche Musikstück spielt Phoebe, als Monica und Chandler in Staffel 7 zum Altar schreiten?', 'Here, There and Everywhere', 'Smelly Cat auf Akustik', 'I’ll Be There for You', 'Every Breath You Take', 'A', 'medium', 'Auf einer Steeldrum-Band erklingt der Beatles-Klassiker „Here, There and Everywhere“ – ein besonders romantischer Moment!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches ungewöhnliche Musikstück spielt Phoebe, als Monica und Chandler in Staffel 7 zum Altar schreiten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte Schauspieler spielte Phoebes überdreht optimistischen Freund Parker in Staffel 8?', 'Ben Stiller', 'Alec Baldwin', 'Sean Penn', 'Danny DeVito', 'B', 'medium', 'Alec Baldwin schwärmt als Parker selbst von einer simplen Schale Käse-Cracker und der „Länge des Flurs“ so enthusiastisch, dass er alle in den Wahnsinn treibt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte Schauspieler spielte Phoebes überdreht optimistischen Freund Parker in Staffel 8?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches riesige Möbelstück bauen Joey und Chandler selbst, das direkt vor Joeys Tür ragt?', 'Die Bücherwand', 'Der Kleiderschrank', 'Das Entertainment Center', 'Die Kücheninsel', 'C', 'medium', 'Als ein Käufer bezweifelt, dass ein erwachsener Mann hineinpasst, klettert Joey hinein – und wird prompt eingesperrt, während der Dieb die ganze Wohnung ausräumt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches riesige Möbelstück bauen Joey und Chandler selbst, das direkt vor Joeys Tür ragt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Musik-Video oder Konzert besuchen alle sechs Freunde in Staffel 1 zusammen?', 'Madonna Live', 'U2 Konzert', 'Nirvana Show', 'Hootie & Blowfish', 'D', 'medium', 'Auf dem Konzert von Hootie & the Blowfish feiert die Clique Ross’ Geburtstag – und die echte Band hat am Ende sogar einen Gastauftritt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Musik-Video oder Konzert besuchen alle sechs Freunde in Staffel 1 zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde hatte als Kind einen unsichtbaren Space-Cowboy namens „Maurice“?', 'Joey', 'Phoebe', 'Chandler', 'Ross', 'A', 'medium', 'Auch als Erwachsener spricht Joey im Wohnungs-Quiz ganz selbstverständlich über Maurice’ Beruf als Space-Cowboy.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde hatte als Kind einen unsichtbaren Space-Cowboy namens „Maurice“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Gericht von Monicas Großmutter („Nestlé Toulouse“) will Phoebe unbedingt als Erbe nachbacken?', 'Apfelkuchen', 'Schokokekse', 'Käsekuchen', 'Brownies', 'B', 'medium', 'Nach zig Backversuchen findet Monica heraus, dass „Nestlé Toulouse“ gar keine französische Oma war, sondern das Standardrezept hinten auf der Nestlé-Toll-House-Packung!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Gericht von Monicas Großmutter („Nestlé Toulouse“) will Phoebe unbedingt als Erbe nachbacken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche junge Schauspielerin spielte in Staffel 10 Mackenzie im neuen Haus von Monica und Chandler?', 'Emma Watson', 'Abigail Breslin', 'Dakota Fanning', 'Chloe Moretz', 'C', 'medium', 'Die damals zehnjährige Dakota Fanning spielte Mackenzie und half Joey weise dabei, den bevorstehenden Auszug seiner besten Freunde zu akzeptieren.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche junge Schauspielerin spielte in Staffel 10 Mackenzie im neuen Haus von Monica und Chandler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte Schauspieler trat in Staffel 10 als Stripper „Officer Goodbody“ auf?', 'Jack Black', 'Steve Carell', 'John Goodman', 'Danny DeVito', 'D', 'medium', 'Danny DeVitos Auftritt als etwas in die Jahre gekommener Polizisten-Stripper brachte ihm sogar eine Emmy-Nominierung ein!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte Schauspieler trat in Staffel 10 als Stripper „Officer Goodbody“ auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen neuen Beruf ergreift Chandler in Staffel 9, nachdem er seinen alten Job kündigt?', 'Werbetexter', 'Buchhalter', 'Lehrer', 'Journalist', 'A', 'medium', 'Als Junior Copywriter in einer Werbeagentur startet Chandler mit Mitte 30 noch einmal ganz von vorn – „Cheese. It’s milk that you chew!“'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen neuen Beruf ergreift Chandler in Staffel 9, nachdem er seinen alten Job kündigt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde hat eigentlich Angst vor Schaukeln – und wer hat panische Angst vor Enten?', 'Joey vor Enten', 'Rachel vor Schaukeln', 'Monica vor Tauben', 'Phoebe vor Hunden', 'B', 'medium', 'Als kleines Kind verfing sich Rachels Haar in einer Schaukelkette – und Ross fürchtet sich vor Spinnen, während Rachel außerdem Angst vor allem hat, was ihre Augen berührt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde hat eigentlich Angst vor Schaukeln – und wer hat panische Angst vor Enten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Sportart liefert sich die ehrgeizige Monica auf Barbados ein stundenlanges Duell?', 'Schach', 'Tennis', 'Tischtennis', 'Dart', 'C', 'medium', 'Nach vier Stunden gnadenlosem Tischtennis-Duell zwischen Monica und Mike übernimmt schließlich Chandler – und überrascht alle als heimlicher Pingpong-Profi!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Sportart liefert sich die ehrgeizige Monica auf Barbados ein stundenlanges Duell?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die attraktive Paläontologin, die in Staffel 9 und 10 erst mit Joey und dann mit Ross zusammen ist?', 'Emily', 'Julie', 'Mona', 'Charlie', 'D', 'medium', 'Professor Charlie Wheeler (Aisha Tyler) war die erste große wiederkehrende afroamerikanische Haupt-Liebesbeziehung der Serie.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die attraktive Paläontologin, die in Staffel 9 und 10 erst mit Joey und dann mit Ross zusammen ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Von wem hat Phoebe das alte gelbe Taxi geerbt, mit dem sie durch New York fährt?', 'Ihrer Großmutter', 'Ihrem Bruder Frank', 'Ihrem Vater Frank', 'Ihrer Schwester', 'A', 'medium', 'Phoebe erbt das kultige gelbe Checker-Cab-Taxi von ihrer Großmutter Frances und fährt damit durch ganz New York.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Von wem hat Phoebe das alte gelbe Taxi geerbt, mit dem sie durch New York fährt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen peinlichen Film-Moment aus Rachels Jugend verrät ein altes VHS-Band in Staffel 2?', 'Ihre erste Fahrstunde', 'Den Abschlussball-Abend', 'Ihren ersten Job', 'Einen Skiurlaub', 'B', 'medium', 'Auf dem „Prom Video“ sieht Rachel, dass Ross damals im Smoking bereitstand, um sie zum Abschlussball zu begleiten, als ihr Date zu spät kam – daraufhin küsst sie ihn!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen peinlichen Film-Moment aus Rachels Jugend verrät ein altes VHS-Band in Staffel 2?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt Joey seinen berühmten Schauspiel-Trick, wenn er mitten in einer Szene den Text vergisst?', 'Deep Thinking', 'Sad Puppy', 'Smell the Fart', 'Lost in Space', 'C', 'medium', 'Wenn Joey seinen Text vergisst, kneift er die Augen zusammen und tut so, als würde er etwas Unangenehmes riechen („Smell-the-fart acting“)!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt Joey seinen berühmten Schauspiel-Trick, wenn er mitten in einer Szene den Text vergisst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Komiker spielte in Staffel 3 Rachels jähzorniges Date Tommy, der sogar eine Ente anbrüllt?', 'Adam Sandler', 'Will Ferrell', 'Owen Wilson', 'Ben Stiller', 'D', 'medium', 'Nur Ross wird Zeuge von Tommys plötzlichen Wutausbrüchen – bis Tommy vor allen Freunden völlig über das kleine Küken ausrastet!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Komiker spielte in Staffel 3 Rachels jähzorniges Date Tommy, der sogar eine Ente anbrüllt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriose körperliche Besonderheit nennt Chandler in der Serie sein „Nubbin“?', 'Eine dritte Brustwarze', 'Sechs Zehen links', 'Zwei verschiedene Augen', 'Ein Muttermal am Kinn', 'A', 'medium', 'Chandler nennt sie liebevoll sein „Nubbin“ und lässt sie schließlich entfernen, nachdem eine Freundin sich davor erschreckt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriose körperliche Besonderheit nennt Chandler in der Serie sein „Nubbin“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der Freunde lässt sich online zum Priester weihen und traut Monica und Chandler?', 'Ross', 'Joey', 'Phoebe', 'Richard', 'B', 'medium', 'Joey lässt sich extra online zum Priester weihen und erscheint zur Trauung – direkt vom Dreh eines Weltkriegsfilms – in voller US-Soldatenuniform!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der Freunde lässt sich online zum Priester weihen und traut Monica und Chandler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Zu welchem berühmten U2-Song küssen sich Ross und Rachel erstmals im Regen vor dem Café?', 'I’ll Be There', 'Wonderwall', 'With or Without You', 'Unchained Melody', 'C', 'medium', 'U2s „With or Without You“ ist das inoffizielle Liebeslied von Ross und Rachel – Ross widmet es ihr auch im Radio nach der Trennung!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Zu welchem berühmten U2-Song küssen sich Ross und Rachel erstmals im Regen vor dem Café?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen großen Fehler begeht Joey bei einem Interview, sodass seine Figur Dr. Drake Ramoray sterben muss?', 'Er behauptet, Texte selbst zu schreiben', 'Er vergisst den Namen der Serie', 'Er verrät das Ende der Staffel', 'Er beleidigt den Senderchef live', 'A', 'medium', 'Weil Joey im Magazin „Soap Opera Digest“ prahlt, er schreibe viele seiner Zeilen selbst, lassen die beleidigten Autoren Dr. Drake Ramoray in einen Aufzugschacht stürzen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen großen Fehler begeht Joey bei einem Interview, sodass seine Figur Dr. Drake Ramoray sterben muss?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches seltsame Essen isst Joey in Staffel 8 an Thanksgiving in einem Zug, um eine Wette zu gewinnen?', 'Drei ganze Pizzen', 'Einen ganzen Truthahn', 'Zehn Meatball Subs', 'Fünf Käsekuchen', 'B', 'medium', 'Dafür leiht sich Joey extra Phoebes elastische Umstandshose aus („Thanksgiving Pants“) und verputzt tatsächlich den gesamten 8-Kilo-Truthahn!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches seltsame Essen isst Joey in Staffel 8 an Thanksgiving in einem Zug, um eine Wette zu gewinnen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das 50er-Jahre-Diner, in dem Monica mit blonder Perücke und Rollschuhen kellnert?', 'Central Diner', 'Allesandro’s', 'Moondance Diner', 'Javu Diner', 'C', 'medium', 'Im Moondance Diner muss Monica jede Stunde auf dem Tresen zu „YMCA“ tanzen – dort lernt sie auch den Millionär Pete Becker kennen.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das 50er-Jahre-Diner, in dem Monica mit blonder Perücke und Rollschuhen kellnert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Action-Star spielte in Staffel 2 sich selbst und löste Streit zwischen Monica und Rachel aus?', 'Arnold S.', 'Chuck Norris', 'Sylvester S.', 'J.-C. Van Damme', 'D', 'medium', 'Als die Freunde das Filmset von „Outbreak 2“ besuchen, streiten sich Monica und Rachel heftig um ein Date mit Actionstar Jean-Claude Van Damme.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Action-Star spielte in Staffel 2 sich selbst und löste Streit zwischen Monica und Rachel aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Kunden bei Bloomingdale’s will Rachel in Staffel 4 vergeblich überstürzt heiraten?', 'Joshua Burgin', 'Danny Yeti', 'Gavin Mitchell', 'Mark Robinson', 'A', 'medium', 'Als Rachel Joshua nach nur vier Dates im Brautkleid die Tür öffnet und „I do!“ ruft, ergreift Joshua panisch die Flucht!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Kunden bei Bloomingdale’s will Rachel in Staffel 4 vergeblich überstürzt heiraten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen falschen Akzent täuscht Ross aus Nervosität bei seiner allerersten Uni-Vorlesung vor?', 'Französisch', 'Britischer Akzent', 'Irischer Akzent', 'Australisch', 'B', 'medium', 'Aus Nervosität vor seiner allerersten Vorlesung rutscht Ross in einen schrägen britischen Akzent – und muss ihn mühsam wieder „ausfaden“ lassen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen falschen Akzent täuscht Ross aus Nervosität bei seiner allerersten Uni-Vorlesung vor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie kann sich Monica ihre riesige Traumwohnung im teuren New Yorker West Village überhaupt leisten?', 'Sie gehört ihrem Vater', 'Sie ist ein Altbau-Loft', 'Sie läuft über ihre Oma', 'Sie gehört dem Café', 'C', 'medium', 'Die gigantische Traumwohnung im West Village ist mietpreisgebunden und läuft heimlich noch auf den Namen von Monicas verstorbener Großmutter!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie kann sich Monica ihre riesige Traumwohnung im teuren New Yorker West Village überhaupt leisten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der charmante Kollege bei Bloomingdale’s, auf den Ross in Staffel 3 extrem eifersüchtig ist?', 'Tag', 'Gavin', 'Joshua', 'Mark', 'D', 'medium', 'Mark Robinson verhilft Rachel zum Job bei Bloomingdale’s – Ross’ rasende Eifersucht auf ihn führt schließlich zur legendären „Beziehungspause“.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der charmante Kollege bei Bloomingdale’s, auf den Ross in Staffel 3 extrem eifersüchtig ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier sorgt dafür, dass Phoebe sofort mit ihrem Polizisten-Freund Gary Schluss macht?', 'Ein Singvogel', 'Eine Katze', 'Ein Eichhörnchen', 'Ein kleiner Hund', 'A', 'medium', 'Kaum sind Phoebe und Polizist Gary zusammengezogen, erschießt Gary morgens im Halbschlaf einen zwitschernden Vogel vor dem Fenster – sofort ist Schluss!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier sorgt dafür, dass Phoebe sofort mit ihrem Polizisten-Freund Gary Schluss macht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das edle New Yorker Restaurant, in dem Monica ab Staffel 9 als Chefköchin arbeitet?', 'Allesandro’s', 'Javu', 'Moondance', 'Iridium', 'B', 'medium', 'Bei „Javu“ erreicht Monica endlich ihren großen beruflichen Traum – dafür nimmt sie sogar in Kauf, dass Chandler zunächst nach Tulsa pendelt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das edle New Yorker Restaurant, in dem Monica ab Staffel 9 als Chefköchin arbeitet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Mit welchem knappen Spitznamen klatschte Chandlers Chef ihm in Staffel 1 ständig auf den Po?', 'Bing-Bong', 'Big C', 'Bing!', 'Toby', 'C', 'medium', 'Und noch absurder: Fünf Jahre lang hält sein Kollege Bob ihn für einen gewissen „Toby“, weil Chandler sich nie getraut hat, ihn zu korrigieren!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Mit welchem knappen Spitznamen klatschte Chandlers Chef ihm in Staffel 1 ständig auf den Po?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche drei Freunde werfen sich in Staffel 5 fast zehn Stunden lang pausenlos einen Ball zu?', 'Alle sechs zusammen', 'Nur Joey und Ross', 'Monica und Chandler', 'Joey, Ross, Monica', 'D', 'medium', 'Nachdem Chandler ausscheidet, werfen sich Joey, Ross, Monica (und kurzzeitig Gary und Phoebe) den Ball fast einen ganzen Tag lang zu – bis Monicas Ehrgeiz explodiert!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche drei Freunde werfen sich in Staffel 5 fast zehn Stunden lang pausenlos einen Ball zu?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Oscar-Preisträger spielte in Staffel 8 Ursulas gutmütigen Verlobten Eric?', 'Sean Penn', 'Brad Pitt', 'Gary Oldman', 'Charlie Sheen', 'A', 'medium', 'Oscar-Preisträger Sean Penn spielte den gutmütigen Lehrer Eric, dem Ursula lauter absurde Lügen über ihr angebliches Wohltätigkeitsleben aufgetischt hatte.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Oscar-Preisträger spielte in Staffel 8 Ursulas gutmütigen Verlobten Eric?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher britische Star spielte in Staffel 7 den spuckenden Schauspieler Richard Crosby?', 'Hugh Laurie', 'Gary Oldman', 'Ralph Fiennes', 'Alan Rickman', 'B', 'medium', 'Gary Oldman erhielt für seinen herrlich selbstironischen Auftritt als Richard Crosby („Spucken ist echte Schauspielkunst!“) eine Emmy-Nominierung!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher britische Star spielte in Staffel 7 den spuckenden Schauspieler Richard Crosby?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Accessoire trägt Joey in Staffel 5 stolz als angebliche modische „Männertasche“?', 'Einen Seidenschal', 'Einen langen Mantel', 'Eine Damenhandtasche', 'Eine rote Baskenmütze', 'C', 'medium', '„It’s not a purse, it’s unisex!“ – Joey liebt seine neue Umhängetasche so sehr, dass er sie selbst beim Casting nicht ablegt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Accessoire trägt Joey in Staffel 5 stolz als angebliche modische „Männertasche“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum müssen Rachel und Phoebe in Staffel 6 plötzlich aus ihrer gemeinsamen Wohnung ausziehen?', 'Die Miete steigt stark', 'Ein Rohrbruch im Bad', 'Ein großer Streit', 'Ein Brand in der Wohnung', 'D', 'medium', 'Zuerst schiebt Phoebe den Brand auf ihre Duftkerzen – bis die Feuerwehr aufklärt, dass Rachels vergessenes Glätteisen schuld war!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum müssen Rachel und Phoebe in Staffel 6 plötzlich aus ihrer gemeinsamen Wohnung ausziehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Rachels bissiger, aber charmanter Kollege bei Ralph Lauren während ihrer Elternzeit?', 'Gavin Mitchell', 'Tag Jones', 'Mark Robinson', 'Joshua Burgin', 'A', 'medium', 'Gavin (Dermot Mulroney) schenkt Rachel zu ihrem Geburtstag einen Schal und küsst sie auf dem Balkon – was Ross natürlich sofort sieht!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Rachels bissiger, aber charmanter Kollege bei Ralph Lauren während ihrer Elternzeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Musikinstrument möchte Ross unbedingt in Staffel 4 spielen, während die anderen flüchten?', 'Trompete', 'Keyboard', 'Schlagzeug', 'Saxofon', 'B', 'medium', 'Auf seinem alten Keyboard spielt Ross abstrakte „Soundscapes“ aus Hundegebell, Hubschraubern und Explosionen – und nur Phoebe ist tief bewegt von seiner „Kunst“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Musikinstrument möchte Ross unbedingt in Staffel 4 spielen, während die anderen flüchten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Wohnung will die extrem ordentliche Monica in Staffel 4 unbedingt mit dem Putzeimer stürmen?', 'Gunthers Wohnung', 'Phoebes Wohnung', 'Die Messi-Wohnung', 'Joeys Badezimmer', 'C', 'medium', 'Als Ross von der chaotischen Wohnung seiner schönen Freundin Cheryl (Rebecca Romijn) erzählt, steht Monica abends mit Putzeimer vor deren Tür und bettelt, putzen zu dürfen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Wohnung will die extrem ordentliche Monica in Staffel 4 unbedingt mit dem Putzeimer stürmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der einfühlsame männliche Babysitter von Baby Emma, den Ross nicht akzeptieren kann?', 'Tag', 'Mike', 'Pete', 'Sandy', 'D', 'medium', 'Freddie Prinze Jr. spielte den einfühlsamen „Manny“ Sandy, der Blockflöte spielt, super kocht und sogar Joey zu Tränen rührt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der einfühlsame männliche Babysitter von Baby Emma, den Ross nicht akzeptieren kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie kehrt Joeys gestorbene Soap-Figur Dr. Drake Ramoray in Staffel 7 wundersam zurück?', 'Durch Gehirntransplantation', 'Er hatte einen Zwilling', 'Alles war nur ein Traum', 'Er war gar nicht tot', 'A', 'medium', 'In einer herrlich absurden Soap-Wendung bekommt der komatöse Dr. Drake Ramoray einfach das Gehirn der weiblichen Figur Jessica Lockhart (Susan Sarandon) eingesetzt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie kehrt Joeys gestorbene Soap-Figur Dr. Drake Ramoray in Staffel 7 wundersam zurück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der sechs Freunde trägt in Staffel 3 nach einem echten Set-Unfall plötzlich eine Armschlinge?', 'Chandler', 'Joey', 'Ross', 'Phoebe', 'B', 'medium', 'Matt LeBlanc kugelte sich in echt bei den Dreharbeiten zu „The One Where No One’s Ready“ beim Sprung in den Sessel die Schulter aus – die Autoren schrieben es einfach als „Auf dem Bett gehüpft“ in die nächste Folge!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der sechs Freunde trägt in Staffel 3 nach einem echten Set-Unfall plötzlich eine Armschlinge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Tiere klemmen im Serienfinale im heiß geliebten Kickertisch fest?', 'Hamster und Maus', 'Hund und Katze', 'Küken und Ente', 'Hase und Vogel', 'C', 'medium', 'Joey kauft Chandler zum Abschied ein neues Küken und eine neue Ente („Chick Jr. und Duck Jr.“), die sofort im Kickertisch feststecken!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Tiere klemmen im Serienfinale im heiß geliebten Kickertisch fest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das berühmte Spiel aus Staffel 4, bei dem Joey eine ganze Woche lang in einer Holzkiste sitzt?', 'Strafbox-Spiel', 'Schweige-Wette', 'Versteckspiel', 'Denk-Kiste', 'D', 'medium', 'Nachdem Chandler Joeys Freundin Kathy geküsst hat, verbringt Chandler zur Strafe ganz Thanksgiving still in einer großen Holzkiste („The Box“), um über Freundschaft nachzudenken!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das berühmte Spiel aus Staffel 4, bei dem Joey eine ganze Woche lang in einer Holzkiste sitzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Lied singt Monica voller Mut in Mikes Piano-Bar im leider durchsichtigen Scheinwerferlicht?', 'Delta Dawn', 'Smelly Cat', 'I Will Survive', 'Respect', 'A', 'medium', 'In Mike Hannigans Piano-Bar schnappt sich Monica voller Mut das Mikrofon für „Delta Dawn“ – bis sie merkt, dass ihr dünnes Top im Scheinwerferlicht durchsichtig ist!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Lied singt Monica voller Mut in Mikes Piano-Bar im leider durchsichtigen Scheinwerferlicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele reguläre Episoden wurden von „Friends“ über alle zehn Staffeln hinweg genau ausgestrahlt?', '236 Folgen', '200 Folgen', '250 Folgen', '212 Folgen', 'A', 'hard', 'Zwischen dem 22. September 1994 und dem 6. Mai 2004 entstanden exakt 236 Episoden (Doppelfolgen einzeln gezählt).'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele reguläre Episoden wurden von „Friends“ über alle zehn Staffeln hinweg genau ausgestrahlt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautete der allererste Arbeitstitel der Serie von David Crane und Marta Kauffman vor „Friends“?', 'Six of One', 'Insomnia Cafe', 'Central Perk', 'Friends Like Us', 'B', 'hard', 'Über die Zwischenstufen „Insomnia Cafe“, „Friends Like Us“ und „Six of One“ einigte man sich erst kurz vor dem Start auf das schlichte „Friends“.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautete der allererste Arbeitstitel der Serie von David Crane und Marta Kauffman vor „Friends“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der zweite Vorname von Rachel Green, den man in der Serie erfährt?', 'Marie', 'Louise', 'Karen', 'Elizabeth', 'C', 'hard', 'Rachel Karen Green – Monica heißt mit zweitem Vornamen E. (vermutlich Elizabeth), Ross heißt Eustace, Joey Francis und Chandler Muriel!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der zweite Vorname von Rachel Green, den man in der Serie erfährt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen echten Beruf übt Chandler Bing in den ersten acht Staffeln eigentlich aus?', 'Transponster', 'Systemarchitekt', 'Finanzanalyst', 'Daten-Rekonfiguration', 'D', 'hard', 'Chandler arbeitet im Bereich „Statistical Analysis and Data Reconfiguration“ (Statistische Analyse und Daten-Rekonfiguration) und erstellt täglich WENUS-Berichte!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen echten Beruf übt Chandler Bing in den ersten acht Staffeln eigentlich aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das alberne Kürzel für den wöchentlichen Bericht in Chandlers Büro?', 'WENUS', 'ANUS', 'BONUS', 'NEXUS', 'A', 'hard', '„Weekly Estimated Net Usage Statistics“ (WENUS) – und als Chandler befördert wird, muss er zusätzlich den jährlichen „ANUS“ (Annual Net Usage Statistics) prüfen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das alberne Kürzel für den wöchentlichen Bericht in Chandlers Büro?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Kategorien von Handtüchern unterscheidet die extrem ordentliche Monica Geller ganz genau?', '7 Kategorien', '11 Kategorien', '15 Kategorien', '9 Kategorien', 'B', 'hard', 'Von „Alltagsgebrauch“ über „Gäste“ und „Besondere Gäste“ bis zu „Falls die Queen vorbeikommt“ – im Wohnungs-Quiz weiß Joey die Zahl 11 sofort auswendig!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Kategorien von Handtüchern unterscheidet die extrem ordentliche Monica Geller ganz genau?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin lehnte die Rolle der Rachel ab, bevor Jennifer Aniston sie bekam?', 'Courteney Cox', 'Ellen DeGeneres', 'Téa Leoni', 'Jane Krakowski', 'C', 'hard', 'Téa Leoni lehnte ab, und auch Courteney Cox wurde zuerst für Rachel gefragt – Jennifer Aniston drehte parallel noch „Muddling Through“, sodass sie anfangs fast ersetzt worden wäre!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin lehnte die Rolle der Rachel ab, bevor Jennifer Aniston sie bekam?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher echten New Yorker Straße steht das berühmte Eckhaus aus den Außenszenen?', 'Bleecker Street', '5th Avenue', 'Canal Street', 'Bedford Street', 'D', 'hard', 'Das echte Gebäude steht an der Ecke 90 Bedford Street / Grove Street – im Erdgeschoss befindet sich dort heute das Restaurant „Little Owl“ statt des Central Perk.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher echten New Yorker Straße steht das berühmte Eckhaus aus den Außenszenen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der geliebte Familienhund von Monica und Ross, der angeblich „auf einer Farm“ lebte?', 'Chi-Chi', 'LaPooh', 'Clunkers', 'Marcel', 'A', 'hard', 'Jahrelang glaubten Ross und Monica die Ausrede ihrer Eltern, Chi-Chi lebe glücklich auf einer „Farm“ – genauso wie Rachels Familienhund LaPooh!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der geliebte Familienhund von Monica und Ross, der angeblich „auf einer Farm“ lebte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen zweiten Vornamen trägt Ross Geller laut der offiziellen Serien-Lore?', 'Francis', 'Eustace', 'Muriel', 'Arthur', 'B', 'hard', 'Ross Eustace Geller – sein mittlerer Vorname wird in der Serie allerdings nur indirekt über seine Initialen und offizielle Unterlagen bekannt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen zweiten Vornamen trägt Ross Geller laut der offiziellen Serien-Lore?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der fiktive Film in Las Vegas (Staffel 5), der mitten beim Dreh pleitegeht?', 'Over There', 'Desert Storm', 'Shutter Speed', 'Mac and C.H.E.E.S.E.', 'C', 'hard', 'Nachdem „Shutter Speed“ wegen Geldmangels abgebrochen wird, schämt sich Joey vor seinen Freunden und jobbt heimlich als römischer Gladiator im Caesars Palace!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der fiktive Film in Las Vegas (Staffel 5), der mitten beim Dreh pleitegeht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Joeys schräge Sci-Fi-Polizeiserie mit einem sprechenden Roboter-Partner in Staffel 6?', 'Robo-Cop NY', 'Detective Bot', 'Cyber Police', 'Mac and C.H.E.E.S.E.', 'D', 'hard', 'C.H.E.E.S.E. steht für „Computerized Humanoid Electronically Enhanced Secret Enforcer“ – die Serie wird leider schon bald wieder abgesetzt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Joeys schräge Sci-Fi-Polizeiserie mit einem sprechenden Roboter-Partner in Staffel 6?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher echte Modedesigner hatte in Staffel 6 ein kurzes Cameo im Aufzug neben Rachel?', 'Ralph Lauren', 'Tommy Hilfiger', 'Calvin Klein', 'Marc Jacobs', 'A', 'hard', 'Rachel glaubt nach einem Gerücht, ihr Chef Mr. Zelner hätte sie im Kopierraum mit Ralph Lauren verwechselt – bis der echte Ralph Lauren wortlos im Aufzug neben ihr steht!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher echte Modedesigner hatte in Staffel 6 ein kurzes Cameo im Aufzug neben Rachel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Vater von Phoebe und Ursula, der ihr auf der Beerdigung ihrer Oma endlich begegnet?', 'Frank Buffay Jr.', 'Frank Buffay Sr.', 'Jack Buffay', 'Richard Buffay', 'B', 'hard', 'Frank Buffay Sr. (gespielt von Bob Balaban) erklärt Phoebe endlich, warum er früher ein Schlaflied sang – exakt die Melodie von „Smelly Cat“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Vater von Phoebe und Ursula, der ihr auf der Beerdigung ihrer Oma endlich begegnet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der echte bürgerliche Name von Chandlers Vater („Helena Handbasket“) in Las Vegas?', 'Richard Bing', 'Arthur Bing', 'Charles Bing', 'Walter Bing', 'C', 'hard', 'Charles Bing tritt als „Helena Handbasket“ (gespielt von Kathleen Turner) auf und versöhnt sich rechtzeitig zu Chandlers Hochzeit mit seinem Sohn.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der echte bürgerliche Name von Chandlers Vater („Helena Handbasket“) in Las Vegas?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viel Gage bekam jeder der sechs Hauptdarsteller pro Folge in Staffel 9 und 10?', '250.000 Dollar', '500.000 Dollar', '750.000 Dollar', '1 Million Dollar', 'D', 'hard', 'Mit einer Million Dollar pro Folge und Darsteller schrieben die sechs „Friends“-Stars 2002 Fernsehgeschichte – noch heute verdienen sie Millionen an weltweiten Wiederholungen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viel Gage bekam jeder der sechs Hauptdarsteller pro Folge in Staffel 9 und 10?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Beruf übt Rachels Fast-Ehemann Barry Farber aus, den sie vor dem Altar stehen lässt?', 'Kieferorthopäde', 'Schönheitschirurg', 'Börsenmakler', 'Rechtsanwalt', 'A', 'hard', 'Und direkt nach der geplatzten Hochzeit fliegt Barry einfach mit Rachels Trauzeugin Mindy auf die bereits bezahlte Hochzeitsreise nach Aruba!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Beruf übt Rachels Fast-Ehemann Barry Farber aus, den sie vor dem Altar stehen lässt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Beruf hat Joeys angeblicher „Hand-Zwilling“ im Casino von Las Vegas?', 'Thomas Lennon', 'Der Croupier', 'Der Kellner', 'Der Barkeeper', 'B', 'hard', 'Joey ist felsenfest überzeugt, dass er und der Blackjack-Dealer (gespielt von Thomas Lennon) mit ihren „identischen Händen“ Millionäre werden!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Beruf hat Joeys angeblicher „Hand-Zwilling“ im Casino von Las Vegas?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der fiese Highschool-Club, den Ross und Will (Brad Pitt) gegen Rachel gründeten?', 'No Rachel Club', 'Anti Rachel Club', 'I Hate Rachel Club', 'Down With Rachel', 'C', 'hard', 'Der „I Hate Rachel Green Club“ hatte genau drei Mitglieder: Will, Ross – und einen thailändischen Austauschschüler, der eigentlich gar nicht wusste, worum es ging!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der fiese Highschool-Club, den Ross und Will (Brad Pitt) gegen Rachel gründeten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Moment sorgt kurz vor Monicas und Chandlers Trauung für Panik?', 'Der Pfarrer sagt kurz ab', 'Ross vergisst die Eheringe', 'Das Brautkleid reißt ein', 'Chandler bekommt kalte Füße', 'D', 'hard', 'Chandler flüchtet aus Angst vor dem „Bings-Ehefluch“ in sein Büro – erst Ross und Phoebe spüren ihn rechtzeitig wieder auf!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Moment sorgt kurz vor Monicas und Chandlers Trauung für Panik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Hauptdarstellerin erhielt als Einzige während aller zehn Staffeln keine Emmy-Nominierung?', 'Courteney Cox', 'Matt LeBlanc', 'Matthew Perry', 'David Schwimmer', 'A', 'hard', 'Kaum zu glauben, aber wahr: Alle fünf anderen Hauptdarsteller wurden für „Friends“ für den Emmy nominiert (Aniston und Kudrow gewannen), nur Courteney Cox ging leer aus!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Hauptdarstellerin erhielt als Einzige während aller zehn Staffeln keine Emmy-Nominierung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Joeys heiß geliebter Relaxsessel, den Rachel in Staffel 7 versehentlich zerstört?', 'Stevie', 'Rosita', 'Hugsy', 'Pat', 'B', 'hard', 'Chandler denkt, er hätte Joeys Sessel Rosita zerstört, und tauscht ihn heimlich gegen seinen eigenen heilen Sessel „Stevie“ (den Fernseher!) aus – ein köstliches Missverständnis.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Joeys heiß geliebter Relaxsessel, den Rachel in Staffel 7 versehentlich zerstört?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wo stand der berühmte Brunnen aus dem „Friends“-Vorspann in Wirklichkeit?', 'In London im Studio', 'Im Bryant Park NY', 'Warner Bros. Ranch', 'In einem echten Hotel', 'C', 'hard', 'Der weltberühmte „Friends“-Brunnen stand auf der Warner Bros. Ranch in Burbank (Kalifornien) – und wurde morgens um 4 Uhr bei eiskaltem Wasser gedreht!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wo stand der berühmte Brunnen aus dem „Friends“-Vorspann in Wirklichkeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Zu welcher echten Affenart gehörte Ross Gellers geliebtes Haustier Marcel?', 'Totenkopfäffchen', 'Rhesusaffe', 'Schimpanse', 'Kapuzineraffe', 'D', 'hard', 'Marcel wurde von zwei echten Weißschulter-Kapuzineräffchen (Katie und Monkey) gespielt – David Schwimmer verriet später, dass er die Arbeit mit dem Affen ziemlich anstrengend fand!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Zu welcher echten Affenart gehörte Ross Gellers geliebtes Haustier Marcel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der englische Originaltitel der allerletzten „Friends“-Episode von 2004?', 'The Last One', 'The Final One', 'The One Goodbye', 'The End of Friends', 'A', 'hard', 'Rund 52,5 Millionen Menschen allein in den USA schalteten am 6. Mai 2004 für „The Last One“ ein – das meistgesehene Serienfinale der 2000er-Jahre!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der englische Originaltitel der allerletzten „Friends“-Episode von 2004?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Tassen Kaffee trinken die sechs Freunde laut Fan-Zählung über alle zehn Staffeln?', 'Etwa 350 Tassen', 'Über 1.100 Tassen', 'Etwa 250 Tassen', 'Über 5.000 Tassen', 'B', 'hard', 'Ein Datenanalyst zählte genau 1.154 Tassen Kaffee nach – Spitzenreiterin war übrigens Phoebe (227 Tassen), gefolgt von Chandler (212) und Monica (198)!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Tassen Kaffee trinken die sechs Freunde laut Fan-Zählung über alle zehn Staffeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher liebevolle Gag stand nach Courteney Cox’ Hochzeit im Vorspann von Staffel 6 Folge 1?', 'Alle tragen Hochzeitskleider', 'Der Vorspann läuft rückwärts', 'Alle heißen „Arquette“', 'Der Song wird schneller', 'C', 'hard', 'Im Vorspann von „The One After Vegas“ bekamen alle sechs Darsteller und sogar die Produzenten als süßes Hochzeitsgeschenk den Zusatz „Arquette“ an ihren Namen gehängt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher liebevolle Gag stand nach Courteney Cox’ Hochzeit im Vorspann von Staffel 6 Folge 1?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher echte Hollywood-Star stand auf Ross’ laminierter „Fünf-Promis“-Liste?', 'Isabella Rossellini', 'Elizabeth Hurley', 'Winona Ryder', 'Alle drei Namen', 'D', 'hard', 'Als Ross Isabella Rossellini ausgerechnet durch Winona Ryder ersetzt und die Liste frisch laminiert, spaziert Sekunden später die echte Isabella Rossellini ins Central Perk!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher echte Hollywood-Star stand auf Ross’ laminierter „Fünf-Promis“-Liste?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte „Simpsons“-Sprecher spielte Phoebes liebevollen Physiker-Freund David?', 'Hank Azaria', 'Dan Castellaneta', 'Harry Shearer', 'Matt Groening', 'A', 'hard', 'Hank Azaria (die Originalstimme von Moe Szyslak, Chief Wiggum und Apu) hatte sich ursprünglich sogar zweimal für die Hauptrolle des Joey beworben!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte „Simpsons“-Sprecher spielte Phoebes liebevollen Physiker-Freund David?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Nach welcher Zeile im „Friends“-Titelsong klatschen Fans weltweit automatisch viermal mit?', 'Your job’s a joke', 'Life was gonna be this way', 'Stuck in second gear', 'I’ll be there for you', 'B', 'hard', '„So no one told you life was gonna be this way“ – *klatsch-klatsch-klatsch-klatsch*!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Nach welcher Zeile im „Friends“-Titelsong klatschen Fans weltweit automatisch viermal mit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wogegen ist Ross in Staffel 10 so schwer allergisch, dass seine Zunge riesig anschwillt?', 'Erdnuss-Torte', 'Garnelen-Salat', 'Kiwi-Limetten-Pie', 'Walnuss-Kuchen', 'C', 'hard', 'Ross ist schwer allergisch gegen Kiwis (und Erdnüsse!) – ausgerechnet beim Kiwi-Lime-Pie von Monicas neuem Job schwillt seine Zunge riesig an!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wogegen ist Ross in Staffel 10 so schwer allergisch, dass seine Zunge riesig anschwillt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die echte Universität in New York, an der Ross ab Staffel 6 Paläontologie unterrichtet?', 'Columbia University', 'Harvard University', 'Cornell University', 'New York University', 'D', 'hard', 'An der New York University (NYU) im Herzen von Greenwich Village bekommt Ross seine Professur – und verliebt sich dort prompt in seine Studentin Elizabeth.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die echte Universität in New York, an der Ross ab Staffel 6 Paläontologie unterrichtet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer hat im Laufe der zehn Staffeln (inkl. Rückblenden) fast die gesamte Clique geküsst?', 'Rachel', 'Joey', 'Chandler', 'Phoebe', 'A', 'hard', 'Zählt man Rückblenden und „Was wäre wenn“-Folgen mit, hat Rachel (und je nach Zählweise auch Joey!) fast die gesamte Clique geküsst – Rachel sogar Monica im Tausch für die Wohnung!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer hat im Laufe der zehn Staffeln (inkl. Rückblenden) fast die gesamte Clique geküsst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches todtraurige Lied von Eric Carmen hören Joey und Chandler nach Joeys Auszug am Fenster?', 'Hello', 'All by Myself', 'Endless Love', 'Say You, Say Me', 'B', 'hard', 'Während Eric Carmens „All by Myself“ läuft, schauen sowohl Joey als auch Chandler wehmütig aus ihren jeweiligen regennassen Fenstern!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches todtraurige Lied von Eric Carmen hören Joey und Chandler nach Joeys Auszug am Fenster?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der japanische Männer-Lippenstift, für den Joey in Staffel 10 Werbung macht?', 'Tokyo-Joey', 'Lip-Man', 'Ichiban', 'Banzai', 'C', 'hard', '„Ichiban – Lipstick for Men!“ – mit knallblauem Lippenstift wird Joeys Werbespot für den japanischen Markt zum unvergesslichen Brüller!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der japanische Männer-Lippenstift, für den Joey in Staffel 10 Werbung macht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Freund von Phoebe akzeptiert sogar ihre geliebte Schrank-Ratte „Bob“ samt Babys?', 'David', 'Gary', 'Parker', 'Mike', 'D', 'hard', 'Als Phoebe die Ratte „Bob“ entdeckt, nennt sie sie liebevoll ihr Haustier – und Mike akzeptiert schließlich sogar eine ganze Schachtel voller Rattenbabys!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Freund von Phoebe akzeptiert sogar ihre geliebte Schrank-Ratte „Bob“ samt Babys?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher echte britische Milliardär spielt in der London-Folge einen Souvenirverkäufer neben Joey?', 'Richard Branson', 'Elton John', 'Paul McCartney', 'David Beckham', 'A', 'hard', 'Virgin-Gründer Richard Branson verkaufte Joey in London höchstpersönlich einen kitschigen Union-Jack-Hut – und Sarah Ferguson (Duchess of York) hatte ebenfalls ein Cameo!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher echte britische Milliardär spielt in der London-Folge einen Souvenirverkäufer neben Joey?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Als welches kuriose Körper-Double wird Joey in Staffel 1 für einen Film mit Al Pacino engagiert?', 'Als Hand-Double', 'Als Po-Double', 'Als Stunt-Double', 'Als Tanz-Double', 'B', 'hard', 'Joey wird als „Po-Double“ für Al Pacino engagiert, übertreibt aber in der Duschszene sein Schauspiel so dramatisch, dass er sofort gefeuert wird!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Als welches kuriose Körper-Double wird Joey in Staffel 1 für einen Film mit Al Pacino engagiert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte amerikanische Sitcom-Schöpfer erfand „Friends“ gemeinsam mit Marta Kauffman?', 'Chuck Lorre', 'Larry David', 'David Crane', 'Greg Daniels', 'C', 'hard', 'David Crane und Marta Kauffman schufen zusammen mit Regisseur Kevin S. Bright die vielleicht erfolgreichste Sitcom der TV-Geschichte.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte amerikanische Sitcom-Schöpfer erfand „Friends“ gemeinsam mit Marta Kauffman?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das bekannte Buch, das Joey in Staffel 3 tatsächlich zu Ende liest, woraufhin er tief bewegt weint?', 'Vom Winde verweht', 'Stolz und Vorurteil', 'Der alte Mann', 'Betty und Schwestern', 'D', 'hard', 'Rachel und Joey tauschen ihre Lieblingsbücher – während Rachel „Shining“ liest, leidet Joey bei „Little Women“ (Betty und ihre Schwestern) bitterlich mit Beth!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das bekannte Buch, das Joey in Staffel 3 tatsächlich zu Ende liest, woraufhin er tief bewegt weint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer war im Laufe der Serie sowohl mit Ross als auch kurzzeitig mit Joey zusammen?', 'Rachel', 'Monica', 'Phoebe', 'Chandler', 'A', 'hard', 'Rachel ist sowohl mit Ross (ihrer großen Liebe) als auch in Staffel 9/10 kurzzeitig mit Joey zusammen – sehr zum Unbehagen vieler Fans!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer war im Laufe der Serie sowohl mit Ross als auch kurzzeitig mit Joey zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Restaurant wird Monica in Staffel 4 nach einer harten Kritik selbst Chefköchin?', 'Javu', 'Allesandro’s', 'Moondance', 'Central Perk', 'B', 'hard', 'Um sich Respekt in der Küche von Allesandro’s zu verschaffen, stellt Monica extra Joey als Kellner ein – nur um ihn vor allen lautstark zu feuern!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Restaurant wird Monica in Staffel 4 nach einer harten Kritik selbst Chefköchin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer sitzt in Staffel 2 nach einem Einbruch in einem echten Kanu mitten im Wohnzimmer?', 'Ross und Rachel', 'Monica und Phoebe', 'Joey und Chandler', 'Nur Chandler allein', 'C', 'hard', 'Nachdem der Dieb Joeys Wohnwand-Falle ausnutzte und die gesamte Wohnung leerräumte, bleibt Joey und Chandler als einziges „Sofa“ das gekaufte Kanu!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer sitzt in Staffel 2 nach einem Einbruch in einem echten Kanu mitten im Wohnzimmer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was schenkt Phoebe Monica und Chandler zur Hochzeit, was sofort alle Rekorde weckt?', 'Einen alten Teppich', 'Ein großes Gemälde', 'Eine alte Gitarre', 'Pac-Man-Automat', 'D', 'hard', 'Phoebe schenkt Monica und Chandler einen echten alten „Ms. Pac-Man“-Spielautomaten – und Chandler bricht alle Rekorde mit unanständigen Drei-Buchstaben-Kürzeln!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was schenkt Phoebe Monica und Chandler zur Hochzeit, was sofort alle Rekorde weckt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was entdecken Monica und die Freunde über ihren lustigen Freund „Fun Bobby“, als er trocken wird?', 'Er ist todlangweilig', 'Er zieht nach London', 'Er wird plötzlich wütend', 'Er heiratet seine Ex', 'A', 'hard', 'Als Monica herausfindet, dass „Fun Bobby“ eigentlich nur lustig ist, wenn er trinkt, überredet sie ihn zum Aufhören – und plötzlich wird aus Fun Bobby der todlangweilige „Ridiculously Dull Bobby“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was entdecken Monica und die Freunde über ihren lustigen Freund „Fun Bobby“, als er trocken wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Rachels Nachbar in Staffel 5, der wegen seiner langen Haare „Der Yeti“ genannt wird?', 'Joshua', 'Danny', 'Tag', 'Gavin', 'B', 'hard', 'Erst nachdem Danny sich Bart und Haare abrasiert, findet Rachel ihn attraktiv – bis sie seine extrem seltsam enge Beziehung zu seiner Schwester erlebt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Rachels Nachbar in Staffel 5, der wegen seiner langen Haare „Der Yeti“ genannt wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Doppelfolge von Staffel 2 stellte 1996 mit 52,9 Millionen US-Zuschauern den Serienrekord auf?', 'Die Pilotfolge', 'Die London-Folge', 'Die Super-Bowl-Folge', 'Die Vegas-Folge', 'C', 'hard', 'Direkt nach dem Super Bowl XXX (Januar 1996) sahen 52,9 Millionen US-Zuschauer die Star-gespickte Doppelfolge mit Julia Roberts, Jean-Claude Van Damme, Brooke Shields und Chris Isaak!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Doppelfolge von Staffel 2 stellte 1996 mit 52,9 Millionen US-Zuschauern den Serienrekord auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche bekannte Komödiantin spielte in Staffel 10 die leibliche Mutter von Monicas Zwillingen (Erica)?', 'Christina Applegate', 'Reese Witherspoon', 'Aisha Tyler', 'Anna Faris', 'D', 'hard', 'Anna Faris (bekannt aus „Scary Movie“ und „Mom“) verzauberte die Zuschauer als herrlich gutherzige, etwas naive Leihmutter Erica aus Ohio.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche bekannte Komödiantin spielte in Staffel 10 die leibliche Mutter von Monicas Zwillingen (Erica)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der zweite Vorname von Joey Tribbiani?', 'Francis', 'Anthony', 'Michael', 'Joseph', 'A', 'hard', 'Joseph Francis Tribbiani Jr. – sein Vater Joseph Sr. wird übrigens von Robert Costanzo gespielt.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der zweite Vorname von Joey Tribbiani?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei wem zieht Rachel in Staffel 6 zuerst ein, nachdem Chandler bei Monica eingezogen ist?', 'Bei Ross gegenüber', 'Bei Phoebe', 'Bei Joey in Nr. 19', 'In einem Studio', 'B', 'hard', 'Nachdem Chandler bei Monica einzieht, zieht Rachel zuerst zu Phoebe (bis zum Glätteisen-Brand!) und dann für lange Zeit zu Joey.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei wem zieht Rachel in Staffel 6 zuerst ein, nachdem Chandler bei Monica eingezogen ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte amerikanische TV-Moderator moderierte 2021 das große „Friends: The Reunion“-Special?', 'James Corden', 'Jimmy Fallon', 'Jimmy Kimmel', 'Stephen Colbert', 'A', 'hard', 'James Corden interviewte alle sechs Stars direkt vor dem berühmten Brunnen auf dem Warner-Bros.-Gelände in Burbank.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte amerikanische TV-Moderator moderierte 2021 das große „Friends: The Reunion“-Special?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin spielte in Staffel 2 die besessene Soap-Zuschauerin Erika Ford?', 'Julia Roberts', 'Brooke Shields', 'Helen Hunt', 'Susan Sarandon', 'B', 'hard', 'Brooke Shields glaubte fest, Joey sei wirklich der Neurochirurg Dr. Drake Ramoray, und schleckte im Restaurant sogar an seinen Fingern!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin spielte in Staffel 2 die besessene Soap-Zuschauerin Erika Ford?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der fiktive Hollywood-Film in Staffel 2, in dem Ross’ ehemaliger Affe Marcel die Hauptrolle spielt?', 'Monkey Business', 'Jungle Fever 2', 'Outbreak 2: Virus', 'Ape Escape NY', 'C', 'hard', 'In „Outbreak 2: The Virus Takes Manhattan“ spielt Marcel an der Seite von Jean-Claude Van Damme die tierische Hauptrolle!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der fiktive Hollywood-Film in Staffel 2, in dem Ross’ ehemaliger Affe Marcel die Hauptrolle spielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Spiel von Joey („Fireball“) spielen er und Chandler in Staffel 6 – was ist die Hauptzutat?', 'Ein Basketball', 'Ein Bowlingball', 'Ein Tennisball', 'Brennender Ball', 'D', 'hard', 'Bei „Ultimate Fireball“ zünden Joey und Chandler einen Ball mit Feuerzeugbenzin an und schlagen ihn mit Bratpfannen hin und her!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Spiel von Joey („Fireball“) spielen er und Chandler in Staffel 6 – was ist die Hauptzutat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Rachels strenger, leicht aufbrausender Vater, der von Beruf Herzchirurg ist?', 'Leonard Green', 'Richard Green', 'Robert Green', 'Walter Green', 'A', 'hard', 'Dr. Leonard Green (gespielt von Ron Leibman) schüchtert Ross mit seiner strengen, aufbrausenden Art jedes Mal aufs Neue völlig ein!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Rachels strenger, leicht aufbrausender Vater, der von Beruf Herzchirurg ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das bekannte Musical, in dem Joey in Staffel 3 eine kurze Hauptrolle als Sigmund Freud ergattert?', 'Cats!', 'Freud!', 'Wicked!', 'Chicago!', 'B', 'hard', 'Mit dem urkomischen Song „All You Want Is a Dingle“ spielt Joey in dem Off-Broadway-Musical „Freud!“ – dort entdeckt ihn seine Agentin Estelle!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das bekannte Musical, in dem Joey in Staffel 3 eine kurze Hauptrolle als Sigmund Freud ergattert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin spielte in Staffel 10 Mikes Ex-Freundin „Precious“ (die Phoebe Susie nennt)?', 'Kristin Davis', 'Selma Blair', 'Anne Dudek', 'Aisha Tyler', 'C', 'hard', 'Weil Mike es nicht übers Herz bringt, trennt sich Phoebe an seinem Geburtstag selbst von „Precious“ (Anne Dudek) – und nennt sie dabei einfach „Susie“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin spielte in Staffel 10 Mikes Ex-Freundin „Precious“ (die Phoebe Susie nennt)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der langjährige Nachname von Ross’ erster Ehefrau Carol, den auch ihr gemeinsamer Sohn Ben trägt?', 'Bunch', 'Waltham', 'Litman', 'Willick', 'D', 'hard', 'Carol Willick – nach langen Streitereien mit Susan einigt man sich für das Baby schließlich auf den Namen Ben Geller-Willick-Bunch.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der langjährige Nachname von Ross’ erster Ehefrau Carol, den auch ihr gemeinsamer Sohn Ben trägt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Star spielte in Staffel 9 den schrägen Theaterregisseur Leonard Hayes?', 'Jeff Goldblum', 'John Cleese', 'Steve Buscemi', 'Christopher Walken', 'A', 'hard', 'Weil Joey dringend auf die Toilette muss, hält Jeff Goldblum als Leonard Hayes sein verzweifeltes Zappeln für absolut brillante, tiefgründige Schauspielkunst!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Star spielte in Staffel 9 den schrägen Theaterregisseur Leonard Hayes?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß Phoebes kanadischer Eistänzer-Freund, den sie einst für eine Greencard heiratete?', 'David Minsk', 'Duncan Sullivan', 'Gary Green', 'Mike Hannigan', 'B', 'hard', 'Phoebe hatte den schwulen kanadischen Eiskunstläufer Duncan geheiratet, damit er eine Greencard bekommt – bis er überraschend zurückkehrt, weil er sich in eine Frau verliebt hat!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß Phoebes kanadischer Eistänzer-Freund, den sie einst für eine Greencard heiratete?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher „Simpsons“-Sprecher (Homer Simpson) spielte in Staffel 2 den schrägen Zoowärter?', 'Harry Shearer', 'Hank Azaria', 'Dan Castellaneta', 'Yeardley Smith', 'C', 'hard', 'Dan Castellaneta (die Originalstimme von Homer Simpson!) spielte den schrägen Zoowärter, der Marcel heimlich an illegale Affenkämpfe verloren haben soll!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher „Simpsons“-Sprecher (Homer Simpson) spielte in Staffel 2 den schrägen Zoowärter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher „ER“-Star spielte neben George Clooney in Staffel 1 den Arzt Dr. Michael Mitchell?', 'Brad Pitt', 'Matt Damon', 'Ben Affleck', 'Noah Wyle', 'D', 'hard', 'George Clooney und Noah Wyle – damals gerade Mega-Stars der Arztserie „Emergency Room“ (ER) – traten 1995 als Gast-Ärzte auf, mit denen Monica und Rachel ausgehen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher „ER“-Star spielte neben George Clooney in Staffel 1 den Arzt Dr. Michael Mitchell?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die divenhafte Soap-Figur von Susan Sarandon in Staffel 7, deren Gehirn Dr. Drake Ramoray bekommt?', 'Jessica Lockhart', 'Erika Ford', 'Mona Lisa', 'Nora Bing', 'A', 'hard', 'Susan Sarandon spielte die divenhafte Soap-Schauspielerin Cecilia Monroe alias Jessica Lockhart, deren Figur zugunsten von Joeys Comeback aus der Serie geschrieben wird.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die divenhafte Soap-Figur von Susan Sarandon in Staffel 7, deren Gehirn Dr. Drake Ramoray bekommt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt Rachels vornehmer britischer Chef bei Bloomingdale’s, der Onkel von Ross’ Frau Emily?', 'Mr. Treeger', 'Mr. Waltham', 'Mr. Zelner', 'Mr. Heckles', 'B', 'hard', 'Paxton Whitehead spielte Rachels vornehmen britischen Chef Mr. Waltham bei Bloomingdale’s, der Rachel ausgerechnet mit seiner Nichte Emily verkuppelt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt Rachels vornehmer britischer Chef bei Bloomingdale’s, der Onkel von Ross’ Frau Emily?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Worte spricht Gunther bei seinem allerersten Sprechtext in Staffel 2 Folge 9?', 'Genau zehn Worte', 'Genau fünf Worte', 'Ein einziges Wort', 'Genau drei Worte', 'C', 'hard', 'Nach über 30 stummen Folgen als Statist im Hintergrund bekam James Michael Tyler in Staffel 2 endlich sein allererstes Textwort: „Yeah.“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Worte spricht Gunther bei seinem allerersten Sprechtext in Staffel 2 Folge 9?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt Joey eine völlig unwichtige Meinung, die er mit einer Kuh vergleicht?', 'A cow’s tale', 'A milk point', 'A bull’s eye', 'A moo point', 'D', 'hard', '„It’s like a cow’s opinion. It just doesn’t matter. It’s moo.“ – Joeys geniale Verwechslung von „moot point“ (hinfälliger Punkt) mit „moo“!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt Joey eine völlig unwichtige Meinung, die er mit einer Kuh vergleicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'An welchem eigentlich simplen 6-Minuten-Spiel von Chandler verzweifelt Ross an Thanksgiving?', 'Alle 50 US-Staaten nennen', 'Alle Hauptstädte zeichnen', 'Alle Präsidenten aufsagen', 'Alle Flüsse aufzählen', 'A', 'hard', 'Chandlers harmloses 6-Minuten-Spiel treibt den ehrgeizigen Ross an Thanksgiving fast in den Wahnsinn – bis er schließlich sogar „Delaware“ doppelt aufschreibt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'An welchem eigentlich simplen 6-Minuten-Spiel von Chandler verzweifelt Ross an Thanksgiving?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher echte Musiker spielte in Staffel 2 im Central Perk neben Phoebe „Smelly Cat“?', 'Sting Solo', 'Chris Isaak', 'Bruce Springsteen', 'Jon Bon Jovi', 'B', 'hard', 'Chris Isaak („Wicked Game“) trat als Rob Donnen auf und ließ sich von Phoebe im Central Perk sogar die Grundakkorde von „Smelly Cat“ zeigen!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher echte Musiker spielte in Staffel 2 im Central Perk neben Phoebe „Smelly Cat“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches fröhliche Lied singt der Nachbar gegenüber morgens so laut aus dem Fenster, dass Joey mitsingt?', 'I Will Survive', 'Dancing Queen', 'Morning’s Here', 'Total Eclipse', 'C', 'hard', 'Der gut gelaunte „Morning’s Here“-Nachbar singt morgens lautstark aus dem Fenster – und schließlich singt Joey begeistert im Duett mit ihm mit!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches fröhliche Lied singt der Nachbar gegenüber morgens so laut aus dem Fenster, dass Joey mitsingt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche echte Ehefrau von Musiker Sting ruft in Staffel 8 wegen Phoebe die Polizei?', 'Iman Bowie', 'Yoko Ono', 'Pattie Boyd', 'Trudie Styler', 'D', 'hard', 'Weil Ben und Stings Sohn Jack in dieselbe Schule gehen, gibt Phoebe sich als Bens Mutter aus – bis Trudie Styler (als sie selbst!) die Polizei ruft!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche echte Ehefrau von Musiker Sting ruft in Staffel 8 wegen Phoebe die Polizei?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schauspielerin spielte in Staffel 4 Kathy, in die sich erst Joey und dann Chandler verliebt?', 'Paget Brewster', 'Lauren Tom', 'Helen Baxendale', 'Jane Sibbett', 'A', 'hard', 'Paget Brewster (später berühmt aus „Criminal Minds“) löste mit ihrer Rolle als Kathy die schwerste Freundschaftskrise zwischen Joey und Chandler aus.'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schauspielerin spielte in Staffel 4 Kathy, in die sich erst Joey und dann Chandler verliebt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die nette Paläontologin, die Ross am Ende von Staffel 1 aus China mitbringt?', 'Mona', 'Julie', 'Bonnie', 'Emily', 'B', 'hard', 'Julie (gespielt von Lauren Tom) ist so nett, dass Rachel sie am liebsten hassen würde – und Phoebe verpasst ihr aus Versehen eine „Andie MacDowell“-Kurzhaarfrisur!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die nette Paläontologin, die Ross am Ende von Staffel 1 aus China mitbringt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Spielzeug von Sohn Ben versucht Ross in Staffel 3 krampfhaft gegen eine Actionfigur einzutauschen?', 'Eine echte Ken-Puppe', 'Einen Plüsch-Dino', 'Eine Barbie-Puppe', 'Ein Puppenhaus', 'C', 'hard', 'Während Carol und Susan ganz entspannt sind, versucht Ross krampfhaft, Ben statt der Barbie einen „G.I. Joe“ schmackhaft zu machen – bis Monica ein altes Video von Ross im Kleid auspackt!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Spielzeug von Sohn Ben versucht Ross in Staffel 3 krampfhaft gegen eine Actionfigur einzutauschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was war typisch für die regulären Live-Aufzeichnungen einer „Friends“-Folge im Studio?', 'Es gab gar kein Publikum', 'Nur 20 Gäste durften rein', 'Alle trugen orange Shirts', 'Bis zu 5 Stunden Live-Dreh', 'D', 'hard', 'Die meisten Folgen wurden vor rund 300 echten Zuschauern live aufgezeichnet – wegen ständiger Witze-Umschreibungen dauerte ein einziger Dreh oft fünf bis sechs Stunden!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was war typisch für die regulären Live-Aufzeichnungen einer „Friends“-Folge im Studio?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum verboten Ross’ und Monicas Eltern als Kinder das jährliche Spiel um den „Geller Cup“?', 'Ross verlor den Pokal', 'Der Ball flog ins Fenster', 'Judy warf den Ball weg', 'Monica brach Ross die Nase', 'D', 'hard', 'Beim harten Familien-Tackling brach Monica ihrem Bruder Ross die Nase – und als Strafe warfen die Eltern den legendären „Geller Cup“ in den See (bis Monica heimlich danach tauchte)!'
FROM public.topics t WHERE t.name = 'We were on a break!'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum verboten Ross’ und Monicas Eltern als Kinder das jährliche Spiel um den „Geller Cup“?'
);
COMMIT;
