-- Neues Spezialthema: Griechische Mythologie (200 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Griechische Mythologie', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher oberste griechische Gott herrscht über den Himmel und schleudert Blitze?', 'Zeus', 'Ares', 'Hades', 'Hermes', 'A', 'easy', 'Zeus ist der Göttervater auf dem Olymp, dessen berühmteste Symbole der Blitzbündel und der Adler sind.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher oberste griechische Gott herrscht über den Himmel und schleudert Blitze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welchem hohen Berg in Griechenland wohnen die zwölf wichtigsten Götter?', 'Parnass', 'Olymp', 'Ida', 'Pelion', 'B', 'easy', 'Der 2.918 Meter hohe Olymp ist der höchste Berg Griechenlands und galt in der Antike als himmlischer Thronsitz der Götter.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welchem hohen Berg in Griechenland wohnen die zwölf wichtigsten Götter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Waffe trägt Meeresgott Poseidon stets als Zeichen seiner Macht?', 'Einen Bogen', 'Ein Schwert', 'Einen Dreizack', 'Einen Hammer', 'C', 'easy', 'Mit seinem Dreizack kann Poseidon gewaltige Stürme auf dem Meer entfesseln und sogar Erdbeben auslösen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Waffe trägt Meeresgott Poseidon stets als Zeichen seiner Macht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gott herrscht in der griechischen Mythologie über die dunkle Unterwelt?', 'Apollon', 'Poseidon', 'Dionysos', 'Hades', 'D', 'easy', 'Hades ist der ältere Bruder von Zeus und Poseidon und herrscht gemeinsam mit Persephone über das Totenreich.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gott herrscht in der griechischen Mythologie über die dunkle Unterwelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin ist die Ehefrau von Zeus und die Hüterin der Ehe und Familie?', 'Hera', 'Demeter', 'Artemis', 'Hestia', 'A', 'easy', 'Hera ist die Götterkönigin des Olymps – ihr heiliges Tier ist der prachtvolle Pfau.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin ist die Ehefrau von Zeus und die Hüterin der Ehe und Familie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche griechische Göttin verkörpert die Liebe und die Schönheit?', 'Artemis', 'Aphrodite', 'Demeter', 'Hestia', 'B', 'easy', 'Der Sage nach entstand Aphrodite aus dem weißen Schaum des Meeres vor der Küste Zyperns.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche griechische Göttin verkörpert die Liebe und die Schönheit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher geflügelte Götterbote überbringt Nachrichten und schützt Reisende und Händler?', 'Apollon', 'Ares', 'Hermes', 'Hephaistos', 'C', 'easy', 'Hermes trägt geflügelte Sandalen und den Heroldsstab mit zwei verschlungenen Schlangen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher geflügelte Götterbote überbringt Nachrichten und schützt Reisende und Händler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher griechische Gott steht für den wilden Krieg und den Kampf?', 'Hermes', 'Dionysos', 'Apollon', 'Ares', 'D', 'easy', 'Während Athene für kluge Kriegsstrategie steht, verkörpert Ares die rohe, ungestüme Kampfeslust.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher griechische Gott steht für den wilden Krieg und den Kampf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gott des Lichts, der Musik und der Weissagung spielt meisterhaft auf der Leier?', 'Apollon', 'Dionysos', 'Poseidon', 'Hephaistos', 'A', 'easy', 'Apollon ist der Zwillingsbruder der Artemis und der Herr über das berühmte Orakel von Delphi.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gott des Lichts, der Musik und der Weissagung spielt meisterhaft auf der Leier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin der Jagd, des Waldes und des Mondes trägt Pfeil und Bogen?', 'Hera', 'Artemis', 'Aphrodite', 'Demeter', 'B', 'easy', 'Artemis ist die Zwillingsschwester von Apollon und zieht am liebsten mit ihren Nymphen und Hirschen durch die Wälder.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin der Jagd, des Waldes und des Mondes trägt Pfeil und Bogen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gott schmiedet tief in Vulkanen die Waffen und Rüstungen der Olympier?', 'Ares', 'Hermes', 'Hephaistos', 'Dionysos', 'C', 'easy', 'Hephaistos ist der meisterhafte Gott des Feuers und der Schmiedekunst und schuf unter anderem den Schild des Achill.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gott schmiedet tief in Vulkanen die Waffen und Rüstungen der Olympier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher fröhliche Gott steht für den Wein, die Feste und das Theater?', 'Apollon', 'Poseidon', 'Hermes', 'Dionysos', 'D', 'easy', 'Zu Ehren von Dionysos feierten die Griechen große Theaterfeste, aus denen Tragödie und Komödie entstanden.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher fröhliche Gott steht für den Wein, die Feste und das Theater?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin wacht über die Fruchtbarkeit der Erde, das Getreide und die Ernte?', 'Demeter', 'Artemis', 'Aphrodite', 'Hestia', 'A', 'easy', 'Wenn Demeter im Winter um ihre Tochter Persephone trauert, ruht die Natur und keine Pflanzen wachsen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin wacht über die Fruchtbarkeit der Erde, das Getreide und die Ernte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, dreiköpfige Hund, der das Tor zur Unterwelt bewacht?', 'Pegasus', 'Zerberus', 'Minotaurus', 'Zyklop', 'B', 'easy', 'Zerberus (griechisch Kerberos) lässt jeden Toten freundlich hinein, verhindert aber, dass jemand die Unterwelt wieder verlässt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, dreiköpfige Hund, der das Tor zur Unterwelt bewacht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches weiße, geflügelte Pferd ist das berühmteste Fabeltier der griechischen Sage?', 'Zentaur', 'Greif', 'Pegasus', 'Phönix', 'C', 'easy', 'Pegasus entsprang dem Blut der besiegten Medusa und trug den Helden Bellerophon durch die Lüfte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches weiße, geflügelte Pferd ist das berühmteste Fabeltier der griechischen Sage?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Ungeheuer hat Schlangen statt Haare und versteinert jeden, der es ansieht?', 'Sphinx', 'Hydra', 'Sirene', 'Medusa', 'D', 'easy', 'Der Held Perseus besiegte Medusa, indem er nicht direkt in ihre Augen sah, sondern nur ihr Spiegelbild in seinem glänzenden Schild betrachtete.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Ungeheuer hat Schlangen statt Haare und versteinert jeden, der es ansieht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher gewaltige Held musste in der Sage zwölf scheinbar unlösbare Aufgaben erfüllen?', 'Herakles', 'Odysseus', 'Achilles', 'Perseus', 'A', 'easy', 'Herakles (bei den Römern Herkules) war ein Sohn des Zeus und berühmt für seine übermenschliche Körperkraft.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher gewaltige Held musste in der Sage zwölf scheinbar unlösbare Aufgaben erfüllen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche riesige Holzfigur nutzten die Griechen als List, um endlich Troja zu erobern?', 'Einen Holzstier', 'Ein Holzpferd', 'Einen Holzadler', 'Einen Holzlöwen', 'B', 'easy', 'Die Trojaner zogen das vermeintliche Opfergeschenk in ihre Stadt – nachts stiegen die versteckten griechischen Krieger aus dem Bauch heraus.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche riesige Holzfigur nutzten die Griechen als List, um endlich Troja zu erobern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher listenreiche König von Ithaka irrte zehn Jahre lang über das Meer nach Hause?', 'Achilles', 'Herakles', 'Odysseus', 'Theseus', 'C', 'easy', 'Odysseus’ abenteuerliche Heimreise nach dem Trojanischen Krieg gab allen langen Irrfahrten den Namen „Odyssee“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher listenreiche König von Ithaka irrte zehn Jahre lang über das Meer nach Hause?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher junge Flieger kam mit seinen Wachsflügeln der Sonne zu nahe und stürzte ins Meer?', 'Orpheus', 'Perseus', 'Jason', 'Ikarus', 'D', 'easy', 'Sein Vater Dädalus hatte die Flügel aus Federn und Wachs gebaut und ihn gewarnt, weder zu tief noch zu hoch zu fliegen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher junge Flieger kam mit seinen Wachsflügeln der Sonne zu nahe und stürzte ins Meer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'An welcher einzigen Körperstelle war der sonst unverwundbare Held Achilles verletzlich?', 'An der Ferse', 'Am Herzen', 'An der Schulter', 'Am Nacken', 'A', 'easy', 'Als seine Mutter Thetis ihn als Baby in den Fluss Styx tauchte, hielt sie ihn an der Ferse fest – daher stammt der Begriff „Achillesferse“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'An welcher einzigen Körperstelle war der sonst unverwundbare Held Achilles verletzlich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wesen mit Stierkopf und Menschenkörper hauste im großen Labyrinth auf Kreta?', 'Zentaur', 'Minotaurus', 'Zyklop', 'Satyr', 'B', 'easy', 'Der Held Theseus besiegte den Minotaurus und fand dank des Wollfadens von Ariadne wieder aus dem Labyrinth heraus.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wesen mit Stierkopf und Menschenkörper hauste im großen Labyrinth auf Kreta?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was blieb ganz am Boden zurück, als Pandora neugierig ihre verbotene Büchse öffnete?', 'Die Liebe', 'Die Weisheit', 'Die Hoffnung', 'Die Freiheit', 'C', 'easy', 'Alle Plagen, Krankheiten und Sorgen entwichen in die Welt, doch Pandora schlug den Deckel rechtzeitig zu, sodass die Hoffnung blieb.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was blieb ganz am Boden zurück, als Pandora neugierig ihre verbotene Büchse öffnete?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Riese besitzt genau ein einziges riesiges Auge mitten auf der Stirn?', 'Titan', 'Gigant', 'Zentaur', 'Zyklop', 'D', 'easy', 'Der berühmteste Zyklop ist Polyphem, den Odysseus in einer Höhle mit einem spitzen Holzpfahl überlistete.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Riese besitzt genau ein einziges riesiges Auge mitten auf der Stirn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Titan stahl den Göttern das Feuer und brachte es den frierenden Menschen?', 'Prometheus', 'Atlas', 'Kronos', 'Hyperion', 'A', 'easy', 'Zur Strafe ließ Zeus Prometheus an einen Felsen im Kaukasus ketten, bis Herakles ihn später befreite.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Titan stahl den Göttern das Feuer und brachte es den frierenden Menschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher sagenhafte König verwandelte durch einen unbedachten Wunsch alles, was er berührte, in Gold?', 'König Minos', 'König Midas', 'König Priamos', 'König Ödipus', 'B', 'easy', 'Als selbst sein Essen und Trinken zu hartem Gold erstarrten, flehte König Midas den Gott Dionysos an, den Wunsch wieder aufzuheben.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher sagenhafte König verwandelte durch einen unbedachten Wunsch alles, was er berührte, in Gold?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Titan muss zur Strafe für immer das schwere Himmelsgewölbe auf seinen Schultern tragen?', 'Kronos', 'Prometheus', 'Atlas', 'Okeanos', 'C', 'easy', 'Nach ihm sind heute das afrikanische Atlasgebirge und jedes große Kartenbuch (Atlas) benannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Titan muss zur Strafe für immer das schwere Himmelsgewölbe auf seinen Schultern tragen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die Mischwesen mit dem Oberkörper eines Menschen und dem Körper eines Pferdes?', 'Satyre', 'Sirenen', 'Harpyien', 'Zentauren', 'D', 'easy', 'Die meisten Zentauren galten als wild und ungestüm – eine berühmte Ausnahme war der weise Lehrer Chiron.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die Mischwesen mit dem Oberkörper eines Menschen und dem Körper eines Pferdes?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche gefährlichen Wesen lockten Seeleute mit betörendem Gesang an tödliche Felsen?', 'Sirenen', 'Nymphen', 'Musen', 'Grazien', 'A', 'easy', 'Odysseus verstopfte seiner Mannschaft die Ohren mit Wachs und ließ sich selbst an den Mast binden, um den Gesang sicher zu hören.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche gefährlichen Wesen lockten Seeleute mit betörendem Gesang an tödliche Felsen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Speise der Götter, die den Olympiern ewige Jugend und Unsterblichkeit verleiht?', 'Manna', 'Ambrosia', 'Elixier', 'Balsam', 'B', 'easy', 'Zusammen mit dem göttlichen Getränk Nektar machte Ambrosia die olympischen Götter unsterblich.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Speise der Götter, die den Olympiern ewige Jugend und Unsterblichkeit verleiht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine, geflügelte Liebesgott schießt mit Pfeil und Bogen, um Menschen zu verlieben?', 'Pan', 'Hermes', 'Eros', 'Morpheus', 'C', 'easy', 'Eros ist der Sohn der Aphrodite – bei den Römern ist er unter dem Namen Amor oder Cupido bekannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine, geflügelte Liebesgott schießt mit Pfeil und Bogen, um Menschen zu verlieben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte blinde Dichter schuf die großen Epen „Ilias“ und „Odyssee“?', 'Hesiod', 'Sophokles', 'Euripides', 'Homer', 'D', 'easy', 'Homers gewaltige Versepen aus dem 8. Jahrhundert v. Chr. gelten als die ältesten erhaltenen Werke der europäischen Literatur.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte blinde Dichter schuf die großen Epen „Ilias“ und „Odyssee“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche griechische Siegesgöttin gab einer weltberühmten Sportmarke ihren Namen?', 'Nike', 'Iris', 'Hebe', 'Tyche', 'A', 'easy', 'Die geflügelte Siegesgöttin Nike schmückte bereits in der Antike Siegerkränze und Tempel – und steht heute auch auf Olympiamedaillen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche griechische Siegesgöttin gab einer weltberühmten Sportmarke ihren Namen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der düstere Fährmann, der die Seelen der Verstorbenen über den Fluss der Unterwelt rudert?', 'Thanatos', 'Charon', 'Minos', 'Pluton', 'B', 'easy', 'Als Fährlohn für Charon legten die alten Griechen ihren Verstorbenen traditionell eine kleine Münze (Obolus) unter die Zunge.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der düstere Fährmann, der die Seelen der Verstorbenen über den Fluss der Unterwelt rudert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Fluss bildet in der griechischen Mythologie die Grenze zur Unterwelt?', 'Nil', 'Euphrat', 'Styx', 'Jordan', 'C', 'easy', 'Selbst die mächtigen olympischen Götter schworen ihre heiligsten und unbrechbarsten Eide beim Wasser des Styx.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Fluss bildet in der griechischen Mythologie die Grenze zur Unterwelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die riesige, mehrköpfige Wasserschlange, der für jeden abgeschlagenen Kopf zwei neue nachwachsen?', 'Chimära', 'Medusa', 'Skylla', 'Hydra', 'D', 'easy', 'Herakles besiegte die Lernäische Hydra nur mit Hilfe seines Neffen Iolaos, der jeden abgeschlagenen Hals sofort mit einer Fackel ausbrannte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die riesige, mehrköpfige Wasserschlange, der für jeden abgeschlagenen Kopf zwei neue nachwachsen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher begnadete Sänger stieg in die Unterwelt hinab, um seine geliebte Eurydike zurückzuholen?', 'Orpheus', 'Perseus', 'Theseus', 'Jason', 'A', 'easy', 'Orpheus verzauberte sogar Hades mit seiner Leier, drehte sich aber kurz vor dem Ausgang zu früh nach Eurydike um und verlor sie für immer.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher begnadete Sänger stieg in die Unterwelt hinab, um seine geliebte Eurydike zurückzuholen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das geflügelte Mischwesen mit Löwenkörper und Menschenkopf, das Reisenden Rätsel stellte?', 'Harpyie', 'Sphinx', 'Gorgone', 'Chimära', 'B', 'easy', 'Erst Ödipus löste das berühmte Rätsel der Sphinx von Theben über das Wesen, das morgens auf vier, mittags auf zwei und abends auf drei Beinen geht: der Mensch.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das geflügelte Mischwesen mit Löwenkörper und Menschenkopf, das Reisenden Rätsel stellte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das tapfere Kriegervolk aus Frauen, das in der griechischen Sage am Schwarzen Meer lebte?', 'Nymphen', 'Sirenen', 'Amazonen', 'Mänaden', 'C', 'easy', 'Die Amazonen galten als hervorragende Reiterinnen und Bogenschützinnen – eine von Herakles’ Aufgaben war der Gürtel ihrer Königin Hippolyte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das tapfere Kriegervolk aus Frauen, das in der griechischen Sage am Schwarzen Meer lebte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher ewige Sünder muss in der Unterwelt unaufhörlich einen schweren Felsblock einen Berg hinaufrollen?', 'Tantalos', 'Ixion', 'Midas', 'Sisyphos', 'D', 'easy', 'Kurz vor dem Gipfel rollt der Stein immer wieder hinunter – daher nennt man endlose, vergebliche Mühe bis heute „Sisyphusarbeit“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher ewige Sünder muss in der Unterwelt unaufhörlich einen schweren Felsblock einen Berg hinaufrollen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher griechische Held erschlug das Schlangenmonster Medusa mithilfe eines Spiegelschilds?', 'Perseus', 'Theseus', 'Achilles', 'Hektor', 'A', 'easy', 'Perseus erhielt für seine gefährliche Mission unter anderem geflügelte Sandalen von Hermes und den blanken Schild der Athene.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher griechische Held erschlug das Schlangenmonster Medusa mithilfe eines Spiegelschilds?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher tapfere trojanische Prinz war der größte Verteidiger Trojas und fiel im Zweikampf gegen Achilles?', 'Paris', 'Hektor', 'Aeneas', 'Priamos', 'B', 'easy', 'Hektor war der älteste Sohn von König Priamos und gilt in der Ilias als edler, pflichtbewusster Beschützer seiner Heimatstadt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher tapfere trojanische Prinz war der größte Verteidiger Trojas und fiel im Zweikampf gegen Achilles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche wunderschöne Frau löste durch ihre Entführung nach Troja den zehnjährigen Trojanischen Krieg aus?', 'Penelope', 'Ariadne', 'Helena', 'Medea', 'C', 'easy', 'Prinz Paris entführte Helena aus Sparta, woraufhin ihr Ehemann Menelaos und sein Bruder Agamemnon mit tausend Schiffen gegen Troja zogen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche wunderschöne Frau löste durch ihre Entführung nach Troja den zehnjährigen Trojanischen Krieg aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kluge athenische Held besiegte den Minotaurus im Labyrinth auf der Insel Kreta?', 'Perseus', 'Jason', 'Orpheus', 'Theseus', 'D', 'easy', 'Theseus meldete sich freiwillig als Tribut für Kreta, um seine Heimatstadt Athen von den grausamen Menschenopfern zu befreien.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kluge athenische Held besiegte den Minotaurus im Labyrinth auf der Insel Kreta?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher unsterbliche Feuervogel verbrennt am Ende seines Lebens und steigt verjüngt aus der Asche auf?', 'Phönix', 'Greif', 'Pegasus', 'Harpyie', 'A', 'easy', 'Der Phönix galt bereits in der Antike als mächtiges Symbol für Neubeginn, Hoffnung und Unsterblichkeit.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher unsterbliche Feuervogel verbrennt am Ende seines Lebens und steigt verjüngt aus der Asche auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche neun Schwestern sind in der griechischen Mythologie die Schutzgöttinnen der Künste und Wissenschaften?', 'Die Grazien', 'Die Musen', 'Die Horen', 'Die Nymphen', 'B', 'easy', 'Von den Musen stammt auch unser Wort „Musik“ sowie der Ausdruck, von einer Muse geküsst zu werden.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche neun Schwestern sind in der griechischen Mythologie die Schutzgöttinnen der Künste und Wissenschaften?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher hirtenfreundliche Gott mit Ziegenbeinen und Hörnern spielt auf einer Flöte aus Schilfrohren?', 'Eros', 'Ares', 'Pan', 'Hermes', 'C', 'easy', 'Nach dem Gott Pan sind sowohl die Panflöte als auch das Wort „Panik“ benannt, da sein plötzlicher Schrei im Wald großen Schrecken auslöste.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher hirtenfreundliche Gott mit Ziegenbeinen und Hörnern spielt auf einer Flöte aus Schilfrohren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche sanfte Göttin hütet auf dem Olymp das heilige Herdfeuer und den Frieden im Haus?', 'Demeter', 'Artemis', 'Hera', 'Hestia', 'D', 'easy', 'Hestia war die älteste Schwester von Zeus und zog sich in vielen Mythen friedlich von jedem Götterstreit zurück.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche sanfte Göttin hütet auf dem Olymp das heilige Herdfeuer und den Frieden im Haus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welchem Körperteil von Zeus entsprang die Göttin Athene der Sage nach in voller Rüstung?', 'Aus dem Kopf', 'Aus der Hand', 'Aus dem Herzen', 'Aus dem Bein', 'A', 'easy', 'Als Zeus rasende Kopfschmerzen hatte, spaltete Hephaistos ihm den Schädel – und Athene sprang mit lautem Kriegsruf und Speer heraus.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welchem Körperteil von Zeus entsprang die Göttin Athene der Sage nach in voller Rüstung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das weltberühmte Heiligtum von Apollon, in dem die Priesterin Pythia die Zukunft weissagte?', 'Orakel von Sparta', 'Orakel von Delphi', 'Orakel von Athen', 'Orakel von Theben', 'B', 'easy', 'Das Orakel von Delphi am Hang des Parnass galt den alten Griechen sogar als der „Nabel der Welt“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das weltberühmte Heiligtum von Apollon, in dem die Priesterin Pythia die Zukunft weissagte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Geschenk brachte Athene den Athenern im Wettstreit gegen Poseidon?', 'Eine Goldquelle', 'Einen Weinberg', 'Einen Olivenbaum', 'Ein weißes Pferd', 'C', 'easy', 'Poseidon ließ eine Salzwasserquelle entspringen, doch der nützliche Olivenbaum von Athene überzeugte die Bürger – sie benannten ihre Stadt nach ihr.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Geschenk brachte Athene den Athenern im Wettstreit gegen Poseidon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berühmte Sonnengott, der jeden Tag mit seinem goldenen Sonnenwagen über den Himmel fährt?', 'Eos', 'Boreas', 'Zephyr', 'Helios', 'D', 'easy', 'Der riesige Koloss von Rhodos – eines der sieben Weltwunder der Antike – war eine Bronzestatue des Sonnengottes Helios.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berühmte Sonnengott, der jeden Tag mit seinem goldenen Sonnenwagen über den Himmel fährt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher eitle Jüngling verliebte sich in sein eigenes Spiegelbild im Wasser?', 'Narziss', 'Adonis', 'Endymion', 'Hyakinthos', 'A', 'easy', 'Von Narziss stammen sowohl der Name der Frühlingsblume Narzisse als auch der Begriff „Narzissmus“ für übertriebene Selbstverliebtheit.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher eitle Jüngling verliebte sich in sein eigenes Spiegelbild im Wasser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Nymphe wurde von Hera dazu verflucht, immer nur die letzten Worte anderer Menschen zu wiederholen?', 'Daphne', 'Echo', 'Kalypso', 'Thetis', 'B', 'easy', 'Weil Echo die eifersüchtige Hera durch langes Plaudern ablenkte, verlor sie ihre eigene Stimme und lebt als Widerhall in den Bergen fort.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Nymphe wurde von Hera dazu verflucht, immer nur die letzten Worte anderer Menschen zu wiederholen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Held segelte mit der „Argo“ auf der Suche nach dem Goldenen Vlies?', 'Perseus', 'Theseus', 'Jason', 'Orpheus', 'C', 'easy', 'Jason versammelte die berühmtesten Helden Griechenlands – die Argonauten – an Bord seines schnellen Schiffes.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Held segelte mit der „Argo“ auf der Suche nach dem Goldenen Vlies?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die kluge, treue Ehefrau von Odysseus, die zwanzig Jahre lang auf seine Rückkehr wartete?', 'Helena', 'Ariadne', 'Kassandra', 'Penelope', 'D', 'easy', 'Um aufdringliche Freier hinzuhalten, webte Penelope tagsüber an einem Gewand und trennte es heimlich in jeder Nacht wieder auf.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die kluge, treue Ehefrau von Odysseus, die zwanzig Jahre lang auf seine Rückkehr wartete?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Geschenk erhielt Theseus von Prinzessin Ariadne, um sicher aus dem Labyrinth zurückzufinden?', 'Ein Wollknäuel', 'Einen Kompass', 'Eine Fackel', 'Eine Landkarte', 'A', 'easy', 'Theseus band das Ende des Fadens am Eingang fest und rollte ihn beim Gehen ab – daher stammt der Ausdruck „Ariadnefaden“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Geschenk erhielt Theseus von Prinzessin Ariadne, um sicher aus dem Labyrinth zurückzufinden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches antike Großreich bzw. welche alte Göttergeneration herrschte noch vor Zeus und den Olympiern?', 'Die Giganten', 'Die Titanen', 'Die Zyklopen', 'Die Zentauren', 'B', 'easy', 'In einem zehn Jahre dauernden Kampf (der Titanomachie) stürzten Zeus und seine Geschwister die Titanen unter Kronos.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches antike Großreich bzw. welche alte Göttergeneration herrschte noch vor Zeus und den Olympiern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Mutter Erde, die in der griechischen Mythologie ganz am Anfang aus dem Chaos entstand?', 'Rhea', 'Themis', 'Gaia', 'Nyx', 'C', 'easy', 'Gaia gilt als Urmutter aller Götter, Titanen und Lebewesen – von ihrem Namen leiten sich Wörter wie Geografie und Geologie ab.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Mutter Erde, die in der griechischen Mythologie ganz am Anfang aus dem Chaos entstand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Tochter der Demeter wurde von Hades in die Unterwelt entführt und dort zur Königin?', 'Hebe', 'Ariadne', 'Andromeda', 'Persephone', 'D', 'easy', 'Da Persephone in der Unterwelt einige Granatapfelkerne aß, muss sie jedes Jahr einen Teil des Jahres bei Hades verbringen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Tochter der Demeter wurde von Hades in die Unterwelt entführt und dort zur Königin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche rote Frucht band Persephone für immer an die Unterwelt des Hades?', 'Der Granatapfel', 'Die Feige', 'Die Traube', 'Die Kirsche', 'A', 'easy', 'Nach den Gesetzen der Unterwelt kann niemand das Totenreich völlig verlassen, der dort auch nur einen einzigen Bissen gegessen hat.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche rote Frucht band Persephone für immer an die Unterwelt des Hades?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der göttliche Trank der Olympier, der zusammen mit Ambrosia Unsterblichkeit schenkt?', 'Met', 'Nektar', 'Wein', 'Tau', 'B', 'easy', 'Heute nennen wir auch den süßen Blütensaft, den Bienen und Schmetterlinge trinken, nach dem Göttergetränk Nektar.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der göttliche Trank der Olympier, der zusammen mit Ambrosia Unsterblichkeit schenkt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier ist das heilige Symboltier der Weisheitsgöttin Athene?', 'Der Adler', 'Der Pfau', 'Die Eule', 'Die Taube', 'C', 'easy', 'Der Steinkauz (Eule der Athene) prangte schon auf den antiken Münzen Athens und ziert heute noch die griechische 1-Euro-Münze.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier ist das heilige Symboltier der Weisheitsgöttin Athene?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher trojanische Prinz entschied den Schönheitsstreit der drei Göttinnen?', 'Hektor', 'Priamos', 'Aeneas', 'Paris', 'D', 'easy', 'Paris gab den goldenen Apfel der Aphrodite, weil sie ihm die schönste Frau der Welt versprach – die verheiratete Helena.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher trojanische Prinz entschied den Schönheitsstreit der drei Göttinnen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gegenstand mit der Aufschrift „Für die Schönste“ löste das Urteil des Paris aus?', 'Ein goldener Apfel', 'Eine goldene Birne', 'Eine goldene Traube', 'Eine goldene Feige', 'A', 'easy', 'Die nicht zur Hochzeit eingeladene Göttin Eris warf den Apfel mit der Aufschrift „Für die Schönste“ mitten in die Götterrunde.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gegenstand mit der Aufschrift „Für die Schönste“ löste das Urteil des Paris aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Erfinder baute das große Labyrinth auf Kreta und die Flügel für seinen Sohn Ikarus?', 'Minos', 'Dädalus', 'Orpheus', 'Kadmos', 'B', 'easy', 'Dädalus galt als genialster Baumeister und Handwerker der gesamten griechischen Mythologie.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Erfinder baute das große Labyrinth auf Kreta und die Flügel für seinen Sohn Ikarus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der griechische Gott des Schlafes und Zwillingsbruder des Todes?', 'Thanatos', 'Morpheus', 'Hypnos', 'Phobos', 'C', 'easy', 'Hypnos ist der Zwillingsbruder des Todesgottes Thanatos und wohnt in einer stillen Höhle ohne Sonnenlicht.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der griechische Gott des Schlafes und Zwillingsbruder des Todes?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der griechische Gott der Träume, ein Sohn des Schlafgottes Hypnos?', 'Eros', 'Pan', 'Helios', 'Morpheus', 'D', 'easy', 'Morpheus kann im Traum jede beliebige Menschengestalt annehmen – von ihm stammt auch der Ausdruck „in Morpheus’ Armen liegen“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der griechische Gott der Träume, ein Sohn des Schlafgottes Hypnos?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kluge Arzt-Gott trägt einen Stab mit einer einzelnen Schlange, das heutige Symbol der Medizin?', 'Asklepios', 'Apollon', 'Chiron', 'Hermes', 'A', 'easy', 'Der Äskulapstab mit der Schlange ist heute das weltweite Zeichen für Ärzte und Apotheken.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kluge Arzt-Gott trägt einen Stab mit einer einzelnen Schlange, das heutige Symbol der Medizin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin der Morgenröte öffnet jeden Morgen mit „rosigen Fingern“ die Tore für den Sonnenwagen?', 'Selene', 'Eos', 'Iris', 'Nyx', 'B', 'easy', 'Eos ist die Schwester des Sonnengottes Helios und der Mondgöttin Selene.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin der Morgenröte öffnet jeden Morgen mit „rosigen Fingern“ die Tore für den Sonnenwagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche geflügelte Göttin verkörpert den Regenbogen und dient Hera als schnelle Botin?', 'Nike', 'Hebe', 'Iris', 'Tyche', 'C', 'easy', 'Nach der bunten Regenbogengöttin Iris sind sowohl die Schwertlilie als auch die farbige Regenbogenhaut im Auge benannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche geflügelte Göttin verkörpert den Regenbogen und dient Hera als schnelle Botin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine, runde Inselreich im Ionischen Meer, über das Odysseus als König herrschte?', 'Kreta', 'Rhodos', 'Delos', 'Ithaka', 'D', 'easy', 'Trotz aller Verlockungen und sogar dem Angebot der Unsterblichkeit sehnte sich Odysseus zehn Jahre lang nur nach seinem felsigen Ithaka.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine, runde Inselreich im Ionischen Meer, über das Odysseus als König herrschte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches gefährliche Tier musste Herakles als allererste seiner zwölf Aufgaben besiegen?', 'Den Nemeischen Löwen', 'Den Kretischen Stier', 'Den Erymanthischen Eber', 'Den Höllenhund Kerberos', 'A', 'easy', 'Das Fell des Nemeischen Löwen war für Schwerter und Pfeile undurchdringlich – Herakles erwürgte ihn mit bloßen Händen und trug fortan sein Fell als Rüstung.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches gefährliche Tier musste Herakles als allererste seiner zwölf Aufgaben besiegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche an einen Felsen gekettete Prinzessin rettete Perseus vor einem Seeungeheuer?', 'Ariadne', 'Andromeda', 'Kassandra', 'Penelope', 'B', 'easy', 'Perseus hielt dem Seeungeheuer Ketos einfach das abgeschlagene Haupt der Medusa entgegen und verwandelte es sofort in Stein.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche an einen Felsen gekettete Prinzessin rettete Perseus vor einem Seeungeheuer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Göttin der Nacht, vor deren dunkler Macht selbst der Göttervater Zeus Respekt hatte?', 'Gaia', 'Eos', 'Nyx', 'Rhea', 'C', 'easy', 'Nyx gehört zu den ältesten Urgöttern der Welt und ist unter anderem die Mutter von Schlaf, Tod und Schicksal.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Göttin der Nacht, vor deren dunkler Macht selbst der Göttervater Zeus Respekt hatte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die fröhlichen, musikliebenden Waldgeister mit Ziegenbeinen im Gefolge des Dionysos?', 'Zentauren', 'Zyklopen', 'Titanen', 'Satyre', 'D', 'easy', 'Satyre liebten Musik, Tanz und Wein und wurden meist mit spitzen Ohren, kleinen Hörnern und Pferde- oder Ziegenschwänzen dargestellt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die fröhlichen, musikliebenden Waldgeister mit Ziegenbeinen im Gefolge des Dionysos?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin lenkte in der Antike als Verkörperung des Zufalls das Schicksal und das Glück?', 'Tyche', 'Hera', 'Hestia', 'Artemis', 'A', 'easy', 'Die Griechen stellten Tyche (bei den Römern Fortuna) oft mit einem Füllhorn und einem Steuerruder dar.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin lenkte in der Antike als Verkörperung des Zufalls das Schicksal und das Glück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der tiefste Abgrund unter dem Hades, in dem die Titanen sitzen?', 'Elysium', 'Tartaros', 'Olymp', 'Arkadien', 'B', 'easy', 'Laut Hesiod liegt der Tartaros so weit unter der Erde, wie der Himmel über der Erde ist – ein herabfallender Amboss würde neun Tage fallen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der tiefste Abgrund unter dem Hades, in dem die Titanen sitzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das paradiesische Totenreich für besonders edle Helden und Götterlieblinge?', 'Tartaros', 'Hades', 'Elysium', 'Orkus', 'C', 'easy', 'Auf den glückseligen Gefilden des Elysiums herrscht ewiger Frühling ohne Mühe, Leid und Kälte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das paradiesische Totenreich für besonders edle Helden und Götterlieblinge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Titan verschlang seine eigenen Kinder, um nicht gestürzt zu werden?', 'Uranos', 'Atlas', 'Prometheus', 'Kronos', 'D', 'easy', 'Nur das jüngste Kind Zeus wurde von seiner Mutter Rhea gerettet, indem sie Kronos statt des Babys einen in Windeln gewickelten Stein gab.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Titan verschlang seine eigenen Kinder, um nicht gestürzt zu werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Unter welchem falschen Namen stellte sich Odysseus dem einäugigen Zyklopen Polyphem vor?', 'Niemand', 'Fremder', 'Wanderer', 'Schatten', 'A', 'medium', 'Als der geblendete Polyphem um Hilfe rief „Niemand tut mir weh!“, dachten die anderen Zyklopen, er sei verwirrt, und ließen ihn allein.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Unter welchem falschen Namen stellte sich Odysseus dem einäugigen Zyklopen Polyphem vor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welche Tiere verwandelte die Zauberin Kirke die Gefährten des Odysseus nach einem üppigen Festmahl?', 'In Wölfe', 'In Schweine', 'In Esel', 'In Raben', 'B', 'medium', 'Dank eines magischen Schutz-Krauts (Moly) von Hermes widerstand Odysseus Kirkes Zauber und zwang sie, seine Männer zurückzuverwandeln.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welche Tiere verwandelte die Zauberin Kirke die Gefährten des Odysseus nach einem üppigen Festmahl?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Nymphe, die Odysseus sieben Jahre lang auf ihrer einsamen Insel Ogygia festhielt?', 'Kirke', 'Nausikaa', 'Kalypso', 'Thetis', 'C', 'medium', 'Kalypso versprach Odysseus ewige Jugend und Unsterblichkeit, doch erst auf Befehl von Zeus ließ sie ihn ein Floß für die Heimfahrt bauen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Nymphe, die Odysseus sieben Jahre lang auf ihrer einsamen Insel Ogygia festhielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Seeungeheuer lauerten in einer engen Meerenge auf Odysseus’ Schiff?', 'Medusa und Hydra', 'Ketos und Typhon', 'Sirenen und Harpyien', 'Skylla und Charybdis', 'D', 'medium', 'Skylla war ein sechsköpfiges Felsmonster, Charybdis ein tödlicher Meeresstrudel – daher stammt die Redensart „zwischen Skylla und Charybdis“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Seeungeheuer lauerten in einer engen Meerenge auf Odysseus’ Schiff?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie reinigte Herakles an nur einem Tag die riesigen Ställe des Königs Augias?', 'Er leitete zwei Flüsse durch die Ställe', 'Er rief tausend Nymphen zur Hilfe', 'Er verbrannte den gesamten Stall', 'Er schaufelte ohne jede Pause', 'A', 'medium', 'Herakles bewies dabei nicht nur Kraft, sondern auch Köpfchen – er durchbrach die Mauern und leitete die Flüsse Alpheios und Peneios um.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie reinigte Herakles an nur einem Tag die riesigen Ställe des Königs Augias?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher trojanischen Seherin glaubte wegen Apollons Fluch kein einziger Mensch?', 'Andromache', 'Kassandra', 'Hekabe', 'Briseis', 'B', 'medium', 'Kassandra warnte vergeblich vor dem Trojanischen Pferd – heute nennt man ungehörte Mahnerinnen und Mahner „Kassandrarufe“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher trojanischen Seherin glaubte wegen Apollons Fluch kein einziger Mensch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die drei Schicksalsgöttinnen, die den Lebensfaden jedes Menschen spinnen, abmessen und abschneiden?', 'Die Erinyen', 'Die Grazien', 'Die Moiren', 'Die Horen', 'C', 'medium', 'Klotho spinnt den Faden, Lachesis teilt das Lebenslos zu und Atropos durchtrennt ihn unerbittlich mit ihrer Schere.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die drei Schicksalsgöttinnen, die den Lebensfaden jedes Menschen spinnen, abmessen und abschneiden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche ewige Strafe erleidet Tantalos in der Unterwelt, von dem das Wort „Tantalusqualen“ stammt?', 'Ein Adler frisst jeden Tag seine Leber', 'Er rollt ewig einen Felsen bergauf', 'Er muss ein löchriges Fass füllen', 'Wasser und Früchte weichen vor ihm zurück', 'D', 'medium', 'Tantalos steht bis zum Kinn im Wasser unter prallen Obstzweigen – doch immer, wenn er trinken oder essen will, weichen Wasser und Zweige zurück.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche ewige Strafe erleidet Tantalos in der Unterwelt, von dem das Wort „Tantalusqualen“ stammt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welches kleine Tier verwandelte die beleidigte Göttin Athene die überhebliche Weberin Arachne?', 'In eine Spinne', 'In eine Motte', 'In eine Ameise', 'In eine Raupe', 'A', 'medium', 'Arachne forderte Athene zum Webwettstreit heraus – von ihrem Namen stammt die zoologische Bezeichnung „Arachniden“ für Spinnentiere.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welches kleine Tier verwandelte die beleidigte Göttin Athene die überhebliche Weberin Arachne?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchen Baum verwandelte sich die Nymphe Daphne, um vor dem verliebten Gott Apollon zu fliehen?', 'In eine Zypresse', 'In einen Lorbeerbaum', 'In einen Olivenbaum', 'In eine Eiche', 'B', 'medium', 'Aus Trauer und Liebe machte Apollon den Lorbeer zu seinem heiligen Baum – seither krönte der Lorbeerkranz Sieger und Dichter.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchen Baum verwandelte sich die Nymphe Daphne, um vor dem verliebten Gott Apollon zu fliehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zauberin aus Kolchis half Jason beim Raub des Goldenen Vlieses?', 'Ariadne', 'Helena', 'Medea', 'Elektra', 'C', 'medium', 'Medea schläferte den schlaflosen Drachen am Goldenen Vlies ein und wurde durch die Tragödie des Euripides weltberühmt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zauberin aus Kolchis half Jason beim Raub des Goldenen Vlieses?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Bildhauer verliebte sich in seine eigene Statue, die Aphrodite belebte?', 'Dädalus', 'Phidias', 'Orpheus', 'Pygmalion', 'D', 'medium', 'Der Pygmalion-Mythos inspirierte später unter anderem das Musical „My Fair Lady“ und den psychologischen Pygmalion-Effekt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Bildhauer verliebte sich in seine eigene Statue, die Aphrodite belebte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Fluss der Unterwelt lässt die Seelen ihr früheres Leben vergessen?', 'Lethe', 'Styx', 'Acheron', 'Kokytos', 'A', 'medium', 'Vom griechischen Wort „Lethe“ (Vergessen) leitet sich übrigens auch unser Wort „Lethargie“ ab.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Fluss der Unterwelt lässt die Seelen ihr früheres Leben vergessen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der engste Freund von Achilles, dessen Tod durch Hektor den großen Zorn des Achilles neu entfachte?', 'Ajax', 'Patroklos', 'Diomedes', 'Menelaos', 'B', 'medium', 'Patroklos zog in Achilles’ eigener Rüstung in die Schlacht vor Troja, um die Griechen zu ermutigen, und fiel im Kampf gegen Hektor.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der engste Freund von Achilles, dessen Tod durch Hektor den großen Zorn des Achilles neu entfachte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Tiergestalt entführte Zeus die phönizische Königstochter Europa über das Meer nach Kreta?', 'Als weißer Schwan', 'Als goldener Adler', 'Als weißer Stier', 'Als schwarzer Hengst', 'C', 'medium', 'Der sanfte weiße Stier lockte Europa auf seinen Rücken und schwamm mit ihr nach Kreta – ihr Name lebt bis heute in unserem Kontinent fort.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Tiergestalt entführte Zeus die phönizische Königstochter Europa über das Meer nach Kreta?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher mächtige König von Mykene führte als Oberbefehlshaber das gesamte griechische Heer gegen Troja an?', 'Menelaos', 'Nestor', 'Odysseus', 'Agamemnon', 'D', 'medium', 'Agamemnon war der ältere Bruder des Menelaos und wurde nach seiner Rückkehr aus Troja von seiner eigenen Frau Klytaimnestra ermordet.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher mächtige König von Mykene führte als Oberbefehlshaber das gesamte griechische Heer gegen Troja an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Tragödie von Sophokles handelt von einer Schwester, die ihren Bruder begräbt?', 'Antigone', 'Elektra', 'Medea', 'Iphigenie', 'A', 'medium', 'Antigone stellt das ungeschriebene Gesetz der Menschlichkeit und Familie über das strenge Staatsverbot ihres Onkels Kreon.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Tragödie von Sophokles handelt von einer Schwester, die ihren Bruder begräbt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weise Zentaur war der berühmteste Lehrmeister griechischer Helden wie Achilles, Jason und Asklepios?', 'Nessos', 'Chiron', 'Pholos', 'Silenos', 'B', 'medium', 'Chiron war unsterblich und meisterhaft in Heilkunst, Musik und Bogenschießen – nach seinem freiwilligen Tod versetzte Zeus ihn als Sternbild Schütze an den Himmel.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weise Zentaur war der berühmteste Lehrmeister griechischer Helden wie Achilles, Jason und Asklepios?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Held erschlug unwissentlich seinen Vater und löste das Rätsel der Sphinx?', 'Orestes', 'Theseus', 'Ödipus', 'Perseus', 'C', 'medium', 'Gerade weil Ödipus und seine Eltern dem schrecklichen Orakelspruch entkommen wollten, erfüllten sie ihn am Ende genau.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Held erschlug unwissentlich seinen Vater und löste das Rätsel der Sphinx?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß das Inselvolk der Odyssee, dessen süße Früchte die Heimat vergessen ließen?', 'Phäaken', 'Kikonen', 'Lästrygonen', 'Lotophagen', 'D', 'medium', 'Odysseus musste seine Männer weinend zurück auf die Schiffe schleifen und an die Ruderbänke fesseln, damit sie nicht für immer bei den Lotosessern blieben.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß das Inselvolk der Odyssee, dessen süße Früchte die Heimat vergessen ließen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weise, blinde Seher aus Theben half Odysseus sogar noch aus der Unterwelt mit einer Weissagung?', 'Teiresias', 'Kalchas', 'Laokoon', 'Orpheus', 'A', 'medium', 'Teiresias hatte der Sage nach sieben Jahre lang als Frau gelebt und war der berühmteste Seher der gesamten griechischen Mythologie.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weise, blinde Seher aus Theben half Odysseus sogar noch aus der Unterwelt mit einer Weissagung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche zwölfte und gefährlichste Aufgabe musste Herakles als allerletzte für König Eurystheus meistern?', 'Die goldenen Äpfel rauben', 'Kerberos aus dem Hades holen', 'Die Hydra in Lerna töten', 'Die Ställe des Augias reinigen', 'B', 'medium', 'Hades erlaubte Herakles, den dreiköpfigen Höllenhund mitzunehmen – unter der Bedingung, dass er ihn ohne Waffen allein mit bloßen Händen bändigt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche zwölfte und gefährlichste Aufgabe musste Herakles als allerletzte für König Eurystheus meistern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher trojanische Priester warnte vergeblich vor dem hölzernen Pferd?', 'Priamos', 'Kalchas', 'Laokoon', 'Anchises', 'C', 'medium', 'Sein berühmter Warnruf „Ich fürchte die Griechen, selbst wenn sie Geschenke bringen“ wurde als „Danaergeschenk“ sprichwörtlich.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher trojanische Priester warnte vergeblich vor dem hölzernen Pferd?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin der Zwietracht warf aus Rache den goldenen Apfel in die Hochzeitsfeier von Peleus und Thetis?', 'Nemesis', 'Hekate', 'Ate', 'Eris', 'D', 'medium', 'Eris war als einzige Göttin nicht eingeladen worden – nach ihr wurde 2005 auch ein großer Zwergplanet in unserem Sonnensystem benannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin der Zwietracht warf aus Rache den goldenen Apfel in die Hochzeitsfeier von Peleus und Thetis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches feuerspeiende Ungeheuer hatte vorn einen Löwen, in der Mitte eine Ziege und hinten eine Schlange?', 'Chimära', 'Sphinx', 'Hydra', 'Gorgone', 'A', 'medium', 'Der Held Bellerophon besiegte die Chimära aus der Luft auf dem Rücken des geflügelten Pferdes Pegasus.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches feuerspeiende Ungeheuer hatte vorn einen Löwen, in der Mitte eine Ziege und hinten eine Schlange?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin der gerechten Vergeltung bestrafte maßlosen Hochmut und Selbstüberschätzung bei Menschen?', 'Eris', 'Nemesis', 'Hekate', 'Themis', 'B', 'medium', 'Heute bezeichnet man mit „Nemesis“ im Alltag auch einen unerbittlichen Erzfeind oder den unausweichlichen Ausgleich.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin der gerechten Vergeltung bestrafte maßlosen Hochmut und Selbstüberschätzung bei Menschen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher König von Troja bat Achilles kniend um den Leichnam seines Sohnes Hektor?', 'Menelaos', 'Agamemnon', 'Priamos', 'Nestor', 'C', 'medium', 'Die rührende Begegnung zwischen dem greisen König Priamos und dem zornigen Achilles gilt als einer der ergreifendsten Momente der Ilias.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher König von Troja bat Achilles kniend um den Leichnam seines Sohnes Hektor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher griechische Held ritt auf dem geflügelten Pferd Pegasus in den Kampf gegen die Chimära?', 'Perseus', 'Theseus', 'Achilles', 'Bellerophon', 'D', 'medium', 'Als Bellerophon später übermütig versuchte, auf Pegasus bis auf den Olymp zu den Göttern zu fliegen, schickte Zeus eine Bremse und warf ihn ab.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher griechische Held ritt auf dem geflügelten Pferd Pegasus in den Kampf gegen die Chimära?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der Sohn von Odysseus, der sich auf die Suche nach seinem Vater machte?', 'Telemachos', 'Neoptolemos', 'Orestes', 'Ikarus', 'A', 'medium', 'Nach seiner Rückkehr kämpfte Telemachos Seite an Seite mit Odysseus in der großen Halle von Ithaka gegen die Freier.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der Sohn von Odysseus, der sich auf die Suche nach seinem Vater machte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher König von Athen stürzte sich beim Anblick schwarzer Segel ins Meer?', 'König Minos', 'König Ägeus', 'König Kreon', 'König Pelops', 'B', 'medium', 'Nach König Ägeus trägt das Meer zwischen Griechenland und der Türkei bis heute den Namen Ägäisches Meer.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher König von Athen stürzte sich beim Anblick schwarzer Segel ins Meer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche drei Rachegöttinnen verfolgten unerbittlich Mörder in der eigenen Familie?', 'Die Moiren', 'Die Graien', 'Die Erinyen', 'Die Hesperiden', 'C', 'medium', 'Die Erinyen (bei den Römern Furien) hatten Schlangen im Haar und trieben schuldige Täter wie Orestes in den Wahnsinn.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche drei Rachegöttinnen verfolgten unerbittlich Mörder in der eigenen Familie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher geflügelte Gott verkörpert in der Mythologie den friedlichen Tod?', 'Hades', 'Charon', 'Ares', 'Thanatos', 'D', 'medium', 'Während Hades als König über die Unterwelt herrscht, ist Thanatos die direkte Verkörperung des friedlichen Sterbens.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher geflügelte Gott verkörpert in der Mythologie den friedlichen Tod?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welcher heiligen griechischen Insel wurden die Zwillinge Apollon und Artemis geboren?', 'Delos', 'Kreta', 'Rhodos', 'Zypern', 'A', 'medium', 'Weil die eifersüchtige Hera keinem festen Land erlaubte, ihre Mutter Leto aufzunehmen, gebar sie die Zwillinge auf der schwimmenden Insel Delos.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welcher heiligen griechischen Insel wurden die Zwillinge Apollon und Artemis geboren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der bronzene Riese, der die Insel Kreta bewachte und Schiffe bewarf?', 'Atlas', 'Talos', 'Argos', 'Typhon', 'B', 'medium', 'Talos hatte nur eine einzige Schwachstelle: einen Bronzenagel an seinem Knöchel, den Medea entfernte, sodass seine Lebensflüssigkeit auslief.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der bronzene Riese, der die Insel Kreta bewachte und Schiffe bewarf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher hundertäugige Riese bewachte im Auftrag Heras die in eine weiße Kuh verwandelte Io?', 'Polyphem', 'Antaios', 'Argos', 'Geryon', 'C', 'medium', 'Da immer nur die Hälfte seiner Augen schlief, wachte Argos rund um die Uhr – daher stammt der Ausdruck „mit Argusaugen wachen“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher hundertäugige Riese bewachte im Auftrag Heras die in eine weiße Kuh verwandelte Io?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Tiergestalt näherte sich Zeus der spartanischen Königin Leda, der Mutter der schönen Helena?', 'Als weißer Stier', 'Als goldener Regen', 'Als grauer Wolf', 'Als weißer Schwan', 'D', 'medium', 'Das Motiv „Leda mit dem Schwan“ gehört zu den am häufigsten gemalten Mythen der europäischen Kunstgeschichte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Tiergestalt näherte sich Zeus der spartanischen Königin Leda, der Mutter der schönen Helena?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin der Magie und Wegkreuzungen wird oft dreigestaltig gezeigt?', 'Hekate', 'Nemesis', 'Eris', 'Selene', 'A', 'medium', 'Hekate half Demeter mit Fackeln bei der Suche nach Persephone und wurde besonders an nächtlichen Dreiwegen verehrt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin der Magie und Wegkreuzungen wird oft dreigestaltig gezeigt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher trojanische Held floh aus dem brennenden Troja und galt als Stammvater Roms?', 'Hektor', 'Aeneas', 'Paris', 'Odysseus', 'B', 'medium', 'Aeneas trug seinen alten Vater Anchises auf den Schultern aus Troja – der römische Dichter Vergil machte ihn in der „Aeneis“ zum Stammvater Roms.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher trojanische Held floh aus dem brennenden Troja und galt als Stammvater Roms?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Für welchen ängstlichen König von Mykene musste Herakles seine zwölf Taten leisten?', 'König Minos', 'König Pelias', 'König Eurystheus', 'König Laios', 'C', 'medium', 'Eurystheus hatte solche Angst vor Herakles und seinen besiegten Ungeheuern, dass er sich bei jeder Rückkehr in einem riesigen Bronzekrug versteckte!'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Für welchen ängstlichen König von Mykene musste Herakles seine zwölf Taten leisten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches schreckliche Schicksal erlitten die 49 Töchter des Danaos (Danaiden) zur Strafe in der Unterwelt?', 'Sie weben ein endloses Tuch', 'Sie drehen ein feuriges Rad', 'Sie zählen Sand am Ufer', 'Sie füllen ein löchriges Fass', 'D', 'medium', 'Deshalb nennt man ein Projekt, in das man ständig Geld oder Mühe steckt, ohne dass es voll wird, ein „Fass ohne Boden“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches schreckliche Schicksal erlitten die 49 Töchter des Danaos (Danaiden) zur Strafe in der Unterwelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches arme Ehepaar nahm die unerkannten Götter Zeus und Hermes gastfreundlich auf?', 'Philemon und Baucis', 'Pyramus und Thisbe', 'Hero und Leander', 'Orpheus und Eurydike', 'A', 'medium', 'Zum Dank für ihre Herzlichkeit durften Philemon und Baucis im selben Augenblick sterben und wuchsen als Eiche und Linde eng umschlungen weiter.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches arme Ehepaar nahm die unerkannten Götter Zeus und Hermes gastfreundlich auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Liebende schwamm jede Nacht über den Hellespont zu seiner Priesterin Hero?', 'Pyramus', 'Leander', 'Orpheus', 'Adonis', 'B', 'medium', 'Als in einer stürmischen Nacht Heros Lampe erlosch, ertrank Leander – die Sage von „Hero und Leander“ gehört zu den tragischsten Liebesgeschichten der Antike.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Liebende schwamm jede Nacht über den Hellespont zu seiner Priesterin Hero?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche schnelle Jägerin wurde im Wettlauf mit drei goldenen Äpfeln überlistet?', 'Kassandra', 'Andromeda', 'Atalante', 'Ariadne', 'C', 'medium', 'Hippomenes erhielt drei unwiderstehliche goldene Äpfel von Aphrodite – weil Atalante sich bückte, um sie aufzuheben, gewann er das Rennen und ihre Hand.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche schnelle Jägerin wurde im Wettlauf mit drei goldenen Äpfeln überlistet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die Zwillingsbrüder Castor und Pollux, das Sternbild Zwillinge?', 'Die Titanen', 'Die Zyklopen', 'Die Giganten', 'Die Dioskuren', 'D', 'medium', 'Als der sterbliche Castor fiel, teilte sein unsterblicher Zwillingsbruder Pollux freiwillig seine Unsterblichkeit mit ihm – sie galten als Schutzpatrone der Seeleute.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die Zwillingsbrüder Castor und Pollux, das Sternbild Zwillinge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gott des Himmels war in der griechischen Schöpfungsgeschichte der erste Gemahl der Mutter Erde Gaia?', 'Uranos', 'Kronos', 'Okeanos', 'Helios', 'A', 'medium', 'Nach dem Himmelsgott Uranos ist der siebte Planet unseres Sonnensystems (Uranus) benannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gott des Himmels war in der griechischen Schöpfungsgeschichte der erste Gemahl der Mutter Erde Gaia?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher König erschuf nach der Sintflut mit Pyrrha neue Menschen aus Steinen?', 'Kadmos', 'Deukalion', 'Minos', 'Pelops', 'B', 'medium', 'Die Steine, die Deukalion hinter sich warf, wurden zu Männern, und die Steine von Pyrrha wurden zu Frauen – die griechische Version der Sintflut.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher König erschuf nach der Sintflut mit Pyrrha neue Menschen aus Steinen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Räuber streckte oder kürzte Reisende gewaltsam auf die Länge seines Bettes?', 'Antaios', 'Polyphem', 'Prokrustes', 'Geryon', 'C', 'medium', 'Theseus machte dem Räuber ein Ende – bis heute nennt man ein starres Schema, in das man alles gewaltsam hineinpresst, ein „Prokrustesbett“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Räuber streckte oder kürzte Reisende gewaltsam auf die Länge seines Bettes?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der treue alte Hund des Odysseus, der ihn nach zwanzig Jahren erkannte?', 'Kerberos', 'Orthros', 'Lailaps', 'Argos', 'D', 'medium', 'Der alte Hund Argos wedelte noch einmal schwach mit dem Schwanz, legte die Ohren an und starb friedlich, nachdem er seinen Herrn endlich wiedergesehen hatte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der treue alte Hund des Odysseus, der ihn nach zwanzig Jahren erkannte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher schöne trojanische Prinz wurde von Zeus als Mundschenk entführt?', 'Ganymed', 'Adonis', 'Endymion', 'Narziss', 'A', 'medium', 'Nach Ganymed ist heute der größte Mond des Planeten Jupiter (und des gesamten Sonnensystems) benannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher schöne trojanische Prinz wurde von Zeus als Mundschenk entführt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Göttin der Jugend war Mundschenkin auf dem Olymp und heiratete Herakles?', 'Iris', 'Hebe', 'Nike', 'Tyche', 'B', 'medium', 'Hebe war eine Tochter von Zeus und Hera und schenkte den Göttern beim Festmahl Nektar ein.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Göttin der Jugend war Mundschenkin auf dem Olymp und heiratete Herakles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche drei Nymphen hüteten am westlichen Ende der Welt den Garten mit den goldenen Äpfeln der Hera?', 'Die Musen', 'Die Graien', 'Die Hesperiden', 'Die Plejaden', 'C', 'medium', 'Zusammen mit dem hundertköpfigen Drachen Ladon bewachten die Hesperiden die goldenen Äpfel, die Herakles als elfte Aufgabe holen musste.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche drei Nymphen hüteten am westlichen Ende der Welt den Garten mit den goldenen Äpfeln der Hera?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Riese verlor im Kampf gegen Herakles alle Kraft, sobald er den Boden verließ?', 'Polyphem', 'Typhon', 'Atlas', 'Antaios', 'D', 'medium', 'Antaios war ein Sohn der Mutter Erde Gaia – solange seine Füße den Boden berührten, war er unbesiegbar, weshalb Herakles ihn in der Luft erwürgte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Riese verlor im Kampf gegen Herakles alle Kraft, sobald er den Boden verließ?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Geschenk Poseidons an König Minos führte zur Geburt des Minotaurus?', 'Einen weißen Stier', 'Einen goldenen Widder', 'Einen silbernen Hirsch', 'Einen schwarzen Hengst', 'A', 'medium', 'Minos sollte den prächtigen Stier eigentlich Poseidon opfern, behielt ihn aber aus Gier – zur Strafe ließ Poseidon die Königin Pasiphaë sich in den Stier verlieben.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Geschenk Poseidons an König Minos führte zur Geburt des Minotaurus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die hundertarmigen Riesen, die Zeus im Kampf gegen die Titanen halfen?', 'Zyklopen', 'Hekatoncheiren', 'Giganten', 'Satyre', 'B', 'medium', 'Die drei Hekatoncheiren (Briareos, Kottos und Gyges) besaßen jeweils hundert Arme und fünfzig Köpfe und schleuderten ganze Felsen auf die Titanen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die hundertarmigen Riesen, die Zeus im Kampf gegen die Titanen halfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Königin von Theben verlor aus Hochmut alle vierzehn Kinder und erstarrte zu Stein?', 'Hekabe', 'Klytaimnestra', 'Niobe', 'Jolanthe', 'C', 'medium', 'Vor unendlichem Schmerz erstarrte Niobe zu einem weinenden Felsen, aus dem noch immer eine Quelle rinnt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Königin von Theben verlor aus Hochmut alle vierzehn Kinder und erstarrte zu Stein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jäger überraschte Artemis beim Baden und wurde in einen Hirsch verwandelt?', 'Orion', 'Adonis', 'Hippolytos', 'Aktaion', 'D', 'medium', 'In seiner Hirschgestalt erkannten ihn seine eigenen fünfzig Jagdhunde nicht mehr und jagten ihn durch den Wald.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jäger überraschte Artemis beim Baden und wurde in einen Hirsch verwandelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche der drei gefürchteten Gorgonen-Schwestern war als einzige sterblich?', 'Medusa', 'Stheno', 'Euryale', 'Lamia', 'A', 'medium', 'Nur Medusa war sterblich und konnte deshalb von Perseus getötet werden – ihre beiden Schwestern Stheno und Euryale waren unsterblich.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche der drei gefürchteten Gorgonen-Schwestern war als einzige sterblich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher antike Dichter schrieb mit der „Theogonie“ den Stammbaum der Götter?', 'Homer', 'Hesiod', 'Pindar', 'Ovid', 'B', 'medium', 'Hesiod schilderte in der „Theogonie“ systematisch, wie aus dem Ur-Chaos die Erde Gaia, die Titanen und schließlich die olympischen Götter hervorgingen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher antike Dichter schrieb mit der „Theogonie“ den Stammbaum der Götter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Gestalt besuchte Zeus die eingesperrte Prinzessin Danaë im Turm?', 'Als weißer Adler', 'Als graue Wolke', 'Als goldener Regen', 'Als sanfter Wind', 'C', 'medium', 'König Akrisios hatte seine Tochter Danaë eingesperrt, weil ein Orakel sagte, sein Enkel werde ihn töten – doch dem goldenen Regen des Zeus hielt kein Turm stand.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Gestalt besuchte Zeus die eingesperrte Prinzessin Danaë im Turm?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen Großvater erschlug Perseus versehentlich bei einem Wettkampf mit einem Diskus?', 'König Minos', 'König Laios', 'König Pelias', 'König Akrisios', 'D', 'medium', 'Ein heftiger Windstoß trug den Diskus ins Publikum – so erfüllte sich das alte Orakel schließlich doch ganz ohne böse Absicht.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen Großvater erschlug Perseus versehentlich bei einem Wettkampf mit einem Diskus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das hundertköpfige Sturm-Ungeheuer, das Zeus unter dem Ätna begrub?', 'Typhon', 'Echidna', 'Python', 'Enceladus', 'A', 'hard', 'Typhon entriss Zeus im Kampf sogar kurzzeitig die Sehnen aus Armen und Beinen, bevor Hermes sie zurückstahl und Zeus ihn unter Sizilien begrub.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das hundertköpfige Sturm-Ungeheuer, das Zeus unter dem Ätna begrub?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche schlangenleibige Nymphe gilt zusammen mit Typhon als Mutter aller Ungeheuer?', 'Skylla', 'Echidna', 'Lamia', 'Empusa', 'B', 'hard', 'Echidna war oben eine schöne junge Frau und unten eine gewaltige gefleckte Schlange – nach ihr ist heute auch der Ameisenigel benannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche schlangenleibige Nymphe gilt zusammen mit Typhon als Mutter aller Ungeheuer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche drei grauen Schwestern teilten sich gemeinsam ein einziges Auge und einen Zahn?', 'Die Moiren', 'Die Horen', 'Die Graien', 'Die Sirenen', 'C', 'hard', 'Erst als Perseus den Graien ihr einziges Auge wegschnappte, verrieten sie ihm den Weg zu den Nymphen und zu den Gorgonen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche drei grauen Schwestern teilten sich gemeinsam ein einziges Auge und einen Zahn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Amazonenkönigin kämpfte vor Troja und fiel im Zweikampf gegen Achilles?', 'Hippolyte', 'Antiope', 'Atalante', 'Penthesilea', 'D', 'hard', 'Der Sage nach verliebte sich Achilles genau in dem Moment in Penthesilea, als er ihr den Helm abnahm und ihr Gesicht sah.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Amazonenkönigin kämpfte vor Troja und fiel im Zweikampf gegen Achilles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Held gründete Theben, indem er die Zähne eines getöteten Drachen säte?', 'Kadmos', 'Pelops', 'Kekrops', 'Bellerophon', 'A', 'hard', 'Aus den gesäten Drachenzähnen sprossen sofort bewaffnete Krieger (Sparten) – die fünf Überlebenden halfen Kadmos beim Bau von Theben.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Held gründete Theben, indem er die Zähne eines getöteten Drachen säte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches heilige Standbild Athenes machte Troja unbesiegbar, bis es gestohlen wurde?', 'Ägis', 'Palladion', 'Kerykeion', 'Omphalos', 'B', 'hard', 'Solange das vom Himmel gefallene Palladion innerhalb der Stadtmauern Trojas stand, konnte die Stadt laut einer Prophezeiung nicht fallen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches heilige Standbild Athenes machte Troja unbesiegbar, bis es gestohlen wurde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der heilige eiförmige Stein in Delphi, der als „Nabel der Welt“ galt?', 'Palladion', 'Kerykeion', 'Omphalos', 'Thyrsos', 'C', 'hard', 'Zeus ließ zwei Adler an entgegengesetzten Enden der Welt losfliegen – genau über dem Omphalos in Delphi trafen sie sich!'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der heilige eiförmige Stein in Delphi, der als „Nabel der Welt“ galt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Held erbte Herakles’ Bogen und wurde wegen einer Wunde auf Lemnos ausgesetzt?', 'Diomedes', 'Menelaos', 'Patroklos', 'Philoktet', 'D', 'hard', 'Nach zehn Jahren Krieg erfuhren die Griechen, dass Troja ohne Philoktet und die Pfeile des Herakles nicht fallen könne – sie mussten ihn zurückholen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Held erbte Herakles’ Bogen und wurde wegen einer Wunde auf Lemnos ausgesetzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher König wurde zur Strafe an ein ewig brennendes Rad in der Unterwelt gefesselt?', 'Ixion', 'Tantalos', 'Sisyphos', 'Salmoneus', 'A', 'hard', 'Ixion hatte versucht, der Götterkönigin Hera nachzustellen – Zeus formte daraufhin aus einer Wolke ein Trugbild namens Nephele und stürzte Ixion in den Tartaros.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher König wurde zur Strafe an ein ewig brennendes Rad in der Unterwelt gefesselt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der Bruder des Prometheus, der trotz aller Warnungen die neugierige Pandora zur Frau nahm?', 'Hyperion', 'Epimetheus', 'Okeanos', 'Iapetos', 'B', 'hard', 'Während „Prometheus“ der „Vorausdenkende“ bedeutet, heißt „Epimetheus“ wörtlich der „Nachherdenkende“ – er merkte erst zu spät, was geschehen war.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der Bruder des Prometheus, der trotz aller Warnungen die neugierige Pandora zur Frau nahm?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Schutzschild oder Ziegenfell mit dem Haupt der Medusa trägt Athene auf ihrer Brust?', 'Thyrsos', 'Kerykeion', 'Ägis', 'Palladion', 'C', 'hard', 'Unter der „Ägide“ (von Ägis) von jemandem zu stehen bedeutet bis heute, unter dessen mächtigem Schutz oder Schirmherrschaft zu stehen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Schutzschild oder Ziegenfell mit dem Haupt der Medusa trägt Athene auf ihrer Brust?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der riesige, mit Efeu umrankte Stab mit Pinienzapfen, den Dionysos und seine Anhänger tragen?', 'Kerykeion', 'Omphalos', 'Ägis', 'Thyrsos', 'D', 'hard', 'Der Thyrsos war ein Zeichen für Fruchtbarkeit, Ekstase und rauschende Feste zu Ehren des Weingottes.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der riesige, mit Efeu umrankte Stab mit Pinienzapfen, den Dionysos und seine Anhänger tragen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der Vater von Achilles, zu dessen Hochzeit mit der Meeresnymphe Thetis alle Götter außer Eris kamen?', 'Peleus', 'Atreus', 'Laios', 'Ägeus', 'A', 'hard', 'Peleus war König der Myrmidonen und gehörte zuvor auch zur berühmten Mannschaft der Argonauten.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der Vater von Achilles, zu dessen Hochzeit mit der Meeresnymphe Thetis alle Götter außer Eris kamen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der geheimnisvolle, schlangenförmige Stab des Götterboten Hermes mit zwei kleinen Flügeln?', 'Thyrsos', 'Kerykeion', 'Palladion', 'Trident', 'B', 'hard', 'Der Kerykeion (lateinisch Caduceus) gilt heute weltweit als Symbol des Handels und der Diplomatie.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der geheimnisvolle, schlangenförmige Stab des Götterboten Hermes mit zwei kleinen Flügeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Held erlegte den Kalydonischen Eber und starb durch ein brennendes Holzscheit?', 'Bellerophon', 'Diomedes', 'Meleager', 'Hippolytos', 'C', 'hard', 'Die Moiren hatten geweissagt, Meleager lebe genau so lange, bis ein bestimmtes Holzscheit im Feuer verbrannt sei – im Zorn warf seine eigene Mutter Althaia es ins Feuer.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Held erlegte den Kalydonischen Eber und starb durch ein brennendes Holzscheit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die sterbliche Mutter des Weingottes Dionysos, die Zeus in seiner wahren Gestalt sehen wollte?', 'Danaë', 'Alkmene', 'Leto', 'Semele', 'D', 'hard', 'Auf Heras tückischen Rat bat Semele Zeus, sich in voller göttlicher Gestalt zu zeigen – sie verbrannte im Blitzglanz, doch Zeus rettete das ungeborene Baby Dionysos in seinem Schenkel.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die sterbliche Mutter des Weingottes Dionysos, die Zeus in seiner wahren Gestalt sehen wollte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches magische Kraut gab Hermes dem Odysseus, um gegen die Verwandlungszauber der Kirke geschützt zu sein?', 'Moly', 'Lotos', 'Asphodelos', 'Ambrosia', 'A', 'hard', 'Homer beschreibt das geheimnisvolle Kraut Moly mit schwarzer Wurzel und milchweißer Blüte – es ließ sich nur von Göttern ausgraben.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches magische Kraut gab Hermes dem Odysseus, um gegen die Verwandlungszauber der Kirke geschützt zu sein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß das sagenhafte Volk im hohen Norden jenseits des Nordwinds, bei dem Apollon den Winter verbrachte?', 'Myrmidonen', 'Hyperboreer', 'Phäaken', 'Lapithen', 'B', 'hard', 'Im sonnigen Land Hyperborea sollten die Menschen völlig ohne Krankheit, Alter oder Krieg tausend Jahre lang in Frieden leben.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß das sagenhafte Volk im hohen Norden jenseits des Nordwinds, bei dem Apollon den Winter verbrachte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher griechische Held verwundete vor Troja mit Athenes Hilfe sogar den Gott Ares?', 'Menelaos', 'Odysseus', 'Diomedes', 'Patroklos', 'C', 'hard', 'Diomedes verletzte im fünften Gesang der Ilias sowohl Aphrodite an der Hand als auch Ares am Bauch, sodass dieser brüllend zum Olymp floh.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher griechische Held verwundete vor Troja mit Athenes Hilfe sogar den Gott Ares?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die beiden Söhne des Ares, die Angst und Schrecken im Kampf verkörpern?', 'Hypnos und Thanatos', 'Castor und Pollux', 'Boreas und Zephyr', 'Phobos und Deimos', 'D', 'hard', 'Nach Phobos (Furcht) und Deimos (Schrecken) sind heute die beiden kleinen Monde des Kriegsplaneten Mars benannt!'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die beiden Söhne des Ares, die Angst und Schrecken im Kampf verkörpern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sohn des Helios verlor die Kontrolle über den Sonnenwagen und versengte die Erde?', 'Phaethon', 'Ikarus', 'Endymion', 'Orpheus', 'A', 'hard', 'Weil Phaethon die wilden Sonnenpferde nicht bändigen konnte, versengte er die Sahara – erst ein Blitz des Zeus stoppte die wilde Fahrt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sohn des Helios verlor die Kontrolle über den Sonnenwagen und versengte die Erde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die sterbliche Mutter des mächtigen griechischen Helden Herakles?', 'Semele', 'Alkmene', 'Danaë', 'Leda', 'B', 'hard', 'Alkmene brachte Zwillinge zur Welt: den Halbgott Herakles (Sohn des Zeus) und seinen sterblichen Zwillingsbruder Iphikles.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die sterbliche Mutter des mächtigen griechischen Helden Herakles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Held verfiel in Raserei, als Odysseus statt ihm Achilles’ Rüstung erhielt?', 'Diomedes', 'Agamemnon', 'Ajax der Große', 'Philoktet', 'C', 'hard', 'Im Wahn erschlug Ajax eine Schafherde statt der griechischen Anführer – als er wieder zu Verstand kam, stürzte er sich vor Scham in sein eigenes Schwert.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Held verfiel in Raserei, als Odysseus statt ihm Achilles’ Rüstung erhielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches freundliche Seefahrervolk brachte den gestrandeten Odysseus heim nach Ithaka?', 'Myrmidonen', 'Kikonen', 'Achaier', 'Phäaken', 'D', 'hard', 'Die Schiffe der Phäaken auf der Insel Scheria fuhren ohne Steuermann ganz von selbst an jedes gewünschte Ziel – sie brachten Odysseus schlafend nach Ithaka.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches freundliche Seefahrervolk brachte den gestrandeten Odysseus heim nach Ithaka?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Held rächte gemeinsam mit seiner Schwester Elektra den Mord an Agamemnon?', 'Orestes', 'Telemachos', 'Neoptolemos', 'Polynikes', 'A', 'hard', 'Nach dem Muttermord wurde Orestes von den Erinyen gejagt, bis ihn ein Gericht auf dem Areopag in Athen unter Vorsitz Athenes freisprach.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Held rächte gemeinsam mit seiner Schwester Elektra den Mord an Agamemnon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Titanin verkörperte in der griechischen Mythologie göttliches Recht und Ordnung?', 'Mnemosyne', 'Themis', 'Phoibe', 'Tethys', 'B', 'hard', 'Themis war die Göttin der Gerechtigkeit und Ordnung und gilt als antikes Vorbild der heutigen Justitia mit Waage und Schwert.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Titanin verkörperte in der griechischen Mythologie göttliches Recht und Ordnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Titanin war die Göttin der Erinnerung und zugleich die Mutter aller neun Musen?', 'Themis', 'Rhea', 'Mnemosyne', 'Leto', 'C', 'hard', 'Von Mnemosyne stammen Wörter wie „Mnemotechnik“ (Gedächtniskunst) und „Amnesie“ (Gedächtnisverlust).'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Titanin war die Göttin der Erinnerung und zugleich die Mutter aller neun Musen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches babylonische Liebespaar flüsterte bei Ovid heimlich durch einen Mauerspalt?', 'Hero und Leander', 'Philemon und Baucis', 'Orpheus und Eurydike', 'Pyramus und Thisbe', 'D', 'hard', 'Die tragische Verwechslung von Pyramus und Thisbe diente später William Shakespeare als direkte Vorlage für „Romeo und Julia“!'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches babylonische Liebespaar flüsterte bei Ovid heimlich durch einen Mauerspalt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der dreileibige Riese im Westen, dem Herakles die roten Rinder raubte?', 'Geryon', 'Antaios', 'Typhon', 'Polyphem', 'A', 'hard', 'Auf dem Weg zu Geryon errichtete Herakles der Sage nach die „Säulen des Herakles“ zu beiden Seiten der Straße von Gibraltar.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der dreileibige Riese im Westen, dem Herakles die roten Rinder raubte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche metallgefiederten Vögel musste Herakles als sechste Aufgabe aus einem Sumpf vertreiben?', 'Geflügelte Harpyien', 'Stymphalische Vögel', 'Singende Sirenen', 'Kretische Greife', 'B', 'hard', 'Athene schenkte Herakles laute Bronzeklappern von Hephaistos, mit denen er die gefährlichen Vögel aufschreckte und abschoss.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche metallgefiederten Vögel musste Herakles als sechste Aufgabe aus einem Sumpf vertreiben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche geflügelten Sturmvögel raubten dem blinden König Phineus ständig das Essen?', 'Sirene', 'Gorgone', 'Harpyie', 'Sphinx', 'C', 'hard', 'Die geflügelten Söhne des Nordwinds aus Jasons Argonauten-Crew verjagten die Harpyien – zum Dank verriet Phineus ihnen den Weg durch die Symplegaden.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche geflügelten Sturmvögel raubten dem blinden König Phineus ständig das Essen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was waren die gefürchteten „Symplegaden“, durch die Jason mit der Argo segelte?', 'Feuerspeiende Meeresvulkane', 'Riesige wirbelnde Strudel', 'Tödliche Korallenriffe', 'Zusammenschlagende Felsen', 'D', 'hard', 'Jason ließ zuerst eine Taube hindurchfliegen – kaum prallten die Felsen wieder auseinander, ruderten die Argonauten mit aller Kraft hindurch, und seitdem stehen die Felsen still.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was waren die gefürchteten „Symplegaden“, durch die Jason mit der Argo segelte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche sagenhafte Waffe oder welches Kleidungsstück vergiftete schließlich den mächtigen Helden Herakles?', 'Das Nessoshemd', 'Ein goldener Speer', 'Ein vergifteter Kelch', 'Ein silberner Ring', 'A', 'hard', 'Der sterbende Zentaur Nessos log Herakles’ Frau Deïaneira vor, sein mit Hydragift vermischtes Blut sei ein Liebestrank – als Herakles das getränkte Gewand anzog, verbrannte es ihn.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche sagenhafte Waffe oder welches Kleidungsstück vergiftete schließlich den mächtigen Helden Herakles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der griechische Gott des rauen Nordwinds (Namensgeber der Aurora borealis)?', 'Zephyros', 'Boreas', 'Notos', 'Euros', 'B', 'hard', 'Die vier griechischen Windgötter (Anemoi) sind Boreas (Nord), Notos (Süd), Euros (Ost) und der milde Frühlingswind Zephyros (West).'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der griechische Gott des rauen Nordwinds (Namensgeber der Aurora borealis)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Windgott schenkte Odysseus einen Schlauch voller eingesperrter Gegenwinde?', 'Boreas', 'Poseidon', 'Aiolos', 'Nereus', 'C', 'hard', 'Kurz vor der Küste Ithakas öffneten Odysseus’ misstrauische Gefährten den Schlauch, weil sie Gold darin vermuteten – der Sturm blies sie sofort wieder weit weg!'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Windgott schenkte Odysseus einen Schlauch voller eingesperrter Gegenwinde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher wandlungsfähige Meeresgott verriet erst die Wahrheit, wenn man ihn festhielt?', 'Triton', 'Glaukos', 'Okeanos', 'Proteus', 'D', 'hard', 'Menelaos hielt Proteus in Ägypten trotz aller Verwandlungen fest, um den Heimweg zu erfahren – noch heute bezeichnet „proteisch“ etwas extrem Wandlungsfähiges.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher wandlungsfähige Meeresgott verriet erst die Wahrheit, wenn man ihn festhielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sohn Poseidons mit Fischschwanz beruhigte mit einer großen Muscheltrompete die Meereswellen?', 'Triton', 'Nereus', 'Proteus', 'Phorkys', 'A', 'hard', 'Mit dem tiefen Ton seiner Muschel konnte Triton aufgewühlte Meereswellen beruhigen – nach ihm ist der größte Mond des Planeten Neptun benannt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sohn Poseidons mit Fischschwanz beruhigte mit einer großen Muscheltrompete die Meereswellen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Meeresnymphe war die Mutter von Achilles und tauchte ihn in den Styx?', 'Amphitrite', 'Thetis', 'Kalypso', 'Galatea', 'B', 'hard', 'Weil ein Orakel geweissagt hatte, ihr Sohn werde mächtiger als sein Vater, vermählten die Götter Thetis sicherheitshalber mit dem sterblichen König Peleus.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Meeresnymphe war die Mutter von Achilles und tauchte ihn in den Styx?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die Ehefrau von Meeresgott Poseidon und Königin der Meere?', 'Thetis', 'Tethys', 'Amphitrite', 'Kalypso', 'C', 'hard', 'Als Amphitrite anfangs vor Poseidons Werbung floh, spürte ein kluger Delfin sie auf und überredete sie – zum Dank versetzte Poseidon den Delfin an den Sternenhimmel.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die Ehefrau von Meeresgott Poseidon und Königin der Meere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher König gab dem Peloponnes seinen Namen und trug eine Schulter aus Elfenbein?', 'Atreus', 'Laios', 'Minos', 'Pelops', 'D', 'hard', 'Sein frevelhafter Vater Tantalos hatte Pelops zerstückelt den Göttern vorgesetzt – die Götter erweckten ihn wieder zum Leben und ersetzten die fehlende Schulter durch Elfenbein.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher König gab dem Peloponnes seinen Namen und trug eine Schulter aus Elfenbein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Über welchen Fluss der Unterwelt ruderte Charon die Toten ursprünglich am häufigsten?', 'Acheron', 'Phlegethon', 'Lethe', 'Eridanos', 'A', 'hard', 'Der Acheron gilt als der „Fluss des Leids“ – erst spätere Dichter ließen Charon oft direkt über den Styx fahren.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Über welchen Fluss der Unterwelt ruderte Charon die Toten ursprünglich am häufigsten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher der fünf Unterweltflüsse bestand nicht aus Wasser, sondern aus loderndem Feuer?', 'Acheron', 'Phlegethon', 'Kokytos', 'Lethe', 'B', 'hard', 'Die fünf Flüsse der Unterwelt sind Styx (Hass), Acheron (Leid), Kokytos (Wehklage), Lethe (Vergessen) und der Feuerfluss Phlegethon.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher der fünf Unterweltflüsse bestand nicht aus Wasser, sondern aus loderndem Feuer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche drei Richter entschieden in der Unterwelt darüber, ob eine Seele ins Elysium oder in den Tartaros kam?', 'Achilles, Hektor und Ajax', 'Perseus, Theseus und Jason', 'Minos, Rhadamanthys und Aiakos', 'Orpheus, Kadmos und Pelops', 'C', 'hard', 'Die drei einst gerechten sterblichen Könige – allesamt Söhne des Zeus – erhielten nach ihrem Tod das Amt der Totenrichter.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche drei Richter entschieden in der Unterwelt darüber, ob eine Seele ins Elysium oder in den Tartaros kam?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der berühmte Geheimkult für Demeter und Persephone in der Nähe von Athen?', 'Delphische Spiele', 'Orphische Weihen', 'Dionysische Feste', 'Mysterien von Eleusis', 'D', 'hard', 'Fast zweitausend Jahre lang pilgerten Menschen nach Eleusis – und weil alle das Schweigegelübde wahrten, wissen wir bis heute nicht alle Details der geheimen Rituale.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der berühmte Geheimkult für Demeter und Persephone in der Nähe von Athen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches heilige Tier der Artemis jagte Herakles ein ganzes Jahr lang unversehrt?', 'Kerynitische Hirschkuh', 'Kretische Hindin', 'Nemeische Hirschkuh', 'Delische Hindin', 'A', 'hard', 'Da Herakles das heilige Tier der Artemis nicht verletzen durfte, verfolgte er die Kerynitische Hirschkuh ein volles Jahr, bis sie erschöpft war, und ließ sie danach wieder frei.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches heilige Tier der Artemis jagte Herakles ein ganzes Jahr lang unversehrt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches winzige Tier half Dädalus, einen Faden durch eine gewundene Muschel zu ziehen?', 'Eine Spinne', 'Eine Ameise', 'Eine Biene', 'Eine Raupe', 'B', 'hard', 'Dädalus band den dünnen Faden an eine Ameise und lockte sie mit einem Tropfen Honig durch die Spiralschnecke – daran erkannte König Minos sein Genie!'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches winzige Tier half Dädalus, einen Faden durch eine gewundene Muschel zu ziehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche junge Frau bestand Aphrodites Prüfungen und wurde zur Göttin der Seele?', 'Daphne', 'Andromeda', 'Psyche', 'Ariadne', 'C', 'hard', 'Die Liebesgeschichte von „Amor und Psyche“ (Eros und Psyche) stammt aus Apuleius’ „Goldenem Esel“ – Psyche wird oft mit Schmetterlingsflügeln dargestellt.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche junge Frau bestand Aphrodites Prüfungen und wurde zur Göttin der Seele?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher gewaltige Jäger steht heute als berühmtes Winter-Sternbild am Himmel?', 'Aktaion', 'Meleager', 'Perseus', 'Orion', 'D', 'hard', 'Der Sage nach tötete ein riesiger Skorpion den übermütigen Orion – deshalb stehen Orion und Skorpion am Himmel einander gegenüber und sind nie gleichzeitig sichtbar!'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher gewaltige Jäger steht heute als berühmtes Winter-Sternbild am Himmel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kretische König ließ von Dädalus das große Labyrinth für den Minotaurus erbauen?', 'Minos', 'Ägeus', 'Priamos', 'Pelias', 'A', 'hard', 'Nach dem sagenhaften König Minos benannten Archäologen die frühe Hochkultur auf Kreta als „Minoische Kultur“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kretische König ließ von Dädalus das große Labyrinth für den Minotaurus erbauen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Muse ist in der griechischen Mythologie speziell für die Geschichtsschreibung zuständig?', 'Thalia', 'Klio', 'Urania', 'Kalliope', 'B', 'hard', 'Jede der neun Musen hatte ein eigenes Fachgebiet: Klio stand für Geschichte, Urania für Astronomie, Thalia für Komödie und Kalliope für epische Dichtung.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Muse ist in der griechischen Mythologie speziell für die Geschichtsschreibung zuständig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Olympierin stritt sich mit Unterweltkönigin Persephone um den schönen Jüngling Adonis?', 'Hera', 'Artemis', 'Aphrodite', 'Athene', 'C', 'hard', 'Zeus schlichtete den Streit zwischen Aphrodite und Persephone, indem Adonis einen Teil des Jahres auf der Erde und den anderen in der Unterwelt verbringen musste.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Olympierin stritt sich mit Unterweltkönigin Persephone um den schönen Jüngling Adonis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Strafe erlitt der Satyr Marsyas nach seiner verlorenen Musikwette gegen Apollon?', 'Er wurde für immer versteinert', 'Er verlor seine gesamte Stimme', 'Er wurde in einen Schwan verwandelt', 'Er wurde lebendig gehäutet', 'D', 'hard', 'Apollon gewann erst, als er seine Leier verkehrt herum spielte und dazu sang – was Marsyas auf der Flöte natürlich unmöglich nachmachen konnte.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Strafe erlitt der Satyr Marsyas nach seiner verlorenen Musikwette gegen Apollon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weise, hochbetagte König von Pylos beriet die Griechen im Trojanischen Krieg?', 'Nestor', 'Priamos', 'Menelaos', 'Kalchas', 'A', 'hard', 'Noch heute nennt man den ältesten, erfahrensten Vertreter eines Fachgebiets ehrfurchtsvoll einen „Nestor“.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weise, hochbetagte König von Pylos beriet die Griechen im Trojanischen Krieg?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welcher Insel ließ Theseus Ariadne zurück, bevor Dionysos sie dort fand?', 'Delos', 'Naxos', 'Rhodos', 'Lesbos', 'B', 'hard', 'Dionysos verliebte sich auf Naxos sofort in die verlassene Ariadne, heiratete sie und warf ihre Hochzeitskrone als Sternbild Nördliche Krone an den Himmel.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welcher Insel ließ Theseus Ariadne zurück, bevor Dionysos sie dort fand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher geschickte Handwerker zimmerte nach Odysseus’ Idee das Trojanische Pferd?', 'Dädalus', 'Diomedes', 'Epeios', 'Sinons', 'C', 'hard', 'Während Odysseus die geniale List ersann, zimmerte der geschickte Handwerker Epeios das gigantische hohle Pferd aus Tannenholz.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher geschickte Handwerker zimmerte nach Odysseus’ Idee das Trojanische Pferd?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß der zweiköpfige Wachhund und Bruder des Kerberos bei Geryons Rindern?', 'Argos', 'Lailaps', 'Ladon', 'Orthros', 'D', 'hard', 'Orthros hatte zwei Köpfe und einen Schlangenschwanz und war wie sein dreiköpfiger Bruder Kerberos ein Sohn von Typhon und Echidna.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß der zweiköpfige Wachhund und Bruder des Kerberos bei Geryons Rindern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Tochter Agamemnons sollte in Aulis geopfert werden, damit der Wind dreht?', 'Iphigenie', 'Elektra', 'Antigone', 'Kassandra', 'A', 'hard', 'In den bekanntesten Fassungen (wie bei Euripides und Goethe) rettet Artemis Iphigenie im letzten Augenblick in einer Wolke und bringt sie nach Tauris.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Tochter Agamemnons sollte in Aulis geopfert werden, damit der Wind dreht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß das unsterbliche, sprechende Wunderpferd des Helden Achilles?', 'Pegasus', 'Xanthos', 'Arion', 'Chiron', 'B', 'hard', 'Kurz vor der letzten Schlacht verlieh Hera dem Pferd Xanthos kurzzeitig eine menschliche Stimme, um Achilles seinen baldigen Tod vor Troja vorauszusagen.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß das unsterbliche, sprechende Wunderpferd des Helden Achilles?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher römische Dichter sammelte in den „Metamorphosen“ über 250 antike Verwandlungsmythen?', 'Vergil', 'Horaz', 'Ovid', 'Seneca', 'C', 'hard', 'Der römische Dichter Ovid erzählte in den „Metamorphosen“ Mythen wie Daphne, Narziss, Ikarus und Philemon und Baucis so lebendig, dass sie die ganze Kunstgeschichte prägten.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher römische Dichter sammelte in den „Metamorphosen“ über 250 antike Verwandlungsmythen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher geheimnisvolle, schlaflose Drache bewachte zusammen mit den Hesperiden den Baum der goldenen Äpfel?', 'Python', 'Typhon', 'Hydra', 'Ladon', 'D', 'hard', 'Nach Ladons Tod versetzte die trauernde Göttin Hera ihn als das langgestreckte Sternbild Drache hoch an den Nordhimmel.'
FROM public.topics t WHERE t.name = 'Griechische Mythologie'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher geheimnisvolle, schlaflose Drache bewachte zusammen mit den Hesperiden den Baum der goldenen Äpfel?'
);

COMMIT;
