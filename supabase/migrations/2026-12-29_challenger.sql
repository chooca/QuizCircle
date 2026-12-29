-- Neues Spezialthema: Challenger (160 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active)
VALUES ('Challenger', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Philosoph prägte den berühmten Satz „Ich denke, also bin ich“?', 'René Descartes', 'Immanuel Kant', 'Baruch Spinoza', 'David Hume', 'A', 'easy', 'René Descartes formulierte „Cogito, ergo sum“ als unerschütterliches Fundament seines philosophischen Zweifels.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Philosoph prägte den berühmten Satz „Ich denke, also bin ich“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches chemische Element besitzt im Periodensystem das Symbol „W“?', 'Wasserstoff', 'Wolfram', 'Wismut', 'Weichblei', 'B', 'easy', 'Wolfram hat den höchsten Schmelzpunkt aller reinen Metalle (über 3.400 °C) und wurde deshalb für Glühfäden genutzt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches chemische Element besitzt im Periodensystem das Symbol „W“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche antike Bibliothek in Ägypten galt als bedeutendstes Wissenszentrum der Antike?', 'Bibliothek von Karthago', 'Bibliothek von Pergamon', 'Bibliothek von Alexandria', 'Bibliothek von Babylon', 'C', 'easy', 'Die Bibliothek von Alexandria beherbergte schätzungsweise mehrere hunderttausend Papyrusrollen aus dem gesamten Mittelmeerraum.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche antike Bibliothek in Ägypten galt als bedeutendstes Wissenszentrum der Antike?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Wirtschaft eine Situation mit nur einem einzigen Anbieter am Markt?', 'Oligopol', 'Kartell', 'Duopol', 'Monopol', 'D', 'easy', 'Bei einem Monopol fehlt der direkte Wettbewerb, sodass der Anbieter Preise und Mengen stark beeinflussen kann.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Wirtschaft eine Situation mit nur einem einzigen Anbieter am Markt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Bundesstaat besitzt die mit Abstand längste Küstenlinie der USA?', 'Alaska', 'Florida', 'Hawaii', 'Kalifornien', 'A', 'easy', 'Alaskas Küstenlinie ist durch tausende Inseln und Fjorde länger als die aller übrigen US-Bundesstaaten zusammen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Bundesstaat besitzt die mit Abstand längste Küstenlinie der USA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den direkten Übergang eines Stoffes vom Gas in den festen Zustand?', 'Kondensation', 'Resublimation', 'Verdampfung', 'Destillation', 'B', 'easy', 'Bei der Resublimation entsteht etwa Raureif, wenn Wasserdampf direkt zu Eiskristallen gefriert.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den direkten Übergang eines Stoffes vom Gas in den festen Zustand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher griechische Arzt gilt als Begründer der wissenschaftlichen Medizin und des ärztlichen Eids?', 'Aristoteles', 'Galenos', 'Hippokrates', 'Sokrates', 'C', 'easy', 'Hippokrates von Kos löste die Heilkunde im 5. Jahrhundert v. Chr. von rein religiösen Deutungen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher griechische Arzt gilt als Begründer der wissenschaftlichen Medizin und des ärztlichen Eids?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Stadt war bis 1923 die Hauptstadt des Osmanischen Reiches?', 'Ankara', 'Izmir', 'Bursa', 'Istanbul', 'D', 'easy', 'Nach der Gründung der Republik Türkei 1923 machte Mustafa Kemal Atatürk das zentraler gelegene Ankara zur Hauptstadt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Stadt war bis 1923 die Hauptstadt des Osmanischen Reiches?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was misst die physikalische Einheit „Pascal“?', 'Druck', 'Arbeit', 'Leistung', 'Ladung', 'A', 'easy', 'Benannt nach Blaise Pascal entspricht ein Pascal einer Kraft von einem Newton pro Quadratmeter.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was misst die physikalische Einheit „Pascal“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Astronom entdeckte 1781 mit Uranus den ersten Planeten der Neuzeit?', 'Edmond Halley', 'Wilhelm Herschel', 'Tycho Brahe', 'Edwin Hubble', 'B', 'easy', 'Der gebürtige Hannoveraner Wilhelm Herschel baute seine Spiegelteleskope selbst und entdeckte damit Uranus.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Astronom entdeckte 1781 mit Uranus den ersten Planeten der Neuzeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Werk von Adam Smith aus dem Jahr 1776 gilt als Gründungsbuch der modernen Volkswirtschaftslehre?', 'Das Kapital der Staaten', 'Der moderne Fürstenstaat', 'Der Wohlstand der Nationen', 'Vom Gesellschaftsvertrag', 'C', 'easy', 'In „The Wealth of Nations“ beschrieb Adam Smith die Arbeitsteilung und das berühmte Bild der „unsichtbaren Hand“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Werk von Adam Smith aus dem Jahr 1776 gilt als Gründungsbuch der modernen Volkswirtschaftslehre?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Biologie die Gesamtheit aller Erbinformationen einer Zelle oder eines Organismus?', 'Proteom', 'Chromatin', 'Enzym', 'Genom', 'D', 'easy', 'Das menschliche Genom umfasst rund 3,1 Milliarden Basenpaare, verteilt auf 23 Chromosomenpaare.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Biologie die Gesamtheit aller Erbinformationen einer Zelle oder eines Organismus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche mittelalterliche Handelsvereinigung norddeutscher Städte hatte ihr Zentrum in Lübeck?', 'Die Hanse', 'Die Gilde', 'Die Zunft', 'Der Bund', 'A', 'easy', 'Die Hanse prägte vom 12. bis 17. Jahrhundert den Seehandel im gesamten Nord- und Ostseeraum.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche mittelalterliche Handelsvereinigung norddeutscher Städte hatte ihr Zentrum in Lübeck?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Stilmittel, bei dem eine Aussage durch doppelte Verneinung untertrieben wird?', 'Anapher', 'Litotes', 'Ellipse', 'Klimax', 'B', 'easy', 'Beispiele für eine Litotes sind „nicht schlecht“ für „sehr gut“ oder „kein kleiner Erfolg“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Stilmittel, bei dem eine Aussage durch doppelte Verneinung untertrieben wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleine Drüse im Hals steuert mit Hormonen das Tempo unseres Stoffwechsels?', 'Zirbeldrüse', 'Nebenniere', 'Schilddrüse', 'Speicheldrüse', 'C', 'easy', 'Die schmetterlingsförmige Schilddrüse braucht Jod, um ihre wichtigen Stoffwechselhormone herzustellen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleine Drüse im Hals steuert mit Hormonen das Tempo unseres Stoffwechsels?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr gelang der Menschheit mit Apollo 11 die erste bemannte Mondlandung?', '1965', '1967', '1971', '1969', 'D', 'easy', 'Am 20. Juli 1969 betrat Neil Armstrong als erster Mensch den Mond, kurz darauf folgte Buzz Aldrin.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr gelang der Menschheit mit Apollo 11 die erste bemannte Mondlandung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Nichtmetall ist bei normaler Raumtemperatur als einziges flüssig?', 'Brom', 'Jod', 'Chlor', 'Bor', 'A', 'easy', 'Brom ist eine dunkelrotbraune, stark riechende Flüssigkeit – neben Quecksilber das einzige flüssige Element bei 20 °C.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Nichtmetall ist bei normaler Raumtemperatur als einziges flüssig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der längste Fluss auf dem europäischen Kontinent?', 'Donau', 'Wolga', 'Rhein', 'Dnepr', 'B', 'easy', 'Die Wolga in Russland ist rund 3.530 Kilometer lang und mündet in das Kaspische Meer.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der längste Fluss auf dem europäischen Kontinent?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Staatsmann verfasste im 16. Jahrhundert das berühmte Werk „Der Fürst“ über Machtpolitik?', 'Thomas Morus von London', 'Thomas Hobbes aus Malmesbury', 'Niccolò Machiavelli', 'Erasmus von Rotterdam', 'C', 'easy', 'Machiavelli analysierte in „Il Principe“ nüchtern und ohne moralische Illusionen, wie Herrscher Macht erringen und erhalten.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Staatsmann verfasste im 16. Jahrhundert das berühmte Werk „Der Fürst“ über Machtpolitik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie bezeichnet man in der Musik das langsame Lauterwerden einer Passage?', 'Staccato', 'Legato', 'Diminuendo', 'Crescendo', 'D', 'easy', 'Das Gegenteil von Crescendo ist Decrescendo oder Diminuendo (allmählich leiser werdend).'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie bezeichnet man in der Musik das langsame Lauterwerden einer Passage?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Großstadt ist die südlichste Hauptstadt eines souveränen Staates weltweit?', 'Wellington', 'Montevideo', 'Canberra', 'Santiago', 'A', 'easy', 'Neuseelands Hauptstadt Wellington liegt auf 41° 17’ südlicher Breite und gilt zudem als eine der windigsten Städte der Erde.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Großstadt ist die südlichste Hauptstadt eines souveränen Staates weltweit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Prozess, bei dem Pflanzen Wasser über ihre Blätter an die Luft abgeben?', 'Osmosevorgang', 'Transpiration', 'Zellatmung', 'Diffusionsfluss', 'B', 'easy', 'Durch die Transpiration entsteht ein Sog, der Wasser und Mineralstoffe von den Wurzeln bis in die höchsten Baumkronen zieht.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Prozess, bei dem Pflanzen Wasser über ihre Blätter an die Luft abgeben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher britische Mathematiker knackte im Zweiten Weltkrieg maßgeblich die deutsche Enigma-Chiffre?', 'John von Neumann', 'Claude Shannon', 'Alan Turing', 'Kurt Gödel', 'C', 'easy', 'Alan Turing gilt zudem als einer der wichtigsten theoretischen Begründer der modernen Informatik.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher britische Mathematiker knackte im Zweiten Weltkrieg maßgeblich die deutsche Enigma-Chiffre?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Planet unseres Sonnensystems besitzt die meisten bisher entdeckten Monde?', 'Jupiter', 'Uranus', 'Neptun', 'Saturn', 'D', 'easy', 'Saturn führt mit weit über 140 bestätigten Monden vor Jupiter.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Planet unseres Sonnensystems besitzt die meisten bisher entdeckten Monde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man in der Finanzwelt unter „Inflation“?', 'Anhaltender Anstieg des Preisniveaus', 'Dauerhaftes Sinken aller Preise', 'Schnelles Wachstum der Börsen', 'Fester Wechselkurs zweier Länder', 'A', 'easy', 'Bei Inflation verliert das Geld an Kaufkraft – für denselben Geldbetrag bekommt man weniger Waren und Dienstleistungen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man in der Finanzwelt unter „Inflation“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches antike Weltwunder stand auf der Insel Pharos vor der ägyptischen Küste?', 'Koloss von Rhodos', 'Pharos von Alexandria', 'Tempel der Artemis', 'Mausoleum von Karien', 'B', 'easy', 'Der über 100 Meter hohe Leuchtturm wies Schiffen über ein Jahrtausend lang den Weg, bevor Erdbeben ihn zerstörten.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches antike Weltwunder stand auf der Insel Pharos vor der ägyptischen Küste?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der größte Binnensee der Erde nach der Wasserfläche?', 'Oberer See', 'Viktoriasee', 'Kaspisches Meer', 'Baikalsee', 'C', 'easy', 'Trotz des Namens „Meer“ ist das Kaspische Meer vollständig von Land umschlossen und mit über 370.000 km² der größte See der Erde.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der größte Binnensee der Erde nach der Wasserfläche?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Philosoph schrieb die „Kritik der reinen Vernunft“?', 'Friedrich Nietzsche', 'Arthur Schopenhauer', 'Georg Wilhelm Hegel', 'Immanuel Kant', 'D', 'easy', 'Immanuel Kant lebte sein ganzes Leben in Königsberg und prägte mit dem Kategorischen Imperativ die moderne Ethik.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Philosoph schrieb die „Kritik der reinen Vernunft“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Edelgas steht mit knapp einem Prozent an dritter Stelle unserer Atemluft?', 'Argon', 'Neon', 'Xenon', 'Radon', 'A', 'easy', 'Nach Stickstoff (78 %) und Sauerstoff (21 %) folgt Argon (0,93 %) – noch deutlich vor Kohlendioxid (0,04 %).'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Edelgas steht mit knapp einem Prozent an dritter Stelle unserer Atemluft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die Wissenschaft von der Herkunft und Geschichte der Wörter?', 'Semantik', 'Etymologie', 'Phonetik', 'Syntax', 'B', 'easy', 'Die Etymologie erforscht, aus welchen älteren Sprachen und Bedeutungen heutige Wörter entstanden sind.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die Wissenschaft von der Herkunft und Geschichte der Wörter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Meerenge trennt Europa und Asien mitten in der Stadt Istanbul?', 'Dardanellen', 'Skagerrak', 'Bosporus', 'Kattegat', 'C', 'easy', 'Der rund 30 Kilometer lange Bosporus verbindet das Schwarze Meer mit dem Marmarameer.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Meerenge trennt Europa und Asien mitten in der Stadt Istanbul?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Physiker entdeckte 1831 die elektromagnetische Induktion, die Grundlage moderner Generatoren?', 'James Clerk Maxwell', 'Alessandro Volta', 'André-Marie Ampère', 'Michael Faraday', 'D', 'easy', 'Michael Faraday war ursprünglich Buchbinderlehrling und wurde durch Selbststudium zu einem der größten Experimentalphysiker.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Physiker entdeckte 1831 die elektromagnetische Induktion, die Grundlage moderner Generatoren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der tiefste Süßwassersee der Erde, der allein rund 20 Prozent des flüssigen Süßwassers speichert?', 'Baikalsee', 'Tanganjikasee', 'Viktoriasee', 'Malawisee', 'A', 'easy', 'Der sibirische Baikalsee ist über 1.640 Meter tief und zugleich der älteste See der Erde.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der tiefste Süßwassersee der Erde, der allein rund 20 Prozent des flüssigen Süßwassers speichert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher römische Feldherr überquerte 49 v. Chr. den Fluss Rubikon und löste damit einen Bürgerkrieg aus?', 'Mark Anton', 'Julius Caesar', 'Pompeius', 'Augustus', 'B', 'easy', 'Mit dem Überschreiten des Rubikon („Die Würfel sind gefallen“) gab es für Caesar kein Zurück mehr.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher römische Feldherr überquerte 49 v. Chr. den Fluss Rubikon und löste damit einen Bürgerkrieg aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche physikalische Einheit misst die elektrische Stromstärke?', 'Volt', 'Ohm', 'Ampere', 'Joule', 'C', 'easy', 'Benannt nach André-Marie Ampère gibt die Stromstärke an, wie viel elektrische Ladung pro Sekunde fließt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche physikalische Einheit misst die elektrische Stromstärke?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Baustil des Mittelalters ist berühmt für Spitzbögen, Kreuzrippengewölbe und hohe Buntglasfenster?', 'Romanik', 'Barock', 'Rokoko', 'Gotik', 'D', 'easy', 'Die Gotik entstand im 12. Jahrhundert in Frankreich – weltbekannte Beispiele sind Notre-Dame und der Kölner Dom.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Baustil des Mittelalters ist berühmt für Spitzbögen, Kreuzrippengewölbe und hohe Buntglasfenster?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche griechische Göttin war in der Mythologie die Göttin der Weisheit und Schutzpatronin Athens?', 'Athene', 'Artemis', 'Aphrodite', 'Demeter', 'A', 'easy', 'Ihr heiliges Tier war die Eule – daher gilt die Eule bis heute als Symbol für Klugheit und Wissen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche griechische Göttin war in der Mythologie die Göttin der Weisheit und Schutzpatronin Athens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Mathematik eine Zahl, die sich nicht als Bruch zweier ganzer Zahlen schreiben lässt?', 'Natürliche Zahl', 'Irrationale Zahl', 'Komplexe Zahl', 'Rationale Zahl', 'B', 'easy', 'Bekannte irrationale Zahlen sind die Kreiszahl Pi, die Eulersche Zahl e und die Quadratwurzel aus 2.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Mathematik eine Zahl, die sich nicht als Bruch zweier ganzer Zahlen schreiben lässt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land hat die Hauptstadt Canberra statt seiner viel größeren Metropolen Sydney oder Melbourne?', 'Neuseeland', 'Südafrika', 'Australien', 'Kanada', 'C', 'easy', 'Canberra wurde 1913 bewusst als Kompromiss-Hauptstadt genau zwischen den beiden Rivalen Sydney und Melbourne geplant.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land hat die Hauptstadt Canberra statt seiner viel größeren Metropolen Sydney oder Melbourne?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher französische Mikrobiologe entwickelte 1885 den ersten wirksamen Impfstoff gegen Tollwut?', 'Robert Koch', 'Edward Jenner', 'Paul Ehrlich', 'Louis Pasteur', 'D', 'easy', 'Nach Louis Pasteur ist auch das Pasteurisieren benannt, bei dem Milch und Säfte kurz erhitzt werden, um Keime abzutöten.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher französische Mikrobiologe entwickelte 1885 den ersten wirksamen Impfstoff gegen Tollwut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche römische Straße verband Rom mit Süditalien und gilt als älteste gepflasterte Fernstraße Roms?', 'Via Appia', 'Via Aurelia', 'Via Flaminia', 'Via Claudia', 'A', 'easy', 'Die Via Appia wurde ab 312 v. Chr. erbaut und trug bei den Römern den Beinamen „Königin der Straßen“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche römische Straße verband Rom mit Süditalien und gilt als älteste gepflasterte Fernstraße Roms?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Psychologie den Effekt, bei dem eine unwirksame Scheinpille dennoch Beschwerden lindert?', 'Nocebo-Effekt', 'Placebo-Effekt', 'Halo-Effekt', 'Anker-Effekt', 'B', 'easy', 'Allein die positive Erwartungshaltung kann im Gehirn körpereigene schmerzlindernde Botenstoffe freisetzen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Psychologie den Effekt, bei dem eine unwirksame Scheinpille dennoch Beschwerden lindert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land ist flächenmäßig der größte Binnenstaat der gesamten Erde?', 'Mongolei', 'Bolivien', 'Kasachstan', 'Äthiopien', 'C', 'easy', 'Kasachstan hat keinen Zugang zu einem offenen Weltmeer und ist fast achtmal so groß wie Deutschland.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land ist flächenmäßig der größte Binnenstaat der gesamten Erde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-amerikanische Präsident hielt 1863 die berühmte kurze „Gettysburg Address“?', 'George Washington', 'Thomas Jefferson', 'Ulysses S. Grant', 'Abraham Lincoln', 'D', 'easy', 'Die kaum drei Minuten lange Rede gilt mit ihrer Formel „Regierung des Volkes, durch das Volk, für das Volk“ als Meilenstein der Demokratie.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-amerikanische Präsident hielt 1863 die berühmte kurze „Gettysburg Address“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die äußerste, feste Gesteinshülle der Erde aus Erdkruste und oberstem Erdmantel?', 'Lithosphäre', 'Troposphäre', 'Hydrosphäre', 'Atmosphäre', 'A', 'easy', 'Die Lithosphäre ist in große tektonische Platten zerbrochen, die langsam auf dem zähflüssigen unteren Mantel driften.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die äußerste, feste Gesteinshülle der Erde aus Erdkruste und oberstem Erdmantel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher englische Landarzt entwickelte 1796 die erste erfolgreiche Schutzimpfung gegen Pocken?', 'Joseph Lister', 'Edward Jenner', 'William Harvey', 'John Snow', 'B', 'easy', 'Edward Jenner nutzte harmlose Kuhpocken zur Immunisierung – daher stammt auch das Wort „Vakzin“ (von lateinisch „vacca“ = Kuh).'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher englische Landarzt entwickelte 1796 die erste erfolgreiche Schutzimpfung gegen Pocken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Wissenschaft beschäftigt sich mit dem Verhalten und den Entscheidungsprozessen in Konfliktsituationen?', 'Statistik', 'Topologie', 'Spieltheorie', 'Semiotik', 'C', 'easy', 'Die Spieltheorie untersucht strategische Interaktionen – bekanntestes Beispiel ist das Gefangenendilemma.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Wissenschaft beschäftigt sich mit dem Verhalten und den Entscheidungsprozessen in Konfliktsituationen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Gebirge ist mit über 7.000 Kilometern die längste Gebirgskette an Land?', 'Himalaya', 'Rocky Mountains', 'Kaukasus', 'Anden', 'D', 'easy', 'Die Anden ziehen sich entlang der gesamten Westküste Südamerikas von Venezuela bis nach Feuerland.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Gebirge ist mit über 7.000 Kilometern die längste Gebirgskette an Land?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher physikalische Wert liegt im Vakuum bei rund 299.792 Kilometern pro Sekunde?', 'Lichtgeschwindigkeit', 'Schallgeschwindigkeit', 'Fluchtgeschwindigkeit', 'Erdbahngeschwindigkeit', 'A', 'easy', 'Die Lichtgeschwindigkeit im Vakuum ist nach Einsteins Relativitätstheorie die absolute Obergrenze für jede Informationsübertragung.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher physikalische Wert liegt im Vakuum bei rund 299.792 Kilometern pro Sekunde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher griechische Philosoph gründete in Athen die berühmte „Akademie“ und schrieb das Höhlengleichnis?', 'Sokrates', 'Platon', 'Epikur', 'Thales', 'B', 'easy', 'Platon war Schüler des Sokrates und Lehrer des Aristoteles – sein Höhlengleichnis illustriert den Weg von bloßer Meinung zu echter Erkenntnis.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher griechische Philosoph gründete in Athen die berühmte „Akademie“ und schrieb das Höhlengleichnis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die Hauptfunktion der roten Blutkörperchen im menschlichen Körper?', 'Abwehr von Bakterien', 'Bildung von Blutgerinnseln', 'Transport von Sauerstoff', 'Speicherung von Vitaminen', 'C', 'easy', 'Der eisenhaltige Farbstoff Hämoglobin in den roten Blutkörperchen bindet Sauerstoff in der Lunge und bringt ihn in alle Zellen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die Hauptfunktion der roten Blutkörperchen im menschlichen Körper?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land hat als einziger Staat der Erde eine Hauptstadt namens Brasília?', 'Portugal', 'Argentinien', 'Kolumbien', 'Brasilien', 'D', 'easy', 'Brasília wurde erst 1960 als futuristische Planstadt mitten im Landesinneren eingeweiht – ihr Grundriss ähnelt aus der Luft einem Flugzeug.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land hat als einziger Staat der Erde eine Hauptstadt namens Brasília?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher österreichische Komponist schrieb die bekannte Oper „Die Hochzeit des Figaro“?', 'Wolfgang Amadeus Mozart', 'Ludwig van Beethoven', 'Franz Joseph Haydn', 'Franz Peter Schubert', 'A', 'easy', 'Mozarts Oper wurde 1786 in Wien uraufgeführt und gilt als eines der vollkommensten Bühnenwerke der Musikgeschichte.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher österreichische Komponist schrieb die bekannte Oper „Die Hochzeit des Figaro“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine Regierung, in der ein kleiner Kreis besonders reicher oder mächtiger Personen herrscht?', 'Autokratie', 'Oligarchie', 'Theokratie', 'Anarchie', 'B', 'easy', 'Das Wort stammt aus dem Altgriechischen und bedeutet wörtlich „Herrschaft weniger“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine Regierung, in der ein kleiner Kreis besonders reicher oder mächtiger Personen herrscht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche historische Sammlung von 282 Gesetzen ließ der babylonische König Hammurapi in Stein meißeln?', 'Zwölftafelgesetz', 'Justinianisches Recht', 'Codex Hammurapi', 'Sachsenspiegel', 'C', 'easy', 'Der rund 3.700 Jahre alte Codex Hammurapi im Louvre gilt als eine der ältesten erhaltenen Gesetzessammlungen der Menschheit.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche historische Sammlung von 282 Gesetzen ließ der babylonische König Hammurapi in Stein meißeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Organ des menschlichen Körpers produziert die roten Blutkörperchen nach der Geburt?', 'Die Leber', 'Die Milz', 'Die Niere', 'Das Knochenmark', 'D', 'easy', 'Jede Sekunde bildet das rote Knochenmark rund zwei bis drei Millionen neue rote Blutkörperchen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Organ des menschlichen Körpers produziert die roten Blutkörperchen nach der Geburt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Werk von Mary Shelley aus dem Jahr 1818 gilt als erster moderner Science-Fiction-Roman?', 'Frankenstein', 'Dracula', 'Die Zeitmaschine', 'Schöne neue Welt', 'A', 'easy', 'Mary Shelley begann den Roman mit erst 18 Jahren bei einem verregneten Sommeraufenthalt am Genfersee.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Werk von Mary Shelley aus dem Jahr 1818 gilt als erster moderner Science-Fiction-Roman?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die große kalte Hochlandwüste zwischen China und der Mongolei?', 'Wüste Karakum', 'Wüste Gobi', 'Wüste Thar', 'Wüste Kysylkum', 'B', 'easy', 'Die Gobi ist eine kalte Hochland- und Steinwüste mit extremen Temperaturunterschieden zwischen Sommer und Winter.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die große kalte Hochlandwüste zwischen China und der Mongolei?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Naturwissenschaftler formulierte 1687 die drei Grundgesetze der Bewegung und das Gravitationsgesetz?', 'Galileo Galilei', 'Robert Hooke', 'Isaac Newton', 'Blaise Pascal', 'C', 'easy', 'Newtons Hauptwerk „Principia Mathematica“ legte das Fundament für die gesamte klassische Physik.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Naturwissenschaftler formulierte 1687 die drei Grundgesetze der Bewegung und das Gravitationsgesetz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Musik den Abstand zwischen zwei Tönen?', 'Akkord', 'Kadenz', 'Triole', 'Intervall', 'D', 'easy', 'Zu den bekanntesten Intervallen zählen Sekunde, Terz, Quarte, Quinte und Oktave.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Musik den Abstand zwischen zwei Tönen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Elemente bilden zusammen gewöhnliches Kochsalz?', 'Natrium und Chlor', 'Kalium und Jod', 'Kalzium und Fluor', 'Eisen und Schwefel', 'A', 'easy', 'Obwohl reines Natrium und Chlorgas einzeln hochgefährlich sind, bilden sie verbunden harmloses Natriumchlorid (NaCl).'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Elemente bilden zusammen gewöhnliches Kochsalz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher makedonische König eroberte bis zu seinem frühen Tod 323 v. Chr. ein Weltreich bis nach Indien?', 'Philipp II.', 'Alexander der Große', 'Kyros der Große', 'Darius I.', 'B', 'easy', 'Alexander der Große wurde als Jugendlicher von dem griechischen Philosophen Aristoteles unterrichtet.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher makedonische König eroberte bis zu seinem frühen Tod 323 v. Chr. ein Weltreich bis nach Indien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der Unterschied zwischen einer „Arterie“ und einer „Vene“ im Blutkreislauf?', 'Arterien führen Blut zum Herzen, Venen vom Herzen weg', 'Arterien liegen in den Armen, Venen nur in den Beinen', 'Arterien führen Blut vom Herzen weg, Venen zum Herzen hin', 'Arterien transportieren Wasser, Venen transportieren Blut', 'C', 'easy', 'Wichtiges Detail: Die Lungenarterie führt sauerstoffarmes Blut vom Herzen zur Lunge – entscheidend ist also immer die Flussrichtung!'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der Unterschied zwischen einer „Arterie“ und einer „Vene“ im Blutkreislauf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land führte 1893 als erster selbstverwalteter Staat weltweit das allgemeine Frauenwahlrecht ein?', 'Schweden', 'Schweiz', 'Kanada', 'Neuseeland', 'D', 'easy', 'In Europa war Finnland 1906 der Vorreiter, Deutschland folgte 1918 und die Schweiz auf Bundesebene erst 1971.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land führte 1893 als erster selbstverwalteter Staat weltweit das allgemeine Frauenwahlrecht ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die Neigung, vor allem Infos zu suchen, die die eigene Meinung stützen?', 'Bestätigungsfehler', 'Rückschaufehler', 'Mitläufereffekt', 'Kontrasteffekt', 'A', 'medium', 'Der „Confirmation Bias“ sorgt dafür, dass wir Belege für unsere Überzeugungen stark gewichten und Gegenargumente oft ausblenden.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die Neigung, vor allem Infos zu suchen, die die eigene Meinung stützen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wer gewann als erster Mensch Nobelpreise in zwei verschiedenen Naturwissenschaften?', 'Lise Meitner', 'Marie Curie', 'Rosalind Franklin', 'Dorothy Hodgkin', 'B', 'medium', 'Marie Curie erhielt 1903 den Physik-Nobelpreis für die Erforschung der Radioaktivität und 1911 den Chemie-Nobelpreis für Radium und Polonium.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wer gewann als erster Mensch Nobelpreise in zwei verschiedenen Naturwissenschaften?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man in der Ökonomie als „Opportunitätskosten“?', 'Versteckte Steuern auf Importgüter', 'Laufende Fixkosten einer Fabrikhalle', 'Entgangener Nutzen der Alternative', 'Die Zinsen auf einen Staatskredit', 'C', 'medium', 'Wenn du eine Stunde arbeitest statt zu lernen, sind deine Opportunitätskosten genau das, was dir durch die nicht gewählte Alternative entgeht.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man in der Ökonomie als „Opportunitätskosten“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr beendete der Westfälische Friede in Münster und Osnabrück den Dreißigjährigen Krieg?', '1618', '1632', '1664', '1648', 'D', 'medium', 'Der Westfälische Friede gilt als Grundstein des modernen Völkerrechts und der staatlichen Souveränität in Europa.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr beendete der Westfälische Friede in Münster und Osnabrück den Dreißigjährigen Krieg?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche mathematische Konstante „e“ liegt ungefähr bei 2,71828 und ist zentral für exponentielles Wachstum?', 'Eulersche Zahl', 'Goldener Schnitt', 'Planck-Konstante', 'Avogadro-Zahl', 'A', 'medium', 'Benannt nach Leonhard Euler taucht die Zahl e überall bei Zinseszins, radioaktivem Zerfall und Wahrscheinlichkeiten auf.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche mathematische Konstante „e“ liegt ungefähr bei 2,71828 und ist zentral für exponentielles Wachstum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Philosoph prägte 1651 im „Leviathan“ das Bild vom Menschen als „Wolf“?', 'John Locke', 'Thomas Hobbes', 'Francis Bacon', 'Jeremy Bentham', 'B', 'medium', 'Um den „Krieg aller gegen alle“ zu beenden, forderte Hobbes einen starken Staat (Leviathan) auf Basis eines Gesellschaftsvertrags.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Philosoph prägte 1651 im „Leviathan“ das Bild vom Menschen als „Wolf“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das historische Handels- und Herrschaftsgebiet der Inka im westlichen Südamerika?', 'Yucatán', 'Tenochtitlán', 'Tawantinsuyu', 'Teotihuacán', 'C', 'medium', '„Tawantinsuyu“ bedeutet auf Quechua „Reich der vier Himmelsrichtungen“ und reichte vom heutigen Kolumbien bis Chile.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das historische Handels- und Herrschaftsgebiet der Inka im westlichen Südamerika?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Astronomie ein „Lichtjahr“?', 'Eine Zeitspanne', 'Eine Helligkeit', 'Eine Geschwindigkeit', 'Eine Entfernung', 'D', 'medium', 'Ein Lichtjahr ist die Strecke, die Licht in einem Jahr im Vakuum zurücklegt – rund 9,46 Billionen Kilometer.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Astronomie ein „Lichtjahr“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Ökonom empfahl staatliche Konjunkturausgaben gegen Wirtschaftskrisen?', 'John Maynard Keynes', 'Milton Friedman', 'Friedrich August Hayek', 'David Ricardo', 'A', 'medium', 'Der Keynesianismus plädiert für antizyklische Fiskalpolitik: in Krisen investieren und im Boom Rücklagen bilden.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Ökonom empfahl staatliche Konjunkturausgaben gegen Wirtschaftskrisen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Fehler, weiter in ein verlorenes Projekt zu investieren, weil schon viel Geld drin steckt?', 'Anker-Effekt', 'Sunk-Cost-Effekt', 'Framing-Effekt', 'Priming-Effekt', 'B', 'medium', 'Ökonomisch klug ist es eigentlich, bereits verlorene („versunkene“) Kosten bei künftigen Entscheidungen vollständig auszublenden.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Fehler, weiter in ein verlorenes Projekt zu investieren, weil schon viel Geld drin steckt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher russische Chemiker ordnete 1869 erstmals systematisch das Periodensystem?', 'Antoine Lavoisier', 'Robert Bunsen', 'Dmitri Mendelejew', 'Svante Arrhenius', 'C', 'medium', 'Mendelejew ließ bewusst Lücken im Periodensystem frei und sagte die Eigenschaften noch unentdeckter Elemente erstaunlich genau voraus.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher russische Chemiker ordnete 1869 erstmals systematisch das Periodensystem?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche europäische Stadt liegt zugleich auf zwei verschiedenen tektonischen Kontinentalplatten?', 'Lissabon', 'Neapel', 'Athen', 'Reykjavík', 'D', 'medium', 'Island liegt genau auf dem Mittelatlantischen Rücken zwischen der Nordamerikanischen und der Eurasischen Platte.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche europäische Stadt liegt zugleich auf zwei verschiedenen tektonischen Kontinentalplatten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche historische Maltechnik trägt Farben direkt auf noch feuchten Kalkputz auf?', 'Fresko', 'Tempera', 'Pastell', 'Ölmalerei', 'A', 'medium', 'Beim echten Fresko (italienisch „al fresco“ = frisch) verbinden sich die Pigmente beim Trocknen dauerhaft mit dem Putz.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche historische Maltechnik trägt Farben direkt auf noch feuchten Kalkputz auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher antike Geschichtsschreiber aus Griechenland wird oft als „Vater der Geschichtsschreibung“ bezeichnet?', 'Thukydides', 'Herodot', 'Tacitus', 'Plutarch', 'B', 'medium', 'Herodot von Halikarnassos verfasste im 5. Jahrhundert v. Chr. seine „Historien“ über die Perserkriege und fremde Völker.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher antike Geschichtsschreiber aus Griechenland wird oft als „Vater der Geschichtsschreibung“ bezeichnet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man in der Statistik unter dem „Median“ einer sortierten Zahlenreihe?', 'Den häufigsten Wert', 'Das arithmetische Mittel', 'Den Wert genau in der Mitte', 'Die Spanne zum Maximum', 'C', 'medium', 'Der Median ist gegenüber extremen Ausreißern (z. B. einzelnen Milliardären bei Einkommensstatistiken) viel robuster als der Durchschnitt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man in der Statistik unter dem „Median“ einer sortierten Zahlenreihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Hormon steuert im menschlichen Körper maßgeblich den Tag-Nacht-Rhythmus und macht abends müde?', 'Adrenalin', 'Cortisol', 'Dopamin', 'Melatonin', 'D', 'medium', 'Die Zirbeldrüse im Gehirn schüttet Melatonin vor allem bei Dunkelheit aus – helles blaues Bildschirmlicht bremst diese Ausschüttung.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Hormon steuert im menschlichen Körper maßgeblich den Tag-Nacht-Rhythmus und macht abends müde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt der „Halo-Effekt“ in der Psychologie?', 'Ein einzelnes starkes Merkmal überstrahlt das Gesamturteil', 'Man erinnert sich am besten an das allerletzte Ereignis', 'Menschen passen ihre Meinung sofort der Mehrheit an', 'Man überschätzt regelmäßig seine eigene Planungszeit', 'A', 'medium', 'Beispiel: Wirkt eine Person äußerlich besonders gepflegt oder sympathisch, halten viele sie unbewusst auch für kompetenter.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt der „Halo-Effekt“ in der Psychologie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Staat in Südamerika grenzt als einziges Land des Kontinents an zehn Nachbarländer?', 'Argentinien', 'Brasilien', 'Kolumbien', 'Bolivien', 'B', 'medium', 'Nur zwei Länder Südamerikas haben keine gemeinsame Grenze mit Brasilien: Chile und Ecuador.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Staat in Südamerika grenzt als einziges Land des Kontinents an zehn Nachbarländer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Astronom schuf im 16. Jahrhundert das heliozentrische Weltbild mit der Sonne im Zentrum?', 'Claudius Ptolemäus', 'Giordano Bruno', 'Nikolaus Kopernikus', 'Tycho Brahe', 'C', 'medium', 'Kopernikus veröffentlichte sein Hauptwerk „De revolutionibus orbium coelestium“ erst kurz vor seinem Tod im Jahr 1543.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Astronom schuf im 16. Jahrhundert das heliozentrische Weltbild mit der Sonne im Zentrum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Biologie die Symbiose, bei der beide Partner einen klaren Nutzen haben?', 'Parasitismus', 'Kommensalismus', 'Amensalismus', 'Mutualismus', 'D', 'medium', 'Ein klassisches Beispiel für Mutualismus sind Bienen und Blütenpflanzen oder Clownfisch und Seeanemone.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Biologie die Symbiose, bei der beide Partner einen klaren Nutzen haben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches chemische Element ist das leichteste aller Edelgase?', 'Helium', 'Neon', 'Argon', 'Krypton', 'A', 'medium', 'Helium hat die Ordnungszahl 2, ist völlig reaktionsträge und wurde 1868 zuerst im Sonnenspektrum entdeckt, bevor man es auf der Erde fand.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches chemische Element ist das leichteste aller Edelgase?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher italienische Mathematiker brachte im Mittelalter die indisch-arabischen Ziffern nach Europa?', 'Galileo Galilei', 'Leonardo Fibonacci', 'Gerolamo Cardano', 'Luca Pacioli', 'B', 'medium', 'In seinem Rechenbuch „Liber Abaci“ von 1202 zeigte Fibonacci, wie viel effizienter man mit 0 bis 9 statt mit römischen Zahlen rechnet.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher italienische Mathematiker brachte im Mittelalter die indisch-arabischen Ziffern nach Europa?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das literarische Stilmittel, bei dem ein Teil für das Ganze steht wie „ein Dach über dem Kopf“?', 'Oxymoron', 'Litotes', 'Synekdoche', 'Chiasmus', 'C', 'medium', 'In der Rhetorik nennt man dieses „Teil für das Ganze“ lateinisch „pars pro toto“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das literarische Stilmittel, bei dem ein Teil für das Ganze steht wie „ein Dach über dem Kopf“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher französische Staatstheoretiker begründete 1748 die moderne Lehre von der Gewaltenteilung?', 'François Voltaire', 'Denis Diderot', 'Jean-Jacques Rousseau', 'Charles Montesquieu', 'D', 'medium', 'In „Vom Geist der Gesetze“ trennte Montesquieu Legislative, Exekutive und Judikative, damit Macht stets durch Macht begrenzt wird.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher französische Staatstheoretiker begründete 1748 die moderne Lehre von der Gewaltenteilung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Grenze in 100 km Höhe, ab der offiziell der Weltraum beginnt?', 'Kármán-Linie', 'Roche-Grenze', 'Van-Allen-Gürtel', 'Oortsche Wolke', 'A', 'medium', 'Ab der Kármán-Linie ist die Luft so dünn, dass kein Flugzeug mehr aerodynamischen Auftrieb erzeugen kann.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Grenze in 100 km Höhe, ab der offiziell der Weltraum beginnt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Stagflation“ in der Volkswirtschaft?', 'Starkes Wachstum bei fallenden Preisen', 'Stagnation bei gleichzeitig hoher Inflation', 'Vollbeschäftigung bei tiefen Nullzinsen', 'Sinkende Preise bei stark steigenden Löhnen', 'B', 'medium', 'Stagflation gilt für Zentralbanken als besonders tückisch, weil Zinserhöhungen gegen die Inflation die schwache Konjunktur noch weiter bremsen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Stagflation“ in der Volkswirtschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches europäische Land hat keine einzige Landgrenze zu einem anderen Staat und liegt dennoch nicht im Atlantik?', 'Irland', 'Island', 'Malta', 'Portugal', 'C', 'medium', 'Der Inselstaat Malta liegt mitten im Mittelmeer südlich von Sizilien.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches europäische Land hat keine einzige Landgrenze zu einem anderen Staat und liegt dennoch nicht im Atlantik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher britische Arzt stoppte 1854 eine Cholera-Epidemie in London, indem er den Griff einer Wasserpumpe abschrauben ließ?', 'Edward Jenner', 'Joseph Lister', 'William Harvey', 'John Snow', 'D', 'medium', 'John Snow kartierte alle Krankheitsfälle rund um die Broad Street und begründete damit die moderne Epidemiologie.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher britische Arzt stoppte 1854 eine Cholera-Epidemie in London, indem er den Griff einer Wasserpumpe abschrauben ließ?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Logik einen scheinbaren Widerspruch in zwei Wörtern wie „alter Knabe“ oder „bittersüß“?', 'Oxymoron', 'Pleonasmus', 'Tautologie', 'Euphemismus', 'A', 'medium', 'Das griechische Wort „Oxymoron“ ist selbst eines: es bedeutet wörtlich „scharfsinnig-dumm“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Logik einen scheinbaren Widerspruch in zwei Wörtern wie „alter Knabe“ oder „bittersüß“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Land verlor 1920 im Vertrag von Trianon rund zwei Drittel seines Gebiets?', 'Bulgarien', 'Ungarn', 'Österreich', 'Rumänien', 'B', 'medium', 'Nach dem Zerfall Österreich-Ungarns verlor Ungarn im Vertrag von Trianon unter anderem Siebenbürgen und die Slowakei.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Land verlor 1920 im Vertrag von Trianon rund zwei Drittel seines Gebiets?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der „Schmetterlingseffekt“ in der Chaostheorie?', 'Schmetterlinge ändern im Schwarm das Klima', 'Große Systeme stabilisieren sich immer selbst', 'Winzige Änderungen am Anfang haben riesige Folgen', 'Wettermodelle wiederholen sich exakt alle zehn Jahre', 'C', 'medium', 'Der Meteorologe Edward Lorenz prägte das Bild 1972 für nichtlineare dynamische Systeme wie das globale Wetter.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der „Schmetterlingseffekt“ in der Chaostheorie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Metall bildet gemeinsam mit Kupfer die klassische antike Legierung Bronze?', 'Zink', 'Blei', 'Nickel', 'Zinn', 'D', 'medium', 'Kupfer mit Zinn ergibt Bronze – Kupfer mit Zink ergibt dagegen Messing.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Metall bildet gemeinsam mit Kupfer die klassische antike Legierung Bronze?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das philosophische Gedankenexperiment von John Rawls für eine gerechte Gesellschaftsordnung?', 'Schleier des Nichtwissens', 'Schiff des Theseus', 'Trolley-Problem', 'Gefangenendilemma', 'A', 'medium', 'Hinter dem Schleier des Nichtwissens entwirft man Regeln, ohne zu wissen, ob man selbst reich, arm, gesund oder krank in diese Welt geboren wird.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das philosophische Gedankenexperiment von John Rawls für eine gerechte Gesellschaftsordnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Psychologe prüfte 1961 mit simulierten Stromschlägen den Gehorsam gegenüber Autoritäten?', 'Philip Zimbardo', 'Stanley Milgram', 'Burrhus Skinner', 'Solomon Asch', 'B', 'medium', 'Das Milgram-Experiment zeigte erschreckend deutlich, wie weit normale Menschen auf Anweisung einer Autoritätsperson gehen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Psychologe prüfte 1961 mit simulierten Stromschlägen den Gehorsam gegenüber Autoritäten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher britische Biologe entdeckte 1953 gemeinsam mit James Watson die Doppelhelix-Struktur der DNA?', 'Gregor Mendel', 'Charles Darwin', 'Francis Crick', 'Louis Pasteur', 'C', 'medium', 'Entscheidende Röntgenbeugungsbilder (Foto 51) für diese Entdeckung stammten von der Chemikerin Rosalind Franklin.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher britische Biologe entdeckte 1953 gemeinsam mit James Watson die Doppelhelix-Struktur der DNA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche antike Stadt im heutigen Tunesien war über Jahrhunderte die größte Rivalin Roms im Mittelmeer?', 'Syrakus', 'Korinth', 'Byzanz', 'Karthago', 'D', 'medium', 'In den drei Punischen Kriegen besiegte Rom Karthago und zerstörte die Stadt 146 v. Chr. vollständig.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche antike Stadt im heutigen Tunesien war über Jahrhunderte die größte Rivalin Roms im Mittelmeer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Mathematik eine Aussage, die ohne Beweis als grundlegende Voraussetzung angenommen wird?', 'Axiom', 'Lemma', 'Theorem', 'Korollar', 'A', 'medium', 'Auf wenigen klaren Axiomen (wie denen von Euklid) bauen Mathematiker ganze Theorien logisch schlüssig auf.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Mathematik eine Aussage, die ohne Beweis als grundlegende Voraussetzung angenommen wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher russische Schriftsteller verfasste den psychologischen Roman „Schuld und Sühne“?', 'Lew Tolstoi', 'Fjodor Dostojewski', 'Anton Tschechow', 'Iwan Turgenew', 'B', 'medium', 'In „Verbrechen und Strafe“ (Schuld und Sühne) seziert Dostojewski das Gewissen des verarmten Studenten Raskolnikow.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher russische Schriftsteller verfasste den psychologischen Roman „Schuld und Sühne“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der „Schwarze Schwan“ als Begriff aus Risiko- und Finanztheorie nach Nassim Nicholas Taleb?', 'Eine garantierte jährliche Rendite', 'Ein geplanter Börsengang im Herbst', 'Ein extrem seltenes, folgenschweres Ereignis', 'Ein Verlust durch Inflation allein', 'C', 'medium', 'Schwarze Schwäne sind kaum vorhersehbar, haben gewaltige Auswirkungen – und wirken erst im Rückblick scheinbar logisch erklärbar.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der „Schwarze Schwan“ als Begriff aus Risiko- und Finanztheorie nach Nassim Nicholas Taleb?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Hirnbereich steuert zentral unsere Angstreaktion und emotionale Erinnerungen?', 'Kleinhirn', 'Balken', 'Thalamus', 'Amygdala', 'D', 'medium', 'Die mandelförmige Amygdala (Mandelkern) löst bei Gefahr blitzschnell unsere Kampf-oder-Flucht-Reaktion aus.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Hirnbereich steuert zentral unsere Angstreaktion und emotionale Erinnerungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher europäische Vertrag beendete 1815 nach Napoleons Niederlage die Neuordnung Europas?', 'Wiener Kongress', 'Friede von Tilsit', 'Friede von Utrecht', 'Berliner Kongress', 'A', 'medium', 'Unter Leitung von Fürst Metternich sicherte der Wiener Kongress über Jahrzehnte ein stabiles Mächtegleichgewicht in Europa.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher europäische Vertrag beendete 1815 nach Napoleons Niederlage die Neuordnung Europas?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Physiker formulierte die Unschärferelation der Quantenmechanik?', 'Niels Bohr', 'Werner Heisenberg', 'Erwin Schrödinger', 'Wolfgang Pauli', 'B', 'medium', 'Heisenbergs Unschärferelation besagt, dass Ort und Impuls eines Quantenteilchens nicht gleichzeitig beliebig genau bestimmbar sind.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Physiker formulierte die Unschärferelation der Quantenmechanik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Architektur die kreisrunde Öffnung ganz oben in der Kuppel des römischen Pantheons?', 'Apsis', 'Atrium', 'Opaion', 'Portikus', 'C', 'medium', 'Durch das fast neun Meter breite Opaion (auch Okulus) fällt Tageslicht – und bei Regen auch Wasser, das über kleine Bodenöffnungen abfließt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Architektur die kreisrunde Öffnung ganz oben in der Kuppel des römischen Pantheons?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Großmächte kämpften im 19. Jahrhundert im „Krimkrieg“ maßgeblich um Einfluss am Schwarzen Meer?', 'Preußen gegen Frankreich', 'Spanien gegen England', 'Schweden gegen Dänemark', 'Russland gegen Westmächte', 'D', 'medium', 'Im Krimkrieg (1853–1856) unterstützten Großbritannien, Frankreich und Sardinien das Osmanische Reich gegen Russland – Florence Nightingale begründete dort die moderne Krankenpflege.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Großmächte kämpften im 19. Jahrhundert im „Krimkrieg“ maßgeblich um Einfluss am Schwarzen Meer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt der „Barnum-Effekt“ in der Psychologie?', 'Vage, allgemeine Aussagen wirken verblüffend persönlich', 'Menschen merken sich nur die ersten drei Begriffe', 'Gruppen treffen immer extremere Entscheidungen', 'Belohnungen senken langfristig die eigene Neugier', 'A', 'medium', 'Der Barnum-Effekt erklärt, warum Horoskope und pauschale Persönlichkeitstests so vielen Menschen erstaunlich treffend erscheinen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt der „Barnum-Effekt“ in der Psychologie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher englische Arzt wies 1628 erstmals korrekt den geschlossenen Blutkreislauf des Menschen nach?', 'Edward Jenner', 'William Harvey', 'Joseph Lister', 'John Snow', 'B', 'medium', 'Vor William Harvey glaubte man über ein Jahrtausend lang, die Leber produziere ständig neues Blut, das im Körper einfach verbraucht werde.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher englische Arzt wies 1628 erstmals korrekt den geschlossenen Blutkreislauf des Menschen nach?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche mathematische Größe misst die durchschnittliche Abweichung von Datenpunkten vom Mittelwert?', 'Korrelationswert', 'Konvergenzradius', 'Standardabweichung', 'Regressionsgerade', 'C', 'medium', 'Eine kleine Standardabweichung zeigt, dass die Messwerte eng um den Durchschnitt herum liegen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche mathematische Größe misst die durchschnittliche Abweichung von Datenpunkten vom Mittelwert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher italienische Komponist schuf die berühmten vier Violinkonzerte „Die vier Jahreszeiten“?', 'Claudio Monteverdi', 'Gioachino Rossini', 'Giuseppe Verdi', 'Antonio Vivaldi', 'D', 'medium', 'Antonio Vivaldi veröffentlichte das Werk 1725 und fügte jedem Konzert sogar ein erklärendes Sonett bei.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher italienische Komponist schuf die berühmten vier Violinkonzerte „Die vier Jahreszeiten“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt der berühmte Unvollständigkeitssatz von Kurt Gödel aus dem Jahr 1931?', 'In jedem hinreichend starken System gibt es unbeweisbare wahre Aussagen', 'Jede mathematische Gleichung lässt sich mit Computern exakt lösen', 'Es gibt nur endlich viele Primzahlen oberhalb einer großen Grenze', 'Die Geometrie Euklids widerspricht sich ab der vierten Dimension', 'A', 'hard', 'Kurt Gödel erschütterte damit den Traum der Mathematik, ein völlig lückenloses und sich selbst beweisendes Axiomensystem zu erschaffen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt der berühmte Unvollständigkeitssatz von Kurt Gödel aus dem Jahr 1931?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie löst man das berühmte „Ziegenproblem“ (Monty-Hall-Problem) mathematisch optimal?', 'Bei der ersten Tür bleiben bringt 50 Prozent', 'Tür wechseln erhöht die Chance auf zwei Drittel', 'Wechseln und Bleiben sind exakt gleich stark', 'Wechseln senkt die Chance auf nur ein Drittel', 'B', 'hard', 'Da der Moderator gezielt eine Ziege öffnet, bündelt sich die Zweidrittel-Wahrscheinlichkeit der beiden anderen Türen komplett auf die verbleibende geschlossene Tür.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie löst man das berühmte „Ziegenproblem“ (Monty-Hall-Problem) mathematisch optimal?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der „Survivorship Bias“ (Überlebensirrtum) in Statistik und Forschung?', 'Man hält sehr alte Firmen stets für krisensicher', 'Man verwechselt Korrelation mit echter Ursache', 'Man sieht nur Erfolge und übersieht Gescheiterte', 'Man überschätzt seltene Risiken nach Nachrichten', 'C', 'hard', 'Berühmtestes Beispiel: Im Zweiten Weltkrieg verstärkte Abraham Wald jene Flugzeugstellen, an denen zurückgekehrte Maschinen keine Einschusslöcher hatten.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der „Survivorship Bias“ (Überlebensirrtum) in Statistik und Forschung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches philosophische Dilemma von Philippa Foot fragt, ob man eine Straßenbahn umleiten darf, um fünf Menschen statt einen zu retten?', 'Gefangenendilemma', 'Zeno-Paradoxon', 'Höhlenproblem', 'Trolley-Problem', 'D', 'hard', 'Das Trolley-Problem ist der berühmteste Konflikt zwischen Utilitarismus (möglichst viele retten) und Pflichtethik (nicht aktiv töten).'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches philosophische Dilemma von Philippa Foot fragt, ob man eine Straßenbahn umleiten darf, um fünf Menschen statt einen zu retten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man in der Philosophie als das „Schiff des Theseus“?', 'Bleibt etwas identisch, wenn man alle Teile tauscht', 'Wie teilt man knappe Güter gerecht unter Bürgern', 'Ob unsere Sprache das gesamte Denken bestimmt', 'Der Konflikt zwischen Willen und Naturgesetzen', 'A', 'hard', 'Wenn jede einzelne Holzplanke eines Schiffes nach und nach ausgetauscht wird – ist es am Ende noch dasselbe Schiff?'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man in der Philosophie als das „Schiff des Theseus“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das „Fermi-Paradoxon“ in der Astrophysik?', 'Warum das Weltall sich immer schneller ausdehnt', 'Milliarden Sterne, aber keine Spur von Aliens', 'Warum Schwarze Löcher schwach Strahlung abgeben', 'Der Unterschied von Materie und Dunkler Energie', 'B', 'hard', 'Physiker Enrico Fermi fragte 1950 beim Mittagessen schlicht: „Wo sind denn alle?“'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das „Fermi-Paradoxon“ in der Astrophysik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Phänomen beschreibt das „Simpson-Paradoxon“ in der Statistik?', 'Zufallsdaten wirken in kleinen Gruppen wie Muster', 'Mittelwerte steigen beim Entfernen von Ausreißern', 'Ein Trend dreht sich beim Zusammenfassen um', 'Zwei Zufälle treten häufiger zusammen auf', 'C', 'hard', 'Ein berühmter Fall war eine Zulassungsstudie an der Universität Berkeley 1973, bei der erst die getrennte Betrachtung der Fachbereiche das wahre Bild zeigte.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Phänomen beschreibt das „Simpson-Paradoxon“ in der Statistik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das „P-NP-Problem“, eines der sieben ungelösten Millennium-Probleme der Mathematik?', 'Ob jede gerade Zahl Summe zweier Primzahlen ist', 'Ob Pi irgendwann nur noch aus Nullen besteht', 'Ob Quantenrechner jeden Code sofort knacken', 'Ob leicht prüfbare Fragen auch leicht lösbar sind', 'D', 'hard', 'Ein Sudoku lässt sich in Sekunden überprüfen – aber ob es für alle solchen Probleme auch schnelle Lösungsalgorithmen gibt, ist bis heute eine 1-Million-Dollar-Frage.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das „P-NP-Problem“, eines der sieben ungelösten Millennium-Probleme der Mathematik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Spieltheorie-Dilemma zeigt, warum zwei Komplizen sich trotz Nachteilen verraten?', 'Gefangenendilemma', 'Freifahrerproblem', 'Allmendeproblem', 'Ziegenproblem', 'A', 'hard', 'Im Gefangenendilemma führt individuelles Eigeninteresse zu einem Ergebnis, das für beide Beteiligten schlechter ist als gegenseitiges Schweigen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Spieltheorie-Dilemma zeigt, warum zwei Komplizen sich trotz Nachteilen verraten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Mathematiker erhielt 1994 den Wirtschaftsnobelpreis für sein Spieltheorie-Gleichgewicht?', 'John von Neumann', 'John Forbes Nash', 'Kenneth Arrow', 'Thomas Schelling', 'B', 'hard', 'Im Nash-Gleichgewicht kann kein Spieler sein eigenes Ergebnis durch einseitiges Ändern seiner Strategie verbessern.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Mathematiker erhielt 1994 den Wirtschaftsnobelpreis für sein Spieltheorie-Gleichgewicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die „Tragik der Allmende“ in Ökonomie und Ökologie?', 'Private Güter werden immer zu teuer verkauft', 'Staaten verschulden sich regelmäßig in Kriegen', 'Frei zugängliche Gemeinschaftsgüter werden übernutzt', 'Kleine Märkte zerfallen ohne staatliche Steuern', 'C', 'hard', 'Ob Überfischung der Weltmeere oder Klimawandel – wenn jeder kurzfristig nur seinen eigenen Vorteil maximiert, wird die gemeinsame Ressource erschöpft.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die „Tragik der Allmende“ in Ökonomie und Ökologie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Philosoph prägte „Falsifizierbarkeit“ als Kernkriterium echter Wissenschaft?', 'Ludwig Wittgenstein', 'Thomas Kuhn', 'Paul Feyerabend', 'Karl Popper', 'D', 'hard', 'Nach Karl Popper ist eine Theorie nur dann wissenschaftlich, wenn sie prinzipiell durch Beobachtungen oder Experimente widerlegbar ist.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Philosoph prägte „Falsifizierbarkeit“ als Kernkriterium echter Wissenschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche mathematische Konstante beschreibt den „Goldenen Schnitt“ (Phi) auf zwei Nachkommastellen genau?', '1,62', '2,72', '1,41', '3,14', 'A', 'hard', 'Der Goldene Schnitt liegt bei etwa 1,61803 und gilt seit der Antike als besonders harmonisches Teilungsverhältnis in Kunst und Natur.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche mathematische Konstante beschreibt den „Goldenen Schnitt“ (Phi) auf zwei Nachkommastellen genau?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der „Kessler-Effekt“ in der modernen Raumfahrt?', 'Verformung der Erde durch starke Gezeiten', 'Kettenreaktion aus rasendem Weltraumschrott', 'Störung von Funkwellen durch Sonnenstürme', 'Energieverlust ferner Sonden im tiefen All', 'B', 'hard', 'Ein einziger Zusammenstoß im Orbit erzeugt tausende neue Trümmerteile, die weitere Kollisionen auslösen und den Zugang zum All blockieren könnten.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der „Kessler-Effekt“ in der modernen Raumfahrt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher antike Mathematiker bewies um 300 v. Chr., dass es unendlich viele Primzahlen gibt?', 'Pythagoras', 'Archimedes', 'Euklid', 'Thales', 'C', 'hard', 'Euklids eleganter Widerspruchsbeweis in den „Elementen“ gehört bis heute zu den schönsten Beweisen der Mathematikgeschichte.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher antike Mathematiker bewies um 300 v. Chr., dass es unendlich viele Primzahlen gibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man in der Verhaltensökonomie nach Kahneman und Tversky als „Verlustaversion“?', 'Menschen meiden jedes Risiko bei kleinen Summen', 'Gewinne vergisst man schneller als alte Schulden', 'Anleger verkaufen gute Aktien meist viel zu spät', 'Verluste wiegen doppelt so schwer wie Gewinne', 'D', 'hard', '100 Euro zu verlieren schmerzt psychologisch rund doppelt so stark, wie 100 Euro zu gewinnen Freude bereitet.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man in der Verhaltensökonomie nach Kahneman und Tversky als „Verlustaversion“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher historische Begriff beschreibt die „Antikythera-Maschine“ aus dem 2. Jahrhundert v. Chr.?', 'Ein antiker griechischer Zahnrad-Sternrechner', 'Eine ägyptische Wasseruhr für die Nilschwemme', 'Ein römisches Belagerungsgerät für Stadtmauern', 'Eine persische Webmaschine für feinste Seide', 'A', 'hard', 'Der 1901 in einem Schiffswrack vor Griechenland gefundene Mechanismus berechnete Sonnen- und Mondfinsternisse sowie die Termine der Olympischen Spiele.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher historische Begriff beschreibt die „Antikythera-Maschine“ aus dem 2. Jahrhundert v. Chr.?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt das „Goodhartsche Gesetz“ in Wirtschaft, Politik und Management?', 'Jede Technologie verdoppelt ihre Leistung alle zwei Jahre', 'Wird eine Kennzahl zum Ziel, verliert sie ihre Aussagekraft', 'Große Organisationen verbrauchen immer ihr gesamtes Budget', 'Schlechte Produkte verdrängen gute Produkte vom Markt', 'B', 'hard', 'Wenn etwa eine Schule nur noch nach Testpunkten bezahlt wird, optimieren alle nur noch auf den Test statt auf echtes Lernen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt das „Goodhartsche Gesetz“ in Wirtschaft, Politik und Management?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt das „Greshamsche Gesetz“ in der Geld- und Wirtschaftsgeschichte?', 'Hohe Zinsen bremsen das gesamte Wachstum', 'Papiergeld verliert nach hundert Jahren Wert', 'Schlechtes Geld verdrängt gutes Geld', 'Gold deckt langfristig alle Staatsausgaben', 'C', 'hard', 'Wenn Münzen mit hohem und niedrigem Silbergehalt denselben Nennwert haben, horten Menschen die wertvollen Münzen und zahlen mit den schlechten.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt das „Greshamsche Gesetz“ in der Geld- und Wirtschaftsgeschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Gedankenexperiment von John Searle prüft, ob Computer wirklich „verstehen“?', 'Turing-Test', 'Marys Zimmer', 'Laplacescher Dämon', 'Chinesisches Zimmer', 'D', 'hard', 'Eine Person im Raum sortiert chinesische Zeichen nur nach einem Regelbuch perfekt – sie produziert richtige Antworten, ohne Chinesisch wirklich zu verstehen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Gedankenexperiment von John Searle prüft, ob Computer wirklich „verstehen“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Kosmologie die „kosmische Hintergrundstrahlung“?', 'Schwaches Mikrowellen-Nachglühen vom Urknall', 'Gebündelte Radiostrahlung unserer Milchstraße', 'Magnetische Sonnenstrahlung an den Erdpolen', 'Reflektiertes Licht ferner dunkler Staubwolken', 'A', 'hard', 'Arno Penzias und Robert Wilson entdeckten sie 1964 zufällig mit einer Hornantenne und lieferten damit den stärksten Beleg für die Urknalltheorie.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Kosmologie die „kosmische Hintergrundstrahlung“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jurist behauptete 1637 am Buchrand, aⁿ + bⁿ = cⁿ habe für n > 2 keine ganze Lösung?', 'Blaise Pascal', 'Pierre de Fermat', 'René Descartes', 'Joseph-Louis Lagrange', 'B', 'hard', 'Fermat schrieb spöttisch an den Rand eines Buches, er habe einen wunderbaren Beweis, doch sei der Rand leider zu schmal – die Welt rätselte 357 Jahre lang.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jurist behauptete 1637 am Buchrand, aⁿ + bⁿ = cⁿ habe für n > 2 keine ganze Lösung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt das „Pareto-Prinzip“ (80-zu-20-Regel), benannt nach dem italienischen Ökonomen Vilfredo Pareto?', '80 Prozent aller Projekte scheitern in den ersten 20 Tagen', 'Man sollte höchstens 20 Prozent seines Einkommens sparen', 'Oft entstehen 80 Prozent der Ergebnisse durch 20 Prozent Aufwand', 'In jedem Team erledigen 80 Prozent genau 20 Prozent der Arbeit', 'C', 'hard', 'Vilfredo Pareto beobachtete 1896 zunächst, dass rund 80 Prozent des Bodens in Italien etwa 20 Prozent der Bevölkerung gehörten.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt das „Pareto-Prinzip“ (80-zu-20-Regel), benannt nach dem italienischen Ökonomen Vilfredo Pareto?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher niederländische Forscher entdeckte im 17. Jahrhundert erstmals Bakterien?', 'Christiaan Huygens', 'Robert Hooke', 'Carl von Linné', 'Antoni van Leeuwenhoek', 'D', 'hard', 'Der Tuchhändler Antoni van Leeuwenhoek nannte die winzigen Lebewesen im Regentropfen begeistert „Tierchen“ (Animalcula).'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher niederländische Forscher entdeckte im 17. Jahrhundert erstmals Bakterien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man in der Astronomie als „Lagrange-Punkte“ (wie L2, an dem das James-Webb-Teleskop schwebt)?', 'Fünf Gleichgewichtspunkte im Schwerefeld zweier großer Himmelskörper', 'Die kältesten Regionen am äußersten Rand unseres Sonnensystems', 'Stellen im All, an denen die Lichtgeschwindigkeit leicht sinkt', 'Die beiden Schnittpunkte einer Kometenbahn mit der Erdbahn', 'A', 'hard', 'An den Lagrange-Punkten heben sich Anziehungskräfte und Fliehkraft so auf, dass Raumsonden dort mit minimalem Treibstoff stabil bleiben.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man in der Astronomie als „Lagrange-Punkte“ (wie L2, an dem das James-Webb-Teleskop schwebt)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Linguistik-These besagt, dass unsere Muttersprache unser Denken mitformt?', 'Universalgrammatik', 'Sapir-Whorf-Hypothese', 'Chomsky-Hierarchie', 'Gricesche Maxime', 'B', 'hard', 'Die schwache Form (sprachliche Relativität) ist heute gut belegt – etwa bei der feineren Unterscheidung von Farbtönen oder Himmelsrichtungen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Linguistik-These besagt, dass unsere Muttersprache unser Denken mitformt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man David Humes Prinzip, dass reine Fakten allein noch keine Moral begründen?', 'Kategorischer Imperativ', 'Induktionsproblem', 'Sein-Sollen-Fehlschluss', 'Naturalistischer Beweis', 'C', 'hard', 'Allein die Tatsache, dass etwas in der Natur so ist, begründet noch keine moralische Regel dafür, wie Menschen handeln sollen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man David Humes Prinzip, dass reine Fakten allein noch keine Moral begründen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleine Republik wird seit Jahrhunderten von zwei gleichberechtigten Staatsoberhäuptern regiert?', 'Andorra', 'Island', 'Schweiz', 'San Marino', 'D', 'hard', 'Die Republik San Marino wird zudem alle sechs Monate von zwei gleichberechtigten Staatsoberhäuptern (Capitani Reggenti) geführt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleine Republik wird seit Jahrhunderten von zwei gleichberechtigten Staatsoberhäuptern regiert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der „Kognitions-Bias“ namens „Fundamentaler Attributionsfehler“?', 'Andere sind schuld, bei uns waren es Umstände', 'Negative Kritik haftet stärker als gutes Lob', 'Häufige News wirken wie reale Häufigkeiten', 'Man überschätzt fremde Zustimmung für sich', 'A', 'hard', 'Kommt ein Kollege zu spät, gilt er schnell als unzuverlässig – kommen wir selbst zu spät, war natürlich nur der Stau schuld.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der „Kognitions-Bias“ namens „Fundamentaler Attributionsfehler“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher englische Logiker schuf 1854 die Algebra der Wahrheitswerte 0 und 1?', 'Charles Babbage', 'George Boole', 'Augustus De Morgan', 'Bertrand Russell', 'B', 'hard', 'George Boole zeigte 1854, dass sich logisches Schließen rein algebraisch mit Wahrheitswerten (Wahr/Falsch bzw. 1/0) berechnen lässt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher englische Logiker schuf 1854 die Algebra der Wahrheitswerte 0 und 1?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt das „Parkinsonsche Gesetz“ aus einem satirischen Essay von 1955?', 'Komplexe Systeme fallen ohne Pflege aus', 'Mehr Köpfe finden immer klügere Lösungen', 'Arbeit füllt stets die verfügbare Zeit aus', 'Man steigt auf bis zur eigenen Unfähigkeit', 'C', 'hard', 'Hat man zwei Wochen für eine Aufgabe, die zwei Stunden dauert, füllt sie oft wundersam die gesamten zwei Wochen (D ist übrigens das Peter-Prinzip!).'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt das „Parkinsonsche Gesetz“ aus einem satirischen Essay von 1955?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche syrische Oasenstadt war unter Königin Zenobia ein mächtiges Handelszentrum?', 'Persepolis', 'Babylon', 'Ninive', 'Palmyra', 'D', 'hard', 'Die Oasenstadt Palmyra verband die Seidenstraße mit dem Römischen Reich und war berühmt für ihre monumentalen Säulenstraßen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche syrische Oasenstadt war unter Königin Zenobia ein mächtiges Handelszentrum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die „Eulersche Identität“, die viele Mathematiker als schönste Gleichung der Mathematik verehren?', 'e hoch i mal pi plus 1 gleich 0', 'a Quadrat plus b Quadrat gleich c²', 'Energie gleich Masse mal c Quadrat', 'Kraft gleich Masse mal Tempo hoch 2', 'A', 'hard', 'Die Formel verbindet die fünf fundamentalsten Konstanten der Mathematik (e, i, π, 1 und 0) in einer einzigen extrem kompakten Gleichung.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die „Eulersche Identität“, die viele Mathematiker als schönste Gleichung der Mathematik verehren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Effekt lässt Atomuhren auf GPS-Satelliten anders ticken als auf der Erde?', 'Quantenverschränkung', 'Zeitdilatation', 'Supraleitung', 'Kernfusion', 'B', 'hard', 'Ohne relativistische Korrektur der Zeitdilatation würden unsere GPS-Navigationssysteme jeden Tag um rund elf Kilometer danebenliegen!'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Effekt lässt Atomuhren auf GPS-Satelliten anders ticken als auf der Erde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Musik der „Tritonus“, der früher auch „Teufelsintervall“ genannt wurde?', 'Ein besonders schneller Triller in einer Oper', 'Ein Akkord aus vier benachbarten Halbtönen', 'Ein spannungsvoller Abstand von sechs Halbtönen', 'Der tiefste spielbare Ton einer Kirchenorgel', 'C', 'hard', 'Der Tritonus (drei Ganztöne) teilt eine Oktave exakt in der Mitte und klingt sehr spannungsgeladen – heute ist er aus Blues, Jazz und Filmmusik nicht wegzudenken.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Musik der „Tritonus“, der früher auch „Teufelsintervall“ genannt wurde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Biologe prägte 1866 erstmals den wissenschaftlichen Begriff „Ökologie“?', 'Alexander von Humboldt', 'Gregor Mendel', 'Konrad Lorenz', 'Ernst Haeckel', 'D', 'hard', 'Ernst Haeckel leitete „Ökologie“ vom griechischen „oikos“ (Haus/Haushalt) ab – als Lehre vom gesamten Naturhaushalt.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Biologe prägte 1866 erstmals den wissenschaftlichen Begriff „Ökologie“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man in der Statistik unter der „Regression zur Mitte“?', 'Auf Extremwerte folgen oft wieder normale Werte', 'Alle Löhne gleichen sich exakt dem Schnitt an', 'Große Proben liefern stets ein tieferes Maß', 'Ausreißer ziehen den Median stets in ihre Bahn', 'A', 'hard', 'Nach einem außergewöhnlich glücklichen Tag oder Rekordspiel folgt oft ein gewöhnlicherer Wert – ganz ohne geheimnisvollen „Fluch“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man in der Statistik unter der „Regression zur Mitte“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Informatiker begründete 1948 die Informationstheorie und den Begriff „Bit“?', 'Alan Turing', 'Claude Shannon', 'Tim Berners-Lee', 'Vinton Cerf', 'B', 'hard', 'Claude Shannon definierte mathematisch, wie Information gemessen, komprimiert und fehlerfrei über verrauschte Kanäle übertragen wird.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Informatiker begründete 1948 die Informationstheorie und den Begriff „Bit“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Ökonom formulierte 1817 das Prinzip der komparativen Kostenvorteile?', 'Adam Smith', 'John Stuart Mill', 'David Ricardo', 'Thomas Malthus', 'C', 'hard', 'David Ricardo zeigte, dass Handel selbst dann für beide Länder vorteilhaft ist, wenn ein Land in allen Gütern produktiver ist als das andere.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Ökonom formulierte 1817 das Prinzip der komparativen Kostenvorteile?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die „Chandrasekhar-Grenze“ in der Astrophysik?', 'Maximalabstand eines Mondes vom Planeten', 'Äußerste Grenze des sichtbaren Universums', 'Mindesttemperatur für stabile Kernfusion', 'Maximale Masse eines Weißen Zwergsterns', 'D', 'hard', 'Überschreitet ein ausgebrannter Sternkern rund 1,4 Sonnenmassen, kollabiert er unter seiner eigenen Schwerkraft zu einem Neutronenstern oder Schwarzen Loch.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die „Chandrasekhar-Grenze“ in der Astrophysik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches internationale Finanzabkommen schuf 1944 feste Wechselkurse zum US-Dollar sowie Weltbank und IWF?', 'Bretton-Woods-System', 'Schengen-Abkommen', 'Maastricht-Vertrag', 'Plaza-Abkommen', 'A', 'hard', 'Das Bretton-Woods-System koppelte den US-Dollar an Gold, bis die USA die Goldbindung 1971 aufhoben.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches internationale Finanzabkommen schuf 1944 feste Wechselkurse zum US-Dollar sowie Weltbank und IWF?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die unabhängige Entwicklung ähnlicher Formen bei Haien und Delfinen?', 'Adaptive Radiation', 'Konvergente Evolution', 'Genetische Drift', 'Parallele Mutation', 'B', 'hard', 'Da dieselben physikalischen Bedingungen im Wasser wirken, entwickelten Fische (Haie) und Säugetiere (Delfine) unabhängig voneinander eine ähnliche Stromlinienform.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die unabhängige Entwicklung ähnlicher Formen bei Haien und Delfinen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher antike Philosoph begründete in Athen die Schule der Stoa?', 'Epikur von Samos', 'Diogenes von Sinope', 'Zenon von Kition', 'Heraklit von Ephesos', 'C', 'hard', 'Benannt ist der Stoizismus nach der bemalten Säulenhalle (Stoa Poikile) in Athen, in der Zenon um 300 v. Chr. lehrte.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher antike Philosoph begründete in Athen die Schule der Stoa?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der „Kardaschow-Skala“-Maßstab in der Astronomie und Zukunftsforschung?', 'Eine Skala für die Helligkeit von Supernovae', 'Ein Maß für starke Einschläge von Meteoriten', 'Eine Einteilung der Dichte Schwarzer Löcher', 'Stufen von Zivilisationen nach Energiebedarf', 'D', 'hard', 'Typ I nutzt die gesamte Energie seines Planeten, Typ II die seines Sterns (z. B. per Dyson-Sphäre) und Typ III die einer ganzen Galaxie.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der „Kardaschow-Skala“-Maßstab in der Astronomie und Zukunftsforschung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Mathematiker schrieb mit 24 Jahren die „Disquisitiones Arithmeticae“?', 'Carl Friedrich Gauß', 'Bernhard Riemann', 'David Hilbert', 'Gottfried Leibniz', 'A', 'hard', 'Carl Friedrich Gauß trug schon zu Lebzeiten den Ehrentitel „Fürst der Mathematiker“.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Mathematiker schrieb mit 24 Jahren die „Disquisitiones Arithmeticae“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man in der Kunst- und Kulturgeschichte als „Palimpsest“?', 'Eine antike Statue aus bemaltem Marmor', 'Ein abgeschabtes und neu beschriebenes Pergament', 'Ein rundes Fresko an einer Kirchendecke', 'Eine Sammlung verschlüsselter Liebesbriefe', 'B', 'hard', 'Weil Pergament extrem teuer war, schabte man alte Texte ab – mithilfe moderner Röntgen- und UV-Technik konnten Forscher verlorene Werke von Archimedes darunter wieder sichtbar machen!'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man in der Kunst- und Kulturgeschichte als „Palimpsest“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches künstliche Element mit der Ordnungszahl 118 ist das schwerste anerkannte Element im Periodensystem?', 'Einsteinium', 'Curium', 'Oganesson', 'Mendelevium', 'C', 'hard', 'Oganesson (Og) wurde nach dem Kernphysiker Juri Oganessian benannt und steht ganz unten rechts bei den Edelgasen.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches künstliche Element mit der Ordnungszahl 118 ist das schwerste anerkannte Element im Periodensystem?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt der „Zentrale Grenzwertsatz“ in der Wahrscheinlichkeitsrechnung?', 'Kein Zufall tritt zweimal exakt gleich auf', 'Große Datenmengen streben stets gegen Null', 'Jede Reihe konvergiert ab tausend Werten', 'Viele Zufälle formen eine Glockenkurve', 'D', 'hard', 'Deshalb taucht die Gaußsche Normalverteilung (Glockenkurve) überall in Natur, Medizin und Sozialwissenschaften auf.'
FROM public.topics t WHERE t.name = 'Challenger'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt der „Zentrale Grenzwertsatz“ in der Wahrscheinlichkeitsrechnung?'
);

COMMIT;
