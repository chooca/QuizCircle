-- Neues Spezialthema: Let’s Party (160 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active)
VALUES ('Let’s Party', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Geräusch macht ein Sektkorken idealerweise nach den feinen Knigge-Regeln?', 'Ein leises Seufzen', 'Einen lauten Knall', 'Ein schrilles Pfeifen', 'Ein tiefes Brummen', 'A', 'easy', 'Statt die Deckenlampe abzuschießen, soll edler Sekt beim Öffnen nur ein sanftes „Plopp“ oder Seufzen von sich geben – auf Partys darf es natürlich trotzdem krachen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Geräusch macht ein Sektkorken idealerweise nach den feinen Knigge-Regeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zutat macht aus einem normalen Gin Tonic optisch ein echtes Disco-Getränk unter Schwarzlicht?', 'Frischer Limettensaft', 'Das Chinin im Tonic', 'Zwei große Eiswürfel', 'Ein Zweig Rosmarin', 'B', 'easy', 'Das bittere Chinin im Tonic Water fluoresziert unter UV-Schwarzlicht tatsächlich leuchtend hellblau!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zutat macht aus einem normalen Gin Tonic optisch ein echtes Disco-Getränk unter Schwarzlicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Party-Tanz aus den 1970ern verlangt von den Gästen, Buchstaben mit den Armen zu formen?', 'Der Ententanz', 'Der Limbo-Tanz', 'Der YMCA-Tanz', 'Der Twist-Tanz', 'C', 'easy', 'Zu dem Disco-Hit der Village People von 1978 formen Partygäste weltweit die vier Buchstaben Y-M-C-A über dem Kopf.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Party-Tanz aus den 1970ern verlangt von den Gästen, Buchstaben mit den Armen zu formen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert angeblich laut altem Aberglauben, wenn man beim Anstoßen nicht in die Augen schaut?', 'Das Getränk wird warm', 'Man verliert seinen Schlüssel', 'Man muss eine Runde zahlen', 'Sieben Jahre schlechter Sex', 'D', 'easy', 'Deshalb starrt man sich beim Anstoßen in Deutschland oft mit fast schon gruseliger Ernsthaftigkeit tief in die Augen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert angeblich laut altem Aberglauben, wenn man beim Anstoßen nicht in die Augen schaut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den Zustand nach einer langen Partynacht, in dem man Besserung schwört?', 'Einen Kater', 'Einen Tiger', 'Einen Waschbär', 'Einen Pandabär', 'A', 'easy', 'Das Wort „Kater“ hat übrigens nichts mit der Katze zu tun, sondern kommt studentisch-scherzhaft vom medizinischen Wort „Katarrh“.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den Zustand nach einer langen Partynacht, in dem man Besserung schwört?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Partyspiel endet fast immer damit, dass alle als Knoten am Boden liegen?', 'Stille Post', 'Twister', 'Tabu', 'Scharade', 'B', 'easy', 'Linker Fuß auf Gelb, rechte Hand auf Blau – spätestens nach fünf Runden weiß niemand mehr, wem welches Bein gehört.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Partyspiel endet fast immer damit, dass alle als Knoten am Boden liegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Klassiker von Udo Jürgens wird auf Partys ab Mitternacht laut mitgegrölt?', 'Alle meine Entchen', 'Stille Nacht', 'Griechischer Wein', 'Bruder Jakob', 'C', 'easy', 'Udo Jürgens’ Klassiker von 1974 über griechische Gastarbeiter ist bis heute eine der beliebtesten Mitsing-Hymnen Deutschlands.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Klassiker von Udo Jürgens wird auf Partys ab Mitternacht laut mitgegrölt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf einer Party die wichtigste Überlebensregel für die Chipsschüssel auf dem Tisch?', 'Chips dürfen nur einzeln gegessen werden', 'Der Gastgeber isst den letzten Chip', 'Salzstangen stehen immer links daneben', 'Niemals doppelt in den Dip tunken', 'D', 'easy', '„Double Dipping“ (abgebissenen Chip noch einmal in den gemeinsamen Dip tauchen) gilt weltweit als das größte Buffet-Verbrechen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf einer Party die wichtigste Überlebensregel für die Chipsschüssel auf dem Tisch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Party-Gadget sorgt erst für Jubel und dann monatelang für Glitzer im Sofa?', 'Konfettikanone', 'Seifenblase', 'Wunderkerze', 'Luftschlange', 'A', 'easy', 'Die Konfettikanone sorgt für fünf Sekunden Begeisterung – und fünf Monate lang einzelne Glitzerpunkte in jeder Sofaritze.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Party-Gadget sorgt erst für Jubel und dann monatelang für Glitzer im Sofa?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier kann im Stehen schlafen und fällt trotzdem nicht um, selbst wenn die Party spät wird?', 'Ein Faultier', 'Ein Pferd', 'Ein Waschbär', 'Ein Dackel', 'B', 'easy', 'Pferde haben eine clevere Verriegelung in den Beingelenken, sodass sie völlig entspannt im Stehen dösen können.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier kann im Stehen schlafen und fällt trotzdem nicht um, selbst wenn die Party spät wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Party-Tanz, bei dem eine Menschenschlange fröhlich durch die Wohnung zieht?', 'Walzer', 'Salsa', 'Polonaise', 'Tango', 'C', 'easy', 'Spätestens bei „Polonäse Blankenese“ gibt es kein Entkommen mehr – und irgendwer landet immer in der Küche.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Party-Tanz, bei dem eine Menschenschlange fröhlich durch die Wohnung zieht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte italienische Sommergetränk verdankt seine knallorange Farbe bitteren Kräutern und Orangen?', 'Hugo Spritz', 'Limoncello', 'Espresso Martini', 'Aperol Spritz', 'D', 'easy', 'Das klassische Mischverhältnis für Aperol Spritz lautet 3-2-1: drei Teile Prosecco, zwei Teile Aperol und ein Schuss Soda.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte italienische Sommergetränk verdankt seine knallorange Farbe bitteren Kräutern und Orangen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wo stehen auf jeder Hausparty am Ende alle Gäste, obwohl das Wohnzimmer riesig ist?', 'In der Küche', 'Auf dem Balkon', 'Im Badezimmer', 'Im Schuhregal', 'A', 'easy', 'Das ungeschriebene Naturgesetz jeder guten Party: Egal wie bequem das Sofa ist, die besten Gespräche finden direkt am Kühlschrank statt.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wo stehen auf jeder Hausparty am Ende alle Gäste, obwohl das Wohnzimmer riesig ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte rote Nase trägt ein Clown – und welches Rentier hat sie von Natur aus?', 'Dasher', 'Rudolph', 'Comet', 'Blitzen', 'B', 'easy', 'Rudolph the Red-Nosed Reindeer wurde übrigens 1939 ursprünglich als Werbefigur für ein US-Kaufhaus erfunden!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte rote Nase trägt ein Clown – und welches Rentier hat sie von Natur aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert, wenn man eine Mentos-Pastille in eine frisch geöffnete Flasche Cola Light wirft?', 'Die Cola wird plötzlich knallgrün', 'Die Flasche friert blitzschnell ein', 'Eine riesige Schaumfontäne schießt hoch', 'Die Cola schmeckt nach Erdbeereis', 'C', 'easy', 'Die mikroskopisch raue Oberfläche der Mentos sorgt dafür, dass die gesamte Kohlensäure blitzartig auf einmal ausperlt – bitte nur draußen testen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert, wenn man eine Mentos-Pastille in eine frisch geöffnete Flasche Cola Light wirft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in Deutschland liebevoll das kleine Käse-Traube-Kunstwerk auf einem Zahnstocher am Partybuffet?', 'Snack-Turm', 'Käse-Speer', 'Gourmet-Nadel', 'Käse-Igel', 'D', 'easy', 'In den 1970ern durfte auf keiner Party ein halber Kohlkopf oder eine Grapefruit voller Käse-Trauben-Spieße fehlen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in Deutschland liebevoll das kleine Käse-Traube-Kunstwerk auf einem Zahnstocher am Partybuffet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Funktion hat die kleine Plastik-Tischstütze in der Mitte mancher gelieferter Pizzakartons?', 'Sie hält den Deckel vom Käse fern', 'Sie dient als winziger Pizza-Halter', 'Sie fixiert die Pizza beim Schneiden', 'Sie misst die Hitze der frischen Pizza', 'A', 'easy', 'Das kleine weiße Dreibein heißt offiziell „Pizza Saver“ und wurde 1985 von der US-Erfinderin Carmela Vitale patentiert.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Funktion hat die kleine Plastik-Tischstütze in der Mitte mancher gelieferter Pizzakartons?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weltberühmte Party-Song startet mit den Worten „A-weema-weh“ und handelt von einem schlafenden Löwen?', 'Eye of the Tiger', 'The Lion Sleeps Tonight', 'Welcome to the Jungle', 'Jungle Boogie Fever', 'B', 'easy', 'Ursprünglich komponierte der südafrikanische Musiker Solomon Linda die Melodie bereits 1939 unter dem Titel „Mbube“.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weltberühmte Party-Song startet mit den Worten „A-weema-weh“ und handelt von einem schlafenden Löwen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Musikspiel aus Japan lässt Gäste mutig mit Bildschirmtext ins Mikro singen?', 'Origami', 'Sudoku', 'Karaoke', 'Bonsai', 'C', 'easy', '„Karaoke“ bedeutet auf Japanisch wörtlich „leeres Orchester“ – perfekt für schiefe Töne mit maximaler Leidenschaft.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Musikspiel aus Japan lässt Gäste mutig mit Bildschirmtext ins Mikro singen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verschwindet auf Partys fast noch schneller als gute Neujahrsvorsätze?', 'Die Tanzfläche', 'Die Musikbox', 'Die Lichterkette', 'Das letzte Stück Pizza', 'D', 'easy', 'Bei der letzten Pizzaecke herrscht oft ein höflicher Kampf, bis jemand mutig ruft: „Bevor sie kalt wird!“'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verschwindet auf Partys fast noch schneller als gute Neujahrsvorsätze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Cocktail mit weißem Rum, Kokoscreme und Ananassaft klingt schon beim Bestellen nach Karibikurlaub?', 'Piña Colada', 'Bloody Mary', 'Moscow Mule', 'Whiskey Sour', 'A', 'easy', 'Die Piña Colada ist seit 1978 ganz offiziell das Nationalgetränk von Puerto Rico.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Cocktail mit weißem Rum, Kokoscreme und Ananassaft klingt schon beim Bestellen nach Karibikurlaub?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn man eine Party einfach spurlos ohne Abschied verlässt?', 'Spanischer Abgang', 'Polnischer Abgang', 'Norwegischer Abgang', 'Griechischer Abgang', 'B', 'easy', 'Lustigerweise schieben sich die Länder diesen Trick gegenseitig zu: Engländer nennen ihn „French Exit“, Franzosen „filer à l’anglaise“!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn man eine Party einfach spurlos ohne Abschied verlässt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert mit einer gewöhnlichen Weintraube, wenn man sie in ein Glas Sekt wirft?', 'Sie löst sich im Sekt komplett auf', 'Sie färbt das Glas sofort violett', 'Sie fährt dank Bläschen Aufzug', 'Sie platzt sofort mit lautem Knall', 'C', 'easy', 'Kohlensäurebläschen heften sich an die Schale und tragen die Traube nach oben – oben platzen sie, und die Traube sinkt wieder ab!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert mit einer gewöhnlichen Weintraube, wenn man sie in ein Glas Sekt wirft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bunte Partyspiel lässt Gäste mit verbundenen Augen auf eine Pappfigur hauen?', 'Topfschlagen', 'Blinde Kuh', 'Eierlaufen', 'Piñata', 'D', 'easy', 'Die bunte Piñata-Tradition ist vor allem aus Mexiko bekannt und sorgt bei jedem Alter für wilde Treffer.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bunte Partyspiel lässt Gäste mit verbundenen Augen auf eine Pappfigur hauen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Band sang 1976 den absoluten Tanzflächen-Garanten „Dancing Queen“?', 'ABBA', 'Queen', 'Boney M.', 'Bee Gees', 'A', 'easy', 'Sobald das Klavier-Intro von „Dancing Queen“ erklingt, leert sich zuverlässig jedes Sofa im Umkreis von 50 Metern.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Band sang 1976 den absoluten Tanzflächen-Garanten „Dancing Queen“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Luftballon-Aufblasen mit Helium der urkomische Nebeneffekt, wenn man kurz etwas davon einatmet?', 'Man muss sofort laut lachen', 'Man klingt wie eine Quietscheente', 'Man kann doppelt so laut singen', 'Man bekommt eine tiefe Bassstimme', 'B', 'easy', 'Weil Schall sich in leichtem Helium fast dreimal schneller ausbreitet als in Luft, klingen hohe Töne plötzlich viel stärker – aber bitte nicht übertreiben, denn Helium enthält keinen Sauerstoff!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Luftballon-Aufblasen mit Helium der urkomische Nebeneffekt, wenn man kurz etwas davon einatmet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches süße Gebäck mit Loch in der Mitte ist in den USA der beste Freund von Kaffee und Polizei-Klischees?', 'Croissant', 'Brezel', 'Donut', 'Waffel', 'C', 'easy', 'Durch das Loch in der Mitte backt der Teig im heißen Fett gleichmäßig durch, ohne innen roh zu bleiben.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches süße Gebäck mit Loch in der Mitte ist in den USA der beste Freund von Kaffee und Polizei-Klischees?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchem Partyspiel erklärt man Wörter, ohne fünf verbotene Begriffe zu sagen?', 'Activity', 'Werwolf', 'Dixit', 'Tabu', 'D', 'easy', 'Sobald ein verbotenes Wort rausrutscht, drückt das gegnerische Team gnadenlos auf die gefürchtete Hupe.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchem Partyspiel erklärt man Wörter, ohne fünf verbotene Begriffe zu sagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche skurrile Fähigkeit haben manche Menschen mit ihrer Zunge, die tatsächlich teilweise genetisch veranlagt ist?', 'Die Zunge zu einer Röhre rollen', 'Mit der Zunge leise pfeifen', 'Die Zunge blau verfärben', 'Mit der Zunge Luftblasen pusten', 'A', 'easy', 'Ungefähr 65 bis 80 Prozent der Menschen können ihre Zunge seitlich hochrollen – probier es gleich mal aus!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche skurrile Fähigkeit haben manche Menschen mit ihrer Zunge, die tatsächlich teilweise genetisch veranlagt ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den kleinen metallischen Becher-Verschluss an einer Bier- oder Limonadenflasche mit genau 21 Zacken?', 'Bierdeckel', 'Kronkorken', 'Drehverschluss', 'Flaschenring', 'B', 'easy', 'Früher hatten Kronkorken 24 Zacken, doch 21 Zacken halten den Druck perfekt und verhaken sich weniger in Abfüllmaschinen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den kleinen metallischen Becher-Verschluss an einer Bier- oder Limonadenflasche mit genau 21 Zacken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Glitzerkugel hängt seit den 1920ern unter Club-Decken und wirft Lichtpunkte?', 'Lavalampen-Kugel', 'Sternenprojektor', 'Discokugel', 'Leuchtglobus', 'C', 'easy', 'Eine klassische Discokugel ist mit hunderten kleinen echten Spiegelplättchen beklebt und war schon lange vor der Disco-Ära in Tanzsälen beliebt.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Glitzerkugel hängt seit den 1920ern unter Club-Decken und wirft Lichtpunkte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Geräusch entsteht, wenn man über den Rand einer halb leeren Glasflasche pustet?', 'Ein leises Knacken', 'Ein helles Klingeln', 'Ein kurzes Zischen', 'Ein tiefer Flötenton', 'D', 'easy', 'Die Luft in der Flasche schwingt wie eine Feder – je leerer die Flasche, desto tiefer klingt der Ton!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Geräusch entsteht, wenn man über den Rand einer halb leeren Glasflasche pustet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchem Spiel endet die Harmonie oft, sobald jemand wütend die Schlossallee verflucht?', 'Monopoly', 'Catan', 'Carcassonne', 'Risiko', 'A', 'easy', 'Die dunkelblaue Schlossallee mit einem roten Hotel darauf hat schon so manche Familienharmonie auf eine harte Probe gestellt.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchem Spiel endet die Harmonie oft, sobald jemand wütend die Schlossallee verflucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchem Kult-Schlager brüllt jede Party laut „Hölle, Hölle, Hölle!“ mit?', 'Atemlos', 'Wahnsinn', 'Skandal', 'Cordula', 'B', 'easy', 'Bei Wolfgang Petrys „Wahnsinn“ (1983, Kult ab den 90ern) brüllt jede Party-Menge den Zusatz „Hölle, Hölle, Hölle!“ ganz automatisch mit.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchem Kult-Schlager brüllt jede Party laut „Hölle, Hölle, Hölle!“ mit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches alltägliche Obst schwimmt im Wasser, weil es zu rund einem Viertel aus winzigen Luftbläschen besteht?', 'Eine Banane', 'Eine Avocado', 'Ein Apfel', 'Eine Mango', 'C', 'easy', 'Genau deshalb funktioniert das alte Halloween- und Partyspiel „Apfeltauchen“, bei dem man schwimmende Äpfel ohne Hände schnappen muss!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches alltägliche Obst schwimmt im Wasser, weil es zu rund einem Viertel aus winzigen Luftbläschen besteht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Filmfigur verlangt ihren Martini stets „geschüttelt, nicht gerührt“?', 'Sherlock Holmes', 'Indiana Jones', 'Ethan Hunt', 'James Bond', 'D', 'easy', 'Barkeeper schmunzeln darüber: Durch das Schütteln schmilzt mehr Eis, sodass James Bonds Martini eigentlich etwas verwässerter ist als ein gerührter!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Filmfigur verlangt ihren Martini stets „geschüttelt, nicht gerührt“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Mocktail“ auf der Getränkekarte einer Bar?', 'Ein alkoholfreier Cocktail', 'Ein besonders starker Shot', 'Ein heißer Winter-Punsch', 'Ein Cocktail mit Kaffee', 'A', 'easy', 'Das Wort kombiniert „mock“ (nachgeahmt) und „cocktail“ – voller Geschmack, aber garantiert ohne Kater am nächsten Morgen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Mocktail“ auf der Getränkekarte einer Bar?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Ohrwurm aus dem Film „Dirty Dancing“ sorgt auf Hochzeiten regelmäßig für gewagte Hebefiguren?', 'Footloose', 'The Time of My Life', 'Stayin’ Alive', 'Flashdance', 'B', 'easy', '„(I’ve Had) The Time of My Life“ gewann 1988 den Oscar – die Hebefigur sollte man nach drei Sekt allerdings lieber den Profis überlassen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Ohrwurm aus dem Film „Dirty Dancing“ sorgt auf Hochzeiten regelmäßig für gewagte Hebefiguren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die lustige Foto-Ecke auf Partys mit falschen Bärten und Riesenbrillen?', 'Blitzkiste', 'Grimassenstand', 'Fotobox', 'Knipszelt', 'C', 'easy', 'Die Fotobox (Photo Booth) beweist zuverlässig, dass Erwachsene ab 23 Uhr plötzlich wieder sehr gerne pinke Federboas tragen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die lustige Foto-Ecke auf Partys mit falschen Bärten und Riesenbrillen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Spruch fällt beim Wachsgießen fast immer, wenn nur ein seltsamer Klumpen entsteht?', 'Das ist sicher ein U-Boot', 'Das wird ein ruhiges Jahr', 'Das ist eine moderne Skulptur', 'Das bedeutet bestimmt viel Geld', 'D', 'easy', 'Egal wie seltsam der Wachsklumpen aussieht – im Schatten an der Wand erkennt man mit genug Fantasie immer Reichtum, Liebe oder eine Weltreise.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Spruch fällt beim Wachsgießen fast immer, wenn nur ein seltsamer Klumpen entsteht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was brüllt jede Party-Runde reflexartig mit, sobald Neil Diamond „Sweet Caroline“ singt?', 'Ba-ba-baa!', 'La-la-laa!', 'Ho-ho-hoo!', 'Na-na-naa!', 'A', 'easy', 'Kaum singt Neil Diamond „Sweet Caroline“, brüllt jeder Raum der Welt reflexartig „BA-BA-BAA!“, obwohl das im Original nur Bläser sind.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was brüllt jede Party-Runde reflexartig mit, sobald Neil Diamond „Sweet Caroline“ singt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches 70er-Jahre-Gerät mit winzigen Pfännchen feiert jedes Silvester sein Comeback?', 'Der Toaster', 'Das Raclette', 'Der Schnellkochtopf', 'Das Waffeleisen', 'B', 'easy', 'Raclette ist das perfekte Silvester-Ritual: Man isst vier Stunden lang geschmolzenen Käse und merkt erst um halb zwölf, dass man völlig überfressen ist.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches 70er-Jahre-Gerät mit winzigen Pfännchen feiert jedes Silvester sein Comeback?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die lustige Sportart auf Partys, bei der man unter einer immer tiefer hängenden Stange hindurchtanzt?', 'Samba', 'Rumba', 'Limbo', 'Mambo', 'C', 'easy', 'Der Limbo stammt aus Trinidad und Tobago – Weltrekordler kommen tatsächlich unter einer Stange von kaum mehr als 20 Zentimetern durch!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die lustige Sportart auf Partys, bei der man unter einer immer tiefer hängenden Stange hindurchtanzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches australische Tier ist im Netz berühmt für sein angeblich ständiges Lächeln?', 'Das Faultier', 'Das Gürteltier', 'Das Schnabeltier', 'Das Quokka', 'D', 'easy', 'Das kleine Kurzschwanzkänguru Quokka aus Westaustralien wird wegen seines freundlichen Gesichts als „glücklichstes Tier der Welt“ gefeiert.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches australische Tier ist im Netz berühmt für sein angeblich ständiges Lächeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der größte Feind jedes schwarzen Party-Outfits beim Bissen in einen Pfannkuchen?', 'Der Puderzucker', 'Die Serviette', 'Der Kuchenteller', 'Die Kuchengabel', 'A', 'easy', 'Einmal kurz ausgeatmet beim Reinbeißen – schon sieht jedes schwarze Party-Outfit aus wie nach einem Schneesturm.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der größte Feind jedes schwarzen Party-Outfits beim Bissen in einen Pfannkuchen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Drink mit Wodka, Limette und Ginger Beer kommt klassisch im Kupferbecher?', 'Cuba Libre', 'Moscow Mule', 'Tequila Sunrise', 'Caipirinha', 'B', 'easy', 'Der Moscow Mule entstand 1941 in den USA als clevere Marketing-Idee von drei Freunden, die Wodka, Ginger Beer und Kupferbecher loswerden wollten.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Drink mit Wodka, Limette und Ginger Beer kommt klassisch im Kupferbecher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte deutsche Komiker erfand den legendären Satz „Das ganze Leben ist ein Quiz“?', 'Otto Waalkes', 'Helge Schneider', 'Hape Kerkeling', 'Bastian Pastewka', 'C', 'easy', 'Hape Kerkeling sang den Ohrwurm 1991 – und der Satz passt natürlich wie die Faust aufs Auge zu jeder Quizrunde!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte deutsche Komiker erfand den legendären Satz „Das ganze Leben ist ein Quiz“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Geräusch in einer vollen Küche sorgt erst für Schock und dann für Applaus?', 'Eine zuschlagende Tür', 'Ein piepender Backofen', 'Ein klingelndes Handy', 'Ein zerbrechendes Glas', 'D', 'easy', 'Kaum klirrt ein Glas zu Boden, ertönt in jeder Kneipe und auf jeder Party reflexartig der Ruf „Scherben bringen Glück!“ samt Applaus.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Geräusch in einer vollen Küche sorgt erst für Schock und dann für Applaus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf einer Kostümparty die bequemste Ausrede, wenn man gar kein echtes Kostüm angezogen hat?', 'Ich gehe als Undercover-Agent', 'Mein Kostüm ist in der Wäsche', 'Ich bin ein unsichtbarer Geist', 'Ich bin mein eigener Zwilling', 'A', 'easy', '„Undercover-Agent in Zivil“ oder „Zeitreisender aus dem Jahr 2026“ rettet jede vergessene Verkleidung mit Humor.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf einer Kostümparty die bequemste Ausrede, wenn man gar kein echtes Kostüm angezogen hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Meerestier schläft mit nur einer Gehirnhälfte und behält ein Auge offen?', 'Ein Meerschweinchen', 'Ein Delfin', 'Ein Hamster', 'Ein Koala', 'B', 'easy', 'Delfine schalten im Schlaf immer nur eine Gehirnhälfte ab, damit sie weiterhin regelmäßig zum Luftholen auftauchen können.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Meerestier schläft mit nur einer Gehirnhälfte und behält ein Auge offen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchem 90er-Tanz wackelt jeder automatisch mit Armen, Kopf und Hüfte im Takt?', 'Gangnam Style', 'Las Ketchup', 'Macarena', 'Lambada', 'C', 'easy', 'Selbst wer behauptet, überhaupt nicht tanzen zu können, hat die Macarena-Bewegungen tief im Muskelgedächtnis gespeichert.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchem 90er-Tanz wackelt jeder automatisch mit Armen, Kopf und Hüfte im Takt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Silvester-Klassiker fragt jedes Jahr „The same procedure as every year?“?', 'Kevin allein zu Haus', 'Sissi die junge Kaiserin', 'Drei Haselnüsse', 'Dinner for One', 'D', 'easy', 'Kurios: Obwohl „Dinner for One“ auf Englisch gedreht wurde, kennt es in Großbritannien fast niemand – dafür ist es in Deutschland absoluter Kult!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Silvester-Klassiker fragt jedes Jahr „The same procedure as every year?“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Knabberei verleitet Partygäste gerne dazu, sich Walross-Zähne zu basteln?', 'Salzstangen', 'Flips', 'Nachos', 'Popcorn', 'A', 'easy', 'Salzstangen sind der perfekte Party-Snack – und haben schon unzählige Gäste dazu verleitet, damit Walross-Zähne nachzuahmen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Knabberei verleitet Partygäste gerne dazu, sich Walross-Zähne zu basteln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn man im Auto laut singt und an der Ampel sofort wegschaut?', 'Lampenfieber', 'Ampel-Scham', 'Bühnenangst', 'Lenkrad-Blues', 'B', 'easy', 'Sobald der Nachbar im Auto nebenan rüberschaut, tun 99 Prozent aller Menschen plötzlich so, als hätten sie nur kurz geniest.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn man im Auto laut singt und an der Ampel sofort wegschaut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Hit von Queen lässt jede Runde zweimal stampfen und einmal klatschen?', 'Don’t Stop Me Now', 'Another One Bites', 'We Will Rock You', 'Radio Ga Ga', 'C', 'easy', 'Gitarrist Brian May erfand den Stampf-Klatsch-Rhythmus 1977 extra so, dass jedes Publikum weltweit sofort mitmachen kann.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Hit von Queen lässt jede Runde zweimal stampfen und einmal klatschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Party-Getränk wird mit der Kelle aus einer großen Schüssel voller Obst geschöpft?', 'Glühwein', 'Eistee', 'Limo-Mix', 'Bowle', 'D', 'easy', 'Klassiker der deutschen Partykultur ist die fruchtige Erdbeer- oder Pfirsichbowle – Vorsicht vor den vollgesogenen Früchten am Boden!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Party-Getränk wird mit der Kelle aus einer großen Schüssel voller Obst geschöpft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche rote Frucht klemmt im Klischee gern neben dem Schirmchen am Cocktailglas?', 'Cocktailkirsche', 'Erdbeere', 'Himbeere', 'Johannisbeere', 'A', 'easy', 'Die knallrote Maraschino-Kirsche gehört seit über hundert Jahren zur klassischen Cocktail-Deko.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche rote Frucht klemmt im Klischee gern neben dem Schirmchen am Cocktailglas?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher K-Pop-Hit ließ 2012 die halbe Welt wie auf einem unsichtbaren Pferd tanzen?', 'Dynamite', 'Gangnam Style', 'Despacito', 'Waka Waka', 'B', 'easy', 'PSYs „Gangnam Style“ war das allererste YouTube-Video der Geschichte, das die Marke von einer Milliarde Aufrufen knackte.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher K-Pop-Hit ließ 2012 die halbe Welt wie auf einem unsichtbaren Pferd tanzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Unter welchem aufgehängten Zweig tauscht man in den USA an Weihnachten Küsschen?', 'Tannenzweig', 'Efeuranke', 'Mistelzweig', 'Stechpalme', 'C', 'easy', 'Der Brauch mit dem Mistelzweig geht auf alte europäische Winterbräuche zurück – und hat schon so manche Weihnachtsfeier spannend gemacht.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Unter welchem aufgehängten Zweig tauscht man in den USA an Weihnachten Küsschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier kann angeblich sogar kichern wie ein Mensch, wenn man es am Bauch kitzelt?', 'Ein Goldfisch', 'Ein Krokodil', 'Eine Schildkröte', 'Eine Ratte', 'D', 'easy', 'Kein Witz: Forscher wiesen nach, dass Ratten beim Kitzeln fröhliche Ultraschall-Laute von sich geben, die echtem Kichern entsprechen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier kann angeblich sogar kichern wie ein Mensch, wenn man es am Bauch kitzelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Band sang den Party-Klassiker „I Will Survive“ – oder war es eine weltberühmte Disco-Sängerin?', 'Gloria Gaynor', 'Donna Summer', 'Diana Ross', 'Tina Turner', 'A', 'easy', 'Gloria Gaynors Hymne von 1978 ist bis heute der ultimative Karaoke-Dauerbrenner für maximale dramatische Handgesten.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Band sang den Party-Klassiker „I Will Survive“ – oder war es eine weltberühmte Disco-Sängerin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Musikinstrument spielen Partygäste ab 1 Uhr morgens oft begeistert mit völlig leeren Händen?', 'Luft-Trompete', 'Luftgitarre', 'Luft-Harfe', 'Luft-Geige', 'B', 'easy', 'In Finnland findet seit 1996 sogar jedes Jahr ganz offiziell die Luftgitarren-Weltmeisterschaft in Oulu statt!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Musikinstrument spielen Partygäste ab 1 Uhr morgens oft begeistert mit völlig leeren Händen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert auf fast jeder Hausparty geheimnisvollerweise mit drei Feuerzeugen?', 'Sie landen im Kühlschrank', 'Sie fallen aus dem Fenster', 'Sie wandern in fremde Taschen', 'Sie schmelzen an der Heizung', 'C', 'easy', 'Der sogenannte „Feuerzeug-Klau“ geschieht fast immer völlig unabsichtlich – am nächsten Morgen hat einer plötzlich vier Stück.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert auf fast jeder Hausparty geheimnisvollerweise mit drei Feuerzeugen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Klebezettelchen klebt bei „Wer bin ich?“ immer mitten auf der Stirn?', 'Ein Bierdeckel', 'Eine Serviette', 'Ein Einkaufsbon', 'Eine Haftnotiz', 'D', 'easy', '„Wer bin ich?“ mit Klebezetteln auf der Stirn ist einer der ältesten und lustigsten Party-Klassiker überhaupt.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Klebezettelchen klebt bei „Wer bin ich?“ immer mitten auf der Stirn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die erfundene Angst, dass irgendwo gerade eine Ente einen beobachtet?', 'Anatidaephobie', 'Quakophobie', 'Entomanie', 'Schnabelangst', 'A', 'medium', 'Das herrlich absurde Wort erfand der US-Cartoonist Gary Larson in seinem Comic „The Far Side“ – medizinisch existiert die Phobie zum Glück nicht.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die erfundene Angst, dass irgendwo gerade eine Ente einen beobachtet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Liter Sekt passen in die riesige Flaschengröße namens „Nebukadnezar“?', 'Genau 6 Liter', 'Genau 15 Liter', 'Genau 3 Liter', 'Genau 30 Liter', 'B', 'medium', 'Eine Nebukadnezar-Flasche entspricht 20 normalen Sektflaschen und wiegt gefüllt rund 38 Kilogramm – zum Einschenken braucht man am besten zwei Freunde.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Liter Sekt passen in die riesige Flaschengröße namens „Nebukadnezar“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches erstaunliche Fabelwesen ist ganz offiziell das Nationaltier von Schottland?', 'Ein fliegender Drache', 'Ein goldener Phönix', 'Ein weißes Einhorn', 'Ein grüner Kobold', 'C', 'medium', 'Seit dem 14. Jahrhundert ist das Einhorn das offizielle Nationaltier Schottlands – als Symbol für Reinheit, Stolz und Unbezähmbarkeit!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches erstaunliche Fabelwesen ist ganz offiziell das Nationaltier von Schottland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das offizielle englische Wort für eine Gruppe von Eulen, das auf jeder Party für schlaue Blicke sorgt?', 'Ein Orchester', 'Eine Akademie', 'Ein Kongress', 'Ein Parlament', 'D', 'medium', '„A parliament of owls“ – weil Eulen seit der Antike als besonders weise und nachdenklich gelten.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das offizielle englische Wort für eine Gruppe von Eulen, das auf jeder Party für schlaue Blicke sorgt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kuriose Geräusch nutzen Heringe nachts unter Wasser zur Kommunikation?', 'Sie pupsen gezielt Luft aus', 'Sie klappern mit den Zähnen', 'Sie schnalzen mit der Flosse', 'Sie pfeifen durch die Kiemen', 'A', 'medium', 'Kein Scherz: Schwedische Forscher bekamen 2004 den satirischen Ig-Nobelpreis dafür, weil sie entdeckten, dass Heringe durch Luftblasen aus dem After kommunizieren!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kuriose Geräusch nutzen Heringe nachts unter Wasser zur Kommunikation?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im britischen Parlament laut einem Gesetz von 1313 bis heute streng verboten?', 'Socken mit Punkten tragen', 'Eine Ritterrüstung tragen', 'Mit links zu unterschreiben', 'Einen Regenschirm mitnehmen', 'B', 'medium', 'Das „Statute Forbidding Bearing of Armour“ von 1313 verbietet bis heute das Tragen einer Rüstung im Parlament – sicher ist sicher!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im britischen Parlament laut einem Gesetz von 1313 bis heute streng verboten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Obst ist botanisch gesehen tatsächlich eine echte Beere?', 'Die Erdbeere', 'Die Himbeere', 'Die Banane', 'Die Brombeere', 'C', 'medium', 'Botanisch sind Bananen, Kiwis und sogar Wassermelonen echte Beeren – während die Erdbeere frecherweise gar keine Beere, sondern eine Sammelnussfrucht ist!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Obst ist botanisch gesehen tatsächlich eine echte Beere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche verrückte WM in Finnland belohnt Sieger mit dem Gewicht der Partnerin in Bier?', 'Bierkrug-Weitwurf', 'Gummistiefel-Sprint', 'Sauna-Wettlachen', 'Ehefrauen-Tragen', 'D', 'medium', 'Beim „Eukonkanto“ (Frauentragen) müssen Männer ihre Partnerin über eine 253 Meter lange Hindernisstrecke samt Wassergraben ins Ziel tragen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche verrückte WM in Finnland belohnt Sieger mit dem Gewicht der Partnerin in Bier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert mit einer gewöhnlichen Schnecke, wenn sie richtig müde ist und einen tiefen Schönheitsschlaf braucht?', 'Sie kann bis zu drei Jahre schlafen', 'Sie schnarcht hörbar leise', 'Sie dreht sich auf den Rücken', 'Sie verlässt kurz ihr Häuschen', 'A', 'medium', 'Bei extremer Trockenheit verschließen manche Landschnecken ihr Haus mit einem Kalkdeckel und verschlafen bis zu drei Jahre am Stück – ein Traum für Langschläfer!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert mit einer gewöhnlichen Schnecke, wenn sie richtig müde ist und einen tiefen Schönheitsschlaf braucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort wollte Telefon-Erfinder Bell ursprünglich statt „Hallo“ am Hörer hören?', 'Servus!', 'Ahoi!', 'Heureka!', 'Huhu!', 'B', 'medium', 'Alexander Graham Bell wollte „Ahoy!“ als Telefongruß durchsetzen – doch Thomas Edison machte stattdessen „Hello!“ zum weltweiten Standard.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort wollte Telefon-Erfinder Bell ursprünglich statt „Hallo“ am Hörer hören?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das weltweit wohl skurrilste Merkmal der riesigen Statue „Freiheitsstatue“ in New York in Sachen Schuhmode?', 'Sie trägt heimlich Turnschuhe', 'Sie steht auf nur einem Bein', 'Sie hat rund Schuhgröße 1000', 'Sie trägt gar keine Füße', 'C', 'medium', 'Ihre kupfernen Sandalen sind rund 7,6 Meter lang – das entspricht ungefähr einer gigantischen europäischen Schuhgröße von über 1000!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das weltweit wohl skurrilste Merkmal der riesigen Statue „Freiheitsstatue“ in New York in Sachen Schuhmode?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier springt im Verhältnis zur Körpergröße am allerhöchsten?', 'Ein Känguru', 'Ein Laubfrosch', 'Ein Grashüpfer', 'Ein Floh', 'D', 'medium', 'Ein winziger Floh springt über das 150-Fache seiner eigenen Körpergröße – und beschleunigt dabei stärker als eine startende Weltraumrakete!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier springt im Verhältnis zur Körpergröße am allerhöchsten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum ist es in der Schweiz gesetzlich verboten, nur ein einziges Meerschweinchen zu halten?', 'Weil Meerschweinchen sonst einsam werden', 'Weil zwei besser das Gras mähen', 'Weil ein einzelnes zu laut quiekt', 'Weil der Käfig sonst zu leer wirkt', 'A', 'medium', 'Das Schweizer Tierschutzgesetz schützt soziale Tiere ausdrücklich vor Einsamkeit – es gibt dort sogar echte „Meerschweinchen-Leihdienste“ für verwitwete Tiere!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum ist es in der Schweiz gesetzlich verboten, nur ein einziges Meerschweinchen zu halten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche tropische Frucht riecht so extrem, dass sie in Hotels und U-Bahnen Südostasiens verboten ist?', 'Die Drachenfrucht', 'Die Durianfrucht', 'Die Sternfrucht', 'Die Papayafrucht', 'B', 'medium', 'Die „Stinkfrucht“ Durian schmeckt für Fans himmlisch cremig, riecht aber so intensiv nach Zwiebeln und alten Socken, dass sie in U-Bahnen und Hotels strikt verboten ist!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche tropische Frucht riecht so extrem, dass sie in Hotels und U-Bahnen Südostasiens verboten ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kultige Panne passiert einem weißen Sturmtruppler 1977 in „Star Wars“?', 'Er trägt versehentlich Flip-Flops', 'Er winkt freundlich in die Kamera', 'Er stößt sich laut den Kopf', 'Er verliert mitten im Lauf den Helm', 'C', 'medium', 'In „Episode IV“ haut sich ein Sturmtruppler rechts im Bild ordentlich den Helm an der sich öffnenden Tür an – später baute George Lucas sogar extra ein „Klonk!“-Geräusch dazu ein!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kultige Panne passiert einem weißen Sturmtruppler 1977 in „Star Wars“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Chips-Marke nutzt mathematische Sattelflächen, damit die Chips perfekt stapeln?', 'Chio Chips', 'Lays Classic', 'Funny-Frisch', 'Pringles', 'D', 'medium', 'Die Sattelflächen-Form der Pringles wurde 1966 sogar mithilfe eines frühen Supercomputers entworfen – und der Erfinder Fred Baur ließ einen Teil seiner Asche in einer Pringles-Dose bestatten!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Chips-Marke nutzt mathematische Sattelflächen, damit die Chips perfekt stapeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Meerestier betäubt seine Beute mit einem gigantischen Knall seiner Schere?', 'Der Knallkrebs', 'Der Einsiedlerkrebs', 'Der Taschenkrebs', 'Der Flusskrebs', 'A', 'medium', 'Der kleine Knallkrebs erzeugt beim Zuschnappen eine Luftblase, die so laut knallt wie ein Düsenjet und kurz heißer wird als die Sonnenoberfläche!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Meerestier betäubt seine Beute mit einem gigantischen Knall seiner Schere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das weltweit skurrilste Rekord-Talent eines gewöhnlichen Goldfischs im Vergleich zu seinem Ruf?', 'Er kann rückwärts saltoschlagen', 'Er kann sogar Fußball-Tricks lernen', 'Er kann leise unter Wasser singen', 'Er schläft immer auf dem Rücken', 'B', 'medium', 'Goldfische haben ein Gedächtnis von mehreren Monaten und lassen sich mit Futterbelohnung tatsächlich darauf trainieren, kleine Bälle durch Tore zu schieben!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das weltweit skurrilste Rekord-Talent eines gewöhnlichen Goldfischs im Vergleich zu seinem Ruf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat das weltberühmte Spielzeug-Unternehmen LEGO einen so genialen Namen – woher kommt „LEGO“?', 'Vom lateinischen Wort für bauen', 'Von den Initialen der Erfinder', 'Vom dänischen „leg godt“ für spiel gut', 'Von einer kleinen dänischen Insel', 'C', 'medium', 'Dass „lego“ auf Latein zufällig auch „ich setze zusammen“ bedeutet, erfuhr Firmengründer Ole Kirk Christiansen erst Jahre später!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat das weltberühmte Spielzeug-Unternehmen LEGO einen so genialen Namen – woher kommt „LEGO“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches schräge Haustier hielt US-Präsident John Quincy Adams im Weißen Haus?', 'Ein zahmes Känguru', 'Einen rosa Flamingo', 'Ein kleines Nilpferd', 'Einen echten Alligator', 'D', 'medium', 'Der Alligator war ein Geschenk des französischen Generals Lafayette – und der Präsident erschreckte damit wohl herzlich gern ahnungslose Gäste!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches schräge Haustier hielt US-Präsident John Quincy Adams im Weißen Haus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Detail sorgt beim weltberühmten „Oktoberfest“ immer wieder für Staunen bei ausländischen Gästen?', 'Es beginnt fast komplett im September', 'Es wird dort gar kein Bier ausgeschenkt', 'Es findet nur alle zwei Jahre statt', 'Alle Kellner tragen grüne Zylinder', 'A', 'medium', 'Wegen des wärmeren Spätsommerwetters wurde der Start der Wiesn schon 1872 in den September vorverlegt – nur das Finale liegt im Oktober.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Detail sorgt beim weltberühmten „Oktoberfest“ immer wieder für Staunen bei ausländischen Gästen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die offizielle Bezeichnung für die echte, wissenschaftlich erforschte Angst vor dem Montag?', 'Wochenstart-Blues', 'Lunaediesphobie', 'Büro-Allergie', 'Wecker-Syndrom', 'B', 'medium', 'Von lateinisch „dies lunae“ (Tag des Mondes = Montag) – ein Leiden, von dem sonntags ab 19 Uhr Millionen Menschen betroffen sind.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die offizielle Bezeichnung für die echte, wissenschaftlich erforschte Angst vor dem Montag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Lebensmittel verdirbt kaum und war noch nach 3.000 Jahren in Ägypten essbar?', 'Olivenöl', 'Kaffeepulver', 'Bienenhonig', 'Kakaobutter', 'C', 'medium', 'Honig enthält so wenig Wasser und so viel Zucker sowie natürliche Enzyme, dass Bakterien darin keine Chance haben.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Lebensmittel verdirbt kaum und war noch nach 3.000 Jahren in Ägypten essbar?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der französischen Weingemeinde Châteauneuf-du-Pape seit 1954 verboten?', 'Lautes Singen im Weinberg', 'Tragen von gelben Hüten', 'Fahren mit roten Fahrrädern', 'Landen mit fliegenden Untertassen', 'D', 'medium', 'Der damalige Bürgermeister verbot per Verordnung das Überfliegen und Landen von UFOs, um seine edlen Weinberge vor Außerirdischen zu schützen – das Gesetz gilt bis heute!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der französischen Weingemeinde Châteauneuf-du-Pape seit 1954 verboten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Haustier oder Nutztier kann sich körperlich überhaupt nicht übergeben?', 'Das Pferd', 'Der Hund', 'Die Katze', 'Das Schwein', 'A', 'medium', 'Pferde (und auch Ratten) besitzen einen so extrem starken Schließmuskel am Mageneingang, dass sie sich nicht erbrechen können.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Haustier oder Nutztier kann sich körperlich überhaupt nicht übergeben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches weltberühmte Gesellschaftsspiel hatte ursprünglich den wenig glamourösen Arbeitstitel „Criss-Cross Words“?', 'Stadt Land Fluss', 'Scrabble', 'Boggle', 'Memory', 'B', 'medium', 'Architekt Alfred Mosher Butts erfand das Buchstabenspiel 1931 in der Wirtschaftskrise – erst unter dem Namen „Scrabble“ wurde es zum Welthit.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches weltberühmte Gesellschaftsspiel hatte ursprünglich den wenig glamourösen Arbeitstitel „Criss-Cross Words“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das weltweit ungewöhnlichste Sport-Event namens „Extrembügeln“?', 'Bügeln mit zehn Kilo schweren Eisen', 'Bügeln mit fest verbundenen Augen', 'Bügeln auf Gipfeln oder unter Wasser', 'Bügeln von hundert Hemden am Stück', 'C', 'medium', 'Seit 1997 bügeln Fans weltweit Hemden beim Klettern, Tauchen, Skifahren oder Fallschirmspringen – 2002 gab es sogar die erste WM in Bayern!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das weltweit ungewöhnlichste Sport-Event namens „Extrembügeln“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche schräge Idee ließ sich der britische Erfinder Arthur Pedrick 1975 patentieren?', 'Einen selbstfahrenden Einkaufswagen', 'Eine sprechende Kaffeetasse', 'Einen Regenschirm für Schuhe', 'Einen Golfball mit kleinen Flügeln', 'D', 'medium', 'Der britische Erfinder Arthur Pedrick meldete über 160 herrlich schräge Patente an – darunter auch ein Fahrrad, das auf dem Wasser und auf Schienen fahren sollte.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche schräge Idee ließ sich der britische Erfinder Arthur Pedrick 1975 patentieren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Körper-Tatsache sorgt auf jeder Party für heimliche Verrenkungen?', 'Fast niemand kann ihn mit der Zunge lecken', 'Er hat überhaupt keine Schmerzrezeptoren', 'Er ist immer kälter als die Nasenspitze', 'Er wächst bis zum 40. Lebensjahr weiter', 'A', 'medium', 'Wette gewonnen: Mindestens die Hälfte der Party-Runde versucht gerade heimlich, mit der Zunge an den eigenen Ellenbogen zu kommen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Körper-Tatsache sorgt auf jeder Party für heimliche Verrenkungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was war im 19. Jahrhundert die erste Hauptzutat von Ketchup, lange vor Tomaten?', 'Süße Pflaumen', 'Eingelegter Fisch', 'Rote Bete', 'Grüne Äpfel', 'B', 'medium', 'Das Wort stammt wahrscheinlich vom chinesischen „kê-tsiap“, einer würzigen fermentierten Fischsauce – erst später machten US-Köche Tomatenketchup daraus.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was war im 19. Jahrhundert die erste Hauptzutat von Ketchup, lange vor Tomaten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die lustige Angst, dass Erdnussbutter oben am Gaumen kleben bleibt?', 'Nussklebephobie', 'Gaumenklebeangst', 'Arachibutyrophobie', 'Brotbelagsphobie', 'C', 'medium', 'Das Zungenbrecher-Wort „Arachibutyrophobie“ setzt sich aus den griechischen Wörtern für Erdnuss, Butter und Angst zusammen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die lustige Angst, dass Erdnussbutter oben am Gaumen kleben bleibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Talent besitzen viele Kühe laut Verhaltensforschern, wenn sie auf der Weide zusammenstehen?', 'Sie summen gemeinsam im Takt', 'Sie tauschen abends die Plätze', 'Sie erkennen sich an der Glocke', 'Sie haben echte beste Freundinnen', 'D', 'medium', 'Studien zeigten, dass der Puls von Kühen deutlich sinkt, wenn sie neben ihrer Lieblingskuh stehen – getrennt von ihr bekommen sie richtig Stress!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Talent besitzen viele Kühe laut Verhaltensforschern, wenn sie auf der Weide zusammenstehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat ein gewöhnliches Huhn auf der ganzen Welt einen echten Rekord in Sachen Überzahl gegenüber uns Menschen?', 'Es gibt über drei Hühner pro Mensch', 'Hühner werden im Schnitt 40 Jahre alt', 'Jedes Huhn legt fünf Eier pro Tag', 'Hühner leben auch in der Antarktis', 'A', 'medium', 'Weltweit leben jederzeit rund 25 bis 30 Milliarden Hühner – sie sind damit mit riesigem Abstand der häufigste Vogel auf der Erde.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat ein gewöhnliches Huhn auf der ganzen Welt einen echten Rekord in Sachen Überzahl gegenüber uns Menschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Musik-Stück dauert in der Kirche von Halberstadt (von John Cage) sage und schreibe 639 Jahre lang?', 'Die längste Oper der Welt', 'Das Stück As Slow As Possible', 'Der ewige Walzer von Wien', 'Die unendliche Sinfonie', 'B', 'medium', 'Das Orgelprojekt startete 2001 und endet erst im Jahr 2640 – jeder einzelne Klangwechsel lockt tausende Besucher nach Halberstadt!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Musik-Stück dauert in der Kirche von Halberstadt (von John Cage) sage und schreibe 639 Jahre lang?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches überraschende Detail verblüfft viele Touristen beim Einsteigen in ein japanisches Taxi?', 'Die Hupe spielt kleine Melodien', 'Die Sitze sind immer aus Holz', 'Die hintere Tür öffnet automatisch', 'Der Fahrer trägt weiße Handschuhe', 'C', 'medium', 'In Japan öffnen und schließen Taxifahrer die hintere linke Tür per Hebel vom Fahrersitz aus – Touristen versuchen oft reflexartig, sie selbst zuzuziehen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches überraschende Detail verblüfft viele Touristen beim Einsteigen in ein japanisches Taxi?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Geheimnis steckt hinter dem Namen der beliebten Süßigkeit „M&M’s“?', 'Mmmh und Mehr', 'Milch und Mandel', 'Munter und Mild', 'Mars und Murrie', 'D', 'medium', 'Forrest Mars und Bruce Murrie (der Sohn des damaligen Hershey-Chefs) gaben 1941 den bunten Schokolinsen schlicht ihre beiden Nachnamen-Anfangsbuchstaben.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Geheimnis steckt hinter dem Namen der beliebten Süßigkeit „M&M’s“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Für wen wurden die bunten Schokolinsen M&M’s 1941 ursprünglich erfunden?', 'Für US-Soldaten als Marschverpflegung', 'Für Astronauten auf dem Weg zum Mond', 'Für Pianisten mit sauberen Fingern', 'Für Kinder am heißen Sandstrand', 'A', 'medium', 'Dank der harten bunten Zuckerglasur schmolz die Schokolade im warmen Klima nicht in den Uniformtaschen der Soldaten.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Für wen wurden die bunten Schokolinsen M&M’s 1941 ursprünglich erfunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Körper-Detail macht den Daumen-Nagel gegenüber dem Mittelfinger-Nagel zum echten Faulpelz?', 'Er wächst im Winter rückwärts', 'Er wächst deutlich langsamer', 'Er ist weicher als die anderen', 'Er erneuert sich nie komplett', 'B', 'medium', 'Der Nagel am Mittelfinger wächst von allen Fingern am schnellsten – am langsamsten wächst der Daumennagel.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Körper-Detail macht den Daumen-Nagel gegenüber dem Mittelfinger-Nagel zum echten Faulpelz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Automarke verkauft ihre eigene Currywurst mit offizieller Teilenummer?', 'Mercedes-Benz', 'BMW', 'Volkswagen', 'Porsche', 'C', 'medium', 'Die VW-Currywurst hat tatsächlich die offizielle Originalteil-Nummer 199 398 500 A – und VW verkauft davon jedes Jahr Millionen Stück!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Automarke verkauft ihre eigene Currywurst mit offizieller Teilenummer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Physiker lehnte 1952 das Angebot ab, Staatspräsident von Israel zu werden?', 'Niels Bohr', 'Stephen Hawking', 'Nikola Tesla', 'Albert Einstein', 'D', 'medium', 'Einstein antwortete charmant, er verstehe sich zwar auf Naturgesetze, habe aber leider weder die Begabung noch die Erfahrung im Umgang mit Menschen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Physiker lehnte 1952 das Angebot ab, Staatspräsident von Israel zu werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches schräge, aber echte Tier existiert wirklich und trägt den genialen Namen „Nasenaffe“?', 'Ein Affe auf Borneo mit Riesennase', 'Ein Affe, der mit der Nase trommelt', 'Ein Affe, der nie schnupfen kann', 'Ein Affe mit zwei kleinen Nasen', 'A', 'medium', 'Bei männlichen Nasenaffen auf Borneo kann die fleischige Gurkennase bis zu 17 Zentimeter lang werden – je größer die Nase, desto attraktiver für die Weibchen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches schräge, aber echte Tier existiert wirklich und trägt den genialen Namen „Nasenaffe“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die lustige Besonderheit der Stadt „Bielefeld“ in der deutschen Internet-Folklore seit 1994?', 'Sie hat angeblich keinen Himmel', 'Sie existiert angeblich gar nicht', 'Sie liegt angeblich unter Wasser', 'Sie gehört angeblich zu Holland', 'B', 'medium', '2019 setzte die Stadt Bielefeld sogar humorvoll eine Million Euro Belohnung für den Beweis aus, dass es sie nicht gibt – niemand gewann!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die lustige Besonderheit der Stadt „Bielefeld“ in der deutschen Internet-Folklore seit 1994?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Missgeschick führte 1905 zur Erfindung des ersten Stieleises der Welt?', 'Ein Koch verwechselte Zucker mit Eis', 'Ein Kind warf Löffel in tiefen Schnee', 'Ein Junge vergaß Limo mit Stab draußen', 'Ein Bäcker fror versehentlich Teig ein', 'C', 'medium', 'Der erst elfjährige Frank Epperson ließ in einer Frostnacht seinen Becher Limonade samt Holzrührstab auf der Veranda stehen – am Morgen war das „Popsicle“ erfunden!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Missgeschick führte 1905 zur Erfindung des ersten Stieleises der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches niedliche Tier aus Australien besitzt tatsächlich zwei Daumen an jeder Vorderpfote zum Klettern?', 'Wombat', 'Känguru', 'Schnabeltier', 'Koala', 'D', 'medium', 'Dank seiner zwei gegenüberliegenden Daumen pro Hand kann der Koala selbst im Tiefschlaf bombenfest am Eukalyptusast hängen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches niedliche Tier aus Australien besitzt tatsächlich zwei Daumen an jeder Vorderpfote zum Klettern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kult-Spielzeug von 1959 wurde nach der Tochter seiner Erfinderin benannt?', 'Die Barbie-Puppe', 'Das Matchbox-Auto', 'Der Zauberwürfel', 'Das Playmobil-Männchen', 'A', 'medium', 'Ruth Handler benannte die Puppe nach ihrer Tochter Barbara – und zwei Jahre später bekam Barbie mit „Ken“ einen Freund, benannt nach ihrem Sohn Kenneth.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kult-Spielzeug von 1959 wurde nach der Tochter seiner Erfinderin benannt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Party-Snack entstand 1853 angeblich aus Ärger über einen nörgelnden Gast?', 'Die Salzbrezel', 'Der Kartoffelchip', 'Der Erdnussflip', 'Das Popcorn', 'B', 'medium', 'Weil ein Gast die Bratkartoffeln immer als zu dick zurückgehen ließ, schnitt der Koch sie hauchdünn, frittierte sie knusprig und salzte sie kräftig – der Gast war begeistert!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Party-Snack entstand 1853 angeblich aus Ärger über einen nörgelnden Gast?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches skurrile Detail stimmt über die berühmten rosa Plastik-Flamingos in den USA wirklich?', 'Sie leuchten im Mondlicht sanft rosa', 'Sie wurden von einem Bäcker erfunden', 'Es gibt mehr Plastik- als echte Flamingos', 'Sie sind in Florida streng verboten', 'C', 'medium', 'Seit 1957 wurden zig Millionen Plastik-Flamingos für Vorgärten verkauft – deutlich mehr als alle wild lebenden Flamingos in den USA!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches skurrile Detail stimmt über die berühmten rosa Plastik-Flamingos in den USA wirklich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches lustige Geräusch erzeugt ein echter Kolibri mit seinen Flügeln, weil er bis zu 80-mal pro Sekunde schlägt?', 'Ein leises Pfeifen', 'Ein helles Zirpen', 'Ein tiefes Knacken', 'Ein deutliches Summen', 'D', 'medium', 'Deshalb heißt der Kolibri auf Englisch auch ganz treffend „Hummingbird“ – also Summvogel!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches lustige Geräusch erzeugt ein echter Kolibri mit seinen Flügeln, weil er bis zu 80-mal pro Sekunde schlägt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Stadt in Alaska war Kater „Stubbs“ fast 20 Jahre lang Ehrenbürgermeister?', 'Talkeetna', 'Anchorage', 'Fairbanks', 'Juneau', 'A', 'hard', 'Kater Stubbs trank jeden Nachmittag Wasser mit Katzenminze aus einem Weinglas und war die beliebteste Touristenattraktion von Talkeetna!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Stadt in Alaska war Kater „Stubbs“ fast 20 Jahre lang Ehrenbürgermeister?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verspeiste Rekordhalter Michel Lotito zwischen 1978 und 1980 Stück für Stück?', 'Ein ganzes Ruderboot', 'Ein ganzes Kleinflugzeug', 'Einen kompletten Traktor', 'Ein kleines Klavier', 'B', 'hard', 'Michel Lotito hatte eine extrem dicke Magenschleimhaut und zerlegte eine Cessna 150 in winzige Metallspäne, die er mit viel Wasser und Mineralöl herunterschluckte.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verspeiste Rekordhalter Michel Lotito zwischen 1978 und 1980 Stück für Stück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Flop trug 1982 in den USA tatsächlich das Zahnpasta-Logo Colgate?', 'Colgate-Kaffeebohnen', 'Colgate-Kartoffelchips', 'Colgate-Tiefkühllasagne', 'Colgate-Kaugummi-Eis', 'C', 'hard', 'Kaum ein Kunde bekam beim Gedanken an eine Lasagne mit Zahnpasta-Logo Appetit – heute steht die Packung im schwedischen „Museum of Failure“!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Flop trug 1982 in den USA tatsächlich das Zahnpasta-Logo Colgate?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem kleinen Land Europas gibt es tatsächlich mehr gemeldete Autos als Einwohner?', 'Andorra', 'Monaco', 'Liechtenstein', 'San Marino', 'D', 'hard', 'In San Marino kommen statistisch über 1.200 Kraftfahrzeuge auf 1.000 Einwohner – Parkplatzsuche dürfte dort ein echtes Abenteuer sein.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem kleinen Land Europas gibt es tatsächlich mehr gemeldete Autos als Einwohner?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür gab es 2014 den satirischen Ig-Nobelpreis für lustige Forschung in Harvard?', 'Rutschigkeit von Bananenschalen', 'Zählung der Blasen im Sektglas', 'Wiegen von Ballons auf Partys', 'Musikgeschmack von Hauskatzen', 'A', 'hard', 'Japanische Physiker wiesen 2014 seriös nach, dass eine Bananenschale auf Linoleum tatsächlich fast so rutschig ist wie Ski auf Schnee – erst lacht man, dann denkt man nach!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür gab es 2014 den satirischen Ig-Nobelpreis für lustige Forschung in Harvard?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie trafen die alten Perser laut Herodot besonders wichtige politische Beschlüsse?', 'Abstimmung nur bei hellem Vollmond', 'Erst betrunken, dann nüchtern beraten', 'Der jüngste Redner entschied allein', 'Drei goldene Würfel gaben den Ausschlag', 'B', 'hard', 'Nur wenn eine Idee sowohl beim feuchtfröhlichen Weingelage als auch am nächsten Morgen völlig nüchtern noch klug erschien, wurde sie umgesetzt!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie trafen die alten Perser laut Herodot besonders wichtige politische Beschlüsse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Jahre dauerte der längste dokumentierte Schluckauf der Weltgeschichte?', '12 Jahre', '29 Jahre', '68 Jahre', '41 Jahre', 'C', 'hard', 'Charles Osborne bekam seinen Schluckauf 1922 und behielt ihn bis 1990 – er schluckaufte schätzungsweise 430 Millionen Mal, führte aber trotzdem ein normales Leben!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Jahre dauerte der längste dokumentierte Schluckauf der Weltgeschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche skurrile Katastrophe traf 1919 die US-Stadt Boston mitten im Hafen?', 'Ein riesiger Käse rollte in den Hafen', 'Tausende Enten blockierten den Bahnhof', 'Ein Schneesturm aus Mehl bedeckte die Stadt', 'Eine gigantische Flutwelle aus Sirup', 'D', 'hard', 'Bei der „Großen Melasse-Flut“ platzte ein riesiger Tank mit fast neun Millionen Litern Zuckersirup – noch Jahrzehnte später roch es dort im Sommer angeblich süßlich!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche skurrile Katastrophe traf 1919 die US-Stadt Boston mitten im Hafen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche schräge Disziplin war 1900 in Paris tatsächlich Teil der Olympischen Spiele?', 'Tauziehen und Hindernisschwimmen', 'Sackhüpfen auf der Champs-Élysées', 'Bierfass-Rollen im Team', 'Synchron-Klatschen auf Zeit', 'A', 'hard', 'Tauziehen war sogar von 1900 bis 1920 fest im olympischen Programm – und beim 200-Meter-Hindernisschwimmen in der Seine musste man 1900 über Boote klettern und darunter durchtauchen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche schräge Disziplin war 1900 in Paris tatsächlich Teil der Olympischen Spiele?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches verrückte Detail stimmt über die weltberühmte Statue „Manneken Pis“ in Brüssel wirklich?', 'Sie besteht aus belgischer Schokolade', 'Sie besitzt über 1.000 eigene Kostüme', 'Sie spielt jede volle Stunde Musik', 'Sie sprüht sonntags nur Limonade', 'B', 'hard', 'Die winzige 61-Zentimeter-Statue hat eine riesige offizielle Garderobe (von Elvis bis Weihnachtsmann), die sogar in einem eigenen Museum ausgestellt wird!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches verrückte Detail stimmt über die weltberühmte Statue „Manneken Pis“ in Brüssel wirklich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchem berühmten Autor wird die winzige Sechs-Wort-Geschichte über nie getragene Babyschuhe zugeschrieben?', 'Mark Twain', 'Charles Dickens', 'Ernest Hemingway', 'Oscar Wilde', 'C', 'hard', 'Die berühmte Sechs-Wort-Geschichte „For sale: baby shoes, never worn“ wird in der Popkultur fast immer Ernest Hemingway zugeschrieben (auch wenn Historiker keinen Beweis dafür fanden).'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchem berühmten Autor wird die winzige Sechs-Wort-Geschichte über nie getragene Babyschuhe zugeschrieben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches skurrile Hobby brachte dem Österreicher Josef Tödtling 2013 einen echten Guinness-Weltrekord ein?', 'Längstes Balancieren eines Weinglases', 'Schnellstes Schälen von 100 Zwiebeln', 'Meiste Purzelbäume auf einer Brücke', 'Längster Ganzkörperbrand ohne Sauerstoff', 'D', 'hard', 'Stuntman Josef Tödtling ließ sich im feuerfesten Gel-Anzug über fünf Minuten lang brennend anzünden – bitte keinesfalls auf der Party nachmachen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches skurrile Hobby brachte dem Österreicher Josef Tödtling 2013 einen echten Guinness-Weltrekord ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere am südafrikanischen Ort „Tweebuffelsmeteenskootmorsdoodgeskietfontein“?', 'Sein Name hat 44 Buchstaben am Stück', 'Dort leben nur genau zwei Menschen', 'Alle Häuser stehen auf dem Kopf', 'Dort gibt es keinen einzigen Baum', 'A', 'hard', 'Der afrikaanse Ortsname bedeutet herrlich dramatisch „Quelle, an der zwei Büffel mit einem einzigen Schuss mausetot geschossen wurden“.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere am südafrikanischen Ort „Tweebuffelsmeteenskootmorsdoodgeskietfontein“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Name der Halbinsel „Yucatán“ laut einer lustigen Anekdote?', 'Er bedeutet angeblich „Hier gibt es Gold“', 'Er bedeutet angeblich „Ich verstehe dich nicht“', 'Er bedeutet angeblich „Vorsicht vor Mücken“', 'Er bedeutet angeblich „Schönes Wetter heute“', 'B', 'hard', 'Als spanische Seefahrer nach dem Namen des Landes fragten, sollen die Maya schlicht geantwortet haben „Ich verstehe deine Sprache nicht“ – und die Spanier schrieben es als Ortsnamen auf!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Name der Halbinsel „Yucatán“ laut einer lustigen Anekdote?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriosen Sammlermünzen gibt der Mini-Inselstaat Niue als echtes Geld heraus?', 'Münzen aus echtem Schokoladenkern', 'Dreieckige Münzen mit Musikchip', 'Münzen mit Pokémon und Star Wars', 'Münzen, die im Dunkeln leuchten', 'C', 'hard', 'Der Mini-Inselstaat Niue gibt regelmäßig offizielle, gesetzliche Zahlungsmittel mit Pikachu, Darth Vader und Disney-Figuren heraus!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriosen Sammlermünzen gibt der Mini-Inselstaat Niue als echtes Geld heraus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Komponist hatte die Marotte, jeden Morgen exakt 60 Kaffeebohnen für seine Tasse Kaffee abzuzählen?', 'Wolfgang Amadeus Mozart', 'Johann Sebastian Bach', 'Johannes Brahms', 'Ludwig van Beethoven', 'D', 'hard', 'Beethoven war ein absoluter Kaffee-Perfektionist und zählte penibel genau 60 Bohnen pro Tasse ab – kein Wunder, dass seine 9. Sinfonie so viel Energie hat!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Komponist hatte die Marotte, jeden Morgen exakt 60 Kaffeebohnen für seine Tasse Kaffee abzuzählen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier kann angeblich sogar seinen eigenen Namen pfeifen und Artgenossen gezielt damit rufen?', 'Großer Tümmler', 'Kaiserpinguin', 'Blauwal', 'Graupapagei', 'A', 'hard', 'Große Tümmler (Delfine) entwickeln schon als Jungtiere einen ganz individuellen Erkennungspfiff – quasi ihren eigenen Vornamen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier kann angeblich sogar seinen eigenen Namen pfeifen und Artgenossen gezielt damit rufen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches seltsame Gesetz herrschte im 17. Jahrhundert in England kurzzeitig unter Oliver Cromwell an Weihnachten?', 'Jeder musste einen grünen Hut tragen', 'Weihnachtsfeiern waren offiziell verboten', 'Es durfte nur Fisch gegessen werden', 'Geschenke waren nur für Erwachsene', 'B', 'hard', 'Die strengen Puritaner hielten das fröhliche Weihnachtsfest für zu ausgelassen und verboten 1647 tatsächlich das Feiern – zum Glück nur für wenige Jahre!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches seltsame Gesetz herrschte im 17. Jahrhundert in England kurzzeitig unter Oliver Cromwell an Weihnachten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche verrückte Sportart kombiniert seit 2003 abwechselnd Runden im Boxring mit Blitzpartien am Schachbrett?', 'Kampfschach', 'Ring-Denksport', 'Schachboxen', 'Kopf-Boxen', 'C', 'hard', 'Beim Schachboxen (erfunden nach einem Comic von Enki Bilal, gestartet in Berlin!) gewinnt man entweder durch K. o. oder durch Schachmatt!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche verrückte Sportart kombiniert seit 2003 abwechselnd Runden im Boxring mit Blitzpartien am Schachbrett?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Liter virtuelles Wasser stecken vom Anbau bis zur Tasse in einem Kaffee?', 'Etwa 15 Liter', 'Etwa 40 Liter', 'Etwa 80 Liter', 'Etwa 140 Liter', 'D', 'hard', 'Der sogenannte „virtuelle Wasserverbrauch“ für Anbau, Ernte und Verarbeitung der Kaffeebohnen summiert sich auf rund 140 Liter pro kleiner Tasse!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Liter virtuelles Wasser stecken vom Anbau bis zur Tasse in einem Kaffee?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was erfand ein Zahnarzt 1897 zusammen mit einem Konditor für seine Kundschaft?', 'Die Zuckerwatte-Maschine', 'Den ersten Kaugummi', 'Den Lutscher am Stiel', 'Die Schokoladen-Praline', 'A', 'hard', 'Zahnarzt William Morrison und Konditor John C. Wharton erfanden die elektrische Zuckerwattemaschine – ein ziemlich cleveres Geschäftsmodell für einen Zahnarzt!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was erfand ein Zahnarzt 1897 zusammen mit einem Konditor für seine Kundschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt das japanische Wort „Tsundoku“ bei begeisterten Bücherfreunden?', 'Bücher beim Spazieren zu lesen', 'Bücher kaufen und ungelesen stapeln', 'Bücher strikt nach Farbe zu ordnen', 'Bücher immer von hinten zu lesen', 'B', 'hard', '„Tsundoku“ beschreibt die herrliche Gewohnheit, ständig neue Bücher zu kaufen, die dann stolz auf dem Nachttisch wachsen.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt das japanische Wort „Tsundoku“ bei begeisterten Bücherfreunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier wurde in Norwegen tatsächlich offiziell zum Generalmajor der Königsgarde befördert?', 'Ein weißer Eisbär', 'Ein treuer Elch', 'Ein Königspinguin', 'Ein alter Papagei', 'C', 'hard', 'Sir Nils Olav III., ein Königspinguin im Zoo von Edinburgh, ist offizielles Maskottchen und Ehren-Generalmajor der Norwegischen Königsgarde und inspiziert regelmäßig die Soldaten!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier wurde in Norwegen tatsächlich offiziell zum Generalmajor der Königsgarde befördert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Ereignis löste 1938 in den USA durch ein Radio-Programm angeblich Panik aus?', 'Eine falsche Lotto-Durchsage', 'Ein angebliches Verbot von Kaffee', 'Die Nachricht vom Ende des Sonntags', 'Das Hörspiel Krieg der Welten', 'D', 'hard', 'Orson Welles inszenierte H. G. Wells’ Roman so realistisch als Eilmeldung über landende Marsianer, dass Zuspätkommende dachten, es sei echt!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Ereignis löste 1938 in den USA durch ein Radio-Programm angeblich Panik aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Ein hartnäckiger Internet-Mythos behauptet, Nilpferdmilch sei knallpink – welche Farbe hat sie wirklich?', 'Sie ist ganz normal weiß', 'Sie ist leuchtend pink', 'Sie ist kräftig orange', 'Sie ist blass hellblau', 'A', 'hard', 'Ein beliebter Internet-Mythos behauptet, Nilpferdmilch sei knallpink – in Wahrheit ist sie ganz normal weiß wie bei anderen Säugetieren (nur der Hautschweiß ist rötlich)!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Ein hartnäckiger Internet-Mythos behauptet, Nilpferdmilch sei knallpink – welche Farbe hat sie wirklich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Maler bemalte Schecks im Restaurant, damit Wirte sie nie bei der Bank einlösten?', 'Pablo Picasso', 'Salvador Dalí', 'Andy Warhol', 'Frida Kahlo', 'B', 'hard', 'Salvador Dalí wusste genau: Kein Gastronom würde einen Scheck mit einer echten Originalzeichnung von Dalí bei der Bank einreichen – so aß er angeblich oft umsonst!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Maler bemalte Schecks im Restaurant, damit Wirte sie nie bei der Bank einlösten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches absurde, aber echte Phänomen nennt man in der Wissenschaft den „Brazilschalen-Effekt“ (Paranuss-Effekt)?', 'Nüsse knacken im Winter lauter', 'Kleine Nüsse schwimmen oben auf', 'Die größten Nüsse wandern nach oben', 'Alle Nüsse ordnen sich nach Farbe', 'C', 'hard', 'Wenn man eine Müsli- oder Studentenfutter-Packung schüttelt, rutschen die kleinen Krümel nach unten durch – und die größten Paranüsse landen obenauf!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches absurde, aber echte Phänomen nennt man in der Wissenschaft den „Brazilschalen-Effekt“ (Paranuss-Effekt)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Automarke baute vor ihren ersten Autos jahrzehntelang edle Pfeffermühlen?', 'Renault', 'Citroën', 'Fiat', 'Peugeot', 'D', 'hard', 'Peugeot stellt tatsächlich schon seit 1840 Pfeffermühlen her – und baut sie neben Autos bis heute in Spitzenqualität!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Automarke baute vor ihren ersten Autos jahrzehntelang edle Pfeffermühlen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche bizarre Wette brachte dem britischen Schriftsteller Lord Byron 1805 Ärger an der Universität Cambridge ein?', 'Er hielt einen echten Bären im Wohnheim', 'Er ritt auf einem Kamel in die Mensa', 'Er kam nur im Schlafanzug zur Prüfung', 'Er mietete fünfzig Gänse als Bodyguards', 'A', 'hard', 'Da Hunde im Wohnheim streng verboten waren, studierte Byron die Hausordnung genau – Bären waren nicht erwähnt, also spazierte er mit einem zahmen Bären an der Leine über den Campus!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche bizarre Wette brachte dem britischen Schriftsteller Lord Byron 1805 Ärger an der Universität Cambridge ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür wurde die bunte Kinder-Knetmasse „Play-Doh“ im Jahr 1933 ursprünglich erfunden?', 'Als Schuhcreme gegen Regen', 'Als Reiniger für rußige Tapeten', 'Als Dichtmasse für U-Boote', 'Als künstlicher Schnee im Film', 'B', 'hard', 'Als Wohnungen nicht mehr mit Kohle geheizt wurden, brauchte niemand mehr den Tapetenreiniger – eine Kindergärtnerin entdeckte das weiche Zeug zum Basteln, und Play-Doh war geboren!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür wurde die bunte Kinder-Knetmasse „Play-Doh“ im Jahr 1933 ursprünglich erfunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Missgeschick führte 1945 zufällig zur Erfindung der Mikrowelle?', 'Sein Kaffee kochte plötzlich über', 'Seine Brille lief spiegelblank an', 'Ein Schokoriegel schmolz in seiner Tasche', 'Sein Pausenbrot fing leise an zu rauchen', 'C', 'hard', 'Als Percy Spencer vor einem laufenden Radargerät stand, schmolz der Erdnuss-Schokoriegel in seiner Kitteltasche – kurz darauf testete er Popcorn und ein rohes Ei (das explodierte)!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Missgeschick führte 1945 zufällig zur Erfindung der Mikrowelle?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier zieht beim Schlucken die Augen ein, um das Essen herunterzudrücken?', 'Ein Chamäleon', 'Ein Krokodil', 'Ein Pelikan', 'Ein Frosch', 'D', 'hard', 'Deshalb blinzeln Frösche immer so dramatisch, wenn sie eine Fliege schlucken – ihre Augäpfel schieben den Bissen von oben in den Rachen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier zieht beim Schlucken die Augen ein, um das Essen herunterzudrücken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriose WM findet jedes Jahr im englischen Egremont mit Pferdegeschirr statt?', 'Grimassen-Weltmeisterschaft', 'Laut-Wieher-Meisterschaft', 'Hut-Balancier-Meisterschaft', 'Nasen-Pfeif-Meisterschaft', 'A', 'hard', 'Das „World Gurning Championship“ gibt es schon seit 1267 – besonders zahnlose Senioren haben beim Grimassenschneiden angeblich unschlagbare Vorteile!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriose WM findet jedes Jahr im englischen Egremont mit Pferdegeschirr statt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Fossil von 1974 erhielt seinen Namen, weil im Forscher-Camp gerade ein Beatles-Hit lief?', 'Ein Urzeit-Hai nach ABBA', 'Das Fossil namens Lucy', 'Ein Flugsaurier nach Queen', 'Ein Urzeit-Käfer nach Elvis', 'B', 'hard', 'Als Forscher 1974 das berühmte Vormenschen-Skelett in Äthiopien fanden, lief im Camp gerade der Beatles-Hit „Lucy in the Sky with Diamonds“ in Dauerschleife!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Fossil von 1974 erhielt seinen Namen, weil im Forscher-Camp gerade ein Beatles-Hit lief?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das weltweit skurrilste Merkmal der winzigen „Sealand“-Plattform vor der englischen Küste?', 'Dort gilt offiziell nur Latein als Sprache', 'Sie dreht sich mit den Gezeiten im Kreis', 'Sie erklärt sich selbst zum eigenen Mini-Staat', 'Sie ist das kleinste Kreuzfahrtschiff der Welt', 'C', 'hard', 'Die alte Flak-Plattform in der Nordsee hat eigene Briefmarken, eigene Pässe – und man kann dort online sogar für Spaß einen „Lord“- oder „Lady“-Titel kaufen!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das weltweit skurrilste Merkmal der winzigen „Sealand“-Plattform vor der englischen Küste?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verbindet den Apollo-Mondanzug mit einer bekannten Damenwäsche-Marke der 1960er?', 'Beide nutzten denselben Reißverschluss', 'Beide wurden in Paris geschneidert', 'Beide bestanden aus echter Seide', 'Playtex nähte den Mond-Raumanzug', 'D', 'hard', 'Weil Ingenieure zu steife Metallanzüge bauten, gewann ausgerechnet der BH- und Miederwaren-Hersteller Playtex die NASA-Ausschreibung und nähte Neil Armstrongs Mondanzug!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verbindet den Apollo-Mondanzug mit einer bekannten Damenwäsche-Marke der 1960er?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man lustige Songtext-Verhörer wie „Agathe Bauer“ statt „I’ve Got the Power“?', 'Mondegreen', 'Spoonerismus', 'Malapropismus', 'Anachronismus', 'A', 'hard', 'Aus „I’ve Got the Power“ wird „Agathe Bauer“, aus „The white blessed day“ wird „Der weiße Neger Wumbaba“ – international heißen solche Song-Verhörer „Mondegreens“!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man lustige Songtext-Verhörer wie „Agathe Bauer“ statt „I’ve Got the Power“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie feiern Studenten im schottischen St Andrews jedes Jahr ihren „Raisin Monday“?', 'Sie tauschen einen Tag lang alle Schuhe', 'Eine riesige Schaumschlacht mit Rasierschaum', 'Sie laufen rückwärts durch die ganze Stadt', 'Sie werfen tausende Kissen aus den Fenstern', 'B', 'hard', 'Früher bedankten sich Erstsemester bei ihren älteren Mentoren mit einem Pfund Rosinen – heute endet das Fest traditionell in einer gigantischen Rasierschaum-Schlacht!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie feiern Studenten im schottischen St Andrews jedes Jahr ihren „Raisin Monday“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was trieb ab 1992 nach einem Container-Verlust 28.800-fach durch alle Weltmeere?', 'Tausende rote Plastik-Gießkannen', 'Tausende bunte Strand-Flip-Flops', 'Tausende gelbe Badeenten aus Plastik', 'Tausende aufblasbare Wasserbälle', 'C', 'hard', 'Die „Friendly Floatees“ halfen Ozeanografen sogar ernsthaft dabei, weltweite Meeresströmungen zu erforschen – manche Entchen tauchten nach 15 Jahren in Schottland wieder auf!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was trieb ab 1992 nach einem Container-Verlust 28.800-fach durch alle Weltmeere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Film-Fisch kann im echten Leben tatsächlich sein Geschlecht wechseln?', 'Der Goldfisch', 'Der Schwertfisch', 'Der Kugelfisch', 'Der Clownfisch', 'D', 'hard', 'Bei Clownfischen werden alle als Männchen geboren – stirbt das dominante Weibchen in der Anemone, verwandelt sich das größte Männchen einfach in ein Weibchen! „Findet Nemo“ hätte in echt also ganz anders geendet.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Film-Fisch kann im echten Leben tatsächlich sein Geschlecht wechseln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Millionen Zuschauer sahen 1983 im US-Fernsehen Michael Jacksons allerersten legendären Moonwalk?', 'Rund 47 Millionen Zuschauer', 'Rund 5 Millionen Zuschauer', 'Rund 120 Millionen Zuschauer', 'Rund 12 Millionen Zuschauer', 'A', 'hard', 'Der Moonwalk dauerte bei „Billie Jean“ gerade einmal zwei Sekunden – und veränderte die gesamte Pop- und Tanzgeschichte für immer!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Millionen Zuschauer sahen 1983 im US-Fernsehen Michael Jacksons allerersten legendären Moonwalk?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Instrument erfand Adolphe Sax als verrückte Kreuzung aus Holz- und Blechbläser?', 'Die Klarinette', 'Das Saxofon', 'Die Posaune', 'Das Fagott', 'B', 'hard', 'Adolphe Sax überlebte als Kind angeblich sieben absurde Unfälle (von Fensterstürzen bis zu einer Schießpulver-Explosion), bevor er 1840 das Saxofon erfand!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Instrument erfand Adolphe Sax als verrückte Kreuzung aus Holz- und Blechbläser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lange reift die scharfe Chili-Maische für echten Tabasco-Pfeffer in Eichenfässern?', 'Genau 6 Monate', 'Genau 1 Jahr', 'Genau 3 Jahre', 'Genau 10 Jahre', 'C', 'hard', 'Die rote Chili-Maische für klassischen Tabasco reift wie edler Whisky ganze drei Jahre lang in alten Weißeichenfässern auf Avery Island in Louisiana!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lange reift die scharfe Chili-Maische für echten Tabasco-Pfeffer in Eichenfässern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Physiker lud 2009 erst einen Tag NACH seiner Champagner-Party dazu ein?', 'Richard Feynman', 'Carl Sagan', 'Albert Einstein', 'Stephen Hawking', 'D', 'hard', 'Stephen Hawking wollte testen, ob echte Zeitreisende aus der Zukunft zu seiner Party erscheinen – leider tauchte niemand auf, und er trank den Champagner allein!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Physiker lud 2009 erst einen Tag NACH seiner Champagner-Party dazu ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Land liegt der Hügel mit dem 85 Buchstaben langen Weltrekord-Ortsnamen?', 'Neuseeland', 'Australien', 'Island', 'Schottland', 'A', 'hard', 'Der Māori-Name bezeichnet einen Hügel auf der Nordinsel Neuseelands und erzählt eine ganze Geschichte über einen Häuptling, der dort für seine Liebste Flöte spielte.'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Land liegt der Hügel mit dem 85 Buchstaben langen Weltrekord-Ortsnamen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür stehen der Legende nach die genau 100 Falten in einer klassischen hohen weißen Kochmütze?', 'Als Schutz gegen heiße Fettspritzer', 'Für angeblich 100 Arten, ein Ei zu kochen', 'Um in der Küche größer zu wirken', 'Als verstecktes Fach für Gewürze', 'B', 'hard', 'Der kulinarischen Überlieferung nach steht jede der 100 Falten in der „Toque Blanche“ für eine der hundert Zubereitungsarten, die ein Meisterkoch für Eier beherrscht!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür stehen der Legende nach die genau 100 Falten in einer klassischen hohen weißen Kochmütze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bunte Meerestier hat den schnellsten Schlag im Tierreich und kann sogar Aquarienglas zertrümmern?', 'Die Gottesanbeterin', 'Der Weiße Hai', 'Der Fangschreckenkrebs', 'Der Wanderfalke', 'C', 'hard', 'Der bunte Fangschreckenkrebs schlägt mit seinen Keulen so rasend schnell zu, dass das Wasser um ihn herum kurz kocht und er sogar dickes Aquarienglas zertrümmern kann!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bunte Meerestier hat den schnellsten Schlag im Tierreich und kann sogar Aquarienglas zertrümmern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie groß war die weltgrößte Party-Pizza, die 2023 in Los Angeles gebacken wurde?', 'Etwa 120 Quadratmeter', 'Etwa 400 Quadratmeter', 'Etwa 750 Quadratmeter', 'Über 1.290 Quadratmeter', 'D', 'hard', 'Die Rekordpizza bestand aus rund 68.000 einzelnen Stücken und wurde nach dem Weltrekord komplett an lokale Hilfsorganisationen in Los Angeles gespendet!'
FROM public.topics t WHERE t.name = 'Let’s Party'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie groß war die weltgrößte Party-Pizza, die 2023 in Los Angeles gebacken wurde?'
);

COMMIT;
