-- Neues Spezialthema: Business English (200 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Business English', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Grußformel passt am Ende einer sehr formellen E-Mail nach „Dear Sir or Madam“?', 'Yours faithfully', 'Yours sincerely', 'See you soon', 'Best wishes', 'A', 'easy', 'Kennt man den Namen des Empfängers nicht („Dear Sir or Madam“), schließt man im britischen Business English formell mit „Yours faithfully“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Grußformel passt am Ende einer sehr formellen E-Mail nach „Dear Sir or Madam“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Standard-Satz „Please find attached the invoice“ in einer Geschäftsmail?', 'Bitte zahlen Sie sofort', 'Anbei erhalten Sie die Rechnung', 'Bitte suchen Sie die Datei', 'Die Rechnung fehlt leider', 'B', 'easy', '„Please find attached…“ ist die höfliche, professionelle Standardformulierung für „Im Anhang finden Sie…“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Standard-Satz „Please find attached the invoice“ in einer Geschäftsmail?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bezeichnet das offizielle Protokoll einer Besprechung?', 'Agenda', 'Handout', 'Minutes', 'Memo', 'C', 'easy', '„To take the minutes“ bedeutet, das Sitzungsprotokoll zu führen – „agenda“ ist dagegen die Tagesordnung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bezeichnet das offizielle Protokoll einer Besprechung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die gängige Abkürzung „EOD“ bei geschäftlichen Terminen?', 'Early Office Day', 'End of Deal', 'Every Other Day', 'End of Day', 'D', 'easy', '„Please send the report by EOD“ bedeutet, dass der Bericht bis zum Ende des jeweiligen Arbeitstags benötigt wird.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die gängige Abkürzung „EOD“ bei geschäftlichen Terminen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches höfliche Verb ersetzt „ask“ in einer formellen Anfrage?', 'Inquire', 'Demand', 'Order', 'Insist', 'A', 'easy', '„I am writing to inquire about…“ klingt deutlich professioneller und diplomatischer als „I want to ask about…“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches höfliche Verb ersetzt „ask“ in einer formellen Anfrage?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to reschedule“ bei einem wichtigen Meeting?', 'Komplett absagen', 'Auf neuen Termin legen', 'Pünktlich beginnen', 'Doppelt buchen', 'B', 'easy', '„Could we reschedule our call to Thursday?“ bittet höflich darum, ein Gespräch neu zu terminieren.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to reschedule“ bei einem wichtigen Meeting?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bedeutet „Kundenangebot / Kostenvoranschlag“?', 'Receipt', 'Invoice', 'Quotation', 'Voucher', 'C', 'easy', 'Kurz sagt man oft „quote“ – erst nach Annahme des Angebots und Lieferung folgt später die Rechnung („invoice“).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bedeutet „Kundenangebot / Kostenvoranschlag“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „OOO“ in automatischen E-Mail-Antworten?', 'Order On Offer', 'Only On Office', 'Open Or Off', 'Out of Office', 'D', 'easy', 'Eine „OOO message“ (Abwesenheitsnotiz) informiert Geschäftspartner professionell über Urlaub oder Dienstreise und nennt eine Vertretung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „OOO“ in automatischen E-Mail-Antworten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bezeichnet den Hauptsitz eines Unternehmens?', 'Headquarters', 'Subsidiary', 'Department', 'Branch office', 'A', 'easy', 'Abgekürzt „HQ“ meint „headquarters“ die Unternehmenszentrale, während „branch“ eine Zweigstelle oder Filiale ist.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bezeichnet den Hauptsitz eines Unternehmens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Grußformel folgt formell nach „Dear Ms. Miller“ (Name ist bekannt)?', 'Yours faithfully', 'Yours sincerely', 'Yours truly', 'Take care', 'B', 'easy', 'Merkregel im britischen Business English: Name bekannt -> „Yours sincerely“ – Name unbekannt -> „Yours faithfully“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Grußformel folgt formell nach „Dear Ms. Miller“ (Name ist bekannt)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort ersetzt „help“ in einer besonders formellen Kunden-E-Mail?', 'Serve', 'Guide', 'Assist', 'Guard', 'C', 'easy', '„Please let us know if we can assist you further“ wirkt höflich, präzise und kundenorientiert.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort ersetzt „help“ in einer besonders formellen Kunden-E-Mail?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „vacancy“ in der Personalabteilung?', 'Betriebsurlaub', 'Kündigungsfrist', 'Gehaltserhöhung', 'Offene Stelle', 'D', 'easy', 'Nicht verwechseln mit „vacation“ (Urlaub) – „job vacancy“ bezeichnet eine freie, zu besetzende Stelle.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „vacancy“ in der Personalabteilung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bedeutet im Geschäftsleben „Lieferant“?', 'Supplier', 'Customer', 'Competitor', 'Investor', 'A', 'easy', 'Neben „supplier“ wird im internationalen Einkauf auch häufig „vendor“ für Lieferanten genutzt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bedeutet im Geschäftsleben „Lieferant“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die E-Mail-Abkürzung „BCC“ beim Versenden an viele Empfänger?', 'Business Contact Copy', 'Blind Carbon Copy', 'Basic Client Copy', 'Back Office Copy', 'B', 'easy', 'Adressen im BCC-Feld bleiben aus Datenschutzgründen für alle anderen Empfänger der E-Mail unsichtbar.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die E-Mail-Abkürzung „BCC“ beim Versenden an viele Empfänger?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb bedeutet „kaufen / beschaffen“ im geschäftlichen Kontext?', 'Collect', 'Acquire', 'Purchase', 'Invest', 'C', 'easy', '„Purchase order“ (kurz PO) ist die offizielle schriftliche Bestellung im Einkauf.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb bedeutet „kaufen / beschaffen“ im geschäftlichen Kontext?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist mit „turnover“ im britischen Geschäftsenglisch meistens gemeint?', 'Reingewinn', 'Steuerlast', 'Kreditlinie', 'Gesamtumsatz', 'D', 'easy', 'Im britischen Englisch bedeutet „turnover“ Umsatz (US: revenue) – im Personalwesen steht „staff turnover“ zudem für Mitarbeiterfluktuation.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist mit „turnover“ im britischen Geschäftsenglisch meistens gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Satz drückt eine höfliche Absage am diplomatischsten aus?', 'I’m afraid we cannot attend.', 'We don’t want to attend.', 'No, we won’t come there.', 'We refuse your invite.', 'A', 'easy', 'Mit „I’m afraid…“ oder „Unfortunately…“ mildert man eine Absage im Business English professionell ab.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Satz drückt eine höfliche Absage am diplomatischsten aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „probation period“ in einem Arbeitsvertrag?', 'Kündigungsfrist', 'Probezeit', 'Elternzeit', 'Gleitzeit', 'B', 'easy', 'Während der „probation period“ prüfen Unternehmen und neue Mitarbeitende gegenseitig, ob die Zusammenarbeit passt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „probation period“ in einem Arbeitsvertrag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bedeutet „Tagesordnung“ eines Meetings?', 'Schedule', 'Summary', 'Agenda', 'Outline', 'C', 'easy', 'Eine klare „agenda“ vorab hilft allen Teilnehmenden, sich gezielt auf die einzelnen Punkte vorzubereiten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bedeutet „Tagesordnung“ eines Meetings?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb ersetzt „tell“ in professionellen Mitteilungen?', 'Mention', 'Speak', 'Chat', 'Inform', 'D', 'easy', '„We are pleased to inform you that…“ ist der klassische, seriöse Einstieg für positive Geschäftsnachrichten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb ersetzt „tell“ in professionellen Mitteilungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „refund“ im Kundenservice?', 'Rückerstattung', 'Vorauszahlung', 'Mahnung', 'Rabattcode', 'A', 'easy', '„Full refund“ bedeutet die vollständige Erstattung des Kaufpreises bei einer Reklamation oder Stornierung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „refund“ im Kundenservice?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine offizielle „Beschwerde / Reklamation“ auf Englisch?', 'Request', 'Complaint', 'Proposal', 'Inquiry', 'B', 'easy', 'Ein professionelles „complaint management“ verwandelt unzufriedene Kunden oft wieder in treue Partner.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine offizielle „Beschwerde / Reklamation“ auf Englisch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Verb bedeutet „eine Besprechung leiten“ im Business English?', 'Sit a meeting', 'Hold a desk', 'Chair a meeting', 'Rule a call', 'C', 'easy', '„Who is chairing today’s meeting?“ fragt nach der Person, die durch die Tagesordnung führt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Verb bedeutet „eine Besprechung leiten“ im Business English?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to delegate“ im Führungsalltag?', 'Alles selbst erledigen', 'Projekte abbrechen', 'Fristen verlängern', 'Aufgaben übertragen', 'D', 'easy', 'Gute Führungskräfte delegieren Aufgaben klar mit Verantwortung und Zeitrahmen an ihr Team.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to delegate“ im Führungsalltag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort steht im Englischen für „Gehalt“ bei Festangestellten?', 'Salary', 'Wage', 'Fee', 'Tip', 'A', 'easy', '„Salary“ ist das feste Monats- oder Jahresgehalt, „wage“ eher der Stundenlohn und „fee“ das Honorar für Freiberufler.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort steht im Englischen für „Gehalt“ bei Festangestellten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Ausdruck „to confirm“ in einer Terminmail?', 'Absagen', 'Bestätigen', 'Verschieben', 'Ablehnen', 'B', 'easy', '„Could you please confirm receipt of this document?“ bittet höflich um eine kurze Eingangsbestätigung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Ausdruck „to confirm“ in einer Terminmail?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bedeutet „Abteilung“ in einem Unternehmen?', 'Company', 'Division', 'Department', 'Factory', 'C', 'easy', 'Typische Beispiele sind „Sales Department“ (Vertrieb) oder „Human Resources Department“ (Personalabteilung).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bedeutet „Abteilung“ in einem Unternehmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to resign“ im beruflichen Kontext?', 'Neu unterschreiben', 'Befördert werden', 'Urlaub beantragen', 'Selbst kündigen', 'D', 'easy', 'Achtung vor dem Klang: „resign“ (ohne Bindestrich) heißt kündigen, „re-sign“ (mit Bindestrich) heißt einen Vertrag erneut unterschreiben!'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to resign“ im beruflichen Kontext?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb ersetzt „need“ in geschäftlichen Texten?', 'Require', 'Want', 'Desire', 'Claim', 'A', 'easy', '„Should you require any further information…“ ist eine besonders elegante Schlussformel in Geschäftsmails.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb ersetzt „need“ in geschäftlichen Texten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „overtime“ im Arbeitsleben?', 'Pausenzeit', 'Überstunden', 'Teilzeit', 'Schichtdienst', 'B', 'easy', '„To work overtime“ bedeutet Überstunden leisten – „flexitime“ steht hingegen für Gleitzeit.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „overtime“ im Arbeitsleben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bezeichnet den „Lebenslauf“ im britischen Business English?', 'Profile', 'Cover letter', 'CV', 'Reference', 'C', 'easy', 'CV steht für „Curriculum Vitae“ – in den USA verwendet man im Geschäftsleben meist „résumé“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bezeichnet den „Lebenslauf“ im britischen Business English?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to negotiate“ bei Verträgen und Preisen?', 'Unterschreiben', 'Überweisen', 'Ablehnen', 'Verhandeln', 'D', 'easy', 'Professionelles „negotiating“ zielt auf eine tragfähige Einigung ab, bei der beide Seiten profitieren.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to negotiate“ bei Verträgen und Preisen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bedeutet „Warenlieferung / Sendung“ in der Logistik?', 'Shipment', 'Storage', 'Invoice', 'Receipt', 'A', 'easy', '„Your shipment is scheduled to arrive on Friday“ informiert Kunden klar über das geplante Lieferdatum.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bedeutet „Warenlieferung / Sendung“ in der Logistik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man das „Anschreiben“ einer Bewerbung auf Englisch?', 'Front page', 'Cover letter', 'Title sheet', 'First mail', 'B', 'easy', 'Im „cover letter“ erklärt man prägnant, warum die eigenen Fähigkeiten exakt zur ausgeschriebenen Stelle passen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man das „Anschreiben“ einer Bewerbung auf Englisch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to implement“ bei neuen Prozessen?', 'Kritisch prüfen', 'Kurz vorstellen', 'Konkret umsetzen', 'Vorerst stoppen', 'C', 'easy', '„We will implement the new software in Q2“ heißt, dass die Software im zweiten Quartal eingeführt wird.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to implement“ bei neuen Prozessen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bedeutet „Praktikant / Praktikantin“?', 'Partner', 'Manager', 'Consultant', 'Intern', 'D', 'easy', 'Ein Praktikum heißt entsprechend „internship“ – während ein „trainee“ meist ein strukturiertes Nachwuchsprogramm durchläuft.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bedeutet „Praktikant / Praktikantin“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Formulierung eröffnet eine professionelle Präsentation überzeugend?', 'Thank you all for joining today.', 'Okay, let’s get this over with.', 'I guess I’ll start talking now.', 'Please be quiet and listen up.', 'A', 'easy', 'Ein wertschätzender, klarer Einstieg schafft sofort Aufmerksamkeit und einen souveränen ersten Eindruck.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Formulierung eröffnet eine professionelle Präsentation überzeugend?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „discount“ auf einem Angebot?', 'Aufschlag', 'Preisnachlass', 'Liefergebühr', 'Mehrwertsteuer', 'B', 'easy', 'Ein Mengenrabatt heißt im Business English „bulk discount“ oder „volume discount“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „discount“ auf einem Angebot?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort steht im Englischen für „Frist / Abgabetermin“?', 'Timeline', 'Schedule', 'Deadline', 'Headline', 'C', 'easy', '„To meet a deadline“ heißt eine Frist einhalten – „to extend a deadline“ bedeutet, sie zu verlängern.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort steht im Englischen für „Frist / Abgabetermin“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to promote“ in Bezug auf einen Mitarbeitenden?', 'Versetzen', 'Abmahnen', 'Einstellen', 'Befördern', 'D', 'easy', '„She was promoted to Head of Marketing“ bedeutet, dass sie zur Marketingleiterin befördert wurde.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to promote“ in Bezug auf einen Mitarbeitenden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb ersetzt „start“ in Verträgen oder Projekten?', 'Commence', 'Jump in', 'Kick up', 'Get on', 'A', 'easy', '„Work will commence on 1 May“ klingt deutlich präziser und vertragsfester als „Work will start“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb ersetzt „start“ in Verträgen oder Projekten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to collaborate“ zwischen zwei Teams?', 'Konkurrieren', 'Zusammenarbeiten', 'Vergleichen', 'Kontrollieren', 'B', 'easy', '„Cross-functional collaboration“ bezeichnet die abteilungsübergreifende Zusammenarbeit an gemeinsamen Zielen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to collaborate“ zwischen zwei Teams?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bedeutet „Tochtergesellschaft“ eines Konzerns?', 'Department', 'Headquarters', 'Subsidiary', 'Supplier', 'C', 'easy', 'Das übergeordnete Mutterunternehmen heißt entsprechend „parent company“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bedeutet „Tochtergesellschaft“ eines Konzerns?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „merger“ in der Wirtschaft?', 'Insolvenz', 'Börsengang', 'Entlassung', 'Fusion', 'D', 'easy', 'Bei einem „merger“ schließen sich zwei Unternehmen zusammen – kauft eines das andere, spricht man von „acquisition“ (M&A).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „merger“ in der Wirtschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bezeichnet im Büro eine „Folie“ einer Präsentation?', 'Slide', 'Sheet', 'Board', 'Frame', 'A', 'easy', '„Let’s move on to the next slide“ leitet flüssig zum nächsten Punkt der Präsentation über.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bezeichnet im Büro eine „Folie“ einer Präsentation?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to recruit“ in der Personalabteilung?', 'Ausbilden', 'Anwerben', 'Beurteilen', 'Freistellen', 'B', 'easy', '„Recruitment“ umfasst die gesamte Suche, Auswahl und Gewinnung passender neuer Fachkräfte.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to recruit“ in der Personalabteilung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb ersetzt „fix“ bei einem technischen Problem?', 'Patch', 'Mend', 'Resolve', 'Clean', 'C', 'easy', '„We are working to resolve the issue promptly“ beruhigt Kunden professionell und lösungsorientiert.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb ersetzt „fix“ bei einem technischen Problem?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to launch“ bei einem neuen Produkt?', 'Sofort zurückrufen', 'Sicher verpacken', 'Kühl einlagern', 'Am Markt einführen', 'D', 'easy', 'Der „product launch“ ist die offizielle Markteinführung eines neuen Produkts oder Dienstes.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to launch“ bei einem neuen Produkt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort steht im Englischen für „Zusatzleistungen“ neben dem Gehalt?', 'Benefits', 'Taxes', 'Expenses', 'Invoices', 'A', 'easy', 'Zu „employee benefits“ zählen etwa betriebliche Altersvorsorge, Zuschüsse fürs ÖPNV-Ticket oder zusätzliche Urlaubstage.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort steht im Englischen für „Zusatzleistungen“ neben dem Gehalt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to prioritize“ im Projektmanagement?', 'Aufgaben streichen', 'Nach Wichtigkeit ordnen', 'Alles gleichzeitig tun', 'Kosten verdoppeln', 'B', 'easy', 'Wer sauber priorisiert, konzentriert knappe Zeit und Ressourcen zuerst auf die wirkungsvollsten Aufgaben.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to prioritize“ im Projektmanagement?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bezeichnet im Englischen eine „Unterschrift“ auf einem Vertrag?', 'Signature', 'Document', 'Contract', 'Approval', 'A', 'easy', '„Please return the signed agreement at your earliest convenience“ bittet höflich um Rücksendung des unterschriebenen Vertrags.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bezeichnet im Englischen eine „Unterschrift“ auf einem Vertrag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „remote work“ in modernen Unternehmen?', 'Arbeit im Ausland', 'Ortsunabhängiges Arbeiten', 'Arbeit in Nachtschicht', 'Arbeit ohne Vertrag', 'B', 'easy', 'Während „home office“ im Englischen eher das häusliche Arbeitszimmer meint, ist „remote work“ oder „working from home“ (WFH) der richtige Begriff.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „remote work“ in modernen Unternehmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb ersetzt „end“ in einem Vertragstext?', 'Break', 'Drop', 'Terminate', 'Pause', 'C', 'easy', '„Either party may terminate the agreement with 30 days’ notice“ ist die klassische Vertragsklausel für ordentliche Kündigungen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb ersetzt „end“ in einem Vertragstext?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Wort „profit“ in einem Geschäftsbericht?', 'Gesamtumsatz', 'Grundkapital', 'Ausgaben', 'Gewinn', 'D', 'easy', '„Profit“ ist der Überschuss nach Abzug der Kosten – „loss“ ist entsprechend der Verlust.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Wort „profit“ in einem Geschäftsbericht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher englische Begriff bezeichnet eine „Zweigstelle / Filiale“ einer Bank oder Firma?', 'Branch', 'Headquarters', 'Warehouse', 'Factory', 'A', 'easy', '„Our Berlin branch“ bezeichnet die Berliner Niederlassung oder Filiale eines Unternehmens.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher englische Begriff bezeichnet eine „Zweigstelle / Filiale“ einer Bank oder Firma?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to postpone“ im Zusammenhang mit einem Projektstart?', 'Vorziehen', 'Verschieben', 'Abschließen', 'Beschleunigen', 'B', 'easy', '„We regret that we have to postpone the launch“ formuliert eine Terminverschiebung sachlich und höflich.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to postpone“ im Zusammenhang mit einem Projektstart?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bedeutet „Kunde“ bei Beratungs-, Anwalts- oder Agenturdienstleistungen?', 'Buyer', 'Shopper', 'Client', 'Guest', 'C', 'easy', '„Customer“ kauft meist Produkte im Handel, während „client“ typischerweise professionelle Dienstleistungen in Anspruch nimmt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bedeutet „Kunde“ bei Beratungs-, Anwalts- oder Agenturdienstleistungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „HR“ in internationalen Unternehmen?', 'High Revenue', 'Head Office', 'Hourly Rate', 'Human Resources', 'D', 'easy', '„Human Resources“ bezeichnet die Personalabteilung, die sich um Recruiting, Verträge und Weiterbildung kümmert.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „HR“ in internationalen Unternehmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort steht im Englischen für „Wettbewerber / Konkurrent“?', 'Competitor', 'Contractor', 'Colleague', 'Consultant', 'A', 'easy', 'Eine „competitor analysis“ untersucht systematisch die Stärken und Schwächen der wichtigsten Mitbewerber.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort steht im Englischen für „Wettbewerber / Konkurrent“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to apologize“ in einer professionellen Kundenantwort?', 'Sich beschweren', 'Sich entschuldigen', 'Sich bedanken', 'Sich verabschieden', 'B', 'easy', '„We sincerely apologize for any inconvenience caused“ ist die bewährte diplomatische Formel bei Lieferfehlern oder Verzögerungen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to apologize“ in einer professionellen Kundenantwort?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bezeichnet ein „Diagramm / Schaubild“ in einer Präsentation?', 'Draft', 'Brief', 'Chart', 'Quote', 'C', 'easy', 'Ob „bar chart“ (Balkendiagramm), „pie chart“ (Kreisdiagramm) oder „line chart“ (Liniendiagramm) – Charts machen Zahlen sofort greifbar.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bezeichnet ein „Diagramm / Schaubild“ in einer Präsentation?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „expenses“ auf einer Dienstreiseabrechnung?', 'Einnahmen', 'Rücklagen', 'Gewinne', 'Spesen / Auslagen', 'D', 'easy', '„Travel expenses“ sind Reisekosten wie Bahnfahrkarten und Hotelübernachtungen, die Mitarbeitende erstattet bekommen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „expenses“ auf einer Dienstreiseabrechnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb ersetzt „make sure“ in geschäftlichen E-Mails?', 'Ensure', 'Insure', 'Assure', 'Secure', 'A', 'easy', 'Wichtige Unterscheidung: „ensure“ heißt sicherstellen, „insure“ heißt versichern und „assure“ heißt jemandem etwas zusichern.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb ersetzt „make sure“ in geschäftlichen E-Mails?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „hybrid work“ in der Arbeitswelt?', 'Zwei Jobs gleichzeitig', 'Mix aus Büro und Homeoffice', 'Arbeit nur am Wochenende', 'Befristete Projektarbeit', 'B', 'easy', 'Beim hybriden Arbeitsmodell verbringen Mitarbeitende einen Teil der Woche im Büro und den anderen Teil mobil oder zu Hause.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „hybrid work“ in der Arbeitswelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches englische Wort bedeutet „Entwurf“ eines Vertrags oder Dokuments?', 'Proof', 'Brief', 'Draft', 'Print', 'C', 'easy', '„Please review the first draft by Friday“ bittet das Team um Rückmeldung zur ersten Textfassung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches englische Wort bedeutet „Entwurf“ eines Vertrags oder Dokuments?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „CEO“ an der Spitze eines Unternehmens?', 'Central Energy Office', 'Chief Editing Officer', 'Corporate Event Owner', 'Chief Executive Officer', 'D', 'easy', 'Der CEO entspricht im Deutschen meist dem Vorstandsvorsitzenden oder der Geschäftsführung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „CEO“ an der Spitze eines Unternehmens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bedeutet „Steuer“ im Geschäfts- und Finanzwesen?', 'Tax', 'Fee', 'Fine', 'Debt', 'A', 'easy', 'Die Mehrwertsteuer heißt im britischen und europäischen Geschäftsenglisch „VAT“ (Value Added Tax).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bedeutet „Steuer“ im Geschäfts- und Finanzwesen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to clarify“ in einer Besprechung?', 'Unterbrechen', 'Klarstellen', 'Verschweigen', 'Abstimmen', 'B', 'easy', 'Mit „Just to clarify…“ oder „Could you clarify that point?“ lassen sich Missverständnisse höflich und direkt ausräumen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to clarify“ in einer Besprechung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort steht im Englischen für „Vorgabe / Zielwert“ im Vertrieb?', 'Margin', 'Budget', 'Target', 'Sample', 'C', 'easy', '„We exceeded our quarterly sales target by 12%“ meldet stolz, dass das Quartalsziel deutlich übertroffen wurde.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort steht im Englischen für „Vorgabe / Zielwert“ im Vertrieb?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to maintain“ in Bezug auf Kundenbeziehungen?', 'Beenden', 'Kürzen', 'Prüfen', 'Pflegen', 'D', 'easy', '„To maintain strong relationships with our partners“ bedeutet, gute Partnerschaften langfristig aktiv zu pflegen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to maintain“ in Bezug auf Kundenbeziehungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches höfliche Verb ersetzt „send“ beim Versand von Waren?', 'Dispatch', 'Release', 'Upload', 'Drop off', 'A', 'easy', '„Your order has been dispatched“ ist die professionelle Versandbestätigung im E-Commerce und Großhandel.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches höfliche Verb ersetzt „send“ beim Versand von Waren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „colleague“ im Arbeitsalltag?', 'Vorgesetzter', 'Arbeitskollege', 'Geschäftskunde', 'Bewerber', 'B', 'easy', 'Im amerikanischen Englisch nutzt man neben „colleague“ im Alltag auch sehr häufig „co-worker“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „colleague“ im Arbeitsalltag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bedeutet „Beratung / Berater“ im Unternehmensumfeld?', 'Accountant', 'Assistant', 'Consultant', 'Applicant', 'C', 'easy', 'Externe „management consultants“ unterstützen Unternehmen bei Strategie, Digitalisierung oder Umstrukturierung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bedeutet „Beratung / Berater“ im Unternehmensumfeld?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „shift work“ in der Einsatzplanung?', 'Heimarbeit', 'Teilzeit', 'Kurzarbeit', 'Schichtarbeit', 'D', 'easy', '„Early shift“, „late shift“ und „night shift“ bezeichnen Früh-, Spät- und Nachtschicht.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „shift work“ in der Einsatzplanung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche höfliche Bitte passt am besten in eine E-Mail an einen wichtigen Kunden?', 'Could you possibly send the file?', 'Send me the file right now!', 'You must give me the file.', 'I want that file immediately.', 'A', 'easy', '„Could you possibly…?“ oder „Would you be so kind as to…?“ macht geschäftliche Bitten verbindlich und zugleich äußerst höflich.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche höfliche Bitte passt am besten in eine E-Mail an einen wichtigen Kunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to upgrade“ bei geschäftlicher Software oder Anlagen?', 'Abschalten', 'Aufrüsten', 'Verkaufen', 'Ausleihen', 'B', 'easy', 'Ein „system upgrade“ verbessert Leistung, Sicherheit oder Funktionsumfang bestehender Technik.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to upgrade“ bei geschäftlicher Software oder Anlagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bezeichnet im Englischen eine „Stellenbewerbung“?', 'Appointment', 'Assessment', 'Application', 'Assignment', 'C', 'easy', 'Ein Bewerber heißt entsprechend „applicant“ oder „candidate“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bezeichnet im Englischen eine „Stellenbewerbung“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Angabe „in stock“ im Einkauf und Handel?', 'Ausverkauft', 'Bestellt', 'Beschädigt', 'Auf Lager', 'D', 'easy', 'Ist ein Artikel vergriffen, informiert man Kunden höflich, dass er „temporarily out of stock“ ist.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Angabe „in stock“ im Einkauf und Handel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Wort bedeutet „Steuerberater / Buchhalter“ auf Englisch?', 'Architect', 'Solicitor', 'Accountant', 'Auditor', 'C', 'easy', 'Ein „accountant“ führt Bücher und Abschlüsse, während ein „auditor“ als Wirtschaftsprüfer die Bilanzen unabhängig prüft.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Wort bedeutet „Steuerberater / Buchhalter“ auf Englisch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die freundliche Schlussformel „Best regards“ in E-Mails?', 'Hochachtungsvoll', 'Herzliche Grüße', 'Bis ganz bald', 'Freundliche Grüße', 'D', 'easy', '„Best regards“ oder „Kind regards“ ist heute der universelle, sichere Standard für fast alle professionellen Geschäftsmails.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die freundliche Schlussformel „Best regards“ in E-Mails?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die betriebswirtschaftliche Kennzahl „ROI“ in Projekten?', 'Return on Investment', 'Rate of Inflation', 'Risk of Insolvency', 'Range of Income', 'A', 'medium', 'Der ROI misst die Rentabilität einer Investition im Verhältnis zum eingesetzten Kapital – eine Schlüsselkennzahl in jedem Business Case.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die betriebswirtschaftliche Kennzahl „ROI“ in Projekten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die diplomatische Wendung „With all due respect, I see it differently“?', 'Ich stimme Ihnen völlig zu', 'Bei allem Respekt, andere Sicht', 'Das Thema ist mir egal', 'Bitte wechseln wir das Thema', 'B', 'medium', 'Diese Wendung leitet höflichen, aber entschiedenen Widerspruch ein – im Englischen klingt sie professionell, sollte aber sparsam dosiert werden.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die diplomatische Wendung „With all due respect, I see it differently“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „NDA“ vor vertraulichen Geschäftsgesprächen?', 'National Data Act', 'New Deal Agreement', 'Non-Disclosure Agreement', 'Net Debt Assessment', 'C', 'medium', 'Eine Geheimhaltungsvereinbarung (NDA) schützt vertrauliche Zahlen, Patente und Strategien bei Verhandlungen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „NDA“ vor vertraulichen Geschäftsgesprächen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Business-Idiom „to touch base“ mit einem Kunden?', 'Den Vertrag kündigen', 'Die Preise erhöhen', 'Ins Büro umziehen', 'Sich kurz abstimmen', 'D', 'medium', '„Let’s touch base next week“ heißt, sich kurz auf den neuesten Stand zu bringen – der Ausdruck stammt ursprünglich aus dem Baseball.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Business-Idiom „to touch base“ mit einem Kunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches formelle Verb ersetzt „fix“ bei einer Abrechnungspanne?', 'Rectify', 'Modify', 'Verify', 'Notify', 'A', 'medium', '„We will rectify the error immediately“ klingt sehr verbindlich, präzise und kundenorientiert.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches formelle Verb ersetzt „fix“ bei einer Abrechnungspanne?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „bottleneck“ in einem Arbeitsprozess?', 'Großer Überschuss', 'Engpass im Ablauf', 'Sicherheitslücke', 'Hoher Gewinn', 'B', 'medium', 'Wie ein enger Flaschenhals bremst ein „bottleneck“ (z. B. fehlende Freigaben oder Lieferteile) den gesamten Projektablauf aus.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „bottleneck“ in einem Arbeitsprozess?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man unter „onboarding“ in der Personalentwicklung?', 'Geordneter Ausstieg', 'Interne Beförderung', 'Gute Einarbeitung', 'Große Firmenfeier', 'C', 'medium', 'Gutes Onboarding integriert neue Mitarbeitende fachlich und sozial – der geordnete Abschied heißt dagegen „offboarding“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man unter „onboarding“ in der Personalentwicklung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to liaise with“ in Stellenausschreibungen?', 'Streng kontrollieren', 'Rechtlich vertreten', 'Finanziell prüfen', 'Eng abstimmen mit', 'D', 'medium', '„To liaise with external partners“ bedeutet, als verlässliche Schnittstelle regelmäßig mit Partnern zu kommunizieren.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to liaise with“ in Stellenausschreibungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht „USP“ in der Marken- und Vertriebsstrategie?', 'Unique Selling Proposition', 'Universal Service Plan', 'Unified Sales Process', 'User Support Portal', 'A', 'medium', 'Der USP ist das klare Alleinstellungsmerkmal, das ein Produkt oder Angebot überzeugend vom Wettbewerb abhebt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht „USP“ in der Marken- und Vertriebsstrategie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to break even“ in der Finanzplanung?', 'Einen Kredit aufnehmen', 'Die Gewinnschwelle erreichen', 'Die Preise halbieren', 'Einen Vertrag auflösen', 'B', 'medium', 'Am „break-even point“ decken die Erlöse exakt alle Kosten – ab dem nächsten verkauften Stück entsteht Gewinn.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to break even“ in der Finanzplanung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Ausdruck „ahead of schedule“ bei einem Projekt?', 'Stark im Verzug', 'Genau nach Plan', 'Schneller als geplant', 'Noch ohne Zeitplan', 'C', 'medium', '„Ahead of schedule“ bedeutet dem Zeitplan voraus – das Gegenteil ist „behind schedule“ (im Verzug).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Ausdruck „ahead of schedule“ bei einem Projekt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „KPI“ im Controlling und Management?', 'Key Project Idea', 'Known Profit Index', 'Key Partner Input', 'Key Performance Indicator', 'D', 'medium', 'KPIs sind messbare Leistungskennzahlen, mit denen Teams objektiv prüfen, wie gut sie ihre strategischen Ziele erreichen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „KPI“ im Controlling und Management?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to streamline“ bei Unternehmensprozessen?', 'Abläufe verschlanken', 'Kosten verdoppeln', 'Teams vergrößern', 'Daten archivieren', 'A', 'medium', '„To streamline workflows“ heißt, unnötige Schleifen zu entfernen und Prozesse effizienter und klarer zu gestalten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to streamline“ bei Unternehmensprozessen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Worin liegt der Unterschied zwischen „stakeholder“ und „shareholder“?', 'Beide Begriffe sind identisch', 'Stakeholder sind alle Beteiligten', 'Shareholder sind nur Mitarbeitende', 'Stakeholder besitzen stets Aktien', 'B', 'medium', 'Shareholder sind Anteilseigner (Aktionäre) – Stakeholder umfassen alle Anspruchsgruppen wie Kunden, Belegschaft, Lieferanten und Öffentlichkeit.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Worin liegt der Unterschied zwischen „stakeholder“ und „shareholder“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Wendung „Let’s circle back to this later“ in einem Meeting?', 'Wir streichen den Punkt ganz', 'Wir stimmen sofort ab', 'Wir kommen später darauf zurück', 'Wir beenden das Meeting jetzt', 'C', 'medium', 'Eine elegante Moderationsformel, um eine Diskussion im Zeitrahmen zu halten, ohne den Einwand abzuwürgen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Wendung „Let’s circle back to this later“ in einem Meeting?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „procurement“ in Unternehmen und Behörden?', 'Buchprüfung', 'Öffentlichkeitsarbeit', 'Qualitätskontrolle', 'Beschaffung / Einkauf', 'D', 'medium', '„Public procurement“ bezeichnet die öffentliche Beschaffung und Vergabe nach klaren rechtlichen Regeln.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „procurement“ in Unternehmen und Behörden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Verb gehört idiomatisch zu einem Vertrag: „to ___ up a contract“?', 'draw', 'paint', 'build', 'push', 'A', 'medium', '„Our legal team will draw up the contract“ bedeutet, dass die Rechtsabteilung den Vertrag schriftlich ausarbeitet.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Verb gehört idiomatisch zu einem Vertrag: „to ___ up a contract“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „bottom line“ im Geschäftsenglisch im übertragenen Sinn?', 'Die erste Überschrift', 'Unterm Strich das Wichtigste', 'Der niedrigste Preis', 'Die Fußnote auf Seite eins', 'B', 'medium', 'Wörtlich steht in der untersten Zeile der Bilanz der Reingewinn – im Gespräch meint „The bottom line is…“ die entscheidende Kernaussage.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „bottom line“ im Geschäftsenglisch im übertragenen Sinn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „SLA“ in IT- und Dienstleistungsverträgen?', 'Standard Legal Act', 'Sales Lead Analysis', 'Service Level Agreement', 'System Login Access', 'C', 'medium', 'Ein SLA legt verbindliche Qualitätsstandards fest, etwa maximale Reaktionszeiten bei technischen Störungen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „SLA“ in IT- und Dienstleistungsverträgen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to sign off on a proposal“?', 'Sich vom PC abmelden', 'Einen Vorschlag ablehnen', 'Den Entwurf löschen', 'Formell freigeben', 'D', 'medium', '„We are waiting for management to sign off on the budget“ heißt, dass noch die finale Freigabe der Leitung fehlt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to sign off on a proposal“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Ausdruck „to reach a consensus“ in Verhandlungen?', 'Einvernehmen erzielen', 'Das Gespräch abbrechen', 'Mehrheitlich überstimmen', 'Vertagung beantragen', 'A', 'medium', 'Ein „consensus“ ist eine gemeinsam getragene Einigung aller Beteiligten, ohne dass eine Seite überstimmt wird.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Ausdruck „to reach a consensus“ in Verhandlungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Abkürzung „RFP“ im internationalen Einkauf?', 'Report for Payment', 'Request for Proposal', 'Review for Partner', 'Rate for Production', 'B', 'medium', 'Mit einem „Request for Proposal“ (Angebotsaufforderung) lädt ein Unternehmen Anbieter ein, ein detailliertes Konzept samt Preis einzureichen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Abkürzung „RFP“ im internationalen Einkauf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „compliance“ in Unternehmen?', 'Kundenzufriedenheit', 'Umsatzsteigerung', 'Regelkonformität', 'Kostensenkung', 'C', 'medium', 'Compliance stellt sicher, dass ein Unternehmen und seine Mitarbeitenden alle Gesetze, Datenschutzregeln und internen Richtlinien einhalten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „compliance“ in Unternehmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was meint man im Projektmanagement mit einem „deliverable“?', 'Eine Paketlieferung', 'Ein Lieferfahrzeug', 'Eine offene Rechnung', 'Ein konkretes Ergebnis', 'D', 'medium', '„Deliverables“ sind die vertraglich vereinbarten, greifbaren Arbeitsergebnisse eines Projekts (z. B. ein Bericht, ein Prototyp oder eine Software).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was meint man im Projektmanagement mit einem „deliverable“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die diplomatische Formulierung „I appreciate your point, however…“?', 'Wertschätzung vor Einwand', 'Sofortige Zustimmung', 'Komplette Ablehnung', 'Bitte um eine Pause', 'A', 'medium', 'Wer zuerst den Punkt des Gegenübers anerkennt („I appreciate your point“), formuliert danach konstruktiven Widerspruch deutlich überzeugender.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die diplomatische Formulierung „I appreciate your point, however…“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht „CSR“ in modernen Unternehmensberichten?', 'Central Sales Responsibility', 'Corporate Social Responsibility', 'Client Service Responsibility', 'Commercial Sector Reporting', 'B', 'medium', 'CSR beschreibt die gesellschaftliche und ökologische Verantwortung von Unternehmen gegenüber Umwelt, Belegschaft und Gemeinwohl.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht „CSR“ in modernen Unternehmensberichten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Phrasal Verb „to follow up on an email“?', 'Die Mail archivieren', 'Den Absender blockieren', 'Höflich nachhaken', 'Die Datei löschen', 'C', 'medium', '„I am writing to follow up on my previous email“ ist die professionelle, freundliche Erinnerung ohne vorwurfsvollen Unterton.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Phrasal Verb „to follow up on an email“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet der Begriff „benchmark“ in der Qualitätsanalyse?', 'Ein Firmenlogo', 'Ein Preisschild', 'Ein Büromöbel', 'Ein Vergleichsmaßstab', 'D', 'medium', 'Beim „benchmarking“ vergleicht ein Unternehmen seine eigenen Kennzahlen mit den Bestwerten der Branche.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet der Begriff „benchmark“ in der Qualitätsanalyse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht „R&D“ als wichtige Abteilung in Technologieunternehmen?', 'Research and Development', 'Revenue and Distribution', 'Risk and Documentation', 'Review and Delivery', 'A', 'medium', 'Die Abteilung „Research and Development“ (Forschung und Entwicklung, F&E) entwickelt neue Produkte, Verfahren und Innovationen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht „R&D“ als wichtige Abteilung in Technologieunternehmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to phase out“ bei älteren Produkten?', 'Sofort zurückrufen', 'Schrittweise auslaufen', 'Neu auf Markt bringen', 'Preise stark senken', 'B', 'medium', '„We will phase out the legacy system by December“ beschreibt den geordneten, schrittweisen Übergang auf ein Nachfolgesystem.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to phase out“ bei älteren Produkten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „tender“ im Einkauf und öffentlichen Sektor?', 'Ein freundlicher Ton', 'Ein Teilzeitvertrag', 'Eine Ausschreibung', 'Eine Mahngebühr', 'C', 'medium', '„To invite tenders“ bedeutet, eine offizielle Ausschreibung zu veröffentlichen, auf die Unternehmen verbindliche Angebote abgeben.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „tender“ im Einkauf und öffentlichen Sektor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to address a concern“ in einem Kundengespräch?', 'Einen Brief frankieren', 'Ein Problem ignorieren', 'Die Schuld abweisen', 'Auf Bedenken eingehen', 'D', 'medium', '„Thank you for bringing this to our attention – let’s address your concern directly“ wirkt souverän und vertrauensbildend.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to address a concern“ in einem Kundengespräch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to roll out“ bei einer neuen Software im ganzen Unternehmen?', 'Flächendeckend einführen', 'Vollständig deinstallieren', 'Extern entwickeln lassen', 'Testweise deaktivieren', 'A', 'medium', 'Der „rollout“ ist die schrittweise oder unternehmensweite Einführung neuer Systeme, Richtlinien oder Produkte.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to roll out“ bei einer neuen Software im ganzen Unternehmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Führungsposition „CFO“ in einer Aktiengesellschaft?', 'Chief Field Officer', 'Chief Financial Officer', 'Central Fund Owner', 'Corporate Finance Office', 'B', 'medium', 'Der CFO verantwortet als Finanzvorstand Budgets, Bilanzen, Liquidität und Finanzstrategie des Unternehmens.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Führungsposition „CFO“ in einer Aktiengesellschaft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to pitch“ vor Investoren oder Kunden?', 'Einen Fehler zugeben', 'Einen Vertrag prüfen', 'Überzeugend präsentieren', 'Ein Treffen vertagen', 'C', 'medium', 'Ein „elevator pitch“ fasst eine Geschäftsidee so prägnant zusammen, dass sie während einer kurzen Aufzugfahrt überzeugt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to pitch“ vor Investoren oder Kunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „milestone“ in einem Projektzeitplan?', 'Eine Dienstreise', 'Eine Verspätung', 'Eine Strafzahlung', 'Ein wichtiger Meilenstein', 'D', 'medium', 'Milestones markieren zentrale Etappenziele im Projekt, an denen Fortschritt und Qualität überprüft werden.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „milestone“ in einem Projektzeitplan?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Wendung „to scale up“ bei einem Geschäftsmodell?', 'Erfolgreich ausweiten', 'Das Gewicht messen', 'Die Preise senken', 'Standorte schließen', 'A', 'medium', '„Scaling up“ heißt, Produktion, Reichweite oder Team gezielt zu vergrößern, ohne dass die Kosten im selben Maß explodieren.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Wendung „to scale up“ bei einem Geschäftsmodell?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to raise an issue“ in einer Teamsitzung?', 'Ein Problem lösen', 'Ein Thema ansprechen', 'Das Budget erhöhen', 'Die Stimme heben', 'B', 'medium', '„I’d like to raise an issue regarding our timeline“ lenkt die Aufmerksamkeit sachlich auf einen kritischen Punkt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to raise an issue“ in einer Teamsitzung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to notify“ in formellen Mitteilungen?', 'Notizen machen', 'Fragen stellen', 'Offiziell melden', 'Rechnung zahlen', 'C', 'medium', '„Please notify us in writing of any changes“ bittet formell um schriftliche Mitteilung bei Änderungen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to notify“ in formellen Mitteilungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die Führungsrolle „COO“ im obersten Management?', 'Chief Office Owner', 'Central Order Officer', 'Corporate Online Office', 'Chief Operating Officer', 'D', 'medium', 'Der COO leitet das operative Tagesgeschäft und sorgt dafür, dass die Unternehmensstrategie im Alltag reibungslos umgesetzt wird.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die Führungsrolle „COO“ im obersten Management?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet eine „win-win situation“ in einer Verhandlung?', 'Vorteil für beide Seiten', 'Doppelter Gewinn für einen', 'Verlust ohne Einigung', 'Abbruch ohne Ergebnis', 'A', 'medium', 'Ziel moderner, kooperativer Verhandlungen ist ein Win-win-Ergebnis, das eine langfristige Partnerschaft trägt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet eine „win-win situation“ in einer Verhandlung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Formulierung bittet diplomatisch um schnellere Bearbeitung einer E-Mail?', 'Hurry up and answer me!', 'At your earliest convenience.', 'Answer this right away!', 'Why haven’t you replied?', 'B', 'medium', '„I would appreciate your response at your earliest convenience“ verbindet Dringlichkeit mit tadelloser Höflichkeit.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Formulierung bittet diplomatisch um schnellere Bearbeitung einer E-Mail?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „outsourcing“ in der Unternehmensstrategie?', 'Verkauf ins Ausland', 'Internes Job-Sharing', 'Auslagern an Externe', 'Schließung von Filialen', 'C', 'medium', 'Beim Outsourcing geben Unternehmen bestimmte Aufgaben wie IT-Support oder Buchhaltung an spezialisierte Dienstleister ab.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „outsourcing“ in der Unternehmensstrategie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Verb „to allocate“ im Zusammenhang mit Budgets?', 'Mittel einsparen', 'Mittel zurückzahlen', 'Mittel streichen', 'Mittel gezielt zuteilen', 'D', 'medium', '„Resource allocation“ ist die kluge Verteilung von Geld, Personal und Zeit auf die wichtigsten Projekte.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Verb „to allocate“ im Zusammenhang mit Budgets?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht „PR“ in der Unternehmenskommunikation?', 'Public Relations', 'Private Revenue', 'Project Review', 'Product Return', 'A', 'medium', 'Public Relations (Öffentlichkeitsarbeit) pflegt das Vertrauen zwischen einem Unternehmen, den Medien und der Öffentlichkeit.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht „PR“ in der Unternehmenskommunikation?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to brief someone“ vor einem wichtigen Kundentermin?', 'Einen Brief schreiben', 'Kurz gezielt einweisen', 'Den Termin absagen', 'Die Rede abkürzen', 'B', 'medium', 'In einem kurzen „briefing“ erhalten alle Beteiligten vorab die wichtigsten Fakten, Ziele und Rollen für das Gespräch.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to brief someone“ vor einem wichtigen Kundentermin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Ausdruck „in charge of“ in einer Stellenbeschreibung?', 'Kostenpflichtig für', 'Angewiesen auf', 'Verantwortlich für', 'Befreit von', 'C', 'medium', '„She is in charge of the European market“ bedeutet, dass sie die Verantwortung für das Europageschäft trägt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Ausdruck „in charge of“ in einer Stellenbeschreibung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche höfliche Wendung leitet das Ende einer Besprechung klar ein?', 'We are done, leave now.', 'That’s enough talking.', 'I’m bored, let’s stop.', 'Let’s wrap up for today.', 'D', 'medium', 'Mit „Let’s wrap up and summarize our next steps“ schließt man ein Meeting strukturiert und verbindlich ab.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche höfliche Wendung leitet das Ende einer Besprechung klar ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Wort „assets“ in einer Unternehmensbilanz?', 'Vermögenswerte', 'Verbindlichkeiten', 'Steuerschulden', 'Personalkosten', 'A', 'medium', '„Assets“ (Aktiva/Vermögenswerte) stehen den „liabilities“ (Verbindlichkeiten/Schulden) in der Bilanz gegenüber.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Wort „assets“ in einer Unternehmensbilanz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to endorse“ in Bezug auf einen Vorschlag oder eine Marke?', 'Heimlich ablehnen', 'Öffentlich unterstützen', 'Rechtlich anfechten', 'Finanziell kürzen', 'B', 'medium', '„The board fully endorses this initiative“ drückt klare, überzeugende Rückendeckung durch den Vorstand aus.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to endorse“ in Bezug auf einen Vorschlag oder eine Marke?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to expedite“ bei einer dringenden Bestellung?', 'Stornieren', 'Verzögern', 'Beschleunigen', 'Umtauschen', 'C', 'medium', '„Could we expedite the delivery?“ fragt höflich und professionell, ob der Versand vorgezogen werden kann.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to expedite“ bei einer dringenden Bestellung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „action items“ am Ende eines Sitzungsprotokolls?', 'Büromaterialien', 'Werbegeschenke', 'Offene Fragen', 'Konkrete Aufgaben', 'D', 'medium', '„Action items“ halten fest, wer bis wann welchen konkreten nächsten Schritt nach dem Meeting erledigt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „action items“ am Ende eines Sitzungsprotokolls?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to comply with“ im Geschäfts- und Vertragsenglisch?', 'Vorschriften einhalten', 'Sich laut beschweren', 'Regeln neu schreiben', 'Verträge verlängern', 'A', 'medium', '„All suppliers must comply with our safety standards“ stellt verbindliche Anforderungen klar und präzise dar.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to comply with“ im Geschäfts- und Vertragsenglisch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to evaluate“ am Ende einer Testphase?', 'Ohne Prüfung kaufen', 'Systematisch bewerten', 'Ergebnisse verwerfen', 'Daten verschlüsseln', 'B', 'medium', '„We will evaluate the pilot project in June“ bedeutet, Ergebnisse und Nutzen strukturiert auszuwerten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to evaluate“ am Ende einer Testphase?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „notice period“ in einem Arbeitsverhältnis?', 'Einarbeitungszeit', 'Urlaubsanspruch', 'Kündigungsfrist', 'Pausenregelung', 'C', 'medium', '„A three-month notice period“ bezeichnet eine dreimonatige Kündigungsfrist für beide Vertragsseiten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „notice period“ in einem Arbeitsverhältnis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Wendung „to keep someone in the loop“?', 'Jemanden hinhalten', 'Jemanden ausschließen', 'Jemanden übergehen', 'Laufend informieren', 'D', 'medium', '„Please keep me in the loop“ bittet darum, über alle wichtigen Entwicklungen auf dem Laufenden gehalten zu werden.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Wendung „to keep someone in the loop“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Wort „prerequisite“ in einer Ausschreibung?', 'Zwingende Voraussetzung', 'Freiwillige Zusatzleistung', 'Nachträgliche Änderung', 'Unverbindliche Empfehlung', 'A', 'medium', '„Fluency in English is a prerequisite for this role“ macht deutlich, dass verhandlungssicheres Englisch zwingend erforderlich ist.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Wort „prerequisite“ in einer Ausschreibung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to reimburse“ bei dienstlichen Auslagen?', 'Selbst tragen', 'Kosten erstatten', 'Steuern abziehen', 'Belege anfordern', 'B', 'medium', '„The company will reimburse all approved travel expenses“ sichert die Erstattung genehmigter Reisekosten zu.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to reimburse“ bei dienstlichen Auslagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches höfliche Verb ersetzt „check“ in einem professionellen Bericht?', 'Peek', 'Glance', 'Verify', 'Guess', 'C', 'medium', '„Please verify the figures before publication“ fordert präzise dazu auf, Zahlen auf ihre Richtigkeit zu überprüfen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches höfliche Verb ersetzt „check“ in einem professionellen Bericht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „to outline“ am Beginn einer Präsentation?', 'Jedes Detail vorlesen', 'Kritik zurückweisen', 'Das Thema wechseln', 'Grob umreißen', 'D', 'medium', '„Allow me to briefly outline our strategy“ gibt dem Publikum eine klare Orientierung über die Struktur des Vortrags.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „to outline“ am Beginn einer Präsentation?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche diplomatische Formulierung („Hedging“) mildert eine kritische Feststellung am besten ab?', 'There appears to be a discrepancy.', 'Your numbers are completely wrong.', 'You made a huge mistake here.', 'This calculation makes no sense.', 'A', 'hard', 'Diplomatisches „Hedging“ („There appears to be a slight discrepancy“) benennt Fehler klar und sachlich, ohne das Gegenüber bloßzustellen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche diplomatische Formulierung („Hedging“) mildert eine kritische Feststellung am besten ab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die juristische Klausel „subject to approval“ in einem Angebot?', 'Bereits endgültig bindend', 'Vorbehaltlich der Genehmigung', 'Ohne jede Gewährleistung', 'Sofort zahlbar bei Erhalt', 'B', 'hard', '„This proposal is subject to board approval“ stellt klar, dass die Zusage erst mit formeller Zustimmung des Vorstands wirksam wird.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die juristische Klausel „subject to approval“ in einem Angebot?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Fachbegriff „due diligence“ vor einer Firmenübernahme?', 'Schnelle Vertragsunterzeichnung', 'Öffentliche Pressemitteilung', 'Sorgfältige Risiko- und Fachprüfung', 'Nachträgliche Preiserhöhung', 'C', 'hard', 'Bei der Due Diligence werden Finanzen, Verträge, Steuern und rechtliche Risiken eines Zielunternehmens vor dem Kauf gründlich durchleuchtet.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Fachbegriff „due diligence“ vor einer Firmenübernahme?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „scope creep“ im Projektmanagement?', 'Ungeplante Budgetkürzung', 'Verlust im Projektteam', 'Vorzeitiger Abschluss', 'Ausweitung des Umfangs', 'D', 'hard', 'Bei „scope creep“ kommen laufend kleine Zusatzwünsche hinzu, ohne dass Zeitplan oder Budget angepasst werden – eine klassische Projektfalle.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „scope creep“ im Projektmanagement?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Vertragsklausel „force majeure“ bei Lieferverzögerungen?', 'Höhere Gewalt', 'Eigenes Verschulden', 'Vertragsstrafe', 'Vorkaufsrecht', 'A', 'hard', '„Force majeure“ (z. B. Naturkatastrophen oder schwere Störungen) entbindet Vertragsparteien vorübergehend von Haftung bei unvorhersehbaren Ereignissen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Vertragsklausel „force majeure“ bei Lieferverzögerungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die juristische Formel „in lieu of“ (z. B. „in lieu of notice“)?', 'Zusätzlich zu', 'Anstelle von', 'Trotz allem', 'Gemäß Absatz', 'B', 'hard', '„Payment in lieu of notice“ bedeutet, dass ein Unternehmen das Gehalt für die Kündigungsfrist auszahlt, statt die Person weiterarbeiten zu lassen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die juristische Formel „in lieu of“ (z. B. „in lieu of notice“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „breach of contract“ im internationalen Wirtschaftsrecht?', 'Vertragsverlängerung', 'Vertragsentwurf', 'Vertragsbruch', 'Vertragsübernahme', 'C', 'hard', 'Ein „material breach of contract“ ist eine schwerwiegende Vertragsverletzung, die oft zu Schadenersatz oder sofortiger Kündigung berechtigt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „breach of contract“ im internationalen Wirtschaftsrecht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „overhead“ (oder „overheads“) in der Kostenrechnung?', 'Reine Materialkosten', 'Einmalige Boni', 'Steuerrückzahlungen', 'Laufende Gemeinkosten', 'D', 'hard', 'Zu den „overhead costs“ gehören laufende Fixkosten wie Büromiete, Strom, Versicherungen und Verwaltung, die keinem Einzelprodukt direkt zugeordnet werden.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „overhead“ (oder „overheads“) in der Kostenrechnung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Adjektiv „feasible“ bei der Bewertung eines Projektvorschlags?', 'Praktisch machbar', 'Extrem kostspielig', 'Rechtlich unzulässig', 'Zeitlich überholt', 'A', 'hard', 'Eine „feasibility study“ (Machbarkeitsstudie) prüft vorab, ob ein Vorhaben technisch, zeitlich und wirtschaftlich umsetzbar ist.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Adjektiv „feasible“ bei der Bewertung eines Projektvorschlags?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die juristische Formel „without prejudice“ in Vergleichsverhandlungen?', 'Ohne jeden Aufschub', 'Unverbindlich im Recht', 'Ohne Gegenzustimmung', 'Ohne Schriftform', 'B', 'hard', 'Angebote „without prejudice“ ermöglichen offene Vergleichsgespräche, ohne dass Zugeständnisse später vor Gericht gegen die eigene Partei verwendet werden dürfen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die juristische Formel „without prejudice“ in Vergleichsverhandlungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der juristische Ausdruck „pursuant to“ in Verträgen und Richtlinien?', 'Im Gegensatz zu', 'Unabhängig von', 'Gemäß / laut', 'Vorbehaltlich', 'C', 'hard', '„Pursuant to Section 4 of the agreement…“ entspricht exakt dem deutschen „Gemäß Paragraph 4 des Vertrags…“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der juristische Ausdruck „pursuant to“ in Verträgen und Richtlinien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „contingency plan“ im professionellen Risikomanagement?', 'Jährlicher Urlaubsplan', 'Langfristiger Finanzplan', 'Persönlicher Karriereplan', 'Strukturierter Notfallplan', 'D', 'hard', 'Ein „contingency plan“ (Plan B) legt genau fest, wie ein Unternehmen bei Lieferausfällen, Cyberangriffen oder Krisen handlungsfähig bleibt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „contingency plan“ im professionellen Risikomanagement?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „indemnity“ in internationalen Geschäftsverträgen?', 'Schadloshaltung / Entschädigung', 'Automatische Verlängerung', 'Sofortige Rücktrittsklausel', 'Geheimhaltungspflicht', 'A', 'hard', 'Eine „indemnity clause“ regelt, dass eine Vertragspartei die andere von bestimmten Haftungsansprüchen oder Schäden Dritter freistellt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „indemnity“ in internationalen Geschäftsverträgen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet im Management der Ausdruck „bandwidth“ im übertragenen Sinn?', 'Die Internetgeschwindigkeit', 'Zeitliche und personelle Kapazität', 'Die Breite einer Präsentation', 'Die Spanne einer Preisliste', 'B', 'hard', '„I don’t have the bandwidth to take on another project this week“ sagt höflich und klar, dass die eigene Arbeitskapazität voll ausgelastet ist.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet im Management der Ausdruck „bandwidth“ im übertragenen Sinn?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Wort „unanimous“ bei einer Vorstands- oder Gremienabstimmung?', 'Ohne Gegenstimme vertagt', 'Mit knapper Mehrheit', 'Vollständig einstimmig', 'Geheim abgehalten', 'C', 'hard', '„The board reached a unanimous decision“ bedeutet, dass ausnahmslos alle Stimmberechtigten zugestimmt haben.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Wort „unanimous“ bei einer Vorstands- oder Gremienabstimmung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „amicable“ bei einer Trennung oder Streitbeilegung?', 'Gerichtlich erzwungen', 'Öffentlich eskaliert', 'Finanziell verlustreich', 'Gütlich und einvernehmlich', 'D', 'hard', '„We aim for an amicable resolution“ signalisiert den Wunsch nach einer fairen, außergerichtlichen Einigung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „amicable“ bei einer Trennung oder Streitbeilegung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was unterscheidet „arbitration“ von klassischer „litigation“ bei Wirtschaftsstreitigkeiten?', 'Privates Schiedsverfahren', 'Öffentliches Strafgericht', 'Interne Abmahnung', 'Staatliche Steuerprüfung', 'A', 'hard', 'Bei der „arbitration“ entscheiden unabhängige Schiedsrichter meist schneller und vertraulicher als bei einer öffentlichen Gerichtsklage („litigation“).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was unterscheidet „arbitration“ von klassischer „litigation“ bei Wirtschaftsstreitigkeiten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „red tape“ im Geschäfts- und Verwaltungsenglisch?', 'Feierliche Eröffnung', 'Übermäßige Bürokratie', 'Dringende Warnung', 'Rote Bilanzzahlen', 'B', 'hard', 'Der Ausdruck stammt aus Großbritannien, wo offizielle Aktenbündel jahrhundertelang mit roten Stoffbändern verschnürt wurden.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „red tape“ im Geschäfts- und Verwaltungsenglisch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „depreciation“ in der Bilanzierung von Maschinen oder Firmenwagen?', 'Wertsteigerung am Markt', 'Steuerliche Befreiung', 'Planmäßige Abschreibung', 'Sofortige Auszahlung', 'C', 'hard', '„Depreciation“ bezeichnet die Abschreibung materieller Anlagegüter (wie Maschinen), während „amortization“ für immaterielle Werte (wie Patente) gilt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „depreciation“ in der Bilanzierung von Maschinen oder Firmenwagen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet der Begriff „C-suite“ in internationalen Konzernen?', 'Das Konferenzzimmer', 'Das Kundenservice-Team', 'Die IT-Abteilung', 'Die oberste Führungsebene', 'D', 'hard', 'Der Name leitet sich von den Titeln ab, die alle mit „Chief“ beginnen: CEO, CFO, COO, CTO, CIO und CMO.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet der Begriff „C-suite“ in internationalen Konzernen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das formelle Verb „to stipulate“ in einem Vertrag?', 'Verbindlich festlegen', 'Unverbindlich vorschlagen', 'Nachträglich streichen', 'Mündlich andeuten', 'A', 'hard', '„The contract stipulates that payment is due within 14 days“ formuliert vertragliche Pflichten glasklar.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das formelle Verb „to stipulate“ in einem Vertrag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „addendum“ am Ende eines bestehenden Vertrags?', 'Die Kündigungserklärung', 'Ein offizieller Nachtrag', 'Das Inhaltsverzeichnis', 'Die Empfangsbestätigung', 'B', 'hard', 'Ein „addendum“ ergänzt oder präzisiert einen bestehenden Vertrag schriftlich, ohne den gesamten Hauptvertrag neu aufsetzen zu müssen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „addendum“ am Ende eines bestehenden Vertrags?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „quorum“ bei einer Hauptversammlung oder Gremiensitzung?', 'Die maximale Redezeit', 'Vorläufiges Protokoll', 'Beschlussfähige Zahl', 'Geheime Stimmabgabe', 'C', 'hard', 'Wird das „quorum“ nicht erreicht, darf das Gremium keine rechtswirksamen Beschlüsse fassen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „quorum“ bei einer Hauptversammlung oder Gremiensitzung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „proxy“ bei einer Aktionärs- oder Gesellschafterversammlung?', 'Eine interne Prüfstelle', 'Eine vorläufige Bilanz', 'Eine stille Teilhaberin', 'Eine Stimmrechtsvollmacht', 'D', 'hard', '„To vote by proxy“ bedeutet, sein Stimmrecht schriftlich durch eine bevollmächtigte Vertretung ausüben zu lassen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „proxy“ bei einer Aktionärs- oder Gesellschafterversammlung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Adjektiv „actionable“ bei Analyseergebnissen oder Feedback?', 'Direkt umsetzbar', 'Juristisch anfechtbar', 'Rein theoretisch', 'Besonders riskant', 'A', 'hard', '„Actionable insights“ sind Erkenntnisse, aus denen sich unmittelbar konkrete Maßnahmen und Entscheidungen ableiten lassen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Adjektiv „actionable“ bei Analyseergebnissen oder Feedback?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Adjektiv „granular“ bei der Auswertung von Geschäftsdaten?', 'Grob geschätzt', 'Sehr detailliert', 'Unvollständig', 'Stark vereinfacht', 'B', 'hard', '„We need a more granular breakdown of Q3 costs“ bittet um eine feingliedrige Aufschlüsselung der einzelnen Kostenpositionen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Adjektiv „granular“ bei der Auswertung von Geschäftsdaten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „non-compete clause“ in einem Arbeits- oder Beratervertrag?', 'Geheimhaltungspflicht', 'Probezeitregelung', 'Wettbewerbsverbot', 'Bonusvereinbarung', 'C', 'hard', 'Ein Wettbewerbsverbot soll verhindern, dass Schlüsselkräfte direkt nach dem Ausscheiden mit internem Wissen zur Konkurrenz wechseln.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „non-compete clause“ in einem Arbeits- oder Beratervertrag?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „escrow“ bei großen Immobilien- oder Unternehmenstransaktionen?', 'Sofortige Barzahlung', 'Zinsfreies Darlehen', 'Staatliche Bürgschaft', 'Sicheres Treuhandkonto', 'D', 'hard', 'Bei einem „escrow account“ verwahrt ein neutraler Dritter das Geld, bis alle vertraglichen Bedingungen nachweislich erfüllt sind.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „escrow“ bei großen Immobilien- oder Unternehmenstransaktionen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „risk mitigation“ in der Projekt- und Unternehmenssteuerung?', 'Gezielte Risikominderung', 'Komplette Risikoübernahme', 'Ignorieren von Risiken', 'Verkauf von Versicherungen', 'A', 'hard', '„Risk mitigation“ umfasst konkrete vorbeugende Schritte, um die Wahrscheinlichkeit oder den Schaden möglicher Risiken zu begrenzen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „risk mitigation“ in der Projekt- und Unternehmenssteuerung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet das Adjektiv „stringent“ in Bezug auf Datenschutz- oder Qualitätsstandards?', 'Freiwillig und locker', 'Streng und verbindlich', 'Veraltet und unklar', 'Günstig und einfach', 'B', 'hard', '„We adhere to stringent data protection regulations“ betont die strikte Einhaltung strenger Datenschutzvorgaben.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet das Adjektiv „stringent“ in Bezug auf Datenschutz- oder Qualitätsstandards?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „viable“ bei der Prüfung eines neuen Geschäftsmodells?', 'Kurzfristig viral', 'Rechtlich geschützt', 'Langfristig tragfähig', 'Steuerlich begünstigt', 'C', 'hard', 'Ein „commercially viable model“ ist wirtschaftlich nachhaltig und hat realistische Aussichten auf dauerhaften Erfolg.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „viable“ bei der Prüfung eines neuen Geschäftsmodells?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet der Begriff „glass ceiling“ in der Arbeits- und Gleichstellungsdebatte?', 'Moderne Büroarchitektur', 'Maximale Gehaltsobergrenze', 'Transparente Unternehmenskultur', 'Unsichtbare Karrierebarriere', 'D', 'hard', 'Die „gläserne Decke“ beschreibt unsichtbare strukturelle Hürden, die Frauen oder Minderheiten den Aufstieg in oberste Führungspositionen erschweren.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet der Begriff „glass ceiling“ in der Arbeits- und Gleichstellungsdebatte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „fiduciary duty“ für Vorstände, Treuhänder oder Vermögensverwalter?', 'Gesetzliche Treuepflicht', 'Persönliche Bürgschaft', 'Jährliche Steuerpflicht', 'Öffentliche Berichtspflicht', 'A', 'hard', 'Die „fiduciary duty“ verpflichtet Entscheidungsträger rechtlich dazu, stets im besten Interesse der Eigentümer oder Mandanten zu handeln.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „fiduciary duty“ für Vorstände, Treuhänder oder Vermögensverwalter?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „golden handshake“ im obersten Management?', 'Begrüßungsbonus vorab', 'Abfindung beim Abschied', 'Handschlag ohne Schrift', 'Prämie nach 25 Jahren', 'B', 'hard', 'Ein „golden handshake“ ist eine hohe vertragliche Abfindung beim Ausscheiden einer Führungskraft – das Gegenstück beim Einstieg ist der „golden hello“.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „golden handshake“ im obersten Management?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „conflict of interest“ in Compliance-Richtlinien?', 'Streit zwischen zwei Teams', 'Unterschiedliche Zinssätze', 'Persönlicher Interessenkonflikt', 'Konkurrenz um einen Kunden', 'C', 'hard', 'Ein „conflict of interest“ entsteht, wenn private oder finanzielle Eigeninteressen eine objektive berufliche Entscheidung beeinflussen könnten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „conflict of interest“ in Compliance-Richtlinien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die juristische Konjunktion „notwithstanding“ in englischen Verträgen?', 'Nur unter der Bedingung', 'Ausschließlich gültig für', 'In direkter Folge von', 'Ungeachtet / trotz', 'D', 'hard', '„Notwithstanding the foregoing…“ („Ungeachtet des Vorstehenden…“) hebt eine vorher genannte allgemeine Regel für einen bestimmten Ausnahmefall auf.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die juristische Konjunktion „notwithstanding“ in englischen Verträgen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „accountability“ in moderner Unternehmensführung?', 'Klare Rechenschaftspflicht', 'Exakte doppelte Buchung', 'Hohe Kreditwürdigkeit', 'Zahlungsfähigkeit heute', 'A', 'hard', 'Während „responsibility“ die reine Zuständigkeit meint, bedeutet „accountability“, für das Ergebnis wirklich geradezustehen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „accountability“ in moderner Unternehmensführung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was unterscheidet „gross margin“ von „net margin“ in einer Finanzanalyse?', 'Beide Werte sind identisch', 'Netto zieht alle Gesamtkosten ab', 'Brutto gilt nur für Exportware', 'Netto zählt vor Steuern und Miete', 'B', 'hard', 'Die „gross margin“ (Bruttomarge) zieht nur direkte Herstellungskosten ab – die „net margin“ (Nettomarge) berücksichtigt alle Betriebs-, Zins- und Steuerkosten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was unterscheidet „gross margin“ von „net margin“ in einer Finanzanalyse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „hostile takeover“ an der Börse?', 'Freundliche Fusion zweier Banken', 'Staatliche Rettung einer Firma', 'Feindliche Übernahme gegen Vorstand', 'Rückkauf eigener Mitarbeiteraktien', 'C', 'hard', 'Bei einem „hostile takeover“ wendet sich der Käufer direkt an die Aktionäre, obwohl das Management des Zielunternehmens den Verkauf ablehnt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „hostile takeover“ an der Börse?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „joint venture“ zweier unabhängiger Unternehmen?', 'Ein kurzfristiger Liefervertrag', 'Eine komplette Verschmelzung', 'Eine stille Finanzbeteiligung', 'Ein gemeinsames Projektunternehmen', 'D', 'hard', 'Bei einem Joint Venture bündeln zwei Firmen Kapital, Know-how und Risiko für ein bestimmtes Vorhaben, bleiben aber ansonsten eigenständig.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „joint venture“ zweier unabhängiger Unternehmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „liquidity“ bei der Bewertung der Finanzlage eines Unternehmens?', 'Kurzfristige Zahlungsfähigkeit', 'Langfristige Markenbekanntheit', 'Hohe Produktionsgeschwindigkeit', 'Anzahl der internationalen Büros', 'A', 'hard', 'Selbst ein profitables Unternehmen gerät in Gefahr, wenn seine Liquidität nicht ausreicht, um fällige Löhne und Rechnungen pünktlich zu bezahlen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „liquidity“ bei der Bewertung der Finanzlage eines Unternehmens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „solvency“ im Unterschied zur kurzfristigen Liquidität?', 'Tägliches Kassenbuch', 'Langfristige Schuldendeckung', 'Schnelle Problemlösung', 'Hohe Kundenzufriedenheit', 'B', 'hard', '„Solvency“ beschreibt die langfristige finanzielle Stabilität eines Unternehmens, all seine Verpflichtungen dauerhaft aus dem Vermögen zu decken.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „solvency“ im Unterschied zur kurzfristigen Liquidität?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „leverage“ in Verhandlungen und im Finanzwesen?', 'Ausgeglichenes Kräfteverhältnis', 'Freiwilliger Preisverzicht', 'Hebelwirkung / Druckmittel', 'Verbindliche Lieferzusage', 'C', 'hard', '„To have strong leverage“ bedeutet in Verhandlungen, eine starke Ausgangsposition zu haben – im Finanzwesen steht es für die Fremdkapital-Hebelwirkung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „leverage“ in Verhandlungen und im Finanzwesen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet der Begriff „fiscal year“ in Geschäftsberichten?', 'Das reine Kalenderjahr', 'Ein steuerfreies Gründerjahr', 'Das letzte Quartal im Jahr', 'Das offizielle Geschäftsjahr', 'D', 'hard', 'Das „fiscal year“ (FY) umfasst zwölf Monate für Bilanz und Steuern, muss aber nicht zwingend am 1. Januar beginnen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet der Begriff „fiscal year“ in Geschäftsberichten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „corporate governance“ in großen Organisationen?', 'Gute Unternehmensführung', 'Staatliche Übernahme', 'Globale Werbekampagne', 'Reine IT-Verwaltung', 'A', 'hard', 'Corporate Governance regelt das Zusammenspiel von Vorstand, Aufsichtsrat und Anteilseignern für Transparenz, Kontrolle und nachhaltiges Handeln.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „corporate governance“ in großen Organisationen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „escalation path“ im Kundenservice oder Projektmanagement?', 'Streitgespräch im Konferenzraum', 'Definierter Weg zur nächsten Instanz', 'Schneller Aufstieg im Unternehmen', 'Fluchtweg bei einem Feueralarm', 'B', 'hard', 'Ein klarer „escalation path“ regelt sachlich, wer informiert wird, wenn ein Problem auf der ersten Ebene nicht rechtzeitig gelöst werden kann.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „escalation path“ im Kundenservice oder Projektmanagement?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „value proposition“ in einem überzeugenden Vertriebs-Pitch?', 'Der reine Stückpreis im Katalog', 'Die interne Kostenkalkulation', 'Das klare Nutzenversprechen', 'Die gesetzliche Gewährleistung', 'C', 'hard', 'Die „value proposition“ beantwortet aus Kundensicht präzise, welches konkrete Problem ein Angebot besser löst als alle Alternativen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „value proposition“ in einem überzeugenden Vertriebs-Pitch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „core competency“ in der Unternehmensstrategie?', 'Das kleinste Team im Betrieb', 'Die verpflichtende Grundschulung', 'Das günstigste Basisprodukt', 'Die zentrale Kernkompetenz', 'D', 'hard', 'Kernkompetenzen sind schwer kopierbare Stärken, die einem Unternehmen einen dauerhaften Wettbewerbsvorteil sichern.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „core competency“ in der Unternehmensstrategie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche diplomatische Wendung eignet sich, um eine unrealistische Forderung abzumildern?', 'We may need to revisit the scope.', 'That demand is totally absurd.', 'We will never agree to that.', 'You clearly don’t understand costs.', 'A', 'hard', '„We may need to revisit the timeline or scope“ hält das Gespräch konstruktiv und lösungsorientiert, statt Fronten zu verhärten.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche diplomatische Wendung eignet sich, um eine unrealistische Forderung abzumildern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „synergy“ bei der Begründung von Firmenzusammenschlüssen?', 'Doppelte Verwaltungskosten', 'Gemeinsamer Mehrwert über Summe', 'Vollständige Trennung der Marken', 'Verzicht auf neue Investitionen', 'B', 'hard', 'Synergie folgt dem Prinzip „1 + 1 = 3“: Zwei Bereiche erzielen zusammen mehr Wirkung oder Effizienz als getrennt.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „synergy“ bei der Begründung von Firmenzusammenschlüssen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „whistleblower“ im modernen Unternehmens- und Arbeitsrecht?', 'Ein strenger Sicherheitsdienst', 'Ein externer Wirtschaftsprüfer', 'Hinweisgeber bei Missständen', 'Ein Pressesprecher in Krisen', 'C', 'hard', 'Whistleblower decken gravierende Rechtsverstöße oder Betrug auf und stehen durch moderne Hinweisgeberschutzgesetze unter besonderem Schutz.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „whistleblower“ im modernen Unternehmens- und Arbeitsrecht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „liability“ sowohl im Vertragsrecht als auch in der Bilanz?', 'Zuverlässigkeit und Treue', 'Freiwillige Zusatzleistung', 'Gewinnbeteiligung der Firma', 'Haftung bzw. Verbindlichkeit', 'D', 'hard', '„Limited liability“ (beschränkte Haftung) steckt auch in britischen „Ltd.“- und amerikanischen „LLC“-Unternehmensformen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „liability“ sowohl im Vertragsrecht als auch in der Bilanz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „disruptive innovation“ in der Wirtschaftstheorie?', 'Neuerung, die alte Märkte umwälzt', 'Technische Störung in der Fabrik', 'Kleine optische Produktpflege', 'Vorübergehender Lieferengpass', 'A', 'hard', 'Geprägt von Clayton Christensen beschreibt „disruptive innovation“ neue Technologien oder Geschäftsmodelle, die etablierte Branchen komplett verändern (wie Streaming statt Videotheken).'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „disruptive innovation“ in der Wirtschaftstheorie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „quarterly earnings“ an den internationalen Finanzmärkten?', 'Jährliche Mitarbeiterboni', 'Quartalsgewinn eines Konzerns', 'Monatliche Zinszahlungen', 'Staatliche Fördermittel', 'B', 'hard', 'Börsennotierte Unternehmen veröffentlichen viermal im Jahr ihre „quarterly earnings“, auf die Anleger und Analysten unmittelbar reagieren.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „quarterly earnings“ an den internationalen Finanzmärkten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die diplomatische Formulierung „I’m not entirely convinced that…“?', 'Ich bin völlig begeistert davon', 'Ich habe das Thema vergessen', 'Ich habe deutliche Zweifel an', 'Ich übernehme die volle Leitung', 'C', 'hard', 'Im britischen Business English ist „I’m not entirely convinced“ eine höfliche Untertreibung für sehr deutliche Skepsis.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die diplomatische Formulierung „I’m not entirely convinced that…“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „transparency“ als Leitprinzip guter Unternehmenskommunikation?', 'Strenge Geheimhaltung intern', 'Verzicht auf schriftliche Protokolle', 'Vermeidung kritischer Fragen', 'Offenheit und Nachvollziehbarkeit', 'D', 'hard', 'Klare, offene Kommunikation von Entscheidungen, Preisen und Risiken schafft nachhaltiges Vertrauen bei Mitarbeitenden und Geschäftspartnern.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „transparency“ als Leitprinzip guter Unternehmenskommunikation?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „in accordance with“ in offiziellen Richtlinien und Verträgen?', 'In Übereinstimmung mit', 'Im Widerspruch zu', 'Mit Ausnahme von', 'Unabhängig von', 'A', 'hard', '„All personal data is processed in accordance with GDPR“ ist die klassische, rechtssichere Datenschutzformulierung.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „in accordance with“ in offiziellen Richtlinien und Verträgen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „memorandum of understanding“ (kurz MoU) zwischen zwei Organisationen?', 'Rechtskräftiger Kaufvertrag', 'Gemeinsame Absichtserklärung', 'Interne Gesprächsnotiz', 'Verbindliche Rechnung', 'B', 'hard', 'Ein MoU dokumentiert gemeinsame Ziele und den Willen zur Zusammenarbeit, bevor detaillierte rechtsverbindliche Verträge geschlossen werden.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „memorandum of understanding“ (kurz MoU) zwischen zwei Organisationen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet „cost-effective“ bei der Begründung einer Investition?', 'Einfach am billigsten', 'Ohne alle Folgekosten', 'Gutes Preis-Nutzen-Maß', 'Steuerlich absetzbar', 'C', 'hard', '„Cost-effective“ klingt deutlich professioneller als „cheap“ und betont das optimale Verhältnis zwischen Aufwand und Nutzen.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet „cost-effective“ bei der Begründung einer Investition?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche höfliche Formulierung schlägt diplomatisch einen klaren nächsten Schritt vor?', 'Do this now or we stop.', 'You must change this plan.', 'Nobody likes your idea.', 'It may be wise to review.', 'D', 'hard', '„It might be advisable to…“ gibt eine klare, professionelle Empfehlung ab, die Entscheidungsträger leicht annehmen können.'
FROM public.topics t WHERE t.name = 'Business English'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche höfliche Formulierung schlägt diplomatisch einen klaren nächsten Schritt vor?'
);
COMMIT;
