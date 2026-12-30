-- Neues Spezialthema: WWM-Style (300 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('WWM-Style', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer beim Skat immer nur verliert, hat am Ende oft kein Glück, aber wenigstens …?', 'einen Stich', 'eine Beule', 'einen Kratzer', 'eine Schramme', 'A', 'easy', 'Beim Kartenspiel Skat bezeichnet ein „Stich“ eine gewonnene Runde – selbst mit schlechten Karten holt man meistens wenigstens einen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer beim Skat immer nur verliert, hat am Ende oft kein Glück, aber wenigstens …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Worum handelt es sich bei einem beliebten heißen Getränk an kalten Wintertagen?', 'Nennt mich Kirsche', 'Heiße Zitrone', 'Bin die Banane', 'Sag mir Erdbeere', 'B', 'easy', '„Heiße Zitrone“ klingt wie eine Vorstellung („Ich heiße Zitrone“), ist aber natürlich frisch gepresster Zitronensaft mit heißem Wasser.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Worum handelt es sich bei einem beliebten heißen Getränk an kalten Wintertagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was kommt in der ostasiatischen Küche besonders häufig auf den Tisch?', 'Sonicht', 'Sovielleicht', 'Soja', 'Soeventuell', 'C', 'easy', 'Sojabohnen, Tofu und Sojasauce sind Grundpfeiler der ostasiatischen Küche – das kleine Wortspiel steckt im „So-ja“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was kommt in der ostasiatischen Küche besonders häufig auf den Tisch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem bekannten Erdzeitalter lebten zahlreiche Dinosaurier wie der Tyrannosaurus rex?', 'Tief im Dispo', 'Auf Pump', 'Mit Schulden', 'In der Kreide', 'D', 'easy', '„In der Kreide stehen“ heißt zwar umgangssprachlich Schulden haben – hier ist aber natürlich die geologische Kreidezeit gemeint!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem bekannten Erdzeitalter lebten zahlreiche Dinosaurier wie der Tyrannosaurus rex?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wenn man ein Loch in einem Fahrradschlauch sorgfältig flickt, wird er dadurch …?', 'dichter', 'maler', 'sänger', 'bildhauer', 'A', 'easy', 'Der Komparativ von „dicht“ lautet „dichter“ – und hat mit Goethes Beruf natürlich rein gar nichts zu tun.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wenn man ein Loch in einem Fahrradschlauch sorgfältig flickt, wird er dadurch …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Worum handelt es sich in der Mathematik bei der Zahl 1/4?', 'Ein Bankraub', 'Ein Bruch', 'Ein Diebstahl', 'Ein Betrug', 'B', 'easy', 'Ein Viertel ist ein gemeiner Bruch – kein krimineller Einbruch!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Worum handelt es sich in der Mathematik bei der Zahl 1/4?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer einen Brief verschickt, klebt oben rechts in der Regel eine …?', 'Münzmarke', 'Geldmarke', 'Briefmarke', 'Scheinmarke', 'C', 'easy', 'Klassischer WWM-Einstieg: Die Briefmarke (oder heute auch der digitale Porto-Code) gehört oben rechts auf den Umschlag.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer einen Brief verschickt, klebt oben rechts in der Regel eine …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht ein guter Friseur, wenn die Haare der Kundin wieder schön sitzen sollen?', 'Er dreht durch', 'Er rastet aus', 'Er flippt aus', 'Er föhnt sie', 'D', 'easy', 'Mit Föhn und Rundbürste bringt der Friseur Volumen und Form in die frisch geschnittene Frisur.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht ein guter Friseur, wenn die Haare der Kundin wieder schön sitzen sollen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier hat in Deutschland zwar keinen Führerschein, trägt aber trotzdem oft eine …?', 'Blindenhund-Weste', 'Kfz-Plakette', 'Parkscheibe', 'Warnweste', 'A', 'easy', 'Blindenführhunde tragen im Dienst ein spezielles Führgeschirr oder eine Kennweste, damit Passanten sie nicht ablenken.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier hat in Deutschland zwar keinen Führerschein, trägt aber trotzdem oft eine …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gewürz klingt so, als wäre jemand absolut nicht damit einverstanden?', 'Nein-Salz', 'Nelke', 'Niemals-Mohn', 'Nö-Pfeffer', 'B', 'easy', 'Eigentlich eine kleine Falle: „Nelke“ klingt zwar ganz normal, aber im WWM-Kontext stechen die drei erfundenen Scherz-Gewürze sofort heraus!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gewürz klingt so, als wäre jemand absolut nicht damit einverstanden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was sollte man bei einem spannenden Krimi möglichst nicht vorab verraten?', 'Den Auspuff', 'Die Stoßstange', 'Den Spoiler', 'Die Felge', 'C', 'easy', 'Ein Spoiler sitzt nicht nur sportlich am Autoheck, sondern verdirbt im Kino oder Buch auch jede Überraschung!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was sollte man bei einem spannenden Krimi möglichst nicht vorab verraten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kleidungsstück kann man in der kalten Jahreszeit wunderbar über den Kopf ziehen?', 'Den Schiebover', 'Den Drückover', 'Den Stoßover', 'Den Pullover', 'D', 'easy', 'Der Name kommt tatsächlich vom englischen „to pull over“ – also wörtlich „Überzieher“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kleidungsstück kann man in der kalten Jahreszeit wunderbar über den Kopf ziehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Bäcker meist aus Hefeteig, obwohl der Name nach einer frechen Ausrede klingt?', 'Ein Schneckchen', 'Ein Lügenbrot', 'Ein Ausredkeks', 'Ein Flunkerkorn', 'A', 'easy', 'Zimtschnecken, Nussschnecken und Rosinenschnecken gehören zu den beliebtesten Klassikern in deutschen Bäckereien.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Bäcker meist aus Hefeteig, obwohl der Name nach einer frechen Ausrede klingt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit lässt sich ein kaputter Reißverschluss an der Jacke manchmal retten, bevor man näht?', 'Mit einem Hammer', 'Mit Kerzenwachs', 'Mit Sekundenkleber', 'Mit einer Säge', 'B', 'easy', 'Reibt man vorsichtig etwas Kerzenwachs oder Kernseife über die Zähnchen, gleitet der Schlitten oft wieder butterweich.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit lässt sich ein kaputter Reißverschluss an der Jacke manchmal retten, bevor man näht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche fruchtige Beilage passt perfekt zu Kartoffelpuffern, klingt aber wie ein Befehl ans Obst?', 'Birne soll', 'Kirsche darf', 'Apfelmus', 'Pflaume kann', 'C', 'easy', '„Apfel muss“ – das klassische Wortspiel rund um das süße Apfelmus zu knusprigen Reibekuchen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche fruchtige Beilage passt perfekt zu Kartoffelpuffern, klingt aber wie ein Befehl ans Obst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer in der Küche etwas „anbrennen“ lässt, hat am Ende oft eine dunkle Kruste am …?', 'Topfhimmel', 'Topfkeller', 'Topfdach', 'Topfboden', 'D', 'easy', 'Einmal kurz abgelenkt – schon klebt die Milch oder Sauce unerbittlich am Topfboden fest.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer in der Küche etwas „anbrennen“ lässt, hat am Ende oft eine dunkle Kruste am …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Brettspiel hat zwar eine Schlossallee, aber keine einzige echte Ampel?', 'Monopoly', 'Mensch ärgere', 'Catan-Spiel', 'Risiko', 'A', 'easy', 'Die dunkelblaue Schlossallee ist in der deutschen Monopoly-Ausgabe seit Jahrzehnten die teuerste Straße auf dem ganzen Spielbrett.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Brettspiel hat zwar eine Schlossallee, aber keine einzige echte Ampel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was hat ein echter „Schuster“, bei dem er laut bekanntem Sprichwort bleiben sollte?', 'Seinen Kleister', 'Seinen Leisten', 'Seinen Meister', 'Seinen Geister', 'B', 'easy', '„Schuster, bleib bei deinem Leisten“ geht auf den antiken Maler Apelles zurück – ein Leisten ist die hölzerne Fußform für den Schuhbau.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was hat ein echter „Schuster“, bei dem er laut bekanntem Sprichwort bleiben sollte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Gemüse klingt ein bisschen so, als würde man jemanden höflich verabschieden?', 'Tschüss-Kohl', 'Ciao-Salat', 'Lauch', 'Servus-Erbse', 'C', 'easy', 'Lauch (Porree) ist ein echter Klassiker im Suppengrün – und heute nebenbei auch ein beliebtes Jugendwort.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Gemüse klingt ein bisschen so, als würde man jemanden höflich verabschieden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was tragen manche Menschen auf der Nase, obwohl es gar kein echtes Glas mehr sein muss?', 'Einen Krug', 'Einen Becher', 'Eine Vase', 'Eine Brille', 'D', 'easy', 'Moderne Brillengläser bestehen heute fast immer aus leichtem, bruchsicherem Kunststoff statt aus schwerem Mineralglas.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was tragen manche Menschen auf der Nase, obwohl es gar kein echtes Glas mehr sein muss?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier trägt einen Namen, der klingt, als würde es besonders gern über alles meckern?', 'Der Motzbock', 'Die Meckergans', 'Der Nörgelbär', 'Die Ziege', 'D', 'easy', 'Echte Ziegen geben tatsächlich ein typisches „Meckern“ von sich – daher kommt überhaupt unser Wort „herummeckern“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier trägt einen Namen, der klingt, als würde es besonders gern über alles meckern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert mit einer Banane, wenn sie auf dem Obstteller zu lange liegt?', 'Sie wird braun', 'Sie wird eckig', 'Sie wird salzig', 'Sie wird blau', 'A', 'easy', 'Durch das Reifegas Ethylen wandelt sich Stärke in Zucker um, die Schale bekommt braune Punkte – perfekt für Bananenbrot!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert mit einer Banane, wenn sie auf dem Obstteller zu lange liegt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Getränk bestellen viele im Café, wenn sie sich nicht zwischen Kaffee und Kakao entscheiden?', 'Latte Drama', 'Caffè Mocha', 'Espresso Solo', 'Tee Macchiato', 'B', 'easy', 'Ein Caffè Mocha (oder Mocaccino) vereint Espresso, heiße Milch und Schokoladensirup oder Kakao.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Getränk bestellen viele im Café, wenn sie sich nicht zwischen Kaffee und Kakao entscheiden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was liegt im Herbst in Massen auf Gehwegen und sorgt bei der Stadtreinigung für Hochbetrieb?', 'Erlaub', 'Urlaub', 'Falllaub', 'Glaub', 'C', 'easy', 'Das bunte Herbstlaub sieht im Park wunderschön aus, wird aber bei Regen auf dem Gehweg ganz schön rutschig.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was liegt im Herbst in Massen auf Gehwegen und sorgt bei der Stadtreinigung für Hochbetrieb?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte deutsche Fluss hat denselben Namen wie ein Wort für „sauber / pur“?', 'Die Elbe', 'Die Weser', 'Die Oder', 'Der Rhein', 'D', 'easy', 'Gesprochen klingt „Rhein“ exakt wie „rein“ – sprachgeschichtlich kommt der Flussname aber vom keltischen Wort für „fließen“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte deutsche Fluss hat denselben Namen wie ein Wort für „sauber / pur“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was sucht man sprichwörtlich vergeblich im großen Heuhaufen?', 'Die Stecknadel', 'Den Rasenmäher', 'Die Gießkanne', 'Den Schubkarren', 'A', 'easy', '„Die Nadel im Heuhaufen suchen“ beschreibt seit Jahrhunderten eine nahezu aussichtslose Suche.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was sucht man sprichwörtlich vergeblich im großen Heuhaufen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine Bürohelfer trägt einen Namen, der im Garten ganz anders aussieht?', 'Der Rasenhefter', 'Die Büroklammer', 'Der Lochspaten', 'Die Tackerharke', 'B', 'easy', 'Die schlichte gebogene Draht-Büroklammer hält Zettel zusammen – und taucht als Symbol in jedem E-Mail-Programm für Anhänge auf.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine Bürohelfer trägt einen Namen, der im Garten ganz anders aussieht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was sollte man im Schwimmbad unbedingt einpacken, um nach dem Duschen nicht zu tropfen?', 'Ein Fußbuch', 'Ein Armheft', 'Ein Handtuch', 'Ein Beinblatt', 'C', 'easy', 'Ein klassisches Wortspiel aus dem Alltag: Handtuch – und nebenbei laut „Per Anhalter durch die Galaxis“ das nützlichste Objekt im Universum!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was sollte man im Schwimmbad unbedingt einpacken, um nach dem Duschen nicht zu tropfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Musikinstrument klingt vom Namen her fast so, als würde man jemanden anmeckern?', 'Die Motzflöte', 'Die Nörgelharfe', 'Die Zankgeige', 'Die Bratsche', 'D', 'easy', 'Die Bratsche (Viola) stammt sprachlich vom italienischen „viola da braccio“ (Armgeige) – und hat nichts mit „bratschen“ zu tun.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Musikinstrument klingt vom Namen her fast so, als würde man jemanden anmeckern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wenn ein Zug „pünktlich auf die Minute“ abfährt, dann verlässt er den Bahnhof …?', 'nach Fahrplan', 'nach Bauchgefühl', 'nach Mondphase', 'nach Losverfahren', 'A', 'easy', 'In Deutschland gilt ein Fernzug bei der Deutschen Bahn statistisch übrigens bis 5 Minuten und 59 Sekunden Verspätung noch als pünktlich.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wenn ein Zug „pünktlich auf die Minute“ abfährt, dann verlässt er den Bahnhof …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Ohrwurm“, den man stundenlang nicht mehr loswird?', 'Er frisst Kopfhörer', 'Es ist eine Melodie', 'Er lebt im Kissen', 'Es ist ein Käfer', 'B', 'easy', 'Gegen einen hartnäckigen musikalischen Ohrwurm hilft es laut Forschung oft, das Lied einmal bewusst bis zum allerletzten Ton zu Ende zu hören!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Ohrwurm“, den man stundenlang nicht mehr loswird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beliebte Eissorte trägt den Namen eines kleinen, runden italienischen Gebäcks?', 'Stracciatella', 'Malaga-Eis', 'Amarettini', 'Pistazie', 'C', 'easy', 'Amarettini sind knusprige italienische Mandelmakronen, die zerbröselt wunderbar in Eis und Desserts passen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beliebte Eissorte trägt den Namen eines kleinen, runden italienischen Gebäcks?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer morgens „mit dem linken Fuß zuerst“ aufsteht, hat der Redensart nach meistens …?', 'einen Krampf', 'kalte Socken', 'neue Schuhe', 'schlechte Laune', 'D', 'easy', 'Im alten Aberglauben galt die linke Seite als Unglücksseite – deshalb soll man den Tag lieber mit rechts beginnen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer morgens „mit dem linken Fuß zuerst“ aufsteht, hat der Redensart nach meistens …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was hat ein echter „Blumenkohl“ auf jeden Fall, obwohl er gar nicht bunt blüht?', 'Kleine Röschen', 'Scharfe Dornen', 'Lange Ranken', 'Blaue Blüten', 'A', 'easy', 'Die weißen „Röschen“ des Blumenkohls sind botanisch tatsächlich noch ungeöffnete, dicht gedrängte Blütenknospen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was hat ein echter „Blumenkohl“ auf jeden Fall, obwohl er gar nicht bunt blüht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Verkehrsschild ist achteckig, knallrot und verlangt einen kompletten Halt?', 'Das Geh-Schild', 'Das Stoppschild', 'Das Lauf-Schild', 'Das Fahr-Schild', 'B', 'easy', 'Das Stoppschild ist weltweit das einzige achteckige Verkehrsschild, damit man es selbst bei starkem Schnee oder von hinten sofort erkennt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Verkehrsschild ist achteckig, knallrot und verlangt einen kompletten Halt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Wort fehlt im berühmten Sprichwort: „Aller guten Dinge sind …“?', 'zwei', 'vier', 'drei', 'fünf', 'C', 'easy', 'Der Spruch stammt aus der mittelalterlichen Rechtspflege, wo wichtige Gerichtsversammlungen („Ding“) dreimal im Jahr stattfanden.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Wort fehlt im berühmten Sprichwort: „Aller guten Dinge sind …“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bekommt man im Restaurant, wenn man nach dem Essen sagt: „Die Rechnung bitte“?', 'Einen Taschenrechner', 'Eine Matheaufgabe', 'Einen Rechenschieber', 'Den Zahlungsbeleg', 'D', 'easy', 'Im Deutschen sagen viele auch charmant „Zahlen, bitte!“ – die Rechnung listet alle bestellten Speisen und Getränke auf.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bekommt man im Restaurant, wenn man nach dem Essen sagt: „Die Rechnung bitte“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier ist im Sprichwort berühmt dafür, dass man es „nicht im Sack kaufen“ sollte?', 'Die Katze', 'Den Hamster', 'Den Dackel', 'Das Ferkel', 'A', 'easy', 'Früher schmuggelten betrügerische Händler auf Märkten manchmal eine billige Katze statt eines teuren Ferkels im zugebundenen Sack unter!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier ist im Sprichwort berühmt dafür, dass man es „nicht im Sack kaufen“ sollte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Womit lässt sich ein hartnäckiger Knoten im Schnürsenkel am ehesten wieder lösen?', 'Mit Haarspray', 'Mit Geduld', 'Mit Klebstoff', 'Mit Rasierschaum', 'B', 'easy', 'Ziehen macht den Knoten nur noch fester – mit etwas Geduld und sanftem Schieben lockert er sich viel schneller.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Womit lässt sich ein hartnäckiger Knoten im Schnürsenkel am ehesten wieder lösen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was befindet sich im Zentrum eines echten amerikanischen Donuts fast immer?', 'Eine Kirsche', 'Ein Keks', 'Ein Loch', 'Eine Nuss', 'C', 'easy', 'Durch das Loch in der Mitte gart der Donut beim Frittieren gleichmäßig durch, statt außen zu verbrennen und innen roh zu bleiben!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was befindet sich im Zentrum eines echten amerikanischen Donuts fast immer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Küchengerät heißt so, als würde es besonders laut toasten – nein, bräunen?', 'Der Röster-Max', 'Der Brot-Grill', 'Der Knusperer', 'Der Toaster', 'D', 'easy', 'Der elektrische Pop-up-Toaster wurde 1919 in den USA erfunden und macht weiches Weißbrot in zwei Minuten goldbraun.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Küchengerät heißt so, als würde es besonders laut toasten – nein, bräunen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „die Flinte ins Korn wirft“, tut im übertragenen Sinn genau was?', 'Er gibt auf', 'Er geht ernten', 'Er backt Brot', 'Er geht jagen', 'A', 'easy', 'Früher warfen fliehende Soldaten ihre schwere Flinte ins hohe Getreidefeld, um schneller weglaufen zu können.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „die Flinte ins Korn wirft“, tut im übertragenen Sinn genau was?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Obst teilt sich seinen Namen mit einer beliebten leuchtenden Farbe?', 'Die Banane', 'Die Orange', 'Die Kirsche', 'Die Melone', 'B', 'easy', 'Tatsächlich war zuerst die Frucht da – bevor Orangen nach Europa kamen, nannte man die Farbe im Deutschen einfach „Gelbrot“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Obst teilt sich seinen Namen mit einer beliebten leuchtenden Farbe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht ein „Schlafwandler“, der seinem Namen alle Ehre macht?', 'Er schnarcht laut', 'Er zählt Schafe', 'Er geht im Schlaf', 'Er schläft im Bus', 'C', 'easy', 'Beim Schlafwandeln (Somnambulismus) ist der Körper wach genug zum Gehen, während das Bewusstsein noch im Tiefschlaf steckt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht ein „Schlafwandler“, der seinem Namen alle Ehre macht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte deutsche Komponist hat einen Nachnamen, der nach einem kleinen Flüsschen klingt?', 'Mozart', 'Beethoven', 'Schubert', 'Bach', 'D', 'easy', 'Beethoven soll über Johann Sebastian Bach bewundernd gesagt haben: „Nicht Bach, sondern Meer sollte er heißen!“'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte deutsche Komponist hat einen Nachnamen, der nach einem kleinen Flüsschen klingt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Platzregen“, der im Sommer oft ganz plötzlich vom Himmel prasselt?', 'Starker Schauer', 'Regen auf Plätzen', 'Leiser Nieselregen', 'Hagel aus Eis', 'A', 'easy', 'Ein Platzregen geht meist kurz, aber extrem heftig nieder – so als würde oben am Himmel ein riesiger Eimer umkippen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Platzregen“, der im Sommer oft ganz plötzlich vom Himmel prasselt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Tier trägt im Namen eine große europäische Stadt?', 'Der Pariser Fuchs', 'Der Berner Sennenhund', 'Die Kölner Maus', 'Der Wiener Dachs', 'B', 'easy', 'Der gutmütige, dreifarbige Berner Sennenhund stammt aus dem Kanton Bern in der Schweiz.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Tier trägt im Namen eine große europäische Stadt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Wochenendhaus“, wenn man den Namen wörtlich nimmt?', 'Es steht nur sonntags da', 'Es hat genau zwei Zimmer', 'Man nutzt es zur Erholung', 'Es liegt immer am Wasser', 'C', 'easy', 'Ob im Grünen oder am See: Ein Wochenendhaus dient für kurze Auszeiten vom hektischen Stadtalltag.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Wochenendhaus“, wenn man den Namen wörtlich nimmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Sommer-Möbelstück trägt im Namen eine gemütliche Liegeposition?', 'Der Stehstuhl', 'Der Rennstuhl', 'Der Hüpfstuhl', 'Der Liegestuhl', 'D', 'easy', 'Auf Balkon, Terrasse oder am Strand gehört der klappbare Liegestuhl fest zum Sommer dazu.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Sommer-Möbelstück trägt im Namen eine gemütliche Liegeposition?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert im Sprichwort, wenn „viele Köche“ gleichzeitig am selben Topf stehen?', 'Sie verderben den Brei', 'Sie sparen viel Zeit', 'Sie kochen drei Gänge', 'Sie putzen die Küche', 'A', 'easy', 'Wenn jeder ohne Absprache nachwürzt und umrührt, geht das Ergebnis am Ende meistens schief.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert im Sprichwort, wenn „viele Köche“ gleichzeitig am selben Topf stehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Gebäck klingt ein bisschen so, als würde man jemandem einen kleinen Schubs geben?', 'Der Schupfnudel-Keks', 'Der Windbeutel', 'Der Stoßkuchen', 'Der Schubser', 'B', 'easy', 'Ein luftiger Windbeutel aus Brandteig mit Sahne hat natürlich gar nichts mit Wind zu tun – er ist innen einfach herrlich hohl und leicht!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Gebäck klingt ein bisschen so, als würde man jemandem einen kleinen Schubs geben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Fußball ein „Eigentor“?', 'Das Tor im eigenen Garten', 'Ein besonders schönes Tor', 'Ein Treffer ins eigene Netz', 'Das erste Tor des Spiels', 'C', 'easy', 'Auch außerhalb des Stadions nennt man ein Missgeschick, mit dem man sich selbst schadet, treffend ein „klassisches Eigentor“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Fußball ein „Eigentor“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Licht flackert auf einer Geburtstagstorte, bevor man sich etwas wünscht?', 'Die Taschenlampe', 'Die Lichterkette', 'Die Straßenlaterne', 'Die Geburtstagskerze', 'D', 'easy', 'Wenn man alle Kerzen auf der Torte mit einem einzigen Atemzug auspustet, soll der geheime Wunsch in Erfüllung gehen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Licht flackert auf einer Geburtstagstorte, bevor man sich etwas wünscht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „auf dem Schlauch steht“, hat im Alltag meistens genau welches Problem?', 'Er versteht etwas nicht', 'Er gießt den Rasen', 'Er flickt sein Rad', 'Er löscht ein Feuer', 'A', 'easy', 'So wie kein Wasser fließt, wenn jemand auf dem Gartenschlauch steht, stockt kurz die Gedankenleitung im Kopf.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „auf dem Schlauch steht“, hat im Alltag meistens genau welches Problem?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Gericht aus Italien hat einen Namen, der im Deutschen fast nach einer Drohung klingt?', 'Spaghetti Napoli', 'Penne all’Arrabbiata', 'Pasta Alfredo', 'Lasagne al Forno', 'B', 'easy', '„Arrabbiata“ heißt wörtlich „wütend / zornig“ – wegen der feurigen Chilischoten in der Tomatensauce!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Gericht aus Italien hat einen Namen, der im Deutschen fast nach einer Drohung klingt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Eselsohr“ in einem gelesenen Taschenbuch?', 'Es ist aus Plüsch', 'Es riecht nach Heu', 'Eine geknickte Ecke', 'Ein buntes Lesezeichen', 'C', 'easy', 'Bücherliebhaber grausen sich vor geknickten Seitenecken, pragmatische Leser nutzen sie heimlich als schnelles Lesezeichen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Eselsohr“ in einem gelesenen Taschenbuch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Tier trägt im Namen eine kleine, runde Frucht?', 'Der Apfelbär', 'Der Birnenfuchs', 'Die Pflaumenmaus', 'Der Kirschkernbeißer', 'D', 'easy', 'Der Kernbeißer (oft Kirschkernbeißer genannt) hat einen so kräftigen Schnabel, dass er tatsächlich harte Kirschkerne knacken kann!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Tier trägt im Namen eine kleine, runde Frucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht jemand, der „den Faden verliert“?', 'Er weiß nicht mehr weiter', 'Er kauft neue Wolle', 'Er näht einen Knopf an', 'Er strickt einen Schal', 'A', 'easy', 'Im Gespräch oder Vortrag den roten Faden zu verlieren passiert den besten Rednern – kurz durchatmen hilft immer.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht jemand, der „den Faden verliert“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Gebäck heißt auf Deutsch fast so wie ein kleines, schläfriges Nagetier?', 'Der Hamsterkeks', 'Das Hörnchen', 'Die Mäusebrezel', 'Der Biberzopf', 'B', 'easy', 'Ein knuspriges Butterhörnchen am Morgen – nicht verwandt mit dem Eichhörnchen im Park!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Gebäck heißt auf Deutsch fast so wie ein kleines, schläfriges Nagetier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „das Handtuch wirft“, beendet damit meistens …?', 'die Sauna', 'den Strandtag', 'einen Kampf', 'das Waschen', 'C', 'easy', 'Beim Boxen wirft der Trainer das Handtuch in den Ring, um seinen erschöpften Boxer zu schützen und den Kampf abzubrechen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „das Handtuch wirft“, beendet damit meistens …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was trägt ein klassischer „Schneemann“ in Kinderbüchern fast immer als Nase?', 'Eine Gurke', 'Eine Banane', 'Eine Brezel', 'Eine Möhre', 'D', 'easy', 'Mit zwei Kohlestücken als Augen, einem alten Topf als Hut und einer spitzen Karotte als Nase ist der Winterklassiker komplett.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was trägt ein klassischer „Schneemann“ in Kinderbüchern fast immer als Nase?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Beruf arbeitet zwar täglich mit „Mäusen“, hat aber selten mit Haustieren zu tun?', 'Der Programmierer', 'Der Kammerjäger', 'Der Tierpfleger', 'Der Biologe', 'A', 'easy', 'Die Computermaus bekam ihren Namen in den 1960ern übrigens tatsächlich wegen ihres kleinen Kabels, das wie ein Mäuseschwanz aussah!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Beruf arbeitet zwar täglich mit „Mäusen“, hat aber selten mit Haustieren zu tun?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Gegenteil von „Geiz“, wenn jemand besonders gern teilt?', 'Kleinzügigkeit', 'Großzügigkeit', 'Mittelzügigkeit', 'Kurzzügigkeit', 'B', 'easy', 'Großzügige Menschen geben gern – egal ob Zeit, Lob oder eine extra Kugel Eis.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Gegenteil von „Geiz“, wenn jemand besonders gern teilt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Kinderspiel ruft man aus, wenn man jemanden hinter dem Baum gefunden hat?', 'Schachmatt!', 'Bingo!', 'Ich hab dich!', 'Mau-Mau!', 'C', 'easy', 'Beim Verstecken gilt es, laut „1, 2, 3 – Eckstein, alles muss versteckt sein“ zu rufen, bevor die große Suche losgeht.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Kinderspiel ruft man aus, wenn man jemanden hinter dem Baum gefunden hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was hat ein „Klavier“, das man auch bei einem strengen Türschloss gut gebrauchen kann?', 'Einen Riegel', 'Einen Knauf', 'Eine Klinke', 'Einen Schlüssel', 'D', 'easy', 'Auf den Notenblättern für Klavier stehen ganz links immer der Violin- und der Bassschlüssel!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was hat ein „Klavier“, das man auch bei einem strengen Türschloss gut gebrauchen kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „auf Wolke sieben schwebt“, ist laut Redewendung gerade …?', 'frisch verliebt', 'im Flugzeug', 'auf dem Berg', 'im Heißluftballon', 'A', 'easy', 'Die Zahl Sieben galt schon in der Antike als Glückszahl der Vollkommenheit – auf Wolke sieben ist man überglücklich.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „auf Wolke sieben schwebt“, ist laut Redewendung gerade …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Kleidungsstück gibt es laut Sprichwort oft auch im übertragenen Sinn als „aus den … hauen“?', 'Aus den Hüten', 'Aus den Socken', 'Aus den Schals', 'Aus den Mänteln', 'B', 'easy', 'Wenn etwas jemanden „aus den Socken haut“, ist er völlig verblüfft oder begeistert.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Kleidungsstück gibt es laut Sprichwort oft auch im übertragenen Sinn als „aus den … hauen“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bekommt man an der Kasse im Supermarkt, wenn man bar mit einem großen Schein bezahlt?', 'Tauschgeld', 'Leihgeld', 'Wechselgeld', 'Spargeld', 'C', 'easy', 'Obwohl man heute oft mit Karte oder Handy zahlt, gehört das Klimpern von Wechselgeld noch immer zum Alltag.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bekommt man an der Kasse im Supermarkt, wenn man bar mit einem großen Schein bezahlt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Tag der Woche trägt im Deutschen den Namen der genau mittleren Position?', 'Montag', 'Freitag', 'Donnerstag', 'Mittwoch', 'D', 'easy', 'Früher war der Sonntag der erste Tag der Woche – genau deshalb liegt der Mittwoch als vierter Tag exakt in der Mitte!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Tag der Woche trägt im Deutschen den Namen der genau mittleren Position?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht ein „Schirmherr“ bei einem großen Sportfest oder Wohltätigkeitskonzert?', 'Er übernimmt den Schutz', 'Er verkauft Regenschirme', 'Er baut Zelte auf', 'Er meldet das Wetter', 'A', 'easy', 'Ein Schirmherr (oder eine Schirmherrin) verleiht einer Veranstaltung durch seinen bekannten Namen Gewicht und öffentliche Aufmerksamkeit.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht ein „Schirmherr“ bei einem großen Sportfest oder Wohltätigkeitskonzert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Spielzeug dreht sich blitzschnell auf einer winzigen Spitze, ohne umzufallen?', 'Der Würfel', 'Der Kreisel', 'Der Kegel', 'Der Quader', 'B', 'easy', 'Durch die Drehimpulserhaltung bleibt ein schneller Kreisel wie von Zauberhand stabil auf seiner Spitze stehen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Spielzeug dreht sich blitzschnell auf einer winzigen Spitze, ohne umzufallen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Blinder Passagier“ auf einem Kreuzfahrtschiff?', 'Ein Gast mit Sonnenbrille', 'Ein müder Kapitän', 'Ein Reisender ohne Ticket', 'Ein Gast im dunklen Deck', 'C', 'easy', 'Ein blinder Passagier schleicht sich heimlich ohne Fahrschein an Bord – früher oft in Frachträumen oder Rettungsbooten.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Blinder Passagier“ auf einem Kreuzfahrtschiff?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Küchenkraut hat einen Namen, der fast wie ein liebevoller Spitzname für Peter klingt?', 'Majoran', 'Estragon', 'Oregano', 'Petersilie', 'D', 'easy', 'Der Name Petersilie stammt allerdings gar nicht von Peter, sondern vom griechischen „petroselinon“ (Felsensellerie)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Küchenkraut hat einen Namen, der fast wie ein liebevoller Spitzname für Peter klingt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „die Kurve kratzt“, tut in der Umgangssprache genau was?', 'Er macht sich davon', 'Er putzt die Straße', 'Er fährt Autorennen', 'Er malt einen Kreis', 'A', 'easy', '„Die Kurve kratzen“ heißt schlicht verschwinden oder schnell abhauen – „gerade noch die Kurve kriegen“ bedeutet dagegen, etwas in letzter Sekunde zu retten.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „die Kurve kratzt“, tut in der Umgangssprache genau was?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Gebäck hat eine geschlungene Form mit genau drei Löchern?', 'Das Baguette', 'Die Brezel', 'Das Ciabatta', 'Die Semmel', 'B', 'easy', 'Die charakteristischen gekreuzten Ärmchen der Brezel sollen der Legende nach an verschränkte Arme beim Beten erinnern.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Gebäck hat eine geschlungene Form mit genau drei Löchern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Schaltjahr“, das alle vier Jahre im Kalender auftaucht?', 'Es hat 13 Monate', 'Der Mai hat 32 Tage', 'Es hat den 29. Februar', 'Die Woche hat 8 Tage', 'C', 'easy', 'Weil die Erde rund 365 Tage und 6 Stunden um die Sonne braucht, gleichen wir diese Vierteltage alle vier Jahre am 29. Februar aus.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Schaltjahr“, das alle vier Jahre im Kalender auftaucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine Trick hilft laut Oma oft gegen einen hartnäckigen Schluckauf?', 'Laute Musik hören', 'Auf einem Bein stehen', 'Einen Apfel schälen', 'Kurz Luft anhalten', 'D', 'easy', 'Durch kurzes Luftanhalten steigt der CO₂-Gehalt im Blut leicht an, was oft das verkrampfte Zwerchfell wieder beruhigt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine Trick hilft laut Oma oft gegen einen hartnäckigen Schluckauf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Pechvogel“ im normalen Alltag?', 'Jemand mit viel Missgeschick', 'Ein schwarzer Rabe im Park', 'Ein Vogel auf Teerstraßen', 'Ein dunkler Zugvogel', 'A', 'easy', 'Früher fingen Vogelfänger Vögel mit klebrigen „Pechruten“ – wer daran kleben blieb, hatte sprichwörtlich Pech!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Pechvogel“ im normalen Alltag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beliebte Süßigkeit trägt im Namen ein niedliches kleines Waldtier?', 'Fuchskuchen', 'Gummibärchen', 'Igelbonbon', 'Dachschokolade', 'B', 'easy', 'Hans Riegel aus Bonn („Haribo“) erfand 1922 den „Tanzbären“, aus dem später die weltberühmten Goldbären wurden.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beliebte Süßigkeit trägt im Namen ein niedliches kleines Waldtier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was sucht ein Tourist in einer fremden Stadt, wenn er nach dem „Wahrzeichen“ fragt?', 'Das nächste Amt', 'Die beste Bäckerei', 'Das typische Bauwerk', 'Den größten Parkplatz', 'C', 'easy', 'Für Paris ist es der Eiffelturm, für Köln der Dom und für Berlin das Brandenburger Tor.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was sucht ein Tourist in einer fremden Stadt, wenn er nach dem „Wahrzeichen“ fragt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort passt in das bekannte Sprichwort: „Morgenstund hat … im Mund“?', 'Zimt', 'Honig', 'Silber', 'Gold', 'D', 'easy', 'Das Sprichwort lobt den frühen Start in den Tag – auch wenn Nachteulen da gern entschieden widersprechen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort passt in das bekannte Sprichwort: „Morgenstund hat … im Mund“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert im Sprichwort, wenn man „Öl ins Feuer gießt“?', 'Ein Streit wird noch schlimmer', 'Die Suppe wird schön cremig', 'Das Feuer geht sofort aus', 'Der Grill riecht besonders gut', 'A', 'easy', 'Statt zu beruhigen, heizt man einen ohnehin schon hitzigen Konflikt mit unbedachten Bemerkungen noch weiter an.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert im Sprichwort, wenn man „Öl ins Feuer gießt“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Möbelstück hat zwar „Flügel“, kann aber trotzdem kein Stück fliegen?', 'Der Schrank', 'Der Konzertflügel', 'Das Bücherregal', 'Die Kommode', 'B', 'easy', 'Der große Konzertflügel trägt seinen Namen wegen seiner geschwungenen, an einen Vogelflügel erinnernden Form.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Möbelstück hat zwar „Flügel“, kann aber trotzdem kein Stück fliegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Grünschnabel“ in der deutschen Umgangssprache?', 'Ein exotischer Papagei', 'Ein frischer Salat', 'Ein unerfahrener Neuling', 'Ein kleiner Frosch', 'C', 'easy', 'Bei manchen Jungvögeln ist der Schnabel kurz nach dem Schlüpfen noch weich und grünlich-gelb – daher der Ausdruck für blutige Anfänger.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Grünschnabel“ in der deutschen Umgangssprache?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gericht trägt im Namen eine kleine, flache „Pfanne“?', 'Der Topfkuchen', 'Der Ofenkuchen', 'Der Blechkuchen', 'Der Pfannkuchen', 'D', 'easy', 'Achtung, regionale Falle: In Berlin ist ein „Pfannkuchen“ der gefüllte Berliner, während der flache Fladen dort „Eierkuchen“ heißt!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gericht trägt im Namen eine kleine, flache „Pfanne“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet es, wenn ein Film „ab 0 Jahren freigegeben“ ist?', 'Alle dürfen ihn sehen', 'Niemand darf ihn sehen', 'Nur Babys dürfen rein', 'Der Eintritt ist gratis', 'A', 'easy', 'Die weiße FSK-0-Plakette bedeutet schlicht: Ohne Altersbeschränkung für die ganze Familie geeignet.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet es, wenn ein Film „ab 0 Jahren freigegeben“ ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher einzelne Buchstabe macht aus einer schlichten „Maus“ sofort ein gemütliches „Haus“?', 'Ein großes B', 'Ein großes H', 'Ein großes R', 'Ein großes L', 'B', 'easy', 'Tauscht man nur das M am Anfang gegen ein H aus, wird aus der kleinen Maus im Nu ein ganzes Haus!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher einzelne Buchstabe macht aus einer schlichten „Maus“ sofort ein gemütliches „Haus“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was trägt ein klassischer „Briefträger“ trotz Smartphone-Zeitalter noch immer täglich aus?', 'E-Mails', 'SMS-Texte', 'Postsendungen', 'Podcasts', 'C', 'easy', 'Von Rechnungen über Postkarten bis zu kleinen Päckchen landet noch immer jede Menge analoge Post im Briefkasten.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was trägt ein klassischer „Briefträger“ trotz Smartphone-Zeitalter noch immer täglich aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „die Kirche im Dorf lässt“, beweist damit vor allem …?', 'großen Glauben', 'starke Muskeln', 'gute Ortskenntnis', 'gesundes Augenmaß', 'D', 'easy', '„Lass mal die Kirche im Dorf!“ mahnt charmant dazu, nicht maßlos zu übertreiben und auf dem Boden der Tatsachen zu bleiben.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „die Kirche im Dorf lässt“, beweist damit vor allem …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Tier hat zwar das Wort „Schwein“ im Namen, lebt aber oft im Kinderzimmer?', 'Das Meerschweinchen', 'Das Wildschwein', 'Das Warzenschwein', 'Das Hausschwein', 'A', 'easy', 'Meerschweinchen stammen aus Südamerika und kamen per Schiff „übers Meer“ nach Europa – und weil sie leise quieken, nannte man sie Meerschweinchen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Tier hat zwar das Wort „Schwein“ im Namen, lebt aber oft im Kinderzimmer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht ein „Stubenhocker“ am liebsten an einem freien Wochenende?', 'Auf Berge klettern', 'Gemütlich daheim bleiben', 'Im Meer schwimmen', 'Durch Wälder joggen', 'B', 'easy', 'Ein Stubenhocker zieht das warme Sofa, ein gutes Buch oder eine Serie jedem großen Outdoor-Abenteuer vor.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht ein „Stubenhocker“ am liebsten an einem freien Wochenende?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gewächs im Garten hat einen Namen, der nach einem wilden Raubtier klingt?', 'Die Bärentulpe', 'Die Tigerrose', 'Der Löwenzahn', 'Die Wolfsnelke', 'C', 'easy', 'Seinen Namen hat der Löwenzahn von den tief gezackten Blättern, die an die spitzen Zähne eines Löwen erinnern.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gewächs im Garten hat einen Namen, der nach einem wilden Raubtier klingt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was sollte man laut Sprichwort niemals „auf die lange Bank schieben“?', 'Das Sofakissen', 'Den Rucksack', 'Die Gießkanne', 'Wichtige Aufgaben', 'D', 'easy', 'Früher lagen unerledigte Gerichtsakten tatsächlich auf langen hölzernen Sitzbänken – wer sie dorthin schob, vertagte sie auf unbestimmte Zeit.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was sollte man laut Sprichwort niemals „auf die lange Bank schieben“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Kleidungsstück heißt auf Englisch wie ein kleiner Sprung?', 'Der Jumper', 'Der Runner', 'Der Walker', 'Der Dancer', 'A', 'easy', 'Im britischen Englisch ist „jumper“ das ganz normale Alltagswort für Pullover.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Kleidungsstück heißt auf Englisch wie ein kleiner Sprung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet es, wenn jemand im Restaurant sagt: „Es geht auf mich“?', 'Mir ist gerade kalt', 'Ich zahle die Rechnung', 'Ich koche das Essen', 'Ich gehe schon mal vor', 'B', 'easy', 'Ein Satz, den man am Ende eines schönen Abendessens mit Freunden immer besonders gern hört!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet es, wenn jemand im Restaurant sagt: „Es geht auf mich“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche runde Frucht hat den Spitznamen „Liebesapfel“, gehört aber fest auf jede Pizza?', 'Die Kirsche', 'Die Pflaume', 'Die Tomate', 'Die Feige', 'C', 'easy', 'In Österreich heißt die Tomate bis heute liebevoll „Paradeiser“ – kurz für Paradiesapfel.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche runde Frucht hat den Spitznamen „Liebesapfel“, gehört aber fest auf jede Pizza?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „alle Hände voll zu tun“ hat, ist im Moment …?', 'im Urlaub', 'beim Friseur', 'im Kinosaal', 'voll im Stress', 'D', 'easy', 'Wer alle Hände voll zu tun hat, weiß vor lauter Arbeit kaum, wo er zuerst anpacken soll.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „alle Hände voll zu tun“ hat, ist im Moment …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Brettspiel hat zwar einen König und eine Dame, aber gar keine Spielkarten?', 'Schach', 'Skat', 'Poker', 'Mau-Mau', 'A', 'easy', 'Auf den 64 Feldern des Schachbretts treten je 16 Figuren gegeneinander an – ganz ohne Karten und ohne Würfelglück.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Brettspiel hat zwar einen König und eine Dame, aber gar keine Spielkarten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Nachtschwärmer“ in der Großstadt?', 'Ein bunter Schmetterling', 'Jemand, der nachts ausgeht', 'Ein leiser Straßenkehrer', 'Ein später Nachtbus', 'B', 'easy', 'Nachtschwärmer genießen Cafés, Konzerte und Clubs, wenn Frühaufsteher längst tief schlafen – und auch ein echtes Insekt heißt übrigens so!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Nachtschwärmer“ in der Großstadt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Satzzeichen beendet eine ganz normale Frage wie diese hier?', 'Das Komma', 'Der Doppelpunkt', 'Das Fragezeichen', 'Das Ausrufezeichen', 'C', 'easy', 'Das Fragezeichen entstand vermutlich aus dem lateinischen Wort „quaestio“ (Frage), abgekürzt als kleines Q über einem o!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Satzzeichen beendet eine ganz normale Frage wie diese hier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist bei einer digitalen Uhr garantiert niemals zu sehen?', 'Ein Uhrzeiger', 'Eine Ziffer', 'Ein Doppelpunkt', 'Eine Minute', 'A', 'easy', 'Digitaluhren zeigen die Zeit nur mit Ziffern an – Zeiger gibt es ausschließlich auf klassischen Analoguhren.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist bei einer digitalen Uhr garantiert niemals zu sehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gewürz passt zwar super zu Zimt, hat aber mit „Männern“ nichts zu tun?', 'Pfeffermann', 'Kardamom', 'Salzmann', 'Zuckermann', 'B', 'easy', 'Kardamom ist das aromatische Herzstück von Chai-Tee, Lebkuchen und schwedischen Kanelbullar.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gewürz passt zwar super zu Zimt, hat aber mit „Männern“ nichts zu tun?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „seinen Senf dazugibt“, tut im Gespräch genau was?', 'Er deckt den Tisch', 'Er grillt Würstchen', 'Er redet ungefragt mit', 'Er kocht eine Sauce', 'C', 'easy', 'Im 17. Jahrhundert reichten Wirte teuren Senf zu fast jedem Gericht dazu, um es aufzuwerten – ob der Gast wollte oder nicht!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „seinen Senf dazugibt“, tut im Gespräch genau was?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Körperteil „läuft“ bei einer Erkältung, obwohl es gar keine Beine hat?', 'Das Ohr', 'Der Ellbogen', 'Das Kinn', 'Die Nase', 'D', 'easy', 'Eine laufende Nase hilft dem Körper tatsächlich dabei, Erkältungsviren wieder aus den Schleimhäuten hinauszuspülen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Körperteil „läuft“ bei einer Erkältung, obwohl es gar keine Beine hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht jemand, der „den Braten riecht“?', 'Er ahnt eine Falle', 'Er steht am Ofen', 'Er hat großen Hunger', 'Er lobt den Koch', 'A', 'easy', 'Wer den Braten riecht, durchschaut blitzschnell eine versteckte Absicht oder einen heimlichen Trick.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht jemand, der „den Braten riecht“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Möbelstück hat zwar eine „Lehne“, borgt einem aber niemals Geld?', 'Der Tisch', 'Der Sessel', 'Der Hocker', 'Das Regal', 'B', 'easy', 'Rückenlehne und Armlehnen machen den Sessel gemütlich – Geld leihen kann man sich bei ihm leider nicht.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Möbelstück hat zwar eine „Lehne“, borgt einem aber niemals Geld?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Holzweg“, auf dem man sich laut Sprichwort manchmal befindet?', 'Er ist gepflastert', 'Er führt ans Meer', 'Er führt ins Nichts', 'Er ist sehr breit', 'C', 'easy', 'Forstarbeiter nutzten Holzwege nur zum Abtransport von Baumstämmen – sie endeten mitten im Wald und führten in keinen Ort!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Holzweg“, auf dem man sich laut Sprichwort manchmal befindet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Kleidungsstück darf man beim Anziehen von Schuhen oft gar nicht vergessen?', 'Den Handschuh', 'Den Schal', 'Die Mütze', 'Die Socke', 'D', 'easy', 'Und geheimnisvollerweise verschwindet eine einzelne Socke fast nach jeder dritten Waschladung spurlos in der Waschmaschine!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Kleidungsstück darf man beim Anziehen von Schuhen oft gar nicht vergessen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert im Sprichwort, wenn man „zwei Fliegen mit einer Klappe schlägt“?', 'Man löst zwei Dinge zugleich', 'Man verliert seine Klatsche', 'Man macht doppelte Arbeit', 'Man öffnet zwei Fenster', 'A', 'easy', 'Effizienter geht es kaum: Mit einer einzigen Handlung erledigt man gleich zwei Aufgaben auf einmal.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert im Sprichwort, wenn man „zwei Fliegen mit einer Klappe schlägt“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gemüse hat zwar „Köpfe“, denkt aber trotzdem nicht nach?', 'Die Gurke', 'Der Kopfsalat', 'Die Bohne', 'Die Erbse', 'B', 'easy', 'Neben dem Kopfsalat spricht man in der Küche auch bei Weißkohl, Rotkohl und Knoblauch von ganzen Köpfen oder Knollen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gemüse hat zwar „Köpfe“, denkt aber trotzdem nicht nach?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „wie ein Rohrspatz schimpft“, ist in diesem Moment …?', 'besonders leise', 'total fröhlich', 'sehr laut wütend', 'völlig entspannt', 'C', 'easy', 'Der echte Rohrsänger (Rohrspatz) im Schilf zwitschert nämlich erstaunlich laut und anhaltend, wenn jemand seinem Nest zu nahe kommt!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „wie ein Rohrspatz schimpft“, ist in diesem Moment …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was liegt im Badezimmer meistens neben dem Waschbecken, obwohl es ein Stück „Seife“ sein kann?', 'Die Zahnbürste', 'Der Kamm', 'Die Schere', 'Der Seifenspender', 'D', 'easy', 'Ob festes Seifenstück oder praktischer Seifenspender – Händewaschen gehört fest zur Hygiene.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was liegt im Badezimmer meistens neben dem Waschbecken, obwohl es ein Stück „Seife“ sein kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Sprichwort warnt davor, „den Tag nicht vor dem … zu loben“?', 'Abend', 'Mittag', 'Morgen', 'Frühstück', 'A', 'easy', 'Erst wenn alles wirklich geschafft ist, sollte man feiern – bis zum Abend kann schließlich noch viel passieren.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Sprichwort warnt davor, „den Tag nicht vor dem … zu loben“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Bücherwurm“ im echten Leben meistens?', 'Ein Regenwurm', 'Eine Leseratte', 'Ein Buchbinder', 'Ein Bibliothekar', 'B', 'easy', 'Echte holz- und papierfressende Käferlarven gibt es zwar auch, aber meistens sind damit liebevoll begeisterte Vielleser gemeint.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Bücherwurm“ im echten Leben meistens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Werkzeug hat zwar „Zähne“, braucht aber niemals eine Zahnbürste?', 'Der Hammer', 'Der Bohrer', 'Die Säge', 'Die Zange', 'C', 'easy', 'Die scharfen Sägezähne schneiden sich mühelos durch Holz oder Metall – Zähneputzen entfällt zum Glück.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Werkzeug hat zwar „Zähne“, braucht aber niemals eine Zahnbürste?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „einen Korb bekommt“, hat meistens bei genau welcher Gelegenheit Pech gehabt?', 'Beim Pilzesammeln', 'Beim Einkaufen', 'Beim Basketball', 'Beim Flirten', 'D', 'easy', 'Im Mittelalter zogen Burgfräulein unerwünschte Verehrer der Sage nach in einem Korb mit brüchigem Boden hoch – wer durchfiel, hatte einen Korb bekommen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „einen Korb bekommt“, hat meistens bei genau welcher Gelegenheit Pech gehabt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht man mit einem „Lesezeichen“, wenn man ein spannendes Buch weglegt?', 'Man markiert die Seite', 'Man unterschreibt es', 'Man klebt es außen auf', 'Man radiert Wörter aus', 'A', 'easy', 'Ein Lesezeichen schützt die Seiten vor Eselsohren und zeigt am nächsten Abend sofort, wo es weitergeht.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht man mit einem „Lesezeichen“, wenn man ein spannendes Buch weglegt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche runde Scheibe fliegt im Sommer durch den Park und heißt wie eine alte Kuchenbäckerei?', 'Der Bumerang', 'Die Frisbee', 'Der Diskus', 'Der Kreisel', 'B', 'easy', 'US-Studenten warfen in den 1940ern tatsächlich die leeren Blech-Kuchenformen der „Frisbie Pie Company“ durch die Luft!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche runde Scheibe fliegt im Sommer durch den Park und heißt wie eine alte Kuchenbäckerei?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „einen Frosch im Hals“ hat, sollte im Konzertsaal am besten kurz …?', 'ein Lied singen', 'laut klatschen', 'sich kurz räuspern', 'tief einatmen', 'C', 'easy', 'Ein Frosch im Hals beschreibt eine belegte, kratzige Stimme – ein Schluck Wasser hilft oft sofort.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „einen Frosch im Hals“ hat, sollte im Konzertsaal am besten kurz …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Tier hat im Märchen besonders schlaue Stiefel an?', 'Der schlaue Fuchs', 'Der graue Wolf', 'Der braune Bär', 'Der gestiefelte Kater', 'D', 'easy', 'Mit Witz, Charme und seinen Stiefeln macht der Kater den armen Müllerssohn am Ende zum reichen Marquis von Carabas.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Tier hat im Märchen besonders schlaue Stiefel an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kleidungsstück gibt es tatsächlich unter dem Namen „Multiway-…“?', 'Multiway-BH', 'Highway-Schal', 'Takeaway-Slip', 'Subway-Top', 'A', 'medium', 'Bei einem Multiway-BH lassen sich die Träger auf zig Arten umhängen – über Kreuz, als Neckholder oder ganz trägerlos.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kleidungsstück gibt es tatsächlich unter dem Namen „Multiway-…“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist laut Duden tatsächlich die einzig richtige Mehrzahl von „Kaktus“?', 'Nur Kaktusse', 'Kakteen und Kaktusse', 'Nur Kakteen', 'Kakti und Kakteen', 'B', 'medium', 'Überraschung für Besserwisser: Der Duden erlaubt neben dem klassischen „Kakteen“ tatsächlich auch „Kaktusse“ als korrekten Plural!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist laut Duden tatsächlich die einzig richtige Mehrzahl von „Kaktus“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Automarke bedeutet auf Lateinisch übersetzt schlicht „Horch!“?', 'Volvo', 'Fiat', 'Audi', 'Skoda', 'C', 'medium', 'Als Firmengründer August Horch seinen eigenen Nachnamen nicht mehr nutzen durfte, übersetzte ein Gymnasiast „Horch!“ einfach ins Lateinische: „Audi!“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Automarke bedeutet auf Lateinisch übersetzt schlicht „Horch!“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man in der Gastronomie unter einem „Herrngedeck“?', 'Messer, Gabel, Löffel', 'Anzug mit Krawatte', 'Ein großes Schnitzel', 'Bier plus ein Schnaps', 'D', 'medium', 'In Kneipen bedeutet ein klassisches „Herrengedeck“ ein frisch gezapftes Pils zusammen mit einem Korn oder anderen Klaren.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man in der Gastronomie unter einem „Herrngedeck“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort ist kleingeschrieben eine Bewegung und großgeschrieben ein Meerestier?', 'robben / Robben', 'staunen / Staunen', 'laufen / Laufen', 'lachen / Lachen', 'A', 'medium', '„Robben“ als Verb heißt auf dem Bauch vorwärtskriechen – genau so, wie es die echten Robben am Strand machen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort ist kleingeschrieben eine Bewegung und großgeschrieben ein Meerestier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Kochen ein „Wasserbad“, das gar nichts mit Entspannung in der Wanne zu tun hat?', 'Gemüse lange waschen', 'Schüssel über heißem Wasser', 'Suppe mit Wasser strecken', 'Topf im Spülbecken kühlen', 'B', 'medium', 'Im Wasserbad schmilzt man Schokolade sanft bei unter 50 Grad, ohne dass sie direkt auf der Herdplatte anbrennt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Kochen ein „Wasserbad“, das gar nichts mit Entspannung in der Wanne zu tun hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche rote Sommerfrucht trägt ihre kleinen Nüsschen außen auf der Schale statt innen?', 'Die Himbeere', 'Die Kirsche', 'Die Erdbeere', 'Die Pflaume', 'C', 'medium', 'Botanisch ist die Erdbeere eine Sammelnussfrucht – die kleinen gelben Pünktchen außen sind eigentlich lauter winzige Nüsse!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche rote Sommerfrucht trägt ihre kleinen Nüsschen außen auf der Schale statt innen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Ausdruck „08/15“ für etwas völlig Gewöhnliches und Durchschnittliches?', 'Eine alte Uhrzeit', 'Ein altes Postamt', 'Eine alte Hausnummer', 'Ein Maschinengewehr-Typ', 'D', 'medium', 'Das Standard-Maschinengewehr MG 08/15 aus dem Ersten Weltkrieg war in Massenproduktion so allgegenwärtig und eintönig zu drillen, dass „08/15“ zum Synonym für Mittelmaß wurde.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Ausdruck „08/15“ für etwas völlig Gewöhnliches und Durchschnittliches?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Stadt trägt im Kfz-Kennzeichen das kurze Kürzel „B“?', 'Berlin', 'Bremen', 'Bonn', 'Bochum', 'A', 'medium', 'Bremen hat HB (Hansestadt Bremen), Bonn hat BN und Bochum hat BO – das schlichte B gehört der Hauptstadt Berlin.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Stadt trägt im Kfz-Kennzeichen das kurze Kürzel „B“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verbirgt sich hinter dem altmodisch klingenden Wort „Mumpitz“?', 'Ein kleiner Hund', 'Völliger Unsinn', 'Ein Gebäckstück', 'Ein Brettspiel', 'B', 'medium', '„Mumpitz“ entstand im 19. Jahrhundert im Berliner Börsenjargon (von „Mummputz“ = Schreckgespenst) und bezeichnet schlichten Quatsch.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verbirgt sich hinter dem altmodisch klingenden Wort „Mumpitz“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was steckt hinter der kuriosen Entstehungsgeschichte des praktischen Klettverschlusses?', 'Beide erfand Thomas Edison', 'Beide entstanden im Weltraum', 'Klett kam von echten Kletten', 'Beide wurden 1995 patentiert', 'C', 'medium', 'Der Schweizer George de Mestral schaute sich 1941 nach einem Hundespaziergang die hartnäckigen Kletten im Fell seines Hundes unter dem Mikroskop an – und erfand den Klettverschluss!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was steckt hinter der kuriosen Entstehungsgeschichte des praktischen Klettverschlusses?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht das „A“ im Namen des weltbekannten schwedischen Möbelhauses „IKEA“?', 'Almhult-Stadt', 'Alles günstig', 'Aktiengesellschaft', 'Agunnaryd-Gemeinde', 'D', 'medium', 'Ingvar Kamprad kombinierte seine Initialen (IK) mit dem Namen des elterlichen Hofes Elmtaryd (E) und der Heimatgemeinde Agunnaryd (A)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht das „A“ im Namen des weltbekannten schwedischen Möbelhauses „IKEA“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Palindrom“ wie „Rentner“ oder „Lagerregal“?', 'Vorwärts und rückwärts gleich', 'Es enthält keinen einzigen Vokal', 'Es hat immer sieben Buchstaben', 'Es stammt aus dem Griechischen', 'A', 'medium', 'Auch ganze Sätze funktionieren als Palindrom – zum Beispiel „Ein Neger mit Gazelle zagt im Regen nie“ oder „Reliefpfeiler“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Palindrom“ wie „Rentner“ oder „Lagerregal“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Tier schläft im Wasser gern auf dem Rücken und hält dabei oft Händchen mit Artgenossen?', 'Der Pinguin', 'Der Seeotter', 'Der Delfin', 'Der Seelöwe', 'B', 'medium', 'Seeotter halten beim Schlafen tatsächlich Pfötchen, damit sie von der Meeresströmung nachts nicht auseinandergetrieben werden!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Tier schläft im Wasser gern auf dem Rücken und hält dabei oft Händchen mit Artgenossen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woher stammt der bekannte Ausruf „Hals- und Beinbruch!“ als gut gemeinter Glückwunsch?', 'Vom Skifahren in den Alpen', 'Vom Reiten im Mittelalter', 'Aus jiddischem Glückwunsch', 'Vom Zirkus im alten Rom', 'C', 'medium', 'Das jiddische „Hatzlacha u-Bracha“ heißt wörtlich „Erfolg und Segen“ – im Deutschen hörte es sich einfach wie „Hals- und Beinbruch“ an!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woher stammt der bekannte Ausruf „Hals- und Beinbruch!“ als gut gemeinter Glückwunsch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was misst man mit der kleinen Einheit „Karat“ bei Gold – im Unterschied zu Diamanten?', 'Immer nur das Gewicht', 'Die genaue Größe in mm', 'Den Glanz der Oberfläche', 'Den Feingehalt an Gold', 'D', 'medium', 'Bei Diamanten misst Karat das Gewicht (1 Karat = 0,2 Gramm), bei Gold hingegen den Reinheitsgrad (24 Karat = 999er Feingold)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was misst man mit der kleinen Einheit „Karat“ bei Gold – im Unterschied zu Diamanten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum wirken Nase und Ohren bei Menschen im hohen Alter oft etwas größer als in der Jugend?', 'Knorpel und Haut nachgeben', 'Knochen immer weiter wachsen', 'Muskeln dort stärker werden', 'Man im Alter mehr atmet', 'A', 'medium', 'Nase und Ohren bestehen aus Knorpel und Bindegewebe, das über Jahrzehnte durch die Schwerkraft langsam nachgibt und sich dehnt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum wirken Nase und Ohren bei Menschen im hohen Alter oft etwas größer als in der Jugend?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Eselsbrücke“ beim Lernen in Schule und Alltag?', 'Eine schmale Brücke im Gebirge', 'Eine clevere Merkhilfe im Kopf', 'Ein großer Fehler im Aufsatz', 'Ein Spickzettel in der Tasche', 'B', 'medium', 'Da Esel wasserscheu sind, baute man ihnen früher kleine Brücken über Bäche – genau so hilft eine Eselsbrücke über knifflige Wissenslücken.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Eselsbrücke“ beim Lernen in Schule und Alltag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat das Fleisch einer normalen Wassermelone, wenn sie noch ganz unreif ist?', 'Kräftig violett', 'Leuchtend gelb', 'Blass weiß-grün', 'Tief dunkelblau', 'C', 'medium', 'Erst während der Reifung bildet die Wassermelone den roten Pflanzenfarbstoff Lycopin (denselben wie in reifen Tomaten).'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat das Fleisch einer normalen Wassermelone, wenn sie noch ganz unreif ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte deutsche Satz wird als „Pangramm“ genutzt, weil er jeden Buchstaben von A bis Z enthält?', 'Alle Jahre wieder kommt', 'Wer rastet, der rostet', 'Morgenstund hat Gold', 'Franz jagt im Taxi quer', 'D', 'medium', '„Franz jagt im komplett verwahrlosten Taxi quer durch Bayern“ enthält alle 26 Buchstaben des Alphabets und wird oft für Schriftart-Vorschauen genutzt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte deutsche Satz wird als „Pangramm“ genutzt, weil er jeden Buchstaben von A bis Z enthält?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum knallt eine echte Peitsche beim schnellen Schwingen so unfassbar laut?', 'Die Spitze durchbricht Schallmauer', 'Das Leder reißt kurz am Ende', 'Sie schlägt gegen den Griff', 'Heiße Luft explodiert darin', 'A', 'medium', 'Tatsächlich war die Peitsche vor Jahrtausenden das allererste von Menschen geschaffene Objekt, das schneller als der Schall (über 1.200 km/h) flog!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum knallt eine echte Peitsche beim schnellen Schwingen so unfassbar laut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Kartenspiel Skat ein „Grand“?', 'Ein Spiel ohne jeden Trumpf', 'Nur die vier Buben sind Trumpf', 'Alle Herz-Karten sind Trumpf', 'Man darf keinen Stich machen', 'B', 'medium', 'Beim Grand sind ausschließlich die vier Buben Trumpf – wer einen Grand gewinnt, kassiert satte Punkte!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Kartenspiel Skat ein „Grand“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches europäische Land besitzt neben dem Vatikan die einzige exakt quadratische Flagge?', 'Österreich', 'Liechtenstein', 'Die Schweiz', 'Luxemburg', 'C', 'medium', 'Die Flagge der Schweiz und die des Vatikans sind die einzigen beiden exakt quadratischen Nationalflaggen der Welt (Nepal besteht aus zwei Dreiecken).'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches europäische Land besitzt neben dem Vatikan die einzige exakt quadratische Flagge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der lustige deutsche Ausdruck „Kuddelmuddel“?', 'Ein norddeutscher Eintopf', 'Ein alter Seemannstanz', 'Eine gemütliche Plauderei', 'Ein heilloses Durcheinander', 'D', 'medium', 'Der norddeutsche Ausdruck verbindet vermutlich „kuddeln“ (unordentlich waschen) und „muddeln“ (schlampig arbeiten).'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der lustige deutsche Ausdruck „Kuddelmuddel“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den kleinen Kunststoff- oder Metallschutz ganz am Ende eines Schnürsenkels?', 'Pinke', 'Kappe', 'Niete', 'Öse', 'A', 'medium', 'Tatsächlich heißt die kleine Hülse im Deutschen „Pinke“ oder „Nadel“ (auf Englisch „aglet“) – ohne sie franst jeder Schnürsenkel sofort aus!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den kleinen Kunststoff- oder Metallschutz ganz am Ende eines Schnürsenkels?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Sprichwort endet eigentlich anders als gedacht: „Müßiggang ist aller … Anfang“?', 'Weisheit', 'Laster', 'Freude', 'Träume', 'B', 'medium', '„Müßiggang ist aller Laster Anfang“ mahnt seit Jahrhunderten davor, aus purer Langeweile auf dumme Gedanken zu kommen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Sprichwort endet eigentlich anders als gedacht: „Müßiggang ist aller … Anfang“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was haben eine echte Ananas und ein Tannenzapfen auf den ersten Blick gemeinsam?', 'Beide wachsen auf hohen Kiefern', 'Beide enthalten essbares Harz', 'Den englischen Namen „pine“', 'Beide reifen mitten im Winter', 'C', 'medium', 'Weil die Ananas äußerlich an einen riesigen Kiefernzapfen („pine cone“) erinnerte, nannten englische Seefahrer sie schlicht „pineapple“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was haben eine echte Ananas und ein Tannenzapfen auf den ersten Blick gemeinsam?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Redewendung aus dem Bergbau nutzt man, wenn endgültig Schluss ist?', 'Auf dem Holzweg sein', 'Ins Gras beißen', 'Den Löffel abgeben', 'Schicht im Schacht', 'D', 'medium', 'Wenn im Ruhrgebiet die Arbeitsschicht unter Tage endete, hieß es „Schicht im Schacht“ – heute sagt man das auch einfach für „Jetzt ist endgültig Schluss!“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Redewendung aus dem Bergbau nutzt man, wenn endgültig Schluss ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Ausdruck bezeichnet ein Treffen, bei dem alle gemeinsam ihre eigenen Reste verputzen?', 'Resteessen', 'Tafelrunde', 'Festbankett', 'Gala-Dinner', 'A', 'medium', 'Beim kreativen Resteessen entstehen oft die allerbesten Aufläufe, Pfannengerichte und Suppen der ganzen Woche.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Ausdruck bezeichnet ein Treffen, bei dem alle gemeinsam ihre eigenen Reste verputzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Schimmel“ im Pferdestall, wenn er gerade erst als Fohlen geboren wird?', 'Er ist immer schneeweiß', 'Er kommt meist dunkel zur Welt', 'Er hat grüne Flecken im Fell', 'Er hat anfangs gar kein Fell', 'B', 'medium', 'Fast alle Schimmel werden schwarz, braun oder fuchsrot geboren und ergrauen erst über die Jahre allmählich zu strahlendem Weiß!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Schimmel“ im Pferdestall, wenn er gerade erst als Fohlen geboren wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Redensart beschreibt jemanden, der endlich ein gut gehütetes Geheimnis ausplaudert?', 'Den Nagel auf den Kopf treffen', 'Ins offene Messer laufen', 'Die Katze aus dem Sack lassen', 'Jemanden an der Nase führen', 'C', 'medium', 'Wer „die Katze aus dem Sack lässt“, lüftet endlich ein gut gehütetes Geheimnis oder überraschende Pläne.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Redensart beschreibt jemanden, der endlich ein gut gehütetes Geheimnis ausplaudert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben fast alle Männerhemden ihre Knöpfe rechts, während Damenblusen sie traditionell links haben?', 'Wegen Linkshändern im 19. Jh.', 'Wegen alter Nähmaschinen', 'Wegen Stoffeinsparung', 'Wegen Dienstmädchen damals', 'D', 'medium', 'Früher zogen sich wohlhabende Damen von rechtshändigen Zofen ankleiden lassen – für die Zofe gegenüber lagen die Knöpfe auf der linken Seite viel bequemer!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben fast alle Männerhemden ihre Knöpfe rechts, während Damenblusen sie traditionell links haben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort darf man im Deutschen sowohl mit „der“, „die“ als auch „das“ verwenden – je nach Bedeutung?', 'Band', 'Haus', 'Tisch', 'Stuhl', 'A', 'medium', 'Der Band (Buch), die Band (Musikgruppe) und das Band (Schleife/Tonband) – auch „See“ hat immerhin zwei Artikel (der See / die See)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort darf man im Deutschen sowohl mit „der“, „die“ als auch „das“ verwenden – je nach Bedeutung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Bowling ein „Turkey“, über den Spieler laut jubeln?', 'Ein Wurf in die Rinne', 'Drei Strikes in Folge', 'Alle Pins im 2. Wurf', 'Ein einsamer Rest-Pin', 'B', 'medium', 'Früher gab es bei amerikanischen Thanksgiving-Bowlingturnieren für drei Strikes hintereinander tatsächlich einen echten Truthahn als Preis!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Bowling ein „Turkey“, über den Spieler laut jubeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Sportart spielt man mit einem Federball, der im Englischen „Shuttlecock“ heißt?', 'Squash', 'Tischtennis', 'Badminton', 'Padel', 'C', 'medium', 'Ein geschmetterter Badminton-Federball erreicht über 490 km/h und ist damit das schnellste Spielgerät aller Rückschlagsportarten!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Sportart spielt man mit einem Federball, der im Englischen „Shuttlecock“ heißt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woher kommt der Ausdruck „etwas auf dem Kerbholz haben“ für begangene Sünden?', 'Vom Schnitzen im Wald', 'Vom Bauen von Schiffen', 'Vom Hacken von Brennholz', 'Von alten Schuld-Holzstäben', 'D', 'medium', 'Im Mittelalter ritzte der Wirt Schulden als Kerben in ein geteiltes Holzstäbchen (Kerbholz), von dem Gläubiger und Schuldner je eine Hälfte behielten – absolut fälschungssicher!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woher kommt der Ausdruck „etwas auf dem Kerbholz haben“ für begangene Sünden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an dem Wort „Teekesselchen“ beim gleichnamigen Ratespiel?', 'Ein Wort mit zwei Bedeutungen', 'Ein Wort ohne jeden Konsonanten', 'Ein Wort mit mindestens 20 Zeichen', 'Ein Wort, das es nur im Plural gibt', 'A', 'medium', 'Klassische Teekesselchen (Homonyme) sind etwa „Bank“ (Sitzbank / Geldinstitut), „Birne“ (Obst / Glühbirne) oder „Schloss“ (Türschloss / Märchenschloss).'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an dem Wort „Teekesselchen“ beim gleichnamigen Ratespiel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Musikinstrument ist in Wirklichkeit gar kein Blech-, sondern ein Holzblasinstrument?', 'Die Trompete', 'Die Querflöte', 'Die Posaune', 'Die Tuba', 'B', 'medium', 'Obwohl moderne Querflöten fast immer aus Silber oder Metall bestehen, zählen sie wegen ihrer Tonerzeugung (und weil sie früher aus Holz waren) zu den Holzblasinstrumenten!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Musikinstrument ist in Wirklichkeit gar kein Blech-, sondern ein Holzblasinstrument?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Lampenfieber“, unter dem selbst große Bühnenstars manchmal leiden?', 'Hitze durch Scheinwerfer', 'Angst vor dunklen Räumen', 'Aufregung vor einem Auftritt', 'Allergie gegen Bühnennebel', 'C', 'medium', 'Das Wort stammt aus dem 19. Jahrhundert von den hellen Rampenlampen am vorderen Bühnenrand, vor denen Schauspieler nervös wurden.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Lampenfieber“, unter dem selbst große Bühnenstars manchmal leiden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, gelbe Trickfilmfigur trägt die Schuhe „Größe 10“, hat aber an jeder Hand nur vier Finger?', 'Asterix', 'Tim aus Belgien', 'Lucky Luke', 'Homer Simpson', 'D', 'medium', 'Fast alle Figuren bei den „Simpsons“ haben nur vier Finger pro Hand – einzige berühmte Ausnahme in der gesamten Serie ist Gott persönlich (mit fünf Fingern)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, gelbe Trickfilmfigur trägt die Schuhe „Größe 10“, hat aber an jeder Hand nur vier Finger?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verbirgt sich hinter dem Begriff „Kaltmiete“ bei einer Wohnungssuche?', 'Miete ohne Heizung und Nebenkosten', 'Miete für eine Wohnung ohne Heizung', 'Besonders günstige Miete im Winter', 'Miete nur für Keller und Dachboden', 'A', 'medium', 'Erst zusammen mit Betriebs- und Heizkosten ergibt die Kaltmiete die tatsächliche monatliche Warmmiete.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verbirgt sich hinter dem Begriff „Kaltmiete“ bei einer Wohnungssuche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große Tier aus Australien kann wegen seines Schwanzes anatomisch gar nicht rückwärts laufen?', 'Der Elefant', 'Das Känguru', 'Das Pferd', 'Der Braunbär', 'B', 'medium', 'Wegen seines langen, muskulösen Schwanzes und der großen Hinterbeine können Kängurus (und Emus!) nicht rückwärts laufen – deshalb zieren beide das australische Wappen als Zeichen des Fortschritts!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große Tier aus Australien kann wegen seines Schwanzes anatomisch gar nicht rückwärts laufen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Fata Morgana“ mitten in der heißen Wüste oder auf heißem Autobahn-Asphalt?', 'Eine seltene Wüstenblume', 'Ein plötzlich starker Sandsturm', 'Eine optische Luftspiegelung', 'Ein unterirdischer Süßwassersee', 'C', 'medium', 'Heiße Luftschichten direkt über dem Boden brechen das Licht des Himmels nach oben – deshalb sehen wir auf heißen Straßen im Sommer scheinbare Wasserpfützen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Fata Morgana“ mitten in der heißen Wüste oder auf heißem Autobahn-Asphalt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte deutsche Schriftsteller schrieb die berühmten Lausbubengeschichten von „Max und Moritz“?', 'Erich Kästner', 'Heinrich Hoffmann', 'Otfried Preußler', 'Wilhelm Busch', 'D', 'medium', 'Wilhelm Busch gilt mit seinen gereimten Bildergeschichten von 1865 als einer der wichtigsten Urväter des modernen Comics.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte deutsche Schriftsteller schrieb die berühmten Lausbubengeschichten von „Max und Moritz“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woher stammt die Redensart „jemandem das Wasser reichen können“?', 'Handwaschdienst bei Tisch', 'Wettrennen am Dorfbrunnen', 'Trinkwasser auf Schiffen', 'Gießen im Schlossgarten', 'A', 'medium', 'Früher war es die einfachste Aufgabe der jüngsten Diener, den Gästen vor dem Essen Waschwasser zu reichen – wer nicht mal das kann, ist deutlich unterlegen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woher stammt die Redensart „jemandem das Wasser reichen können“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Felder besitzt ein reguläres Schach- oder Damebrett insgesamt?', '48 Felder', '64 Felder', '81 Felder', '100 Felder', 'B', 'medium', 'Acht mal acht Felder (32 helle und 32 dunkle) – beim internationalen Dame-Spiel gibt es übrigens auch große 10×10-Bretter mit 100 Feldern.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Felder besitzt ein reguläres Schach- oder Damebrett insgesamt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gewürz bekommt man, wenn man frische Weintrauben einfach in der Sonne trocknet?', 'Datteln', 'Feigen', 'Rosinen', 'Kapern', 'C', 'medium', 'Rosinen sind getrocknete Weintrauben – Sultaninen sind eine besonders helle, kernlose Sorte aus der Sultana-Traube.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gewürz bekommt man, wenn man frische Weintrauben einfach in der Sonne trocknet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet es im Restaurant, wenn ein Wein als „trocken“ bezeichnet wird?', 'Er hat kaum Flüssigkeit', 'Er wurde uralt gelagert', 'Er enthält keinen Alkohol', 'Er enthält wenig Restzucker', 'D', 'medium', 'Bei trockenem Wein haben die Hefen fast den gesamten Traubenzucker in Alkohol vergoren, sodass er nicht süß, sondern herb-frisch schmeckt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet es im Restaurant, wenn ein Wein als „trocken“ bezeichnet wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Erfinder meldete über 1.000 Patente an, scheiterte aber tausendfach vor der Glühlampe?', 'Thomas A. Edison', 'Henry Ford', 'Alexander G. Bell', 'George Eastman', 'A', 'medium', 'Edison soll gelassen gesagt haben: „Ich habe nicht versagt. Ich habe nur 10.000 Wege gefunden, die nicht funktionieren.“'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Erfinder meldete über 1.000 Patente an, scheiterte aber tausendfach vor der Glühlampe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Wort „Schadenfreude“, das sogar unverändert ins Englische übernommen wurde?', 'Trauer über eigenes Pech', 'Heimliche Freude am Pech anderer', 'Angst vor einem Unfall', 'Trost nach einem Verlust', 'B', 'medium', 'Zusammen mit „Kindergarten“, „Wanderlust“ und „Zeitgeist“ gehört „Schadenfreude“ zu den beliebtesten deutschen Lehnwörtern weltweit.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Wort „Schadenfreude“, das sogar unverändert ins Englische übernommen wurde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Tier hat zwar das Wort „Fisch“ im Namen, ist aber biologisch ein Weichtier ohne Gräten?', 'Der Goldfisch', 'Der Schwertfisch', 'Der Tintenfisch', 'Der Kugelfisch', 'C', 'medium', 'Auch der Seestern und das Silberfischchen sind keine Fische – Tintenfische gehören zu den extrem intelligenten Kopffüßern (Mollusken).'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Tier hat zwar das Wort „Fisch“ im Namen, ist aber biologisch ein Weichtier ohne Gräten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Sprichwort rät bei kleinen Problemen: „Aus einer Mücke keinen … machen“?', 'Löwen', 'Dinosaurier', 'Blauwal', 'Elefanten', 'D', 'medium', 'Die Redensart geht schon auf den antiken Satiriker Lukian zurück und warnt davor, winzige Probleme maßlos aufzublasen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Sprichwort rät bei kleinen Problemen: „Aus einer Mücke keinen … machen“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Tennis ein „Ass“ (Ace)?', 'Unberührter direkter Aufschlagpunkt', 'Ein besonders langer Ballwechsel', 'Ein Treffer genau auf die Netzkante', 'Ein gewonnener Satz ohne Verlust', 'A', 'medium', 'Fliegt der Aufschlag gültig ins Feld und der Gegner kommt mit dem Schläger nicht einmal mehr an den Ball, jubelt der Aufschläger über ein Ass.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Tennis ein „Ass“ (Ace)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Naturprodukt wird selbst nach 3.000 Jahren in ägyptischen Gräbern nicht schlecht?', 'Olivenöl', 'Echter Honig', 'Apfelmus', 'Erdnussbutter', 'B', 'medium', 'Durch seinen extrem geringen Wassergehalt, hohen Zuckeranteil und antibakterielle Enzyme können Bakterien in reinem Honig nicht überleben!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Naturprodukt wird selbst nach 3.000 Jahren in ägyptischen Gräbern nicht schlecht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Katzensprung“, wenn jemand nach dem Weg fragt?', 'Ein sehr steiler Bergweg', 'Ein gefährlicher Umweg', 'Eine ganz kurze Strecke', 'Ein Weg nur für Fußgänger', 'C', 'medium', '„Bis zum Bahnhof ist es nur ein Katzensprung“ heißt, man ist in wenigen Minuten gemütlich zu Fuß da.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Katzensprung“, wenn jemand nach dem Weg fragt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gemüse heißt im Englischen „Eggplant“, weil frühe Sorten weiß und eiförmig waren?', 'Die Zucchini', 'Die Artischocke', 'Der Fenchel', 'Die Aubergine', 'D', 'medium', 'Im britischen Englisch sagt man übrigens genau wie bei uns „aubergine“ – in den USA und Australien dagegen „eggplant“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gemüse heißt im Englischen „Eggplant“, weil frühe Sorten weiß und eiförmig waren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer „auf großem Fuß lebt“, gönnt sich im Alltag …?', 'einen sehr luxuriösen Lebensstil', 'besonders große Wanderschuhe', 'eine riesige Schuhsammlung', 'tägliche Fußmassagen im Spa', 'A', 'medium', 'Im Mittelalter trugen Adlige absurd lange Schnabelschuhe – je vornehmer und reicher der Herr, desto länger durften seine Schuhspitzen sein!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer „auf großem Fuß lebt“, gönnt sich im Alltag …?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Kartenspiel trägt denselben Namen wie ein berühmter britischer Brücken-Typ?', 'Poker', 'Bridge', 'Canasta', 'Rommé', 'B', 'medium', 'Bridge gilt als das strategisch anspruchsvollste Stichspiel der Welt und wird sogar in internationalen Turnieren als Denksport ausgetragen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Kartenspiel trägt denselben Namen wie ein berühmter britischer Brücken-Typ?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Schach eine „Rochade“?', 'Ein sofortiges Schachmatt', 'Das Umwandeln eines Bauern', 'Doppelzug von König und Turm', 'Das Schlagen im Vorbeigehen', 'C', 'medium', 'Die Rochade ist der einzige Zug im Schach, bei dem man zwei eigene Figuren gleichzeitig bewegen darf, um den König in Sicherheit zu bringen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Schach eine „Rochade“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche gelbe Blume dreht als junge Pflanze ihren Kopf tatsächlich der Sonne hinterher?', 'Die Narzisse', 'Die Butterblume', 'Der Löwenzahn', 'Die Sonnenblume', 'D', 'medium', 'Junge Sonnenblumen wandern von Ost nach West mit der Sonne mit („Heliotropismus“) – erst wenn sie voll erblüht sind, bleiben sie dauerhaft nach Osten gerichtet!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche gelbe Blume dreht als junge Pflanze ihren Kopf tatsächlich der Sonne hinterher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Sündenbock“, den man heute nutzt, wenn jemand allein die Schuld bekommt?', 'Opferziege aus dem Alten Testament', 'Ein besonders sturer Ziegenbock', 'Ein alter Turm in einer Burg', 'Ein Holzgerät im Mittelalter', 'A', 'medium', 'Im biblischen Buch Levitikus lud der Hohepriester symbolisch alle Sünden des Volkes auf einen Ziegenbock und schickte ihn hinaus in die Wüste.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Sündenbock“, den man heute nutzt, wenn jemand allein die Schuld bekommt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher simple Trick verhindert, dass Äpfel daneben liegende Bananen blitzschnell bräunen?', 'Sie mit Alufolie umwickeln', 'Sie getrennt voneinander lagern', 'Sie mit Salzwasser besprühen', 'Sie im Dunkeln aufbewahren', 'B', 'medium', 'Äpfel und Tomaten strömen besonders viel Reifegas Ethylen aus – trennt man sie von Bananen und Gurken, bleibt alles viel länger frisch!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher simple Trick verhindert, dass Äpfel daneben liegende Bananen blitzschnell bräunen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das berühmte lateinische „Carpe diem“, das viele sich als Lebensmotto merken?', 'Lebe für immer', 'Arbeite jeden Tag', 'Nutze den Tag', 'Träume jede Nacht', 'C', 'medium', 'Wörtlich heißt es beim römischen Dichter Horaz sogar „Pflücke den Tag!“ – also genieße den Augenblick bewusst statt alles auf morgen zu verschieben.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das berühmte lateinische „Carpe diem“, das viele sich als Lebensmotto merken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Tier hat eine blaue Zunge, die fast einen halben Meter lang werden kann?', 'Der Eisbär', 'Das Nilpferd', 'Der Ameisenbär', 'Die Giraffe', 'D', 'medium', 'Die dunkle blau-violette Färbung der langen Giraffenzunge schützt sie beim stundenlangen Blätterzupfen in der prallen afrikanischen Sonne vor Sonnenbrand!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Tier hat eine blaue Zunge, die fast einen halben Meter lang werden kann?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woher stammt der bekannte Ausspruch „alles in Butter“, wenn etwas bestens läuft?', 'Gläsertransport in flüssiger Butter', 'Ein altes Rezept für Butterkuchen', 'Ein Sprichwort von Milchbauern', 'Ein Lied aus dem 19. Jahrhundert', 'A', 'medium', 'Im Mittelalter gossen Händler kostbare venezianische Gläser für die holprige Reise über die Alpen in Fässer voll erstarrter Butter – so kam alles heil an!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woher stammt der bekannte Ausspruch „alles in Butter“, wenn etwas bestens läuft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Tier schläft immer nur mit einer Gehirnhälfte, damit es beim Schwimmen nicht ertrinkt?', 'Der Blauhai', 'Der Delfin', 'Der Tintenfisch', 'Die Robbe', 'B', 'medium', 'Delfine schließen beim Halbhirnschlaf auch immer nur das gegenüberliegende Auge und wechseln alle zwei Stunden die schlafende Seite!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Tier schläft immer nur mit einer Gehirnhälfte, damit es beim Schwimmen nicht ertrinkt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Kaffeetrinken ein „Ristretto“ im Vergleich zum normalen Espresso?', 'Mit doppeltem Wasser gestreckt', 'Mit heißer Milch aufgefüllt', 'Noch kürzer und konzentrierter', 'Eiskalt auf Eiswürfeln serviert', 'C', 'medium', '„Ristretto“ bedeutet „eingeschränkt“ – durch dieselbe Menge Kaffeepulver fließt nur etwa halb so viel Wasser wie beim Espresso.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Kaffeetrinken ein „Ristretto“ im Vergleich zum normalen Espresso?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches deutsche Bundesland hat die wenigsten Einwohner von allen 16 Bundesländern?', 'Saarland', 'Mecklenburg', 'Thüringen', 'Bremen', 'D', 'medium', 'Im Stadtstaat Bremen leben knapp 700.000 Menschen – im kleinsten Flächenland Saarland sind es rund eine Million.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches deutsche Bundesland hat die wenigsten Einwohner von allen 16 Bundesländern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Bumerang-Effekt“ im Alltag oder in der Politik?', 'Aktion fällt negativ auf einen zurück', 'Eine Mode kommt alle zehn Jahre wieder', 'Ein Ball springt immer im Kreis', 'Man trifft ein Ziel aus großer Ferne', 'A', 'medium', 'Wenn eine Maßnahme genau das Gegenteil bewirkt und dem Urheber selbst schadet, spricht man vom klassischen Bumerang-Effekt.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Bumerang-Effekt“ im Alltag oder in der Politik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gericht trägt den Namen eines britischen Grafen, der beim Kartenspiel nicht aufstehen wollte?', 'Beef Wellington', 'Das Sandwich', 'Fish and Chips', 'Porridge-Brei', 'B', 'medium', 'John Montagu, der 4. Earl of Sandwich, ließ sich 1762 sein Fleisch zwischen zwei Brotscheiben legen, damit er mit einer Hand weiterspielen konnte!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gericht trägt den Namen eines britischen Grafen, der beim Kartenspiel nicht aufstehen wollte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Schaltsekunden“-Ereignis, das Zeitforscher manchmal einschieben?', 'Eine Stunde hat 61 Minuten', 'Ein Tag dauert 25 Stunden', 'Eine Minute hat 61 Sekunden', 'Eine Woche hat acht Tage', 'C', 'medium', 'Weil sich die Erdrotation minimal verlangsamt, glichen Atomuhren das bisher ab und zu mit der Uhrzeit 23:59:60 Uhr aus – ab 2035 soll sie abgeschafft werden.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Schaltsekunden“-Ereignis, das Zeitforscher manchmal einschieben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Musikstück singen Menschen weltweit am häufigsten – und es stand bis 2016 unter Urheberrecht?', 'Stille Nacht', 'Alle meine Entchen', 'Ode an die Freude', 'Happy Birthday', 'D', 'medium', 'Jahrzehntelang kassierte ein Musikverlag Millionen für „Happy Birthday to You“ in Kinofilmen – erst 2016 entschied ein US-Gericht, dass es endlich gemeinfrei ist!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Musikstück singen Menschen weltweit am häufigsten – und es stand bis 2016 unter Urheberrecht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Redewendung „jemandem einen Strich durch die Rechnung machen“?', 'Einen Rechenfehler korrigieren', 'Eine Rechnung großzügig bezahlen', 'Einen Plan plötzlich durchkreuzen', 'Die Mehrwertsteuer streichen', 'C', 'medium', 'Wenn Wirte früher eine bezahlte Zeche einfach durchstrichen, war sie erledigt – heute meint es, dass jemandes Pläne unerwartet platzen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Redewendung „jemandem einen Strich durch die Rechnung machen“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an der kleinen Frucht „Kaper“, die man in Königsberger Klopsen isst?', 'Es sind unreife kleine Oliven', 'Es sind eingelegte Blütenknospen', 'Es sind getrocknete grüne Erbsen', 'Es sind winzige Essiggurken', 'B', 'medium', 'Kapern sind tatsächlich die noch geschlossenen, in Salz oder Essig eingelegten Blütenknospen des Mittelmeer-Kapernstrauchs!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an der kleinen Frucht „Kaper“, die man in Königsberger Klopsen isst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Organ entscheidet bei uns darüber, ob wir beim Karussellfahren das Gleichgewicht halten?', 'Das Kleinhirn allein', 'Die Nasenscheidewand', 'Das Innenohr', 'Die Schilddrüse', 'C', 'medium', 'In den drei mit Flüssigkeit gefüllten Bogengängen des Innenohrs registrieren winzige Sinneshärchen jede Drehung und Neigung des Kopfes.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Organ entscheidet bei uns darüber, ob wir beim Karussellfahren das Gleichgewicht halten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet es, wenn ein Film an der Kinokasse ein „Sleeper-Hit“ wird?', 'Zuschauer schlafen dabei ein', 'Er läuft nur nach Mitternacht', 'Er handelt vom Träumen', 'Er startet leise und wird riesig', 'D', 'medium', 'Ein Sleeper-Hit beginnt ohne großes Marketing-Tamtam, entwickelt sich aber durch Mundpropaganda überraschend zum Mega-Erfolg.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet es, wenn ein Film an der Kinokasse ein „Sleeper-Hit“ wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte deutsche Komiker prägte den legendären Sketch „Das Ei ist hart“?', 'Loriot', 'Otto Waalkes', 'Heinz Erhardt', 'Karl Valentin', 'A', 'medium', 'In Loriots „Das Frühstücksei“ eskaliert ein Ehestreit herrlich absurd um die Frage, ob ein viereinhalb Minuten gekochtes Ei aus Gefühl oder nach der Uhr gar ist.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte deutsche Komiker prägte den legendären Sketch „Das Ei ist hart“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat die „Blackbox“ (Flugschreiber) in einem modernen Passagierflugzeug in Wirklichkeit?', 'Tiefes Mattschwarz', 'Leuchtendes Orange', 'Glänzendes Silber', 'Kräftiges Dunkelblau', 'B', 'medium', 'Damit Suchmannschaften den Flugschreiber nach einem Unfall zwischen Trümmern oder im Meer schnell finden, ist er stets knallorange lackiert!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat die „Blackbox“ (Flugschreiber) in einem modernen Passagierflugzeug in Wirklichkeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der lateinische Ausdruck „in flagranti“, wenn ein Dieb erwischt wird?', 'Erst Jahre später', 'Auf der Flucht im Auto', 'Auf frischer Tat', 'Durch einen Zufall', 'C', 'medium', 'Wörtlich heißt „in flagranti crimine“ „bei noch brennender Tat“ – also genau in dem Moment, in dem das Vergehen passiert.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der lateinische Ausdruck „in flagranti“, wenn ein Dieb erwischt wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Buchstaben-Brettspiel erfand der arbeitslose Architekt Alfred Butts in den 1930ern?', 'Cluedo', 'Risiko', 'Backgammon', 'Scrabble', 'D', 'medium', 'Um die Punktewerte der Buchstaben festzulegen, zählte Butts einfach akribisch alle Buchstaben auf der Titelseite der New York Times aus!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Buchstaben-Brettspiel erfand der arbeitslose Architekt Alfred Butts in den 1930ern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Gewürz ist in Wahrheit die getrocknete, reife Frucht einer Kletterorchidee?', 'Echte Vanille', 'Grüner Kardamom', 'Schwarzer Pfeffer', 'Brauner Zimt', 'A', 'medium', 'Da die mexikanische Melipona-Biene anderswo fehlt, muss fast jede Vanilleblüte auf Madagaskar von Hand mit einem Holzstäbchen bestäubt werden!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Gewürz ist in Wahrheit die getrocknete, reife Frucht einer Kletterorchidee?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an dem Wort „Spiegelei“, wenn man sich die Herkunft des Namens anschaut?', 'Es kommt vom Spiegel-Eiweiß', 'Es glänzt wie ein kleiner Spiegel', 'Es hieß früher Spiegelfisch', 'Es wird in Spiegeln gebraten', 'B', 'medium', 'Das glänzende, rund gewölbte Eigelb in der Pfanne erinnerte schon im 18. Jahrhundert an die kleinen runden Handspiegel jener Zeit.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an dem Wort „Spiegelei“, wenn man sich die Herkunft des Namens anschaut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das kleine Drahtkörbchen, das auf einer Sektflasche den Korken sichert?', 'Die Kapsel', 'Die Banderole', 'Die Agraffe', 'Die Manschette', 'C', 'medium', 'Das kleine Drahtkörbchen (Agraffe) hält rund sechs Bar Druck in der Sektflasche sicher im Zaum – dreimal so viel Druck wie in einem Autoreifen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das kleine Drahtkörbchen, das auf einer Sektflasche den Korken sichert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben Golfbälle hunderte kleine Dellen („Dimples“) statt einer perfekt glatten Oberfläche?', 'Damit sie besser im Gras liegen', 'Damit man sie fester greifen kann', 'Um teures Plastik zu sparen', 'Sie fliegen dadurch deutlich weiter', 'D', 'medium', 'Die kleinen Dellen erzeugen winzige Luftwirbel, die den Strömungswiderstand drastisch senken – ein glatter Golfball fliegt nur etwa halb so weit!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben Golfbälle hunderte kleine Dellen („Dimples“) statt einer perfekt glatten Oberfläche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Spruch stammt eigentlich gar nicht aus der Bibel, sondern von Wilhelm Busch?', 'Vater werden ist nicht schwer', 'Auge um Auge, Zahn um Zahn', 'Wer anderen eine Grube gräbt', 'Hochmut kommt vor dem Fall', 'A', 'medium', '„Vater werden ist nicht schwer, Vater sein dagegen sehr“ schrieb Wilhelm Busch 1874 in „Julchen“ – die anderen drei stammen tatsächlich aus der Bibel!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Spruch stammt eigentlich gar nicht aus der Bibel, sondern von Wilhelm Busch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist beim Schach der schnellste überhaupt mögliche Weg bis zum Schachmatt (Narrenmatt)?', 'Nach genau 1 Zug', 'Nach genau 2 Zügen', 'Nach genau 4 Zügen', 'Nach genau 5 Zügen', 'B', 'medium', 'Spielt Weiß extrem ungeschickt f3 und g4, setzt die schwarze Dame auf h4 bereits nach nur zwei Zügen unrettbar Schachmatt!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist beim Schach der schnellste überhaupt mögliche Weg bis zum Schachmatt (Narrenmatt)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches heute alltägliche Gemüse galt in Europa anfangs nur als hübsche Schloss-Zierpflanze?', 'Der Blumenkohl', 'Die Steckrübe', 'Die Kartoffel', 'Der Grünkohl', 'C', 'medium', 'Anfangs aßen manche Europäer versehentlich die giftigen grünen Früchte über der Erde statt der Knollen – erst Friedrich der Große half der Kartoffel zum Durchbruch.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches heute alltägliche Gemüse galt in Europa anfangs nur als hübsche Schloss-Zierpflanze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der berühmte Satz „Der Rechtsweg ist ausgeschlossen“ bei Gewinnspielen?', 'Man darf es nicht fotografieren', 'Es ist nur sonntags erlaubt', 'Man muss doppelte Gebühr zahlen', 'Man kann es nicht einklagen', 'D', 'medium', 'Bei Gewinnspielen ist „Der Rechtsweg ist ausgeschlossen“ der wohl meistgesprochene Standard-Schlusssatz im deutschen Fernsehen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der berühmte Satz „Der Rechtsweg ist ausgeschlossen“ bei Gewinnspielen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht das „U“ im alltäglichen deutschen Wort „U-Bahn“?', 'Untergrund', 'Umwelt', 'Universell', 'Urban', 'A', 'medium', 'Und lustiges Berlin-Detail: Obwohl sie Untergrundbahn heißt, fährt rund ein Fünftel des Berliner U-Bahn-Netzes als Hochbahn über der Erde!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht das „U“ im alltäglichen deutschen Wort „U-Bahn“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine Trick lässt einen normalen Würfel immer exakt die Summe 7 ergeben?', 'Alle drei sichtbaren Seiten', 'Die vier Seiten rundherum', 'Die höchste und niedrigste Zahl', 'Zwei gegenüberliegende Seiten', 'D', 'medium', 'Bei jedem regulären Spielwürfel liegen 1 und 6, 2 und 5 sowie 3 und 4 exakt gegenüber – die Summe ist also immer 7!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine Trick lässt einen normalen Würfel immer exakt die Summe 7 ergeben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher große Ozean verdankt seinen Namen dem spanischen Wort für „friedlich“?', 'Pazifischer Ozean', 'Atlantischer Ozean', 'Indischer Ozean', 'Arktischer Ozean', 'A', 'hard', 'Ferdinand Magellan taufte ihn 1520 „Mar Pacífico“ (Friedliches Meer), weil er nach der stürmischen Magellanstraße wochenlang spiegelglatte See erlebte!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher große Ozean verdankt seinen Namen dem spanischen Wort für „friedlich“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Herzen besitzt ein ausgewachsener Krake (Oktopus) in seinem Körper insgesamt?', 'Genau ein Herz', 'Genau drei Herzen', 'Genau fünf Herzen', 'Gar kein Herz', 'B', 'hard', 'Zwei Herzen pumpen das blaue Blut durch die Kiemen, das dritte Herz versorgt den restlichen Körper – und beim Schwimmen bleibt dieses dritte Herz kurz stehen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Herzen besitzt ein ausgewachsener Krake (Oktopus) in seinem Körper insgesamt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriose Besonderheit hat die offiziell geschriebene Nationalhymne von Spanien („Marcha Real“)?', 'Sie dauert über zwölf Minuten', 'Sie wird nur geflüstert gesungen', 'Sie hat gar keinen offiziellen Text', 'Sie besteht nur aus einem Wort', 'C', 'hard', 'Deshalb summen spanische Fußballfans bei Länderspielen einfach laut „La-la-la!“ – mehrere Versuche, einen neuen Text einzuführen, scheiterten bisher.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriose Besonderheit hat die offiziell geschriebene Nationalhymne von Spanien („Marcha Real“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was war die allererste offizielle Berufung von Alfred Nobel, bevor er das Dynamit erfand?', 'Er war Bäcker in Stockholm', 'Er war Kapitän auf einem Schiff', 'Er war Opernsänger in Paris', 'Er war Chemiker und Ingenieur', 'D', 'hard', 'Nobel hielt über 350 Patente – als eine Zeitung 1888 versehentlich seinen Nachruf („Der Kaufmann des Todes ist tot“) druckte, stiftete er aus Nachdenklichkeit den Nobelpreis!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was war die allererste offizielle Berufung von Alfred Nobel, bevor er das Dynamit erfand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte US-Stadt liegt auf der Weltkarte deutlich weiter WESTLICH als Peru?', 'Miami in Florida', 'New York City', 'Boston im Norden', 'Washington D. C.', 'A', 'hard', 'Südamerika liegt viel weiter östlich als die meisten im Kopf haben! Miami (80° West) liegt westlicher als Lima (77° West), und New York (74° West) liegt sogar östlicher als Lima!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte US-Stadt liegt auf der Weltkarte deutlich weiter WESTLICH als Peru?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den winzigen, leeren weißen Punkt oder die Rinne genau zwischen Nase und Oberlippe?', 'Glabella', 'Philtrum', 'Uvula', 'Tragus', 'B', 'hard', 'Das Philtrum entsteht im Mutterleib, wenn linke und rechte Gesichtshälfte zusammenwachsen – die Stelle zwischen den Augenbrauen heißt übrigens Glabella!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den winzigen, leeren weißen Punkt oder die Rinne genau zwischen Nase und Oberlippe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier ist das offizielle Nationaltier von Schottland – und sorgt bei Touristen immer für Schmunzeln?', 'Der Hirsch', 'Der Steinadler', 'Das Einhorn', 'Das Schaf', 'C', 'hard', 'Schon seit dem 14. Jahrhundert steht das stolze, unbezähmbare weiße Einhorn als Symbol für Reinheit und Freiheit im schottischen Wappen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier ist das offizielle Nationaltier von Schottland – und sorgt bei Touristen immer für Schmunzeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches weltberühmte Erfrischungsgetränk wurde 1886 anfangs in einer Apotheke verkauft?', 'Red Bull', 'Fanta', 'Spezi', 'Coca-Cola', 'D', 'hard', 'Apotheker John Stith Pemberton mixte 1886 in Atlanta den Sirup aus Kolanüssen und Koka-Blättern – sein Buchhalter Frank Robinson erfand Name und Schreibschrift-Logo.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches weltberühmte Erfrischungsgetränk wurde 1886 anfangs in einer Apotheke verkauft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Buchstabe hat im Morsecode das kürzeste Zeichen von allen (nur ein einziger Punkt „.“)?', 'Der Buchstabe E', 'Der Buchstabe A', 'Der Buchstabe S', 'Der Buchstabe I', 'A', 'hard', 'Samuel Morse gab den häufigsten Buchstaben der englischen und deutschen Sprache absichtlich die kürzesten Codes: E = ein Punkt, T = ein Strich!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Buchstabe hat im Morsecode das kürzeste Zeichen von allen (nur ein einziger Punkt „.“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben alle klassischen Spielkarten-Könige einen Schnurrbart – bis auf einen einzigen?', 'Der Kreuz-König', 'Der Herz-König', 'Der Pik-König', 'Der Karo-König', 'B', 'hard', 'Der Herz-König ist glattrasiert und hält sich sein Schwert hinter den Kopf – ein historischer Kopierfehler französischer Holzschneider im 16. Jahrhundert!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben alle klassischen Spielkarten-Könige einen Schnurrbart – bis auf einen einzigen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Von welcher einzigen Urpflanze stammen Brokkoli, Blumenkohl, Kohlrabi und Rosenkohl alle ab?', 'Spinat', 'Sellerie', 'Gemüsekohl', 'Lauch', 'C', 'hard', 'Alle zusammen stammen vom wilden Gemüsekohl (Brassica oleracea) ab – Menschen haben über Jahrhunderte nur unterschiedliche Teile (Blätter, Knospen, Stängel) großgezüchtet!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Von welcher einzigen Urpflanze stammen Brokkoli, Blumenkohl, Kohlrabi und Rosenkohl alle ab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Olympia-Tradition wurde erst 1936 erfunden und gab es in der Antike gar nicht?', 'Den Marathonlauf', 'Den Weitsprung', 'Den Diskuswurf', 'Den Fackellauf', 'D', 'hard', 'Zwar brannte in Olympia ein ewiges Feuer, aber der Staffel-Fackellauf von Griechenland bis ins Stadion wurde erst für die Spiele 1936 von Carl Diem erfunden.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Olympia-Tradition wurde erst 1936 erfunden und gab es in der Antike gar nicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kurze deutsche Wort im Duden endet auf stolze fünf Konsonanten direkt hintereinander?', 'Herbsts', 'Strumpfs', 'Angsts', 'Markts', 'A', 'hard', 'Genauer noch: „Herbsts“ (Genitiv von Herbst) endet auf r-b-s-t-s – und „schrumpfst“ bringt es sogar auf sechs Konsonanten am Wortende!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kurze deutsche Wort im Duden endet auf stolze fünf Konsonanten direkt hintereinander?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welcher Insel liegt eine legendäre Insel in einem See auf einer Insel in einem See?', 'Island', 'Luzon', 'Borneo', 'Madagaskar', 'B', 'hard', 'Im Taal-See auf der philippinischen Insel Luzon liegt Volcano Island mit einem Kratersee, aus dem der winzige Felsen Vulcan Point ragt – eine Insel-in-Insel-in-Insel!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welcher Insel liegt eine legendäre Insel in einem See auf einer Insel in einem See?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt ein Wort wie „umfahren“, das je nach Betonung zwei gegensätzliche Bedeutungen hat?', 'Palindrom', 'Oxymoron', 'Januswort', 'Anagramm', 'C', 'hard', 'Benannt nach dem zweigesichtigen römischen Gott Janus: „UMfahren“ (niederfahren) und „umFAHREN“ (drumherumfahren) sind perfekte Gegenteile im selben Wort!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt ein Wort wie „umfahren“, das je nach Betonung zwei gegensätzliche Bedeutungen hat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier produziert als einziges bekanntes Lebewesen der Erde von Natur aus würfelförmigen Kot?', 'Das Schnabeltier', 'Der Koala', 'Das Gürteltier', 'Der Wombat', 'D', 'hard', 'Durch die besondere Elastizität seines Darms formt der australische Wombat kleine Würfel, damit sie auf Felsen und Baumstümpfen als Reviermarkierung nicht wegrollen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier produziert als einziges bekanntes Lebewesen der Erde von Natur aus würfelförmigen Kot?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die tatsächliche Hauptursache dafür, dass ein frisch gemähter Rasen für uns so herrlich duftet?', 'Chemischer Notschrei des Grases', 'Verdunstendes Grundwasser', 'Aufgewirbelter Blütenpollen', 'Schmieröl vom Rasenmäher', 'A', 'hard', 'Verletzte Grashalme setzen flüchtige grüne Blattduftstoffe (GLV) als Stresssignal frei, um Fressfeinde von Raupen anzulocken – für unsere Nase riecht es nach Sommer!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die tatsächliche Hauptursache dafür, dass ein frisch gemähter Rasen für uns so herrlich duftet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Erfinder meldete 1876 sein Telefonpatent nur zwei Stunden vor Elisha Gray an?', 'Thomas Edison', 'Alexander G. Bell', 'Samuel Morse', 'Nikola Tesla', 'B', 'hard', 'Schon 1861 hatte außerdem der deutsche Lehrer Philipp Reis ein funktionierendes „Telephon“ vorgeführt – den großen Weltruhm sicherte sich 1876 aber Bell.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Erfinder meldete 1876 sein Telefonpatent nur zwei Stunden vor Elisha Gray an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum drehen sich fast alle Wendeltreppen in alten Ritterburgen nach oben im Uhrzeigersinn?', 'Wegen der Erdrotation', 'Wegen alter Bauregeln', 'Vorteil für Verteidiger', 'Für gutes Regenwasser', 'C', 'hard', 'Wenn Angreifer rechtsläufig nach oben stürmten, blockierte die mittlere Steinsäule ihren rechten Schwertarm – während der Verteidiger von oben frei zuschlagen konnte!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum drehen sich fast alle Wendeltreppen in alten Ritterburgen nach oben im Uhrzeigersinn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hat das echte Fell eines Eisbären unter dem Mikroskop – und welche Farbe hat seine Haut darunter?', 'Weißes Fell und rosa Haut', 'Gelbes Fell und weiße Haut', 'Graues Fell und blaue Haut', 'Durchsichtiges Fell, schwarze Haut', 'D', 'hard', 'Die hohlen, farblosen Haare streuen das Sonnenlicht weiß, und die pechschwarze Haut darunter saugt jede noch so schwache Sonnenwärme der Arktis auf!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hat das echte Fell eines Eisbären unter dem Mikroskop – und welche Farbe hat seine Haut darunter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches afrikanische Land besitzt über 200 antike Pyramiden – deutlich mehr als Ägypten?', 'Sudan', 'Libyen', 'Äthiopien', 'Marokko', 'A', 'hard', 'Im Sudan stehen über 200 steile nubische Pyramiden (u. a. in Meroe) – fast doppelt so viele wie im berühmteren Nachbarland Ägypten!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches afrikanische Land besitzt über 200 antike Pyramiden – deutlich mehr als Ägypten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wovor genau haben Menschen mit einer „Hippopotomonstrosesquippedaliophobie“ ironischerweise Angst?', 'Vor riesigen Flusspferden', 'Vor sehr langen Wörtern', 'Vor tiefen Badewannen', 'Vor bunten Fremdwörtern', 'B', 'hard', 'Ein herrlich gemeiner Scherz der Sprachgeschichte: Ausgerechnet die Angst vor langen Wörtern trägt selbst ein 36 Buchstaben langes Monsterwort!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wovor genau haben Menschen mit einer „Hippopotomonstrosesquippedaliophobie“ ironischerweise Angst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Unternehmen produziert jedes Jahr mit Abstand die allermeisten Gummireifen der Welt?', 'Michelin', 'Bridgestone', 'LEGO', 'Continental', 'C', 'hard', 'Über 300 Millionen winzige Gummireifen produziert der dänische Spielzeughersteller LEGO pro Jahr – damit steht LEGO seit 2012 im Guinness-Buch als größter Reifenhersteller der Welt!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Unternehmen produziert jedes Jahr mit Abstand die allermeisten Gummireifen der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche verblüffende Besonderheit trennt die beiden nur 4 km entfernten Diomedes-Inseln?', 'Sie wechseln jährlich das Land', 'Sie versinken bei Flut komplett', 'Sie bestehen aus reinem Eis', '21 Stunden Zeitunterschied auf 4 km', 'D', 'hard', 'Zwischen der russischen und der amerikanischen Insel verläuft exakt die internationale Datumsgrenze – man blickt also buchstäblich ins Gestern oder Morgen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche verblüffende Besonderheit trennt die beiden nur 4 km entfernten Diomedes-Inseln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woher stammt der weltbekannte Markenname der flüssigen Würze „Maggi“ eigentlich?', 'Vom Schweizer Erfinder Julius Maggi', 'Vom englischen Wort „Magic“', 'Von der Pflanze Liebstöckel', 'Von einer Stadt in Norditalien', 'A', 'hard', 'Der Schweizer Müller Julius Maggi erfand 1886 die flüssige Würze für Arbeiterfamilien – Liebstöckel („Maggikraut“) ist darin übrigens gar nicht enthalten!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woher stammt der weltbekannte Markenname der flüssigen Würze „Maggi“ eigentlich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Jahre lang dauerte der berühmte „Hundertjährige Krieg“ zwischen England und Frankreich tatsächlich?', 'Genau 100 Jahre', 'Ganze 116 Jahre', 'Nur 88 Jahre', 'Knapp 99 Jahre', 'B', 'hard', 'Mit mehreren längeren Waffenstillständen zog sich der Konflikt von 1337 bis 1453 über 116 Jahre hin – erst Historiker des 19. Jahrhunderts rundeten den Namen auf 100 ab.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Jahre lang dauerte der berühmte „Hundertjährige Krieg“ zwischen England und Frankreich tatsächlich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche noch heute bestehende Universität ist über 300 Jahre älter als das Reich der Azteken?', 'Universität Heidelberg', 'Harvard University', 'Universität Oxford', 'Humboldt-Universität', 'C', 'hard', 'In Oxford wurde bereits um 1096 gelehrt – über 300 Jahre bevor die Azteken 1428 ihr großes Reich in Mexiko gründeten!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche noch heute bestehende Universität ist über 300 Jahre älter als das Reich der Azteken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Vogel besitzt im Verhältnis zu seiner Körpergröße den längsten Schnabel der Welt?', 'Der große Pelikan', 'Der bunte Tukan', 'Der weiße Storch', 'Der Schwertkolibri', 'D', 'hard', 'Der Schnabel des südamerikanischen Schwertschnabelkolibris ist mit über zehn Zentimetern länger als sein gesamter restlicher Körper!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Vogel besitzt im Verhältnis zu seiner Körpergröße den längsten Schnabel der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum hat ein ganz normaler Kleiderbügel aus Draht oder Holz oft zwei kleine Kerben oben an den Schultern?', 'Für feine Träger und Schlaufen', 'Um Gewicht beim Holz zu sparen', 'Zur Belüftung von Wollpullovern', 'Als Halterung für Krawatten', 'A', 'hard', 'Die kleinen Einkerbungen halten dünne Spaghettiträger von Tops und Kleidern sicher fest, damit nichts vom Bügel rutscht.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum hat ein ganz normaler Kleiderbügel aus Draht oder Holz oft zwei kleine Kerben oben an den Schultern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weltberühmte Maler verkaufte zu Lebzeiten angeblich nur ein einziges Bild („Der rote Weinberg“)?', 'Claude Monet', 'Vincent van Gogh', 'Paul Gauguin', 'Edvard Munch', 'B', 'hard', 'Die belgische Malerin Anna Boch kaufte „Der rote Weinberg“ 1890 für 400 Francs – nur wenige Monate vor van Goghs frühem Tod.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weltberühmte Maler verkaufte zu Lebzeiten angeblich nur ein einziges Bild („Der rote Weinberg“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriose Besonderheit hat der Buchstabe „J“ im gesamten Periodensystem der Elemente?', 'Er steht für zehn Elemente', 'Er steht nur für Edelgase', 'Er kommt kein einziges Mal vor', 'Er steht ganz oben links', 'C', 'hard', 'Weder das J noch das Q tauchen in irgendeinem offiziellen chemischen Elementsymbol auf (Jod heißt international „Iodine“ mit Symbol I)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriose Besonderheit hat der Buchstabe „J“ im gesamten Periodensystem der Elemente?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Produkt wurde 1974 in Ohio als allererstes über einen Supermarkt-Scanner gezogen?', 'Eine Dose Tomatensuppe', 'Eine Packung Cornflakes', 'Eine Flasche Limonade', 'Ein Zehnerpack Kaugummi', 'D', 'hard', 'Am 26. Juni 1974 piepte im Marsh-Supermarkt in Troy (Ohio) ein Pack Wrigley’s Juicy Fruit Kaugummi – ein Nachbau der Packung steht heute im Smithsonian Museum!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Produkt wurde 1974 in Ohio als allererstes über einen Supermarkt-Scanner gezogen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches europäische Land hat heute deutlich mehr Fahrräder als Einwohner?', 'Die Niederlande', 'Österreich', 'Spanien', 'Portugal', 'A', 'hard', 'In den Niederlanden gibt es rund 23 Millionen Fahrräder bei nur etwa 18 Millionen Einwohnern – im Schnitt besitzt also jeder Niederländer mehr als ein Rad!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches europäische Land hat heute deutlich mehr Fahrräder als Einwohner?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte deutsche Spruch „Alle Wege führen nach Rom“ stammt eigentlich wörtlich aus welcher Epoche?', 'Aus dem antiken Rom', 'Aus dem Mittelalter', 'Aus der Renaissance', 'Aus dem 19. Jahrhundert', 'B', 'hard', 'Obwohl das römische Straßennetz riesig war, tauchte der genaue Satz „Mille viae ducunt homines per saecula Romam“ erst um 1175 beim Dichter Alain de Lille auf!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte deutsche Spruch „Alle Wege führen nach Rom“ stammt eigentlich wörtlich aus welcher Epoche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welcher zufälligen Kreuzung entstand die Grapefruit im 18. Jahrhundert auf Barbados?', 'Zitrone und Limette', 'Mandarine und Kumquat', 'Pampelmuse und Orange', 'Bergamotte und Yuzu', 'C', 'hard', 'Die Grapefruit ist eine spontane Kreuzung aus Pampelmuse (Pomelo) und Süßorange – entdeckt um 1750 auf Barbados.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welcher zufälligen Kreuzung entstand die Grapefruit im 18. Jahrhundert auf Barbados?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür nähte Levi Strauss 1873 ursprünglich die winzige kleine Tasche vorne rechts in jede Jeans?', 'Für ein Feuerzeug', 'Für Kleingeld', 'Für Fahrkarten', 'Für eine Taschenuhr', 'D', 'hard', 'Levi Strauss nähte diese „Watch Pocket“ 1873 extra für Cowboys und Goldgräber ein, damit ihre wertvolle Taschenuhr beim Reiten sicher geschützt blieb!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür nähte Levi Strauss 1873 ursprünglich die winzige kleine Tasche vorne rechts in jede Jeans?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Gegen welches begehrte Gewürz tauschten die Niederländer 1667 ihre Kolonie Neu-Amsterdam?', 'Die Muskatnuss', 'Der Schwarze Pfeffer', 'Die Gewürznelke', 'Der Echte Zimt', 'A', 'hard', 'Aus dem abgegebenen Neu-Amsterdam machten die Briten später das weltberühmte New York City – damals hielten die Niederländer den Muskat-Deal tatsächlich für das bessere Geschäft!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Gegen welches begehrte Gewürz tauschten die Niederländer 1667 ihre Kolonie Neu-Amsterdam?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Präsident steht als einziger Präsident in der „National Wrestling Hall of Fame“?', 'George Washington', 'Abraham Lincoln', 'Theodore Roosevelt', 'John F. Kennedy', 'B', 'hard', 'In seiner Jugend war der 1,93 Meter große Abraham Lincoln ein gefürchteter Ringer und gewann rund 300 Kämpfe bei nur einer einzigen dokumentierten Niederlage!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Präsident steht als einziger Präsident in der „National Wrestling Hall of Fame“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Knochen hat ein erwachsener Hai in seinem gesamten Körper?', 'Über 500 Knochen', 'Genau 206 Knochen', 'Genau null Knochen', 'Etwa 120 Knochen', 'C', 'hard', 'Das gesamte Skelett eines Hais besteht aus leichtem, extrem flexiblem Knorpel – kein einziger echter Knochen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Knochen hat ein erwachsener Hai in seinem gesamten Körper?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Dichter prägte 1827 im Gespräch mit Eckermann den Begriff „Weltliteratur“?', 'Friedrich Schiller', 'Heinrich Heine', 'Gotthold Lessing', 'Johann W. Goethe', 'D', 'hard', 'Goethe prägte 1827 im Gespräch mit Eckermann den Begriff „Weltliteratur“ – und nebenbei auch Wörter wie „Wahlverwandtschaft“ und „Schadenfreude“ machte er populär.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Dichter prägte 1827 im Gespräch mit Eckermann den Begriff „Weltliteratur“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man ein Wort, das rückwärts gelesen ein anderes echtes Wort ergibt (wie „Regal“ / „Lager“)?', 'Semordnilap', 'Palindrom', 'Akronym', 'Tautogramm', 'A', 'hard', 'Witziges Detail: „Semordnilap“ ist einfach das Wort „Palindromes“ rückwärts gelesen! Weitere deutsche Beispiele sind „Gras / Sarg“ oder „Leben / Nebel“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man ein Wort, das rückwärts gelesen ein anderes echtes Wort ergibt (wie „Regal“ / „Lager“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das französische Wort „Croissant“ wörtlich ins Deutsche übersetzt?', 'Buttergebäck', 'Zunehmender Mond', 'Morgenstern', 'Blätterteig', 'B', 'hard', '„Croissant“ kommt vom französischen „croître“ (wachsen) und meint die Sichel des zunehmenden Mondes – das Vorbild war übrigens das österreichische Kipferl!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das französische Wort „Croissant“ wörtlich ins Deutsche übersetzt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches chemische Element wurde 1997 als erstes nach einer damals noch lebenden Person benannt?', 'Einsteinium', 'Curium', 'Seaborgium', 'Nobelium', 'C', 'hard', 'Element 106 wurde zu Lebzeiten des US-Chemikers Glenn T. Seaborg benannt (später auch noch Oganesson für Juri Oganessian) – Seaborg konnte seine Adresse im Scherz aus Elementsymbolen schreiben!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches chemische Element wurde 1997 als erstes nach einer damals noch lebenden Person benannt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum haben Fenster in modernen Passagierflugzeugen immer abgerundete statt spitze Ecken?', 'Es sieht moderner aus', 'Man putzt sie leichter', 'Sie wiegen deutlich weniger', 'Verhindert Risse im Metall', 'D', 'hard', 'Nach tragischen Abstürzen des ersten Düsenjets De Havilland Comet 1954 entdeckte man, dass sich der Druck an eckigen Fenstern konzentrierte und Risse verursachte – runde Ecken verteilen die Spannung!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum haben Fenster in modernen Passagierflugzeugen immer abgerundete statt spitze Ecken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches europäische Land hat weder Eisenbahn noch Flughafen, aber eine Fußball-Nationalelf?', 'Andorra', 'Luxemburg', 'Monaco', 'Malta', 'A', 'hard', 'Andorra liegt hoch in den Pyrenäen ohne Schienen und ohne Flughafen – Monaco hat immerhin einen Bahnhof und Malta einen großen internationalen Flughafen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches europäische Land hat weder Eisenbahn noch Flughafen, aber eine Fußball-Nationalelf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was haben ein echter Diamant und die Mine eines normalen Bleistifts chemisch gemeinsam?', 'Beide bestehen aus Quarz', 'Beide sind reiner Kohlenstoff', 'Beide enthalten flüssiges Blei', 'Beide bestehen aus Silizium', 'B', 'hard', 'Nur die Anordnung der Kohlenstoffatome unterscheidet den härtesten Naturstoff der Erde (Diamant) vom butterweichen Graphit in deinem Bleistift!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was haben ein echter Diamant und die Mine eines normalen Bleistifts chemisch gemeinsam?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Hollywood-Star meldete 1942 ein Patent für einen wichtigen Vorläufer von WLAN und Bluetooth an?', 'Marilyn Monroe', 'Audrey Hepburn', 'Hedy Lamarr', 'Grace Kelly', 'C', 'hard', 'Die österreichisch-amerikanische Hollywood-Diva Hedy Lamarr entwickelte 1942 zusammen mit Komponist George Antheil eine störungssichere Funksteuerung für Torpedos!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Hollywood-Star meldete 1942 ein Patent für einen wichtigen Vorläufer von WLAN und Bluetooth an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Mathe-Phänomen, dass schon bei 23 Personen die Chance auf gleiche Geburtstage über 50 % liegt?', 'Zwillingsparadoxon', 'Ziegenproblem', 'Schubfachprinzip', 'Geburtstagsparadoxon', 'D', 'hard', 'Weil man nicht nur mit einer Person vergleicht, sondern alle 253 möglichen Paare unter 23 Personen zählt, liegt die Wahrscheinlichkeit bei verblüffenden 50,7 %!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Mathe-Phänomen, dass schon bei 23 Personen die Chance auf gleiche Geburtstage über 50 % liegt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Getränk entstand 1940 in Deutschland aus Molke, weil Coca-Cola-Sirup fehlte?', 'Fanta', 'Sprite', 'Mezzo Mix', 'Apfelschorle', 'A', 'hard', 'Max Keith mischte damals Molke und Apfelfasern und rief die Belegschaft auf, ihre „Fantasie“ spielen zu lassen – ein Mitarbeiter rief sofort „Fanta!“.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Getränk entstand 1940 in Deutschland aus Molke, weil Coca-Cola-Sirup fehlte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land nutzt für seine Nationalhymne exakt dieselbe Melodie wie Großbritannien?', 'Luxemburg', 'Liechtenstein', 'Andorra', 'San Marino', 'B', 'hard', 'Die liechtensteinische Hymne „Oben am jungen Rhein“ wird auf exakt dieselbe Melodie gesungen wie das britische „God Save the King“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land nutzt für seine Nationalhymne exakt dieselbe Melodie wie Großbritannien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Film-Pionier hält mit 26 Auszeichnungen bis heute den ewigen Rekord für die meisten Oscars?', 'Steven Spielberg', 'John Williams', 'Walt Disney', 'Alfred Hitchcock', 'C', 'hard', 'Walt Disney war insgesamt 59-mal nominiert – für „Schneewittchen“ erhielt er 1939 sogar eine Sonder-Statue bestehend aus einem großen und sieben kleinen Oscars!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Film-Pionier hält mit 26 Auszeichnungen bis heute den ewigen Rekord für die meisten Oscars?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die tatsächliche Bedeutung des berühmten Schach-Ausrufs „Schachmatt“ aus dem Persischen („Schah mat“)?', 'Der König ist tot', 'Der König flieht schnell', 'Das Spiel ist vorbei', 'Der König ist hilflos', 'D', 'hard', '„Schah“ bedeutet König und „mat“ im Persischen „hilflos / erstarrt / überrumpelt“ – er wird im Schach ja auch nie wirklich geschlagen.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die tatsächliche Bedeutung des berühmten Schach-Ausrufs „Schachmatt“ aus dem Persischen („Schah mat“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Unter welchem im fernen Spanien aufgewachsenen Kaiser entstand der Spruch „Das kommt mir spanisch vor“?', 'Karl V.', 'Karl der Große', 'Wilhelm II.', 'Barbarossa', 'A', 'hard', 'Als der in Spanien aufgewachsene Habsburger Karl V. 1519 deutscher Kaiser wurde, wirkten seine fremden spanischen Hofsitten auf die Deutschen reichlich seltsam!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Unter welchem im fernen Spanien aufgewachsenen Kaiser entstand der Spruch „Das kommt mir spanisch vor“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche spanische Metropole besitzt eine weltberühmte Kirche, an der seit über 140 Jahren gebaut wird?', 'Madrid', 'Barcelona', 'Sevilla', 'Valencia', 'B', 'hard', 'Der Bau von Antoni Gaudís Sagrada Família in Barcelona begann 1882 – und noch immer arbeiten Architekten an den letzten Türmen und Fassaden.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche spanische Metropole besitzt eine weltberühmte Kirche, an der seit über 140 Jahren gebaut wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Büro-Kultprodukt erfand ein Chemiker 1968 zufällig, weil sein Kleber zu schwach klebte?', 'Tesafilm', 'Sekundenkleber', 'Post-it-Haftnotiz', 'Pflasterstreifen', 'C', 'hard', 'Erst Jahre später hatte Kollege Art Fry im Kirchenchor die geniale Idee, mit dem schwach klebenden Leim wiederablösbare Lesezeichen ins Gesangbuch zu kleben!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Büro-Kultprodukt erfand ein Chemiker 1968 zufällig, weil sein Kleber zu schwach klebte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verursacht den kurzen, harmlosen Stromschlag an Türklinken nach dem Laufen über Teppich?', 'Kurzschluss', 'Induktion', 'Wechselstrom', 'Elektrostatik', 'D', 'hard', 'Durch Reibung sammelt der Körper tausende Volt statischer Ladung an – weil die Stromstärke aber winzig ist, ziept es nur kurz ganz harmlos!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verursacht den kurzen, harmlosen Stromschlag an Türklinken nach dem Laufen über Teppich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Berliner Erfinder baute 1941 mit dem „Z3“ den ersten programmgesteuerten Computer?', 'Konrad Zuse', 'Werner Siemens', 'Otto Lilienthal', 'Gottlieb Daimler', 'A', 'hard', 'Konrad Zuse begann seine Rechenmaschinen im Wohnzimmer seiner Eltern in Berlin-Kreuzberg zu basteln, weil er das endlose Rechnen als Bauingenieur satt hatte!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Berliner Erfinder baute 1941 mit dem „Z3“ den ersten programmgesteuerten Computer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche bekannte „Nuss“ ist botanisch gesehen gar keine echte Nuss, sondern eine Steinfrucht?', 'Die Haselnuss', 'Die Kokosnuss', 'Die Marone', 'Die Eichel', 'B', 'hard', 'Genau wie Walnuss, Mandel und Pistazie zählt die Kokosnuss botanisch zu den Steinfrüchten – echte Nüsse sind dagegen Haselnuss, Marone und Eichel!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche bekannte „Nuss“ ist botanisch gesehen gar keine echte Nuss, sondern eine Steinfrucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie oft sagt Sherlock Holmes den Spruch „Elementar, mein lieber Watson“ in den Originalbüchern?', 'Über hundertmal', 'Genau siebenmal', 'Kein einziges Mal', 'Nur im letzten Band', 'C', 'hard', 'Genau wie „Beam me up, Scotty“ in Star Trek ist auch „Elementar, mein lieber Watson“ ein legendäres Fehlzitat – es entstand erst durch spätere Theaterstücke und Filme!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie oft sagt Sherlock Holmes den Spruch „Elementar, mein lieber Watson“ in den Originalbüchern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Planet unseres Sonnensystems rollt um 98 Grad gekippt quasi auf der Seite um die Sonne?', 'Venus', 'Neptun', 'Saturn', 'Uranus', 'D', 'hard', 'Vermutlich kippte eine gigantische Urzeit-Kollision den Eisriesen Uranus auf die Seite – deshalb dauert dort ein Polar-Sommer ganze 42 Erdjahre!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Planet unseres Sonnensystems rollt um 98 Grad gekippt quasi auf der Seite um die Sonne?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der erdige, angenehme Duft, der nach einem warmen Sommerregen vom Boden aufsteigt?', 'Petrichor', 'Ozonduft', 'Humusnebel', 'Terpenluft', 'A', 'hard', 'Das griechische Kunstwort „Petrichor“ (Stein + Götterblut) wurde 1964 geprägt – verantwortlich ist vor allem der Stoff Geosmin von harmlosen Bodenbakterien.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der erdige, angenehme Duft, der nach einem warmen Sommerregen vom Boden aufsteigt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land besitzt mit über 260.000 gezählten Inseln die allermeisten Inseln der Welt?', 'Indonesien', 'Schweden', 'Japan', 'Philippinen', 'B', 'hard', 'Überraschung: Nicht Indonesien (ca. 17.000), sondern Schweden (ca. 267.570), Norwegen und Finnland führen mit ihren unzähligen Schären und Seeinseln die Weltliste an!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land besitzt mit über 260.000 gezählten Inseln die allermeisten Inseln der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus dem Vor- und Nachnamen welches deutschen Schuhmachers entstand der Weltmarkenname „Adidas“?', 'Anton Dietz', 'Albert Dachs', 'Adolf Dassler', 'August Damm', 'C', 'hard', '„Adi“ Dassler gründete 1949 Adidas im fränkischen Herzogenaurach – und sein Bruder Rudolf gründete nach einem Familienstreit auf der anderen Flussseite prompt Puma!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus dem Vor- und Nachnamen welches deutschen Schuhmachers entstand der Weltmarkenname „Adidas“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriose Besonderheit hat die Zahl „4“ im Deutschen und Englischen als einzige Zahl (im Englischen)?', 'Sie ist die größte Primzahl', 'Sie reimt sich auf kein Wort', 'Sie steht immer am Wortende', 'Buchstabenzahl gleich ihrem Wert', 'D', 'hard', '„vier“ hat genau 4 Buchstaben und „four“ hat ebenfalls genau 4 Buchstaben – probiert man es im Englischen mit irgendeiner anderen Zahl und zählt weiter, landet man immer bei „four“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriose Besonderheit hat die Zahl „4“ im Deutschen und Englischen als einzige Zahl (im Englischen)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Küchengerät wurde 1945 zufällig entdeckt, als ein Schokoriegel neben Radar schmolz?', 'Die Mikrowelle', 'Der Induktionsherd', 'Der Toaster', 'Der Schnellkochtopf', 'A', 'hard', 'Percy Spencer testete danach sofort Popcornkörner vor der Magnetron-Röhre – sie ploppten quer durchs Labor, und der erste „Radarange“-Ofen war geboren!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Küchengerät wurde 1945 zufällig entdeckt, als ein Schokoriegel neben Radar schmolz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hatte die New Yorker Freiheitsstatue, als sie 1886 frisch eingeweiht wurde?', 'Strahlend weiß', 'Glänzend kupferbraun', 'Leuchtend goldgelb', 'Schon immer mintgrün', 'B', 'hard', 'Die Haut der Freiheitsstatue besteht aus reinem Kupferblech – erst nach rund 20 Jahren an der salzigen Seeluft bildete sich die schützende grüne Patina!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hatte die New Yorker Freiheitsstatue, als sie 1886 frisch eingeweiht wurde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Zeitzonen hat das riesige Land China offiziell trotz seiner gigantischen Ost-West-Ausdehnung?', 'Fünf Zeitzonen', 'Drei Zeitzonen', 'Eine einzige Zeitzone', 'Sieben Zeitzonen', 'C', 'hard', 'Seit 1949 gilt in ganz China einheitlich die Peking-Zeit – deshalb geht die Sonne ganz im Westen des Landes im Sommer teils erst gegen 10 Uhr morgens auf!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Zeitzonen hat das riesige Land China offiziell trotz seiner gigantischen Ost-West-Ausdehnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Erfinder schlug 1784 in Paris augenzwinkernd erstmals eine Art Sommerzeit vor?', 'George Washington', 'Thomas Jefferson', 'Abraham Lincoln', 'Benjamin Franklin', 'D', 'hard', 'In Paris rechnete Benjamin Franklin augenzwinkernd vor, wie viele Millionen Pfund Kerzenwachs die Pariser sparen könnten, wenn sie morgens früher aufstünden!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Erfinder schlug 1784 in Paris augenzwinkernd erstmals eine Art Sommerzeit vor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele schwarze Fünfecke besitzt ein klassischer schwarz-weißer Lederfußball von 1970?', 'Genau 12 Fünfecke', 'Genau 20 Fünfecke', 'Genau 16 Fünfecke', 'Genau 8 Fünfecke', 'A', 'hard', 'Der legendäre „Telstar“-Ball von 1970 ist ein mathematischer Ikosaederstumpf aus exakt 12 schwarzen Fünfecken und 20 weißen Sechsecken (zusammen 32 Felder).'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele schwarze Fünfecke besitzt ein klassischer schwarz-weißer Lederfußball von 1970?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Von welchem italienischen Alltagswort stammt unser Ausdruck „Fiasko“ für eine große Pleite?', 'Vom spanischen Wort für Sturm', 'Vom italienischen Wort für Flasche', 'Vom lateinischen Wort für Feuer', 'Vom französischen Wort für Loch', 'B', 'hard', '„Fare fiasco“ heißt wörtlich „eine Flasche machen“ – angeblich wenn Glasbläser in Venedig ein edles Kunstglas vermasselten und daraus notgedrungen nur noch eine schlichte Flasche bliesen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Von welchem italienischen Alltagswort stammt unser Ausdruck „Fiasko“ für eine große Pleite?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier erzeugt das lauteste Geräusch im gesamten Tierreich – lauter als ein Düsenjet?', 'Der laute Brüllaffe', 'Der starke Löwe', 'Der tiefe Pottwal', 'Der große Elefant', 'C', 'hard', 'Die Klicklaute eines Pottwals erreichen unter Wasser bis zu 230 Dezibel – dicht gefolgt vom winzigen Knallkrebs, der mit seiner Schere Luftblasen explodieren lässt!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier erzeugt das lauteste Geräusch im gesamten Tierreich – lauter als ein Düsenjet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen riesigen US-Bundesstaat kauften die USA 1867 für weniger als zwei Cent pro Morgen?', 'Kalifornien', 'Texas', 'Hawaii', 'Alaska', 'D', 'hard', 'Anfangs verspotteten Kritiker den Kauf als „Sewards Eiskasten“ – bis wenige Jahrzehnte später riesige Gold- und Ölvorkommen entdeckt wurden!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen riesigen US-Bundesstaat kauften die USA 1867 für weniger als zwei Cent pro Morgen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches harmlose Tier trägt den unheimlichen englischen Gruppennamen „a murder of …“?', 'Krähen', 'Eulen', 'Fledermäuse', 'Spinnen', 'A', 'hard', 'Das Englische liebt poetische Gruppennamen für Tiere: „a murder of crows“ (Krähen), „a parliament of owls“ (Eulen) und „a flamboyance of flamingos“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches harmlose Tier trägt den unheimlichen englischen Gruppennamen „a murder of …“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was verursacht das typische, harmlose „Knacken“, wenn man seine Fingerknöchel zieht?', 'Knochen reiben kurz aneinander', 'Gasbläschen in Gelenkflüssigkeit', 'Sehnen schnalzen über Muskeln', 'Knorpel bricht ganz leicht ein', 'B', 'hard', 'Beim Ziehen sinkt der Druck im Gelenk schlagartig, sodass sich eine kleine Gasblase in der Gelenkflüssigkeit bildet – Arzt Donald Unger knackte 60 Jahre lang nur links und gewann dafür den Ig-Nobelpreis!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was verursacht das typische, harmlose „Knacken“, wenn man seine Fingerknöchel zieht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche europäische Großstadt hat tatsächlich mehr Brücken als Venedig und Amsterdam zusammen?', 'London', 'Paris', 'Hamburg', 'Wien', 'C', 'hard', 'Mit rund 2.500 Brücken über Elbe, Alster und unzählige Fleete ist Hamburg die brückenreichste Stadt Europas (Venedig hat rund 400, Amsterdam rund 1.200)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche europäische Großstadt hat tatsächlich mehr Brücken als Venedig und Amsterdam zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort fehlt im berühmten (fälschlich Einstein zugeschriebenen) Satz über zwei unendliche Dinge?', 'Neugier', 'Fantasie', 'Geduld', 'Dummheit', 'D', 'hard', 'Der bissige Satz („…aber beim Universum bin ich mir noch nicht ganz sicher“) wird zwar weltweit Einstein zugeschrieben, taucht aber erstmals 1948 in einem Psychologie-Buch auf!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort fehlt im berühmten (fälschlich Einstein zugeschriebenen) Satz über zwei unendliche Dinge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was unterscheidet einen echten „Stalaktiten“ von einem „Stalagmiten“ in einer Tropfsteinhöhle?', 'Stalaktiten hängen von der Decke', 'Stalagmiten hängen von der Decke', 'Stalaktiten wachsen immer waagerecht', 'Beide Wörter bedeuten exakt dasselbe', 'A', 'hard', 'Geniale Eselsbrücke: Stalaktiten kleben an der Decke (oder „t“ wie Top), Stalagmiten wachsen vom Ground (Boden) nach oben!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was unterscheidet einen echten „Stalaktiten“ von einem „Stalagmiten“ in einer Tropfsteinhöhle?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche weltberühmte Zeichentrick-Figur trägt eine Matrosenjacke, aber grundsätzlich keine Hose?', 'Micky Maus', 'Donald Duck', 'Goofy', 'Bugs Bunny', 'B', 'hard', 'Und der beste Gag dabei: Kommt Donald Duck aus der Dusche, bindet er sich trotzdem sofort verschämt ein Handtuch um die Hüfte!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche weltberühmte Zeichentrick-Figur trägt eine Matrosenjacke, aber grundsätzlich keine Hose?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Land zog 1866 mit 80 Soldaten in den Krieg und kam mit 81 Männern zurück?', 'Andorra', 'San Marino', 'Liechtenstein', 'Luxemburg', 'C', 'hard', 'Die liechtensteinischen Soldaten bewachten im Krieg 1866 einen ruhigen Alpenpass ohne einen einzigen Schuss – und brachten auf dem Rückweg einfach einen neuen österreichischen Freund mit!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Land zog 1866 mit 80 Soldaten in den Krieg und kam mit 81 Männern zurück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Warum werden Astronauten auf der Raumstation ISS nach wenigen Wochen rund 4 cm größer?', 'Knochen wachsen im All schneller', 'Der Raumanzug streckt die Beine', 'Muskeln ziehen die Schultern hoch', 'Wirbelsäule dehnt sich ohne Druck', 'D', 'hard', 'Ohne die irdische Schwerkraft können sich die Bandscheiben zwischen den Wirbeln ausdehnen – kaum wieder zurück auf der Erde, schrumpfen die Astronauten rasch auf ihre alte Größe!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Warum werden Astronauten auf der Raumstation ISS nach wenigen Wochen rund 4 cm größer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches 1846 von einem Belgier erfundene Instrument vereint Blech-Körper und Holzbläser-Mundstück?', 'Das Saxofon', 'Die Klarinette', 'Das Waldhorn', 'Die Posaune', 'A', 'hard', 'Adolphe Sax überlebte als Kind angeblich sieben lebensgefährliche Unfälle (vom Sturz aus dem dritten Stock bis zum Verschlucken einer Nadel) und schenkte der Welt das Saxofon!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches 1846 von einem Belgier erfundene Instrument vereint Blech-Körper und Holzbläser-Mundstück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Land steht in der Hauptstadt eine Statue für einen fiktiven Detektiv in der Baker Street?', 'Frankreich', 'Großbritannien', 'Belgien', 'Irland', 'B', 'hard', 'In der Londoner Baker Street 221B befindet sich das Sherlock-Holmes-Museum – und noch immer kommen dort Briefe von Fans aus aller Welt an, die um Hilfe bei Rätseln bitten!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Land steht in der Hauptstadt eine Statue für einen fiktiven Detektiv in der Baker Street?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Meerestier heißt „Meeres-Einhorn“, weil ein linker Eckzahn bis zu drei Meter lang wird?', 'Der Schwertwal', 'Der Belugawal', 'Der Narwal', 'Der Buckelwal', 'C', 'hard', 'Im Mittelalter verkauften Seefahrer den spiralförmigen Stoßzahn des arktischen Narwals für horrende Summen an Könige als angeblich echtes „Einhorn-Horn“!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Meerestier heißt „Meeres-Einhorn“, weil ein linker Eckzahn bis zu drei Meter lang wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche verblüffende Flugkunst beherrscht der winzige Kolibri als einziger Vogel der Welt?', 'Er fliegt über 10.000 m hoch', 'Er schläft mitten im Gleitflug', 'Er taucht 50 Meter tief im Meer', 'Er kann perfekt rückwärts fliegen', 'D', 'hard', 'Mit bis zu 80 Flügelschlägen pro Sekunde in einer liegenden Acht kann der Kolibri nicht nur auf der Stelle schweben, sondern als einziger Vogel auch ausdauernd rückwärts fliegen!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche verblüffende Flugkunst beherrscht der winzige Kolibri als einziger Vogel der Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von 1865 gab einer seltenen Wahrnehmungsstörung über riesige und winzige Dinge ihren Namen?', 'Alice im Wunderland', 'Gullivers Reisen', 'Peter Pan', 'Der kleine Prinz', 'A', 'hard', 'Das „Alice-im-Wunderland-Syndrom“ (AIWS) kann vorübergehend etwa bei Migräne oder Fieber auftreten und verändert kurzzeitig das Größen- und Zeitgefühl.'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von 1865 gab einer seltenen Wahrnehmungsstörung über riesige und winzige Dinge ihren Namen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Philosoph aus Königsberg ging so pünktlich spazieren, dass Nachbarn ihre Uhren nach ihm stellten?', 'Georg W. Hegel', 'Immanuel Kant', 'Arthur Schopenhauer', 'Friedrich Nietzsche', 'B', 'hard', 'Immanuel Kant verließ Königsberg in seinem gesamten 80-jährigen Leben nie weiter als wenige Kilometer – und verpasste seinen Spaziergang angeblich nur, als er Rousseaus „Émile“ las!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Philosoph aus Königsberg ging so pünktlich spazieren, dass Nachbarn ihre Uhren nach ihm stellten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier im Wappen eines berühmten Sportwagens ist eigentlich das historische Wappen Stuttgarts?', 'Ein goldener Löwe', 'Ein schwarzer Adler', 'Ein steigendes Pferd', 'Ein roter Stier', 'C', 'hard', 'Stuttgart entstand einst als „Stutengarten“ (Gestüt) – deshalb prangt das schwarze Stuttgarter Rössle mitten im Porsche-Wappen (und sogar als Vorbild bei Ferrari)!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier im Wappen eines berühmten Sportwagens ist eigentlich das historische Wappen Stuttgarts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Meerestier stülpt zum Fressen von Muscheln seinen eigenen Magen nach außen?', 'Der Seeigel', 'Die Auster', 'Die Qualle', 'Der Seestern', 'D', 'hard', 'Um hart verschlossene Muscheln zu fressen, hebelt der Seestern die Schale einen winzigen Spalt auf, stülpt seinen Magen hinein und verdaut die Beute direkt außerhalb seines Körpers!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Meerestier stülpt zum Fressen von Muscheln seinen eigenen Magen nach außen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Farbe hatten die allermeisten Karotten in Europa ursprünglich vor dem 17. Jahrhundert?', 'Violett und gelb', 'Immer schon orange', 'Tief dunkelblau', 'Strahlend rot', 'A', 'hard', 'Bis ins 17. Jahrhundert waren Karotten meist violett, gelb oder weiß – erst niederländische Züchter züchteten (angeblich zu Ehren des Königshauses Oranien!) unsere heutige orangefarbene Möhre!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Farbe hatten die allermeisten Karotten in Europa ursprünglich vor dem 17. Jahrhundert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Joker stehen bei „Wer wird Millionär?“ in der klassischen Variante zur Verfügung?', 'Genau 2 Joker', 'Genau 3 Joker', 'Genau 4 Joker', 'Genau 5 Joker', 'B', 'hard', 'In der klassischen Variante sind es 3 Joker (50:50, Telefonjoker, Publikumsjoker) – nur wer auf die 16.000-€-Sicherheitsstufe verzichtet, bekommt den 4. Zusatzjoker!'
FROM public.topics t WHERE t.name = 'WWM-Style'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Joker stehen bei „Wer wird Millionär?“ in der klassischen Variante zur Verfügung?'
);
COMMIT;
