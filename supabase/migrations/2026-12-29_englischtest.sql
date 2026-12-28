-- Neues Spezialthema: Englischtest (100 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active)
VALUES ('Englischtest', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „appointment“ im Alltag?', 'Termin', 'Wohnung', 'Anfrage', 'Quittung', 'A', 'easy', '„Appointment“ ist ein vereinbarter Termin, etwa beim Arzt oder im Büro – eine Wohnung heißt „apartment“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „appointment“ im Alltag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet die richtige Übersetzung von „luggage“ auf Reisen?', 'Flugticket', 'Reisegepäck', 'Handtasche', 'Reisepass', 'B', 'easy', '„Luggage“ (oder im US-Englisch oft „baggage“) bezeichnet das gesamte Reisegepäck und steht immer im Singular.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet die richtige Übersetzung von „luggage“ auf Reisen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „receipt“ an der Kasse?', 'Kochrezept', 'Rückgeld', 'Kassenbon', 'Rabattcode', 'C', 'easy', 'Achtung bei der Aussprache: Das „p“ in „receipt“ ist stumm. Ein Kochrezept heißt dagegen „recipe“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „receipt“ an der Kasse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort passt in die Lücke: „I have lived in Berlin ___ 2019.“?', 'for', 'from', 'at', 'since', 'D', 'easy', 'Bei einem festen Zeitpunkt (2019) steht „since“, bei einer Zeitspanne (z. B. five years) steht „for“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort passt in die Lücke: „I have lived in Berlin ___ 2019.“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Verb „to afford“?', 'Sich leisten', 'Anbieten', 'Ausleihen', 'Bestellen', 'A', 'easy', '„I can’t afford it“ heißt: „Das kann ich mir nicht leisten.“'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Verb „to afford“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist mit „commute“ im Berufsleben gemeint?', 'Kündigen', 'Pendeln', 'Verhandeln', 'Bewerben', 'B', 'easy', '„To commute“ bedeutet regelmäßig zwischen Wohnort und Arbeitsplatz zu pendeln.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist mit „commute“ im Berufsleben gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Übersetzung passt zum englischen Wort „refund“?', 'Rechnung', 'Anzahlung', 'Erstattung', 'Mahngebühr', 'C', 'easy', 'Ein „refund“ ist die Rückerstattung des Kaufpreises, etwa bei einer Reklamation oder Stornierung.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Übersetzung passt zum englischen Wort „refund“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „departure“ auf der Anzeigetafel am Flughafen?', 'Ankunft', 'Verspätung', 'Zollkontrolle', 'Abflug', 'D', 'easy', '„Departures“ sind die Abflüge bzw. Abfahrten, „Arrivals“ die Ankünfte.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „departure“ auf der Anzeigetafel am Flughafen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort passt richtig: „How ___ time do we have left?“?', 'much', 'many', 'few', 'long', 'A', 'easy', 'Bei nicht zählbaren Nomen wie „time“, „water“ oder „money“ verwendet man „much“ statt „many“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort passt richtig: „How ___ time do we have left?“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „reliable“?', 'Empfindlich', 'Zuverlässig', 'Rückständig', 'Übertrieben', 'B', 'easy', 'Von „to rely on“ (sich verlassen auf) abgeleitet, beschreibt „reliable“ eine verlässliche Person oder Sache.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „reliable“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf Englisch eine „deadline“ im Beruf?', 'Telefonleitung', 'Mittagspause', 'Abgabefrist', 'Überstunde', 'C', 'easy', 'Eine „deadline“ ist der verbindliche Endtermin, bis zu dem eine Aufgabe erledigt sein muss.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf Englisch eine „deadline“ im Beruf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to borrow“?', 'Verleihen', 'Verschenken', 'Bezahlen', 'Ausleihen', 'D', 'easy', '„To borrow“ heißt sich etwas von jemandem ausleihen – jemandem etwas leihen heißt „to lend“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to borrow“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Bedeutung hat das Wort „accommodation“?', 'Unterkunft', 'Empfehlung', 'Verpflegung', 'Begleitung', 'A', 'easy', '„Accommodation“ umfasst alle Arten von Unterkünften wie Hotels, Ferienwohnungen oder Hostels.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Bedeutung hat das Wort „accommodation“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „salary“?', 'Salatdressing', 'Monatsgehalt', 'Trinkgeld', 'Steuersatz', 'B', 'easy', 'Das Wort stammt vom lateinischen „salarium“ ab – ursprünglich dem Geld für Salz im alten Rom.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „salary“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet die richtige Vergangenheitsform von „to buy“?', 'buyed', 'brought', 'bought', 'baught', 'C', 'easy', 'Verwechslungsgefahr: „bought“ gehört zu „buy“ (kaufen), „brought“ hingegen zu „bring“ (bringen).'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet die richtige Vergangenheitsform von „to buy“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „queue“ im Alltag?', 'Quittung', 'Kreuzung', 'Durchsage', 'Warteschlange', 'D', 'easy', '„Queue“ wird einfach wie der englische Buchstabe „Q“ ausgesprochen und ist vor allem im britischen Englisch üblich.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „queue“ im Alltag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist mit „traffic jam“ auf der Straße gemeint?', 'Verkehrsstau', 'Falschparker', 'Umleitung', 'Baustelle', 'A', 'easy', '„Jam“ bedeutet nicht nur Marmelade, sondern auch Verstopfung oder Stau.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist mit „traffic jam“ auf der Straße gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to postpone“ bei einer Verabredung?', 'Bestätigen', 'Verschieben', 'Vorziehen', 'Vergessen', 'B', 'easy', '„We have to postpone the meeting“ heißt: „Wir müssen das Treffen auf später verschieben.“'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to postpone“ bei einer Verabredung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Wort „invoice“ im Geschäftsalltag?', 'Einladung', 'Bestellung', 'Rechnung', 'Lieferung', 'C', 'easy', 'Während man im Restaurant nach „the bill“ oder „the check“ fragt, heißt eine offizielle Firmenrechnung „invoice“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Wort „invoice“ im Geschäftsalltag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort gehört richtig in die Lücke: „I am looking forward ___ seeing you.“?', 'for', 'at', 'on', 'to', 'D', 'easy', 'Nach „look forward to“ folgt im Englischen immer die ing-Form (Gerundium) oder ein Nomen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort gehört richtig in die Lücke: „I am looking forward ___ seeing you.“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „discount“ beim Einkaufen?', 'Preisnachlass', 'Aufschlag', 'Umtausch', 'Garantie', 'A', 'easy', '„Discount“ steht für Rabatt oder Preisnachlass.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „discount“ beim Einkaufen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf Englisch ein „sidewalk“ in den USA?', 'Seitenstraße', 'Bürgersteig', 'Fußgängerzone', 'Radweg', 'B', 'easy', 'Im amerikanischen Englisch heißt der Gehweg „sidewalk“, im britischen Englisch dagegen „pavement“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf Englisch ein „sidewalk“ in den USA?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „advice“?', 'Fortschritt', 'Anzeige', 'Ratschlag', 'Erlaubnis', 'C', 'easy', '„Advice“ ist im Englischen nicht zählbar – man sagt daher „a piece of advice“, niemals „an advice“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „advice“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to cancel“ bei einer Hotelbuchung?', 'Verlängern', 'Umbuchen', 'Bezahlen', 'Stornieren', 'D', 'easy', '„Free cancellation“ bedeutet kostenlose Stornierung.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to cancel“ bei einer Hotelbuchung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Bedeutung hat das Wort „weather forecast“?', 'Wetterbericht', 'Unwetterwarnung', 'Sonnenaufgang', 'Klimawandel', 'A', 'easy', '„Forecast“ steht ganz allgemein für Prognose oder Vorhersage.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Bedeutung hat das Wort „weather forecast“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „crowded“?', 'Verlassen', 'Überfüllt', 'Verschmutzt', 'Gemütlich', 'B', 'easy', 'Von „crowd“ (Menschenmenge) abgeleitet, bedeutet „crowded“ dicht gedrängt oder voll.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „crowded“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das englische Wort „furniture“ auf Deutsch?', 'Vorhänge', 'Werkzeug', 'Möbel', 'Geschirr', 'C', 'easy', 'Auch „furniture“ wird im Englischen immer im Singular gebraucht (z. B. „a piece of furniture“).'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das englische Wort „furniture“ auf Deutsch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Satz ist grammatikalisch richtig?', 'He don’t like coffee.', 'He doesn’t likes coffee.', 'He not likes coffee.', 'He doesn’t like coffee.', 'D', 'easy', 'In der 3. Person Singular steht das „-s“ bereits in „doesn’t“, das Hauptverb bleibt in der Grundform.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Satz ist grammatikalisch richtig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „schedule“?', 'Zeitplan', 'Schublade', 'Schulden', 'Quittung', 'A', 'easy', '„On schedule“ bedeutet pünktlich nach Plan, „behind schedule“ heißt im Verzug.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „schedule“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to give up“?', 'Abgeben', 'Aufgeben', 'Zugeben', 'Angeben', 'B', 'easy', '„Never give up“ heißt „Gib niemals auf“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to give up“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist im Hotel ein „vacant room“?', 'Ein lautes Zimmer', 'Ein gebuchtes Zimmer', 'Ein freies Zimmer', 'Ein kleines Zimmer', 'C', 'easy', 'Das Schild „No Vacancy“ vor Motels bedeutet, dass alle Zimmer ausgebucht sind.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist im Hotel ein „vacant room“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „beverage“ auf einer Speisekarte?', 'Vorspeise', 'Beilage', 'Nachspeise', 'Getränk', 'D', 'easy', '„Beverage“ ist das etwas gehobenere Wort für „drink“ auf Speisekarten und im Flugzeug.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „beverage“ auf einer Speisekarte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet die richtige Übersetzung von „currency“ auf Reisen?', 'Währung', 'Strömung', 'Dringlichkeit', 'Steckdose', 'A', 'easy', '„Foreign currency“ bezeichnet Fremdwährung – eine Wechselstube heißt „currency exchange“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet die richtige Übersetzung von „currency“ auf Reisen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Verb „to complain“?', 'Erklären', 'Beschweren', 'Vergleichen', 'Ergänzen', 'B', 'easy', 'Eine Beschwerde heißt auf Englisch „complaint“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Verb „to complain“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist mit „shortcut“ gemeint?', 'Haarschnitt', 'Kurzurlaub', 'Abkürzung', 'Ausschnitt', 'C', 'easy', '„Shortcut“ bezeichnet sowohl eine Abkürzung auf dem Weg als auch ein Tastenkürzel am Computer.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist mit „shortcut“ gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Bedeutung hat das Wort „warehouse“?', 'Kaufhaus', 'Wohnhaus', 'Gewächshaus', 'Lagerhalle', 'D', 'easy', 'Ein Warenhaus bzw. Kaufhaus heißt auf Englisch dagegen „department store“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Bedeutung hat das Wort „warehouse“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „exhausted“?', 'Völlig erschöpft', 'Stark aufgeregt', 'Extrem neugierig', 'Tief enttäuscht', 'A', 'easy', '„Exhausted“ ist eine deutlich stärkere Steigerung von „tired“ (müde).'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „exhausted“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to figure out“?', 'Aussortieren', 'Herausfinden', 'Ausrechnen', 'Ausblenden', 'B', 'easy', '„I will figure it out“ bedeutet: „Ich finde schon eine Lösung dafür.“'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to figure out“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf Englisch ein „aisle“ im Flugzeug oder Supermarkt?', 'Notausgang', 'Fensterplatz', 'Mittelgang', 'Gepäckfach', 'C', 'easy', 'Das „s“ in „aisle“ ist stumm – ein „aisle seat“ ist der Gangplatz im Flugzeug.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf Englisch ein „aisle“ im Flugzeug oder Supermarkt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „colleague“?', 'Hochschule', 'Sammlung', 'Vortrag', 'Arbeitskollege', 'D', 'easy', '„Colleague“ ist der Kollege im Job, während „college“ eine Hochschule oder Fakultät bezeichnet.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „colleague“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Adjektiv „sympathetic“?', 'Mitfühlend', 'Sympathisch', 'Unterhaltsam', 'Anziehend', 'A', 'medium', '„Sympathetic“ bedeutet anteilnehmend oder mitfühlend – für das deutsche „sympathisch“ sagt man „likeable“ oder „nice“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Adjektiv „sympathetic“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Verb „to pretend“?', 'Verhindern', 'Vortäuschen', 'Vorbereiten', 'Verteidigen', 'B', 'medium', '„To pretend“ heißt so tun als ob oder vorgeben – verhindern heißt dagegen „to prevent“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Verb „to pretend“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort passt in den Satz: „This bad weather will ___ our plans.“?', 'effect', 'effort', 'affect', 'afford', 'C', 'medium', 'Als Verb („beeinflussen“) nutzt man „affect“, als Nomen („Wirkung/Auswirkung“) meist „effect“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort passt in den Satz: „This bad weather will ___ our plans.“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt ein Sitzungsprotokoll im Geschäftsenglisch richtig?', 'Letters', 'Records', 'Papers', 'Minutes', 'D', 'medium', 'Ein Sitzungsprotokoll heißt im Englischen „minutes“ – „protocol“ meint eher diplomatische Etikette oder technische Vorschriften.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt ein Sitzungsprotokoll im Geschäftsenglisch richtig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Wort „pathetic“?', 'Erbärmlich', 'Feierlich', 'Leidenschaftlich', 'Beeindruckend', 'A', 'medium', 'Im Englischen ist „pathetic“ fast immer abwertend („jämmerlich/kläglich“) und bedeutet nicht „pathetisch“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Wort „pathetic“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to call off“ (z. B. „call off the meeting“)?', 'Zurückrufen', 'Absagen', 'Aufrufen', 'Einberufen', 'B', 'medium', '„To call off“ bedeutet eine geplante Veranstaltung oder ein Treffen komplett abzusagen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to call off“ (z. B. „call off the meeting“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort gehört grammatikalisch korrekt in die Lücke: „There are ___ cars on the road today.“?', 'less', 'little', 'fewer', 'least', 'C', 'medium', 'Bei zählbaren Dingen im Plural (cars, people, apples) steht „fewer“, bei nicht zählbaren (water, money) steht „less“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort gehört grammatikalisch korrekt in die Lücke: „There are ___ cars on the road today.“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was ist ein englisches „preservative“ auf einer Lebensmittelpackung?', 'Schutzverpackung', 'Kräutermischung', 'Nährwerttabelle', 'Konservierungsstoff', 'D', 'medium', '„No preservatives“ auf Lebensmitteln bedeutet einfach: ohne Konservierungsstoffe.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was ist ein englisches „preservative“ auf einer Lebensmittelpackung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Business-Idiom „to be on the same page“?', 'Sich einig sein', 'Dasselbe Buch lesen', 'Im selben Team sein', 'Gleichzeitig starten', 'A', 'medium', 'Wenn alle „on the same page“ sind, haben alle denselben Informationsstand und ziehen an einem Strang.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Business-Idiom „to be on the same page“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Wort „rent“ bei einer Wohnung?', 'Rente', 'Miete', 'Kaution', 'Zinsen', 'B', 'medium', '„Rent“ ist die Miete – die Altersrente heißt auf Englisch dagegen „pension“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Wort „rent“ bei einer Wohnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Idiom „to cut corners“ bei einem Projekt?', 'Schneller fahren', 'Ecken abrunden', 'An Qualität sparen', 'Umwege nehmen', 'C', 'medium', 'Wer „corners cuttet“, sucht bequeme Abkürzungen und spart dabei an Gründlichkeit oder Qualität.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Idiom „to cut corners“ bei einem Projekt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Wort „caution“?', 'Kaution', 'Erlaubnis', 'Strafe', 'Vorsicht', 'D', 'medium', '„Caution“ heißt Vorsicht oder Warnung – eine Mietkaution heißt auf Englisch „deposit“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Wort „caution“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to put off“ bei einer Aufgabe?', 'Aufschieben', 'Abgeben', 'Ausführen', 'Abschließen', 'A', 'medium', '„Don’t put it off until tomorrow“ heißt: „Schieb es nicht bis morgen auf.“'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to put off“ bei einer Aufgabe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Bedeutung hat das englische Wort „entrepreneur“?', 'Reiseleiter', 'Unternehmer', 'Buchhalter', 'Dolmetscher', 'B', 'medium', 'Das aus dem Französischen übernommene Wort bezeichnet Firmengründer und Unternehmer.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Bedeutung hat das englische Wort „entrepreneur“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die englische Redewendung „to bite the bullet“?', 'Plötzlich wütend werden', 'Überrascht laut loslachen', 'In den sauren Apfel beißen', 'Ohne Grund sofort aufgeben', 'C', 'medium', '„Bite the bullet“ bedeutet, eine unangenehme, aber unvermeidbare Sache endlich mutig anzupacken.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die englische Redewendung „to bite the bullet“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort passt richtig: „If I ___ you, I would accept the offer.“?', 'am', 'be', 'have', 'were', 'D', 'medium', 'Im Konditionalsatz Typ 2 verwendet man im Standardenglisch für alle Personen „were“ („If I were you“).'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort passt richtig: „If I ___ you, I would accept the offer.“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Wort „undertaker“?', 'Bestatter', 'Unternehmer', 'Vermittler', 'Architekt', 'A', 'medium', 'Ein klassischer Stolperstein: „Undertaker“ ist kein Unternehmer, sondern ein Bestattungsunternehmer.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Wort „undertaker“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Idiom „back to the drawing board“?', 'Feierabend machen', 'Ganz von vorn anfangen', 'Den Plan umsetzen', 'Schnell Hilfe holen', 'B', 'medium', 'Wenn eine Idee gescheitert ist, geht es „zurück ans Reißbrett“ – man plant komplett neu.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Idiom „back to the drawing board“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to run out of“ (z. B. „We ran out of milk“)?', 'Etwas verschütten', 'Etwas einkaufen', 'Keinen Vorrat mehr haben', 'Etwas wegwerfen', 'C', 'medium', '„We ran out of time“ bedeutet entsprechend: „Uns ist die Zeit ausgegangen.“'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to run out of“ (z. B. „We ran out of milk“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Wort „pension“ im britischen Urlaub?', 'Gästehaus', 'Ferienwohnung', 'Jugendherberge', 'Altersrente', 'D', 'medium', 'Eine kleine Frühstückspension heißt auf Englisch „guesthouse“ oder „B&B“, nicht „pension“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Wort „pension“ im britischen Urlaub?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „awkward“?', 'Unangenehm', 'Rückwärts', 'Aufmerksam', 'Ausführlich', 'A', 'medium', '„An awkward silence“ ist eine unangenehme, peinliche Stille im Gespräch.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „awkward“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was meint jemand im Englischen mit „to call it a day“?', 'Einen Termin buchen', 'Für heute Schluss machen', 'Sehr früh aufstehen', 'Einen Urlaub planen', 'B', 'medium', '„Let’s call it a day“ sagt man am Ende eines langen Arbeitstages im Sinne von „Lass uns Feierabend machen“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was meint jemand im Englischen mit „to call it a day“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was ist auf Englisch ein „billboard“?', 'Bücherregal', 'Schneidebrett', 'Werbetafel', 'Anzeigetafel', 'C', 'medium', 'Große Plakatwände an Straßen und Häuserfassaden nennt man im Englischen „billboards“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was ist auf Englisch ein „billboard“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Verb „to resign“ im Job?', 'Unterschreiben', 'Verlängern', 'Befördern', 'Zurücktreten', 'D', 'medium', '„To resign“ bedeutet selbst zu kündigen oder von einem Amt zurückzutreten.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Verb „to resign“ im Job?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to take something for granted“?', 'Als selbstverständlich ansehen', 'Als Geschenk annehmen', 'Als Garantie verlangen', 'Als Fehler betrachten', 'A', 'medium', '„Don’t take it for granted“ heißt: „Nimm das nicht als selbstverständlich hin.“'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to take something for granted“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort passt in den Satz: „Please ___ me a favor.“?', 'make', 'do', 'give', 'take', 'B', 'medium', 'Bei „a favor“, „business“ und „homework“ verwendet das Englische immer „do“ statt „make“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort passt in den Satz: „Please ___ me a favor.“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „stubborn“?', 'Bescheiden', 'Schüchtern', 'Sturköpfig', 'Vergesslich', 'C', 'medium', '„As stubborn as a mule“ entspricht genau dem deutschen „stur wie ein Esel“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „stubborn“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to get along with someone“?', 'Jemanden begleiten', 'Jemanden einholen', 'Jemanden vermissen', 'Gut miteinander auskommen', 'D', 'medium', '„We get along really well“ heißt: „Wir verstehen uns richtig gut.“'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to get along with someone“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „plain“ in der englischen Redewendung „in plain English“?', 'Klar und einfach', 'Flach und langweilig', 'Altmodisch und steif', 'Höflich und förmlich', 'A', 'medium', '„In plain English“ bedeutet schlicht „auf gut Deutsch“ bzw. klar und ohne Fachchinesisch.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „plain“ in der englischen Redewendung „in plain English“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „shortage“ in den Nachrichten?', 'Kurzfassung', 'Knappheit', 'Abkürzung', 'Verspätung', 'B', 'medium', '„Staff shortage“ bedeutet Personalmangel, „water shortage“ heißt Wasserknappheit.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „shortage“ in den Nachrichten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das gehobene englische Adjektiv „ubiquitous“?', 'Einzigartig', 'Zweideutig', 'Allgegenwärtig', 'Unvermeidbar', 'C', 'hard', 'Smartphones sind heute „ubiquitous“ – also praktisch überall gleichzeitig anzutreffen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das gehobene englische Adjektiv „ubiquitous“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „ambiguous“ bei einer Formulierung?', 'Ehrgeizig', 'Ausführlich', 'Eindeutig', 'Mehrdeutig', 'D', 'hard', 'Verwechslungsgefahr: „Ehrgeizig“ heißt auf Englisch „ambitious“, während „ambiguous“ doppeldeutig oder unklar bedeutet.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „ambiguous“ bei einer Formulierung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die englische Redewendung „to burn the midnight oil“?', 'Bis tief in die Nacht arbeiten', 'Viel Geld verschwenden', 'Ein Geheimnis verraten', 'Eine Chance verpassen', 'A', 'hard', 'Die Redewendung stammt aus der Zeit der Öllampen und beschreibt langes Lernen oder Arbeiten spät in der Nacht.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die englische Redewendung „to burn the midnight oil“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „comprehensive“ bei einem Bericht?', 'Verständlich', 'Umfassend', 'Kurzgefasst', 'Vertraulich', 'B', 'hard', 'Achtung, falscher Freund: „Verständlich“ heißt „comprehensible“, während „comprehensive“ umfassend oder vollständig bedeutet.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „comprehensive“ bei einem Bericht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Satz verwendet die formelle englische Inversion nach „Never“ grammatikalisch richtig?', 'Never I have seen that.', 'Never seen I have that.', 'Never have I seen that.', 'Never did I saw that.', 'C', 'hard', 'Steht ein verneinendes Adverb wie „Never“, „Rarely“ oder „Seldom“ am Satzanfang, tauschen Hilfsverb und Subjekt die Plätze.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Satz verwendet die formelle englische Inversion nach „Never“ grammatikalisch richtig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „redundant“ im britischen Arbeitsrecht („to be made redundant“)?', 'Befördert werden', 'Versetzt werden', 'Beurlaubt werden', 'Entlassen werden', 'D', 'hard', 'Wird eine Stelle gestrichen und überflüssig, nennt man das im britischen Englisch „redundancy“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „redundant“ im britischen Arbeitsrecht („to be made redundant“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to concur“ in formellen Gesprächen?', 'Zustimmen', 'Konkurrieren', 'Widersprechen', 'Bezweifeln', 'A', 'hard', 'Ein einfacher Merksatz: In „farther“ steckt „far“ (weit) für messbare Entfernungen, „further information“ heißt dagegen „weitere Informationen“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to concur“ in formellen Gesprächen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Idiom „the ball is in your court“ in einer Verhandlung?', 'Du hast gewonnen', 'Jetzt bist du am Zug', 'Das Spiel ist vorbei', 'Wir brauchen eine Pause', 'B', 'hard', 'Das Bild stammt aus dem Tennis: Nun liegt es am Gegenüber, den nächsten Schritt zu machen oder zu antworten.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Idiom „the ball is in your court“ in einer Verhandlung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „resilient“?', 'Zurückhaltend', 'Nachgiebig', 'Widerstandsfähig', 'Empfindlich', 'C', 'hard', '„Resilient“ beschreibt Menschen oder Systeme, die sich nach Rückschlägen schnell wieder erholen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „resilient“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist mit „to play devil’s advocate“ in einer Diskussion gemeint?', 'Einen großen Streit provozieren', 'Jeden Vorschlag sofort abnicken', 'Die Arbeitsgruppe verlassen', 'Bewusst dagegen argumentieren', 'D', 'hard', 'Als „Advocatus Diaboli“ hinterfragt man eine Idee gezielt mit Gegenargumenten, um Schwachstellen zu testen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist mit „to play devil’s advocate“ in einer Diskussion gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Verb „to alleviate“ (z. B. „alleviate pain“)?', 'Lindern', 'Verstärken', 'Auslösen', 'Ignorieren', 'A', 'hard', '„To alleviate“ bedeutet Schmerzen, Sorgen oder Probleme zu mildern und erträglicher zu machen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Verb „to alleviate“ (z. B. „alleviate pain“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Bedeutung hat das Wort „deception“?', 'Enttäuschung', 'Täuschung', 'Empfang', 'Ausnahme', 'B', 'hard', 'Nicht verwechseln: Enttäuschung heißt „disappointment“, während „deception“ bewusster Betrug oder Täuschung ist.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Bedeutung hat das Wort „deception“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „meticulous“?', 'Oberflächlich', 'Übermütig', 'Äußerst sorgfältig', 'Sehr misstrauisch', 'C', 'hard', 'Wer „meticulous“ arbeitet, achtet extrem genau auf jedes kleinste Detail.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „meticulous“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to elaborate“ im Satz „Could you elaborate on that?“?', 'Abkürzen', 'Beenden', 'Widerlegen', 'Näher ausführen', 'D', 'hard', 'Mit „Could you elaborate?“ bittet man jemanden, einen Punkt ausführlicher zu erklären.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to elaborate“ im Satz „Could you elaborate on that?“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wann verwendet man im gehobenen Englisch korrekt „whom“ statt „who“?', 'Als Objekt oder nach Präposition', 'Als Subjekt direkt am Satzanfang', 'Nur bei Fragen in der Mehrzahl', 'Nur bei Sätzen in Vergangenheit', 'A', 'hard', 'Eselsbrücke: Wenn man in der Antwort „him“ oder „her“ einsetzen könnte, ist im gehobenen Englisch „whom“ richtig.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wann verwendet man im gehobenen Englisch korrekt „whom“ statt „who“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Redewendung „to throw in the towel“?', 'Eine Party starten', 'Endgültig aufgeben', 'Die Arbeit delegieren', 'Ein Risiko eingehen', 'B', 'hard', 'Das Bild kommt aus dem Boxsport – genau wie im Deutschen „das Handtuch werfen“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Redewendung „to throw in the towel“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „scrutiny“ (z. B. „under close scrutiny“)?', 'Strenge Geheimhaltung', 'Hoher Zeitdruck', 'Genaue Überprüfung', 'Große Beliebtheit', 'C', 'hard', 'Steht jemand „under scrutiny“, wird sein Handeln extrem genau und kritisch unter die Lupe genommen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „scrutiny“ (z. B. „under close scrutiny“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Falscher Freund: Was bedeutet das englische Verb „to overlook“?', 'Überblicken', 'Überwachen', 'Überprüfen', 'Übersehen', 'D', 'hard', '„To overlook a mistake“ heißt einen Fehler übersehen – außerdem kann es bei Häusern „Blick bieten auf“ bedeuten.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Falscher Freund: Was bedeutet das englische Verb „to overlook“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Adjektiv „lucid“ bei einer Erklärung?', 'Glasklar und verständlich', 'Düster und unheimlich', 'Kurz und sehr knapp', 'Lustig und ironisch', 'A', 'hard', 'Vom lateinischen „lucidus“ (leuchtend/hell) abgeleitet – bekannt auch vom „lucid dream“ (Klartraum).'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Adjektiv „lucid“ bei einer Erklärung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to allege“ in englischen Nachrichtenartikeln?', 'Eindeutig beweisen', 'Ohne Beweis behaupten', 'Offiziell widerrufen', 'Heimlich zustimmen', 'B', 'hard', 'Deshalb steht in englischen Presseberichten über Verdächtige oft „allegedly“ (angeblich / mutmaßlich).'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to allege“ in englischen Nachrichtenartikeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Idiom „to beat around the bush“?', 'Gartenarbeit erledigen', 'Direkt zur Sache kommen', 'Um den heißen Brei reden', 'Einen Streit schlichten', 'C', 'hard', 'Wer „around the bush“ redet, weicht dem eigentlichen Thema aus, statt es direkt anzusprechen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Idiom „to beat around the bush“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Satz nutzt den Konjunktiv (Mandative Subjunctive) im gehobenen Englisch korrekt?', 'I suggest that he goes now.', 'I suggest that he went now.', 'I suggest that he going now.', 'I suggest that he go now.', 'D', 'hard', 'Nach Verben wie „suggest“, „insist“ oder „recommend“ steht im formellen (v. a. US-)Englisch die Grundform ohne „-s“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Satz nutzt den Konjunktiv (Mandative Subjunctive) im gehobenen Englisch korrekt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „loophole“ in einem Gesetz oder Vertrag?', 'Schlupfloch', 'Pflichtklausel', 'Strafzahlung', 'Kündigungsfrist', 'A', 'hard', 'Ein „tax loophole“ ist beispielsweise ein legales Steuerschlupfloch.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „loophole“ in einem Gesetz oder Vertrag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Adjektiv „ephemeral“?', 'Ewig gültig', 'Kurzlebig', 'Besonders schwer', 'Unbezahlbar', 'B', 'hard', '„Ephemeral“ beschreibt Dinge, die nur für sehr kurze Zeit bestehen und schnell vergehen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Adjektiv „ephemeral“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Idiom „a blessing in disguise“?', 'Eine geheime Einladung', 'Ein teures Missgeschick', 'Ein Glück im Unglück', 'Ein falsches Versprechen', 'C', 'hard', 'Etwas wirkt zunächst wie Pech, stellt sich im Nachhinein aber als großer Vorteil heraus.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Idiom „a blessing in disguise“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „discrepancy“ in einem Bericht?', 'Übereinstimmung', 'Erklärung', 'Verzögerung', 'Abweichung', 'D', 'hard', '„Discrepancy“ bezeichnet eine Unstimmigkeit oder Abweichung zwischen zwei Zahlen oder Aussagen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „discrepancy“ in einem Bericht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der klassische Unterschied zwischen „farther“ und „further“?', 'Farther für physische Distanz, further eher im übertragenen Sinn', 'Further für physische Distanz, farther eher im übertragenen Sinn', 'Farther steht nur im britischen Englisch, further nur im US-Englisch', 'Further steht nur bei Zeitangaben, farther nur bei Personen', 'A', 'hard', 'Ein einfacher Merksatz: In „farther“ steckt „far“ (weit) für messbare Entfernungen – „further information“ heißt „weitere Informationen“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der klassische Unterschied zwischen „farther“ und „further“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das englische Wort „candor“ (britisch „candour“)?', 'Zurückhaltung', 'Offenheit', 'Höflichkeit', 'Neugierde', 'B', 'hard', '„Candor“ beschreibt ehrliche, direkte Offenheit ohne Beschönigung – das Adjektiv dazu lautet „candid“.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das englische Wort „candor“ (britisch „candour“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to get away with something“?', 'Mit etwas verreisen', 'Etwas verschenken', 'Ungeschoren davonkommen', 'Etwas verwechseln', 'C', 'hard', 'Wer „gets away with it“, kommt mit einem Fehler oder Regelbruch ohne Strafe davon.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to get away with something“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die englische Redewendung „to hit the nail on the head“?', 'Einen großen Fehler machen', 'Sofort sehr wütend reagieren', 'Besonders hart arbeiten müssen', 'Den Nagel auf den Kopf treffen', 'D', 'hard', 'Die englische und die deutsche Redewendung entsprechen sich hier Wort für Wort: genau ins Schwarze treffen.'
FROM public.topics t WHERE t.name = 'Englischtest'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die englische Redewendung „to hit the nail on the head“?'
);
COMMIT;
