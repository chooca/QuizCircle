-- =============================================================================
-- MIGRATION: 20 neue Fragen zum deutschen Staatsrecht in der Kategorie „Recht“
-- =============================================================================
-- Idempotent: Bestehende Fragen bleiben erhalten; Duplikate werden übersprungen.
-- Ergebnis Kategorie „Recht“: 19 + 20 = 39 Fragen (Gesamt: 288 Fragen).
-- =============================================================================

INSERT INTO public.topics (name, is_active)
VALUES ('Recht', TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE;

WITH t AS (
  SELECT id FROM public.topics WHERE name = 'Recht'
),
new_questions (question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation) AS (
  VALUES
    ('Aus welchem Grundsatz in Artikel 20 Absatz 1 GG folgt, dass die Bundesrepublik ein sozialer Rechtsstaat mit Bundesländern ist?', 'Alle Staatsgewalt geht vom Bundesrat aus', 'Bundesstaat, Demokratie und Sozialstaat', 'Einheitsstaat ohne Länderparlamente', 'Präsidialrepublik nach US-Vorbild', 'B', 'easy', 'Art. 20 Abs. 1 GG bestimmt: „Die Bundesrepublik Deutschland ist ein demokratischer und sozialer Bundesstaat.“'),
    ('Nach welchem Artikel des Grundgesetzes gilt das Gebot „Alle Staatsgewalt geht vom Volke aus“?', 'Artikel 12 Absatz 1 GG', 'Artikel 20 Absatz 2 GG', 'Artikel 38 Absatz 2 GG', 'Artikel 54 Absatz 1 GG', 'B', 'medium', 'Art. 20 Abs. 2 GG verankert die Volkssouveränität sowie ihre Ausübung durch Wahlen, Abstimmungen und Staatsorgane.'),
    ('Welche fünf Wahlrechtsgrundsätze gelten nach Artikel 38 Absatz 1 GG für die Wahl zum Deutschen Bundestag?', 'Allgemein, unmittelbar, frei, gleich und geheim', 'Pflichtgemäß, öffentlich, direkt, gleich und frei', 'Allgemein, mittelbar, frei, proportional und geheim', 'Unmittelbar, öffentlich, gleich, geheim und regional', 'A', 'easy', 'Die fünf Wahlrechtsgrundsätze in Art. 38 Abs. 1 GG sichern demokratische und unverfälschte Parlamentswahlen.'),
    ('Welche Mehrheit im Bundestag und Bundesrat ist nach Artikel 79 Absatz 2 GG für eine Änderung des Grundgesetzes erforderlich?', 'Einfache Mehrheit der abgegebenen Stimmen', 'Absolute Mehrheit (Kanzlermehrheit)', 'Zwei Drittel der Mitglieder des Bundestages und zwei Drittel der Stimmen des Bundesrates', 'Drei Viertel der Mitglieder des Bundestages allein', 'C', 'medium', 'Verfassungsänderungen unterliegen besonders hohen Hürden, um die Stabilität der Verfassung zu schützen.'),
    ('Was bedeutet der Grundsatz „Bundesrecht bricht Landesrecht“ in Artikel 31 GG?', 'Landesgesetze dürfen nur vom Bundespräsidenten erlassen werden', 'Bei wirksamen, widersprüchlichen Regelungen geht Bundesrecht dem Landesrecht vor', 'Bundesländer haben keine eigenen Gesetze', 'Der Bundesrat darf Landesverfassungen aufheben', 'B', 'medium', 'Art. 31 GG löst Normkollisionen zwischen wirksamem Bundesrecht und Landesrecht zugunsten des Bundes.'),
    ('Welches Verfassungsorgan hat nach Artikel 76 Absatz 1 GG das Initiativrecht für Bundesgesetze?', 'Bundesregierung, aus der Mitte des Bundestages oder Bundesrat', 'Nur der Bundespräsident', 'Nur das Bundesverfassungsgericht', 'Jeder Bürgermeister einer kreisfreien Stadt', 'A', 'medium', 'Gesetzesvorlagen werden beim Bundestag durch die Bundesregierung, durch Abgeordnetengruppen (Mitte des Bundestages) oder durch den Bundesrat eingebracht.'),
    ('Wie viele Stimmen hat jedes Bundesland mindestens im Bundesrat nach Artikel 51 Absatz 2 GG?', '2 Stimmen', '3 Stimmen', '4 Stimmen', '5 Stimmen', 'B', 'medium', 'Jedes Land hat mindestens 3 Stimmen; je nach Einwohnerzahl steigt die Zahl auf 4, 5 oder höchstens 6 Stimmen.'),
    ('Was regelt der Grundsatz „Die Stimmen eines Landes können nur einheitlich abgegeben werden“ (Artikel 51 Absatz 3 GG)?', 'Im Bundestag müssen alle Abgeordneten eines Landes gleich abstimmen', 'Im Bundesrat müssen die Mitglieder eines Landes ihre Stimmen geschlossen abgeben', 'Bei der Landtagswahl gibt es nur eine Liste', 'Der Bundespräsident darf nur einstimmig gewählt werden', 'B', 'hard', 'Wegen der einheitlichen Stimmabgabe im Bundesrat enthalten sich Landesregierungen aus Koalitionen meist bei Uneinigkeit.'),
    ('Wie viele Jahre dauert die reguläre Wahlperiode des Deutschen Bundestages nach Artikel 39 Absatz 1 GG?', '3 Jahre', '4 Jahre', '5 Jahre', '6 Jahre', 'B', 'easy', 'Die Neuwahl findet frühestens 46 und spätestens 48 Monate nach Beginn der Wahlperiode statt.'),
    ('Was versteht man im Staatsrecht unter dem „Freien Mandat“ der Bundestagsabgeordneten (Artikel 38 Absatz 1 Satz 2 GG)?', 'Abgeordnete zahlen keine Einkommensteuer', 'Sie sind an Aufträge und Weisungen nicht gebunden und nur ihrem Gewissen unterworfen', 'Sie dürfen jede Sitzung unentschuldigt versäumen', 'Sie dürfen gleichzeitig Bundeskanzler und Bundespräsident sein', 'B', 'easy', 'Das freie Mandat schützt Abgeordnete rechtlich vor Fraktionszwang und Weisungen von Parteien oder Wählern.'),
    ('Was beschreibt die „Indemnität“ eines Abgeordneten nach Artikel 46 Absatz 1 GG?', 'Schutz vor gerichtlicher Verfolgung wegen Abstimmungen oder Äußerungen im Bundestag (außer verleumderische Beleidigungen)', 'Vollständige Befreiung von jeder Strafverfolgung im Privatleben', 'Das Recht, Gesetze allein zu erlassen', 'Lebenslanger Anspruch auf einen Ministersitz', 'A', 'hard', 'Im Unterschied zur Immunität (Art. 46 Abs. 2 GG) gilt die Indemnität dauerhaft für parlamentarische Äußerungen und Abstimmungen.'),
    ('Welche Funktion hat die „Gegenzeichnung“ durch den Bundeskanzler oder einen zuständigen Bundesminister nach Artikel 58 GG?', 'Sie ersetzt die Verkündung im Bundesgesetzblatt', 'Anordnungen und Verfügungen des Bundespräsidenten bedürfen ihr zu ihrer Gültigkeit', 'Sie erlaubt dem Bundesrat ein sofortiges Veto', 'Sie hebt Urteile des Bundesverfassungsgerichts auf', 'B', 'hard', 'Durch die Gegenzeichnung übernimmt die Bundesregierung die politische Verantwortung vor dem Parlament.'),
    ('Welche Aufgabe hat der Bundespräsident nach Artikel 82 Absatz 1 GG beim Abschluss eines Gesetzgebungsverfahrens?', 'Er verfasst die Begründung des Gesetzes selbst', 'Er fertigt verfassungsmäßig zustande gekommene Gesetze aus und lässt sie im Bundesgesetzblatt verkünden', 'Er entscheidet allein über die Höhe der Steuern', 'Er wählt die Ausschussvorsitzenden des Bundestages', 'B', 'medium', 'Bei der Ausfertigung prüft der Bundespräsident jedenfalls formell – nach herrschender Meinung auch evident materiell – die Verfassungsmäßigkeit.'),
    ('Wann kann eine Verfassungsbeschwerde nach Artikel 93 Absatz 1 Nr. 4a GG von jedermann zum Bundesverfassungsgericht erhoben werden?', 'Gegen jede unliebsame Zeitungsmeldung', 'Wenn die Verletzung eigener Grundrechte oder grundrechtsgleicher Rechte durch öffentliche Gewalt behauptet wird', 'Nur wenn mindestens 10.000 Bürger unterschreiben', 'Nur durch Mitglieder des Bundestages', 'B', 'medium', 'Voraussetzung ist regelmäßig die Erschöpfung des Rechtswegs sowie die Einhaltung der Fristen nach dem BVerfGG.'),
    ('Welcher Grundsatz verpflichtet die Verwaltung nach Artikel 20 Absatz 3 GG (Bindung an Gesetz und Recht)?', 'Vorrang und Vorbehalt des Gesetzes (Rechtsstaatsprinzip)', 'Freie Wahl der Rechtsform ohne Bindung', 'Absolute Weisungsfreiheit gegenüber Gerichten', 'Geheimhaltung aller Verwaltungsverfahren', 'A', 'hard', 'Die vollziehende Gewalt darf nicht gegen Gesetze verstoßen (Vorrang) und bedarf für wesentliche Eingriffe einer gesetzlichen Grundlage (Vorbehalt).'),
    ('Welches Verfassungsorgan entscheidet bei der „Abstrakten Normenkontrolle“ (Artikel 93 Absatz 1 Nr. 2 GG) über die Vereinbarkeit von Recht mit dem Grundgesetz?', 'Der Bundesgerichtshof in Karlsruhe', 'Das Bundesverfassungsgericht', 'Das Bundesverwaltungsgericht in Leipzig', 'Der Europäische Gerichtshof für Menschenrechte', 'B', 'easy', 'Antragsberechtigt sind unter anderem die Bundesregierung, eine Landesregierung oder ein Viertel der Mitglieder des Bundestages.'),
    ('Welche Art von Bundesgesetzen erfordert im Gesetzgebungsverfahren zwingend die Zustimmung des Bundesrates?', 'Jedes einzelne Bundesgesetz', 'Nur Gesetze zur Verteidigung', 'Zustimmungsgesetze, wenn das Grundgesetz dies ausdrücklich anordnet (z. B. bestimmte Länderinteressen)', 'Ausschließlich Haushaltsgesetze', 'C', 'medium', 'Alle anderen Gesetze sind Einspruchsgesetze, bei denen der Bundestag einen Einspruch des Bundesrates überstimmen kann.'),
    ('Wie nennt man den Parlamentsvorbehalt, nach dem der Gesetzgeber alle grundrechtsrelevanten Entscheidungen selbst treffen muss?', 'Wesentlichkeitstheorie', 'Abstraktionsprinzip', 'Trennungsprinzip', 'Vertrauensschutztheorie', 'A', 'hard', 'Die vom Bundesverfassungsgericht entwickelte Wesentlichkeitstheorie verbietet es dem Parlament, grundlegende Entscheidungen allein der Exekutive zu überlassen.'),
    ('Was gewährleistet Artikel 28 Absatz 2 GG den Gemeinden in Deutschland?', 'Eigene Außenpolitik und Diplomatenstatus', 'Die kommunale Selbstverwaltung aller Angelegenheiten der örtlichen Gemeinschaft im Rahmen der Gesetze', 'Befreiung von der Einkommenssteuerverteilung', 'Einen eigenen Sitz im Bundesrat', 'B', 'medium', 'Die kommunale Selbstverwaltung sichert Städten und Gemeinden eigenverantwortliche Entscheidungen vor Ort.'),
    ('Welcher Artikel des Grundgesetzes regelt das Verbot verfassungswidriger Parteien („Parteienprivileg“)?', 'Artikel 21 GG', 'Artikel 14 GG', 'Artikel 33 GG', 'Artikel 80 GG', 'A', 'hard', 'Nach Art. 21 Abs. 4 GG kann über die Verfassungswidrigkeit einer Partei ausschließlich das Bundesverfassungsgericht entscheiden.')
)
INSERT INTO public.questions (
  topic_id, question_text, option_a, option_b, option_c, option_d,
  correct_option, difficulty, explanation
)
SELECT
  t.id,
  nq.question_text,
  nq.option_a,
  nq.option_b,
  nq.option_c,
  nq.option_d,
  nq.correct_option,
  nq.difficulty,
  nq.explanation
FROM new_questions nq
CROSS JOIN t
WHERE NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.question_text = nq.question_text
);

NOTIFY pgrst, 'reload schema';
