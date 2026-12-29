-- Neues Spezialthema: Booktok (200 Fragen)

BEGIN;
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Booktok', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die beliebte BookTok-Abkürzung „TBR“?', 'To Be Read', 'The Best Read', 'Top Book Review', 'Time Before Reading', 'A', 'easy', '„TBR“ steht für „To Be Read“ und bezeichnet den oft riesigen Stapel ungelesener Bücher, die man noch lesen möchte.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die beliebte BookTok-Abkürzung „TBR“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Genres verschmelzen im mega-erfolgreichen BookTok-Trend „Romantasy“?', 'Krimi und Fantasy', 'Romance und Fantasy', 'Horror und Fantasy', 'Historie und Fantasy', 'B', 'easy', 'In Romantasy-Büchern stehen fantastische Welten und eine zentrale Liebesgeschichte gleichberechtigt im Mittelpunkt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Genres verschmelzen im mega-erfolgreichen BookTok-Trend „Romantasy“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit einem „Farbschnitt“ bei einem Buch gemeint?', 'Ein buntes Lesezeichen', 'Ein edler Schutzumschlag', 'Ein farbiger Buchschnitt', 'Ein bemaltes Vorwort', 'C', 'easy', 'Ein Farbschnitt (englisch Sprayed Edges) verziert die offenen Seitenkanten eines Buches mit Farben oder Motiven und macht Erstauflagen begehrt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit einem „Farbschnitt“ bei einem Buch gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet die Abkürzung „DNF“, wenn Leser über ein Buch sprechen?', 'Do Not Forget', 'Daily New Fiction', 'Dark New Fantasy', 'Did Not Finish', 'D', 'easy', 'Wenn ein Buch einfach nicht fesselt, brechen Leser es ab und markieren es als „DNF“ – nicht zu Ende gelesen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet die Abkürzung „DNF“, wenn Leser über ein Buch sprechen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man auf BookTok unter einer „Leseflaute“ oder einem „Reading Slump“?', 'Eine Phase ohne Lust zum Lesen', 'Ein Buch mit zu wenigen Seiten', 'Einen Ausverkauf im Buchladen', 'Ein Kapitel ohne viel Handlung', 'A', 'easy', 'Nach einem besonders tollen Buch oder bei Alltagsstress fällt es oft schwer, wieder in neue Geschichten einzutauchen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man auf BookTok unter einer „Leseflaute“ oder einem „Reading Slump“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den wehmütigen Zustand direkt nach dem Ende eines großartigen Buches?', 'Book Escape', 'Book Hangover', 'Book Surprise', 'Book Overload', 'B', 'easy', 'Bei einem Book Hangover ist man gedanklich noch so tief in der gelesenen Welt, dass man kein neues Buch anfangen kann.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den wehmütigen Zustand direkt nach dem Ende eines großartigen Buches?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man auf BookTok als „Book Haul“?', 'Das Aussortieren alter Bücher', 'Das Verschenken eines Romans', 'Das Zeigen neu gekaufter Bücher', 'Das Vorlesen eines Kapitels', 'C', 'easy', 'In Book-Haul-Videos präsentieren Leser stolz ihre neueste Ausbeute aus der Buchhandlung oder von der Buchmesse.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man auf BookTok als „Book Haul“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die beliebte Buchkategorie „YA“ in Buchhandlungen und auf TikTok?', 'Yearly Award', 'Young Author', 'Youth Action', 'Young Adult', 'D', 'easy', 'Young Adult bezeichnet Jugendbücher mit meist jugendlichen Hauptfiguren, die aber von allen Altersgruppen gern gelesen werden.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die beliebte Buchkategorie „YA“ in Buchhandlungen und auf TikTok?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt der beliebte Trope „Enemies to Lovers“ in Geschichten?', 'Aus Rivalen wird ein Liebespaar', 'Aus Freunden werden erbitterte Feinde', 'Zwei Helden kämpfen gegen Drachen', 'Ein Paar trennt sich am Anfang', 'A', 'easy', '„Enemies to Lovers“ gehört zu den beliebtesten Handlungsmustern auf BookTok, weil es für viel Spannung und schlagfertige Dialoge sorgt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt der beliebte Trope „Enemies to Lovers“ in Geschichten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Fantasy-Reihe von Rebecca Yarros spielt an einer Drachenreiter-Akademie?', 'Throne of Glass', 'Fourth Wing', 'Shadow and Bone', 'Elfenkrone', 'B', 'easy', '„Fourth Wing – Flammengeküsst“ löste 2023 einen weltweiten BookTok-Hype aus und machte Drachen-Romantasy zum Megatrend.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Fantasy-Reihe von Rebecca Yarros spielt an einer Drachenreiter-Akademie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was machen BookTok-Fans, wenn sie ein Buch „annotieren“?', 'Sie lesen das Buch laut vor', 'Sie tauschen das Buch weiter', 'Sie kleben Notizen ins Buch', 'Sie wickeln das Buch in Stoff', 'C', 'easy', 'Mit bunten Page Tabs, Textmarkern und Randnotizen halten Leser ihre Lieblingszitate und Reaktionen direkt im Buch fest.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was machen BookTok-Fans, wenn sie ein Buch „annotieren“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man auf BookTok unter einem „Buddy Read“?', 'Ein Buch über zwei beste Freunde', 'Ein Tausch von zwei Taschenbüchern', 'Ein Treffen mit dem Lieblingsautor', 'Gemeinsames Lesen desselben Buches', 'D', 'easy', 'Bei einem Buddy Read lesen zwei oder mehr Personen parallel dasselbe Buch und tauschen sich nach jedem Kapitel über Theorien aus.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man auf BookTok unter einem „Buddy Read“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der beliebte BookTok-Trope „Found Family“?', 'Außenseiter werden zu einer Wahlfamilie', 'Geschwister finden sich nach Jahren wieder', 'Eine Familie zieht in ein altes Schloss', 'Ein Kind entdeckt magische Vorfahren', 'A', 'easy', 'Bei Found Family wachsen sehr unterschiedliche Figuren durch gemeinsame Abenteuer zu einer unzertrennlichen Wahlfamilie zusammen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der beliebte BookTok-Trope „Found Family“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das typische Symbol für die beliebte Buch-Community auf TikTok?', 'Ein Notenschlüssel', 'Der Hashtag BookTok', 'Ein goldener Stern', 'Ein kleiner Drache', 'B', 'easy', 'Unter dem Hashtag #BookTok wurden weltweit bereits zig Millionen kurze Buchvideos geteilt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das typische Symbol für die beliebte Buch-Community auf TikTok?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Autorin landete mit der „Maxton Hall“-Reihe einen riesigen BookTok- und Serien-Hit?', 'Kerstin Gier', 'Bianca Iosivoni', 'Mona Kasten', 'Laura Kneidl', 'C', 'easy', 'Mona Kastens Trilogie („Save Me“, „Save You“, „Save Us“) begeisterte erst die Buchcommunity und wurde dann als weltweiter Serienhit verfilmt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Autorin landete mit der „Maxton Hall“-Reihe einen riesigen BookTok- und Serien-Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet ein „Cliffhanger“ ganz am Ende eines Kapitels oder Bandes?', 'Ein glücklicher Abschluss', 'Ein ausführliches Nachwort', 'Eine ruhige Rückblende', 'Ein offenes, spannendes Ende', 'D', 'easy', 'Ein fieser Cliffhanger bricht genau im spannendsten Moment ab, sodass man sofort weiterlesen oder auf den nächsten Band warten muss.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet ein „Cliffhanger“ ganz am Ende eines Kapitels oder Bandes?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche bekannte Graphic-Novel-Reihe von Alice Oseman über Nick und Charlie wurde auf BookTok zum Riesenerfolg?', 'Heartstopper', 'Shadowhunters', 'Shatter Me', 'Caraval', 'A', 'easy', '„Heartstopper“ startete als liebevoller Webcomic und wurde als Buchreihe und Netflix-Serie weltweit gefeiert.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche bekannte Graphic-Novel-Reihe von Alice Oseman über Nick und Charlie wurde auf BookTok zum Riesenerfolg?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Hauptmerkmal des BookTok-Genres „Cozy Fantasy“?', 'Düstere Schlachten und Drachenkriege', 'Gemütliche Magie ohne Weltuntergang', 'Eiskalte Detektive in Großstädten', 'Raumschiffe und fremde Galaxien', 'B', 'easy', 'Cozy Fantasy setzt auf Wohlfühlatmosphäre, magische Cafés oder Buchläden, Freundschaft und sanfte Abenteuer statt großer Gewalt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Hauptmerkmal des BookTok-Genres „Cozy Fantasy“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man ein Foto des eigenen, liebevoll dekorierten Bücherregals in sozialen Medien?', 'Bookie', 'Readie', 'Shelfie', 'Pagie', 'C', 'easy', 'Das Kofferwort aus „Shelf“ (Regal) und „Selfie“ zeigt perfekt geordnete Bücher – oft nach Farben oder mit Lichterketten dekoriert.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man ein Foto des eigenen, liebevoll dekorierten Bücherregals in sozialen Medien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Buch von Matt Haig spielt in einer Bibliothek zwischen Leben und Tod?', 'Die geheimen Buchmagier', 'Das Sternenlose Meer', 'Die Schattenbibliothek', 'Die Mitternachtsbibliothek', 'D', 'easy', 'In „Die Mitternachtsbibliothek“ kann Nora Seed ausprobieren, wie ihr Leben verlaufen wäre, wenn sie andere Entscheidungen getroffen hätte.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Buch von Matt Haig spielt in einer Bibliothek zwischen Leben und Tod?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Comfort Read“ in der Buchcommunity?', 'Ein vertrautes Wohlfühlbuch', 'Ein besonders dickes Buch', 'Ein spannender Horrorroman', 'Ein schweres Sachbuch', 'A', 'easy', 'Zu einem Comfort Read greift man wie zu einer warmen Decke, wenn man sich entspannen oder aufmuntern möchte.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Comfort Read“ in der Buchcommunity?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man einen älteren Roman, der durch BookTok plötzlich wieder zum Bestseller wird?', 'Frontlist-Hit', 'Backlist-Hit', 'Midlist-Hit', 'Shortlist-Hit', 'B', 'easy', 'BookTok ist berühmt dafür, ältere Backlist-Titel wie „Das Lied des Achill“ Jahre nach Erscheinen erneut auf Platz 1 zu katapultieren.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man einen älteren Roman, der durch BookTok plötzlich wieder zum Bestseller wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Krimi-Reihe von Holly Jackson rollt Schülerin Pippa einen alten Fall neu auf?', 'One of Us Is Lying', 'The Inheritance Games', 'A Good Girl’s Guide', 'We Were Liars Now', 'C', 'easy', 'Pippa Fitz-Amobi rollt für ihr Schulprojekt einen fünf Jahre alten Vermisstenfall neu auf – das Buch wurde ein gigantischer BookTok-Hit.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Krimi-Reihe von Holly Jackson rollt Schülerin Pippa einen alten Fall neu auf?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Jennifer Lynn Barnes schickt Avery auf Rätseljagd um ein Erbe?', 'The Atlas Six', 'The Cruel Prince', 'The Maze Runner', 'The Inheritance Games', 'D', 'easy', 'Avery Grambs erbt überraschend das Vermögen eines fremden Milliardärs und muss im Hawthorne House knifflige Rätsel lösen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Jennifer Lynn Barnes schickt Avery auf Rätseljagd um ein Erbe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das typische Merkmal einer „Slow Burn“-Geschichte?', 'Gefühle entwickeln sich sehr langsam', 'Die Handlung spielt in der Wüste', 'Das Buch liest sich sehr schwer', 'Alle Figuren verlieben sich sofort', 'A', 'easy', 'Bei Slow Burn baut sich die Spannung zwischen zwei Figuren geduldig über viele Kapitel oder sogar mehrere Bände hinweg auf.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das typische Merkmal einer „Slow Burn“-Geschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Autorin schrieb die weltberühmte Buchreihe „Die Tribute von Panem“?', 'Veronica Roth', 'Suzanne Collins', 'Cassandra Clare', 'Leigh Bardugo', 'B', 'easy', 'Durch die Vorgeschichten über Haymitch und Snow erlebt Suzanne Collins’ Panem-Welt auf BookTok immer wieder neue riesige Wellen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Autorin schrieb die weltberühmte Buchreihe „Die Tribute von Panem“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man auf BookTok als „Trope“?', 'Einen Druckfehler im Buch', 'Einen Preis für gute Autoren', 'Ein typisches Handlungsmotiv', 'Eine besondere Schriftart', 'C', 'easy', 'Bekannte Tropes sind etwa „Enemies to Lovers“, „Found Family“, „Fake Dating“ oder „Grumpy x Sunshine“.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man auf BookTok als „Trope“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beliebte App nutzen Millionen BookTok-Fans, um gelesene Bücher zu bewerten und Leseziele zu verfolgen?', 'Spotify', 'Pinterest', 'Letterboxd', 'Goodreads', 'D', 'easy', 'Auf Goodreads (und der beliebten Alternative The StoryGraph) stellen Leser ihre jährliche Reading Challenge ein.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beliebte App nutzen Millionen BookTok-Fans, um gelesene Bücher zu bewerten und Leseziele zu verfolgen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der beliebte BookTok-Trope „Grumpy x Sunshine“?', 'Ein Griesgram trifft auf einen Sonnenschein', 'Eine Geschichte spielt nur im Sommer', 'Zwei Bösewichte werden beste Freunde', 'Ein Held verliert seine Sonnenkraft', 'A', 'easy', 'Die Mischung aus einer mürrischen, verschlossenen Figur und einem optimistischen Wirbelwind sorgt fast immer für herrliche Dialoge.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der beliebte BookTok-Trope „Grumpy x Sunshine“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Jugendbuchautorin ist auf BookTok besonders für ihre „Edelstein-Trilogie“ (Rubinrot) beliebt?', 'Cornelia Funke', 'Kerstin Gier', 'Ursula Poznanski', 'Marah Woolf', 'B', 'easy', 'Kerstin Giers Zeitreise-Trilogie um Gwendolyn und Gideon („Rubinrot“, „Saphirblau“, „Smaragdgrün“) hat auch Jahre nach Erscheinen Kultstatus.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Jugendbuchautorin ist auf BookTok besonders für ihre „Edelstein-Trilogie“ (Rubinrot) beliebt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte BookTok-Roman von Adam Silvera verrät das traurige Ende schon ganz offen im Titel?', 'All die perfekten Tage', 'Das Schicksal ist gemein', 'Am Ende sterben wir sowieso', 'Bevor der Kaffee kalt wird', 'C', 'easy', 'In „Am Ende sterben wir sowieso“ (They Both Die at the End) verbringen Mateo und Rufus ihren allerletzten Tag gemeinsam in New York.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte BookTok-Roman von Adam Silvera verrät das traurige Ende schon ganz offen im Titel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man auf BookTok als „Dark Academia“?', 'Geschichten über Weltraumreisen', 'Ratgeber zum schnelleren Lernen', 'Romane über sonnige Sommerferien', 'Düstere Storys an Universitäten', 'D', 'easy', 'Dark Academia verbindet alte Bibliotheken, Internate, geheime Zirkel, klassische Literatur und eine mysteriöse Herbststimmung.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man auf BookTok als „Dark Academia“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Fantasy-Autorin schuf die Reihen „Das Reich der sieben Höfe“ und „Throne of Glass“?', 'Sarah J. Maas', 'Holly Black', 'Leigh Bardugo', 'Stephanie Garber', 'A', 'easy', 'Sarah J. Maas gilt als eine der prägendsten Autorinnen der gesamten BookTok-Bewegung.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Fantasy-Autorin schuf die Reihen „Das Reich der sieben Höfe“ und „Throne of Glass“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der deutschen Buchcommunity mit einem „SuB“ gemeint?', 'Sammlung unserer Bestseller', 'Stapel ungelesener Bücher', 'Suche unter Buchhandlungen', 'Seitenzahl eines Buchbands', 'B', 'easy', 'Der „SuB“ ist das deutsche Gegenstück zum englischen „TBR“ – und wächst bei echten Bücherwürmern meist schneller, als er schrumpft.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der deutschen Buchcommunity mit einem „SuB“ gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Autorin schrieb die auf BookTok gefeierte „Sommer“-Trilogie („Der Sommer, als ich schön wurde“)?', 'Emily Henry', 'Ali Hazelwood', 'Jenny Han', 'Lynn Painter', 'C', 'easy', 'Jenny Han schrieb sowohl „Der Sommer, als ich schön wurde“ als auch „To All the Boys I’ve Loved Before“ – beide wurden erfolgreich verfilmt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Autorin schrieb die auf BookTok gefeierte „Sommer“-Trilogie („Der Sommer, als ich schön wurde“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der Unterschied zwischen einem Hardcover und einem Taschenbuch (Paperback)?', 'Hardcover haben immer mehr Kapitel', 'Taschenbücher haben keine Seitenzahlen', 'Hardcover erscheinen immer zuerst digital', 'Hardcover haben einen festen Einband', 'D', 'easy', 'Taschenbücher haben einen flexiblen Einband aus Karton, sind leichter für unterwegs und meist günstiger als gebundene Ausgaben.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der Unterschied zwischen einem Hardcover und einem Taschenbuch (Paperback)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was nennt man auf BookTok einen „Page-Turner“?', 'Ein Buch, das man kaum weglegen kann', 'Ein Lesezeichen aus schwerem Metall', 'Ein Gerät zum Umblättern von Seiten', 'Ein Buch mit besonders dünnem Papier', 'A', 'easy', 'Ein echter Page-Turner ist so fesselnd geschrieben, dass man noch weit nach Mitternacht sagt: „Nur noch ein einziges Kapitel!“'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was nennt man auf BookTok einen „Page-Turner“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden großen deutschen Buchmessen sind jedes Jahr riesige Treffpunkte für die BookTok-Community?', 'Berlin und Hamburg', 'Leipzig und Frankfurt', 'München und Köln', 'Stuttgart und Dresden', 'B', 'easy', 'Im Frühjahr pilgern tausende BookTok-Fans zur Leipziger Buchmesse und im Herbst zur weltgrößten Buchmesse nach Frankfurt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden großen deutschen Buchmessen sind jedes Jahr riesige Treffpunkte für die BookTok-Community?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn Leser Bücher auf TikTok anhand von fünf möglichen Symbolen bewerten?', 'Herzen-Wertung', 'Kronen-Wertung', 'Sterne-Wertung', 'Blumen-Wertung', 'C', 'easy', 'Ein absolutes Lieblingsbuch bekommt 5 von 5 Sternen – bei echten Jahreshighlights vergeben Fans scherzhaft sogar „6 von 5 Sternen“.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn Leser Bücher auf TikTok anhand von fünf möglichen Symbolen bewerten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jugendkrimi von Karen M. McManus kommen von fünf Nachsitzern nur vier heraus?', 'A Good Girl’s Guide', 'The Inheritance Games', 'We Were Liars', 'One of Us Is Lying', 'D', 'easy', '„One of Us Is Lying“ verbindet Highschool-Drama mit einem packenden Whodunit-Krimi und wurde ein weltweiter Jugendbuch-Bestseller.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jugendkrimi von Karen M. McManus kommen von fünf Nachsitzern nur vier heraus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Hauptmerkmal des BookTok-Tropes „Fake Dating“?', 'Zwei Figuren spielen ein Paar vor', 'Zwei Figuren schreiben geheime Briefe', 'Ein Paar lernt sich im Urlaub kennen', 'Zwei Freunde tauschen ihre Wohnungen', 'A', 'easy', 'Beim Fake Dating tun zwei Figuren aus praktischen Gründen so, als wären sie zusammen – bis natürlich echte Gefühle entstehen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Hauptmerkmal des BookTok-Tropes „Fake Dating“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Taylor Jenkins Reid erzählt vom glamourösen Leben einer Hollywood-Ikone?', 'Daisy Jones & The Six', 'Evelyn Hugos sieben Männer', 'Malibu Rising am Meer', 'Carrie Soto Is Back', 'B', 'easy', 'Evelyn Hugo wählt ausgerechnet die unbekannte Journalistin Monique Grant aus, um endlich die ganze Wahrheit über ihr Leben aufzuschreiben.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Taylor Jenkins Reid erzählt vom glamourösen Leben einer Hollywood-Ikone?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Re-Read“ unter Bücherfans?', 'Ein Buch nur querlesen', 'Ein Buch in der Schule lesen', 'Ein Buch erneut lesen', 'Ein Buch rückwärts lesen', 'C', 'easy', 'Beim Re-Read entdeckt man oft versteckte Hinweise (Foreshadowing), die man beim allerersten Lesen völlig übersehen hat.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Re-Read“ unter Bücherfans?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beliebte Dystopie-Reihe von James Dashner spielt in einer von hohen Mauern umgebenen Lichtung?', 'Die Bestimmung', 'Die Tribute von Panem', 'Die Auswahl', 'Maze Runner', 'D', 'easy', 'In „Maze Runner – Die Auserwählten im Labyrinth“ wacht Thomas ohne Erinnerungen auf der Lichtung mitten in einem riesigen Labyrinth auf.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beliebte Dystopie-Reihe von James Dashner spielt in einer von hohen Mauern umgebenen Lichtung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Bookish“-Geschenk?', 'Alles rund um Bücher und Lesen', 'Ein Gutschein für ein Restaurant', 'Ein Ticket für ein Rockkonzert', 'Ein neues Paar Laufschuhe', 'A', 'easy', 'Von Buchhüllen und Lesezeichen bis zu Duftkerzen mit „Alte-Bibliothek“-Aroma lieben BookTok-Fans bookish Accessoires.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Bookish“-Geschenk?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Fantasy-Trilogie von Holly Black lebt das Mädchen Jude im Elfenreich?', 'Caraval', 'Elfenkrone', 'Shatter Me', 'Powerless', 'B', 'easy', 'In „Elfenkrone“ (The Cruel Prince) muss sich Jude Duarte gegen den spöttischen Elfenprinzen Cardan und Intrigen am Hof behaupten.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Fantasy-Trilogie von Holly Black lebt das Mädchen Jude im Elfenreich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man in der Buchwelt unter einem „Hörbuch“ (Audiobook)?', 'Ein Buch über bekannte Musiker', 'Ein Buch mit kleinen Klangtasten', 'Eine eingelesene Buchfassung', 'Ein Podcast über Buchhandlungen', 'C', 'easy', 'Hörbücher boomen auf BookTok enorm, weil man beim Spazierengehen, Kochen oder Zugfahren ganz einfach weiterhören kann.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man in der Buchwelt unter einem „Hörbuch“ (Audiobook)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendroman von John Green erzählt die bewegende Geschichte von Hazel und Augustus?', 'Margos geheimnisvolle Spuren in Florida', 'Eine wie Alaska im alten Internat', 'Schlaft gut, ihr fiesen Gedanken', 'Das Schicksal ist ein mieser Verräter', 'D', 'easy', '„Okay? – Okay.“ aus John Greens Bestseller wurde zu einem der meistzitierten Jugendbuch-Sätze des 21. Jahrhunderts.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendroman von John Green erzählt die bewegende Geschichte von Hazel und Augustus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit „Bookstagram“ gemeint?', 'Die Buch-Community auf Instagram', 'Ein Gewicht zum Abwiegen von Büchern', 'Eine App zum Schreiben eigener Romane', 'Ein Lieferdienst für Taschenbücher', 'A', 'easy', 'Schon vor dem Boom von BookTok auf TikTok teilten Buchblogger auf Bookstagram ästhetische Fotos und Buchrezensionen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit „Bookstagram“ gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sachbuch-Hit von James Clear zeigt, wie winzige Gewohnheiten Großes bewirken?', 'Die 1-Prozent-Lüge', 'Die 1%-Methode', 'Das 10-Minuten-Wunder', 'Der 5-Uhr-Club', 'B', 'easy', 'Im Englischen heißt das Erfolgsbuch „Atomic Habits“ – es steht seit Jahren weltweit auf den Bestsellerlisten.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sachbuch-Hit von James Clear zeigt, wie winzige Gewohnheiten Großes bewirken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Toshikazu Kawaguchi spielt in einem Zeitreise-Café in Tokio?', 'Das Café am Rande der Welt', 'Das geheime Buchcafé', 'Bevor der Kaffee kalt wird', 'Die kleine Bäckerei in Tokio', 'C', 'easy', 'Die einzige goldene Regel der Zeitreise lautet: Man muss zurückkehren, bevor die Tasse Kaffee kalt geworden ist.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Toshikazu Kawaguchi spielt in einem Zeitreise-Café in Tokio?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit „New Adult“ als Buchkategorie gemeint?', 'Kinderbücher für Erstleser', 'Sachbücher über Geschichte', 'Krimis mit alten Detektiven', 'Romane über junge Erwachsene', 'D', 'easy', 'New-Adult-Geschichten drehen sich meist um Figuren zwischen 18 und 25 Jahren, etwa an der Universität oder beim Start ins Berufsleben.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit „New Adult“ als Buchkategorie gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man auf BookTok einen großen Fan-Liebling, über den man am liebsten pausenlos schwärmt?', 'Book Boyfriend', 'Book Manager', 'Book Neighbor', 'Book Teacher', 'A', 'easy', 'Als „Book Boyfriend“ oder „Book Girlfriend“ bezeichnen Fans augenzwinkernd ihre allerliebsten fiktiven Figuren aus Romanen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man auf BookTok einen großen Fan-Liebling, über den man am liebsten pausenlos schwärmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche magische Buchreihe von Stephanie Garber beginnt mit einem geheimnisvollen Spiel auf einer Insel?', 'Lightlark', 'Caraval', 'Powerless', 'Babel', 'B', 'easy', 'In „Caraval“ versucht Scarlett, ihre Schwester Tella in einem prachtvollen, aber trügerischen Zauberspiel wiederzufinden.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche magische Buchreihe von Stephanie Garber beginnt mit einem geheimnisvollen Spiel auf einer Insel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Thriller von Alex Michaelides handelt von einer Malerin, die völlig verstummt?', 'Wenn sie wüsste', 'Das dunkle Paket', 'Die stumme Patientin', 'Der stille Insasse', 'C', 'easy', '„Die stumme Patientin“ (The Silent Patient) wurde auf BookTok vor allem für seinen genialen Plot Twist am Ende berühmt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Thriller von Alex Michaelides handelt von einer Malerin, die völlig verstummt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Hauptmerkmal einer „Trilogie“ in der Buchwelt?', 'Eine Reihe aus zwei Bänden', 'Eine Reihe aus vier Bänden', 'Eine Reihe aus fünf Bänden', 'Eine Reihe aus drei Bänden', 'D', 'easy', 'Eine Geschichte in zwei Bänden heißt dagegen Dilogie, in vier Bänden Tetralogie oder Quartett.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Hauptmerkmal einer „Trilogie“ in der Buchwelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Cozy-Fantasy-Buch von Travis Baldree eröffnet eine Ork-Kriegerin ein Café?', 'Magie und Milchschaum', 'Kaffee und Drachenfeuer', 'Kuchen und Zaubertrank', 'Bücher und Sternenstaub', 'A', 'easy', '„Magie und Milchschaum“ (Legends & Lattes) gilt als der Roman, der den weltweiten Cozy-Fantasy-Trend auf BookTok losgetreten hat.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Cozy-Fantasy-Buch von Travis Baldree eröffnet eine Ork-Kriegerin ein Café?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man auf BookTok unter einem „Spoiler-Alarm“?', 'Werbung für ein neues Buch', 'Warnung vor verratener Handlung', 'Rabatt auf ein Taschenbuch', 'Einladung zu einer Lesung', 'B', 'easy', 'BookTok-Creator blenden vor wichtigen Details eine Spoiler-Warnung ein, damit niemandem die Überraschung verdorben wird.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man auf BookTok unter einem „Spoiler-Alarm“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Fantasy-Reihe von Leigh Bardugo handelt von einer Diebesbande in Ketterdam?', 'Die Gilde der Magier', 'Der Thron der sieben Inseln', 'Das Lied der Krähen', 'Die Chroniken der Unterwelt', 'C', 'easy', '„Das Lied der Krähen“ (Six of Crows) begeistert Fans weltweit mit einem unmöglichen Einbruch und genialer Found-Family-Dynamik.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Fantasy-Reihe von Leigh Bardugo handelt von einer Diebesbande in Ketterdam?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „E-Reader“, den viele BookTok-Fans neben gedruckten Büchern im Urlaub nutzen?', 'Ein spezielles Leselicht', 'Ein Halter für Taschenbücher', 'Eine App für Buchhändler', 'Ein digitales Lesegerät', 'D', 'easy', 'Auf einem leichten E-Reader passen hunderte E-Books ins Handgepäck, und das matte Display spiegelt selbst in der Sonne kaum.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „E-Reader“, den viele BookTok-Fans neben gedruckten Büchern im Urlaub nutzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte BookTok-Roman von V. E. Schwab handelt von einer jungen Frau, die jeder sofort vergisst?', 'Das unsichtbare Leben der Addie LaRue', 'Das geheime Tagebuch der Evelyn Hugo', 'Die verbotene Reise der Violet Sorrengail', 'Der verlorene Sommer der Nora Seed', 'A', 'easy', 'Addie LaRue schließt einen Pakt für Unsterblichkeit – doch der Preis ist, dass niemand sich ihren Namen merken kann, bis ein junger Mann im Buchladen sie erkennt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte BookTok-Roman von V. E. Schwab handelt von einer jungen Frau, die jeder sofort vergisst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche japanische Lebensphilosophie aus einem BookTok-Sachbuch heißt „Grund des Lebens“?', 'Hygge', 'Ikigai', 'Lagom', 'Wabi-Sabi', 'B', 'easy', 'Bücher über Ikigai (u. a. von Ken Mogi sowie Héctor García und Francesc Miralles) gehören auf BookTok zu den erfolgreichsten Sachbüchern.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche japanische Lebensphilosophie aus einem BookTok-Sachbuch heißt „Grund des Lebens“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok ein „Standalone“-Buch?', 'Ein Buch mit nur einer Figur', 'Ein Buch ohne Seitenzahlen', 'Ein abgeschlossener Einzelband', 'Ein Buch ohne eigenen Titel', 'C', 'easy', 'Ein Standalone erzählt seine gesamte Geschichte in einem einzigen Band – ideal, wenn man mal keine sechsteilige Reihe starten will.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok ein „Standalone“-Buch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendroman von E. Lockhart spielt im Sommer auf der Insel der Familie Sinclair?', 'Der Sommer im Strandhaus', 'One of Us Is Lying', 'All die perfekten Tage', 'Solange wir lügen', 'D', 'easy', '„Solange wir lügen“ (We Were Liars) sorgte auf BookTok für tausende schockierte Reaktionsvideos wegen seiner Wendung am Schluss.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendroman von E. Lockhart spielt im Sommer auf der Insel der Familie Sinclair?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Bookmail“ in Videos von Buchbloggern?', 'Frisch gelieferte Buchpakete', 'Ein Newsletter eines Verlags', 'Eine E-Mail an eine Autorin', 'Ein Brief zwischen Romanfiguren', 'A', 'easy', 'Beim Auspacken von „Bookmail“ (Unboxing) teilen Leser ihre Vorfreude auf neue Pakete aus dem Online-Buchhandel oder von Verlagen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Bookmail“ in Videos von Buchbloggern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Buch von Ali Hazelwood verbindet eine junge Biologin mit dem beliebten Trope „Fake Dating“?', 'Beach Read am Meer', 'The Love Hypothesis', 'Book Lovers in New York', 'Verliebt in Seiten', 'B', 'easy', '„Die Unwahrscheinlichkeit von Liebe“ (The Love Hypothesis) machte humorvolle Wissenschafts-Romanzen (STEM Romance) auf BookTok riesig.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Buch von Ali Hazelwood verbindet eine junge Biologin mit dem beliebten Trope „Fake Dating“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn Bücher im Regal nach einem Farbspektrum geordnet werden?', 'Alphabet-Regal', 'Genre-Regal', 'Regenbogen-Regal', 'Autoren-Regal', 'C', 'easy', 'Das Regenbogen-Regal (Rainbow Bookshelf) sieht auf Fotos traumhaft aus – sorgt aber manchmal dafür, dass Bände derselben Reihe getrennt stehen!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn Bücher im Regal nach einem Farbspektrum geordnet werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche große deutsche Buchhandlungskette richtete eigene BookTok-Tische in Filialen ein?', 'IKEA', 'Rossmann', 'MediaMarkt', 'Thalia', 'D', 'easy', 'Thalia, Hugendubel und viele unabhängige Buchhandlungen nutzen eigene BookTok-Tische und sogar offizielle TikTok-Bestsellerlisten.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche große deutsche Buchhandlungskette richtete eigene BookTok-Tische in Filialen ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von TJ Klune prüft ein Beamter ein besonderes Kinderheim am Meer?', 'Mr. Parnassus’ Heim für magisch Begabte', 'Die Schule der magischen Drachenreiter', 'Das Haus der tausend geheimen Türen', 'Der Laden für vergessene Zauberbücher', 'A', 'easy', 'Im Englischen heißt das herzerwärmende Cozy-Fantasy-Buch „The House in the Cerulean Sea“ und gilt als echtes Wohlfühl-Meisterwerk.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von TJ Klune prüft ein Beamter ein besonderes Kinderheim am Meer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit einem „Reading Journal“ gemeint?', 'Eine monatliche Buchzeitschrift', 'Ein persönliches Lesetagebuch', 'Ein offizieller Buchkatalog', 'Ein digitales Wörterbuch', 'B', 'easy', 'In einem Reading Journal halten Leser gelesene Bücher, Zitate, Bewertungen und kreative Statistiken fest.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit einem „Reading Journal“ gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Jugend-Dystopie von Veronica Roth teilt Menschen in fünf Fraktionen ein?', 'Maze Runner', 'Selection', 'Die Bestimmung', 'Red Queen', 'C', 'easy', '„Die Bestimmung“ (Divergent) gehört neben „Panem“ und „Maze Runner“ zu den großen Jugend-Dystopien, die auf BookTok Kultstatus genießen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Jugend-Dystopie von Veronica Roth teilt Menschen in fünf Fraktionen ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Prequel“ bei einer beliebten Buchreihe?', 'Ein kurzes Nachwort der Autorin', 'Eine Fortsetzung nach dem Finale', 'Eine illustrierte Sonderausgabe', 'Eine Vorgeschichte vor Band eins', 'D', 'easy', 'Ein bekanntes Prequel ist etwa „Das Lied von Vogel und Schlange“, das 64 Jahre vor dem ersten Panem-Band spielt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Prequel“ bei einer beliebten Buchreihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Tahereh Mafi ist eine einzige Berührung der Heldin tödlich?', 'Shatter Me', 'Powerless', 'Lightlark', 'Caraval', 'A', 'easy', '„Shatter Me“ (Ich fürchte mich nicht) ist auf BookTok berühmt für seinen poetischen Stil mit durchgestrichenen Sätzen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Tahereh Mafi ist eine einzige Berührung der Heldin tödlich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den kleinen Satz oder das Zitat, das man auf BookTok nutzt, um Lust auf ein Buch zu machen?', 'Book Code', 'Book Quote', 'Book Note', 'Book Line', 'B', 'easy', '„Quote“ ist das englische Wort für Zitat – ein einziges starkes Buchzitat im Video reicht oft, um tausende Menschen neugierig zu machen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den kleinen Satz oder das Zitat, das man auf BookTok nutzt, um Lust auf ein Buch zu machen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Thriller-Autorin eroberte mit „Wenn sie wüsste“ die BookTok-Charts?', 'Agatha Christie', 'Gillian Flynn', 'Freida McFadden', 'Paula Hawkins', 'C', 'easy', 'Die US-Ärztin und Autorin Freida McFadden ist bekannt für extrem schnelle, wendungsreiche Psychothriller.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Thriller-Autorin eroberte mit „Wenn sie wüsste“ die BookTok-Charts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man auf BookTok unter einer „Book Box“ (Buchbox)?', 'Einen stabilen Umzugskarton', 'Einen kleinen Bücherschrank', 'Ein Regal aus dunklem Holz', 'Eine Abo-Box mit Buch und Extras', 'D', 'easy', 'Anbieter wie FairyLoot, Illumicrate oder die Bücherbüchse verschicken exklusive Sonderausgaben samt passenden Fanartikeln.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man auf BookTok unter einer „Book Box“ (Buchbox)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Rebecca Ross handelt von Journalisten und magischen Schreibmaschinen?', 'Divine Rivals', 'Fourth Wing', 'Cruel Prince', 'Atlas Six', 'A', 'easy', 'In „Divine Rivals“ schicken sich die Rivalen Iris und Roman über magische Schreibmaschinen Briefe direkt an die Front.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Rebecca Ross handelt von Journalisten und magischen Schreibmaschinen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Bookworm“ (Bücherwurm) im liebevollen BookTok-Slang?', 'Ein kleiner Schädling im Papier', 'Eine begeisterte Leseratte', 'Ein sehr dünnes Taschenbuch', 'Ein langes Lesezeichen', 'B', 'easy', 'Ein echter Bookworm hat eigentlich immer mindestens ein Buch in der Tasche – man weiß ja nie, wann man irgendwo warten muss.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Bookworm“ (Bücherwurm) im liebevollen BookTok-Slang?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von Madeline Miller erzählt die Sage um den Trojanischen Krieg neu?', 'Der Gesang der Sirenen', 'Die Tochter des Odysseus', 'Das Lied des Achill', 'Der Zorn der Götter', 'C', 'easy', '„Das Lied des Achill“ (The Song of Achilles) erschien schon 2011, wurde aber erst zehn Jahre später durch BookTok zum Mega-Bestseller.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von Madeline Miller erzählt die Sage um den Trojanischen Krieg neu?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit einem „Lese-Sprint“ (Readathon) gemeint?', 'Schnelles Vorlesen auf der Bühne', 'Rennen durch eine Buchhandlung', 'Tauschen von Büchern in zehn Minuten', 'Gemeinsames Lesen in einer festen Zeit', 'D', 'easy', 'Bei einem Readathon (z. B. 24 Stunden am Wochenende) motivieren sich Leser gegenseitig, möglichst viele Seiten zu schaffen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit einem „Lese-Sprint“ (Readathon) gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die gefährliche Militärakademie für Drachenreiter in Rebecca Yarros’ „Fourth Wing“?', 'Basgiath War College', 'Prythian Academy', 'Ketterdam Institute', 'Scholomance College', 'A', 'medium', 'Schon der erste Tag am Basgiath War College beginnt mit einer berüchtigten Mutprobe über eine schmale Steinbrücke, das Parapet.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die gefährliche Militärakademie für Drachenreiter in Rebecca Yarros’ „Fourth Wing“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Hauptfigur aus „Fourth Wing“, die eigentlich Schriftgelehrte werden wollte?', 'Feyre Archeron', 'Violet Sorrengail', 'Jude Duarte', 'Paedyn Gray', 'B', 'medium', 'Violets Mutter zwingt sie, statt zu den Schriftgelehrten in den gefährlichen Reiterquadranten zu wechseln.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Hauptfigur aus „Fourth Wing“, die eigentlich Schriftgelehrte werden wollte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die weltberühmte BookTok-Abkürzung „ACOTAR“?', 'A Castle of Time and Ruins', 'A Crown of Tears and Rain', 'A Court of Thorns and Roses', 'A City of Truth and Riddles', 'C', 'medium', '„A Court of Thorns and Roses“ (Das Reich der sieben Höfe) von Sarah J. Maas zählt zu den meistdiskutierten Fantasy-Reihen auf TikTok.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die weltberühmte BookTok-Abkürzung „ACOTAR“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die verborgene „Stadt des Sternenlichts“ im Hof der Nacht in Sarah J. Maas’ ACOTAR-Welt?', 'Ketterdam', 'Terrasen', 'Elfhame', 'Velaris', 'D', 'medium', 'Velaris ist die friedliche Künstler- und Traumstadt von Rhysand und dem Inneren Kreis, die jahrhundertelang geheim gehalten wurde.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die verborgene „Stadt des Sternenlichts“ im Hof der Nacht in Sarah J. Maas’ ACOTAR-Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht das Kürzel „ARC“ in der internationalen BookTok- und Verlagswelt?', 'Advance Reader Copy', 'Author Review Club', 'All Reading Charts', 'Audio Reader Code', 'A', 'medium', 'Ein ARC (deutsch: Leseexemplar oder Rezensionsexemplar) wird vor dem offiziellen Erscheinungstag an Blogger und Buchhändler verschickt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht das Kürzel „ARC“ in der internationalen BookTok- und Verlagswelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok eine „Morally Grey“-Figur?', 'Eine extrem alte, weise Figur', 'Eine Figur zwischen Gut und Böse', 'Eine völlig farblose Nebenfigur', 'Eine Figur ohne jede Gefühle', 'B', 'medium', 'Moralisch graue Figuren handeln weder rein heldenhaft noch rein böse – sie folgen ihren eigenen Regeln und machen Geschichten besonders spannend.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok eine „Morally Grey“-Figur?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von Donna Tartt von 1992 gilt als Ur-Klassiker von Dark Academia?', 'Der goldene Distelfink', 'Die neunten Häuser', 'Die geheime Geschichte', 'Das Bildnis des Dorian', 'C', 'medium', 'In „Die geheime Geschichte“ (The Secret History) gerät eine elitäre Altgriechisch-Gruppe an einem College in Vermont in einen dunklen Strudel.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von Donna Tartt von 1992 gilt als Ur-Klassiker von Dark Academia?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berühmte zweite Band der „Empyrean“-Reihe von Rebecca Yarros direkt nach „Fourth Wing“?', 'Onyx Storm', 'Silver Flame', 'Golden Wing', 'Iron Flame', 'D', 'medium', 'Auf „Fourth Wing – Flammengeküsst“ folgten „Iron Flame – Flammengeküsst“ (2023) und „Onyx Storm – Flammengeküsst“ (2025).'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berühmte zweite Band der „Empyrean“-Reihe von Rebecca Yarros direkt nach „Fourth Wing“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man in der Literatur und auf BookTok unter einem „Unreliable Narrator“?', 'Einen unzuverlässigen Ich-Erzähler', 'Einen Autor, der zu spät abgibt', 'Einen Sprecher mit leiser Stimme', 'Eine Figur ohne eigenen Namen', 'A', 'medium', 'Ein unzuverlässiger Erzähler verschweigt Dinge, irrt sich oder lügt den Leser sogar bewusst an – perfekt für schockierende Thriller-Enden!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man in der Literatur und auf BookTok unter einem „Unreliable Narrator“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche clevere Schülerin steht im Mittelpunkt von Mona Kastens „Maxton Hall“-Trilogie?', 'Avery Grambs', 'Ruby Bell', 'Pippa Fitz-Amobi', 'Belly Conklin', 'B', 'medium', 'Stipendiatin Ruby Bell träumt von der Universität Oxford und gerät am Elite-College Maxton Hall mit dem reichen James Beaufort aneinander.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche clevere Schülerin steht im Mittelpunkt von Mona Kastens „Maxton Hall“-Trilogie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Olivie Blake startete im Self-Publishing und wurde ein BookTok-Hit?', 'The Cruel Prince', 'The Starless Sea', 'The Atlas Six', 'The Night Circus', 'C', 'medium', 'In „The Atlas Six“ konkurrieren sechs außergewöhnliche junge Magier um fünf Plätze in der geheimen Alexandrinischen Gesellschaft.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Olivie Blake startete im Self-Publishing und wurde ein BookTok-Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der clevere Anführer der Diebesbande in Leigh Bardugos „Das Lied der Krähen“?', 'Nikolai Lantsov', 'Cardan Greenbriar', 'Xaden Riorson', 'Kaz Brekker', 'D', 'medium', 'Kaz Brekker trägt immer schwarze Lederhandschuhe und ist in Ketterdam als gerissener Planer berüchtigt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der clevere Anführer der Diebesbande in Leigh Bardugos „Das Lied der Krähen“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok der beliebte Trope „He Fell First, He Fell Harder“?', 'Er verliebt sich zuerst und tiefer', 'Er stürzt als Erster vom Drachen', 'Er verliert zuerst das Turnier', 'Er schläft beim Lesen zuerst ein', 'A', 'medium', 'Leser lieben diesen Trope besonders dann, wenn eine eigentlich sehr coole oder grummelige Figur heimlich längst hin und weg ist.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok der beliebte Trope „He Fell First, He Fell Harder“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Stephanie Garber ist ein märchenhaftes Spin-off zur „Caraval“-Welt rund um Evangeline Fox?', 'The Cruel Prince', 'Once Upon a Broken Heart', 'A Darker Shade of Magic', 'The Serpent and the Wings', 'B', 'medium', 'In „Once Upon a Broken Heart“ schließt Evangeline einen gefährlichen Handel mit dem unsterblichen Herzbuben Jacks.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Stephanie Garber ist ein märchenhaftes Spin-off zur „Caraval“-Welt rund um Evangeline Fox?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Fantasy-Reihe von Lauren Roberts spielt im Königreich Ilya voller Eliten?', 'Lightlark', 'Shatter Me', 'Powerless', 'Red Queen', 'C', 'medium', 'Lauren Roberts war erst 18 Jahre alt, als sie „Powerless“ schrieb und es über eigene TikTok-Videos zum internationalen Bestseller machte!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Fantasy-Reihe von Lauren Roberts spielt im Königreich Ilya voller Eliten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man auf BookTok als „Worldbuilding“ in Fantasy- und Sci-Fi-Romanen?', 'Das Zeichnen eines Buchcovers', 'Das Bauen eines Bücherregals', 'Das Planen einer Lesereise', 'Das Erschaffen einer Buchwelt', 'D', 'medium', 'Zum Worldbuilding gehören Landkarten, Magiesysteme, Geschichte, Politik, Kulturen und eigene Sprachen einer erdachten Welt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man auf BookTok als „Worldbuilding“ in Fantasy- und Sci-Fi-Romanen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von Taylor Jenkins Reid ist wie ein Interview über eine 70er-Rockband aufgebaut?', 'Daisy Jones & The Six', 'Evelyn Hugos sieben Ehen', 'Malibu Rising im Sommer', 'Atmosphere im Weltall', 'A', 'medium', 'Die fiktive Band in „Daisy Jones & The Six“ ist locker von Fleetwood Mac inspiriert – für die Serienverfilmung wurde sogar ein echtes Album aufgenommen!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von Taylor Jenkins Reid ist wie ein Interview über eine 70er-Rockband aufgebaut?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn Autoren ihre Bücher komplett ohne Verlag veröffentlichen?', 'Ghostwriting', 'Self-Publishing', 'Copywriting', 'Ghostreading', 'B', 'medium', 'Viele große BookTok-Erfolge – von „The Atlas Six“ bis „Legends & Lattes“ – begannen als Indie-Bücher im Self-Publishing.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn Autoren ihre Bücher komplett ohne Verlag veröffentlichen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von R. F. Kuang spielt in einem magischen Oxford voller Übersetzer?', 'The Poppy War', 'Yellowface', 'Babel', 'Katabasis', 'C', 'medium', '„Babel“ verbindet Dark Academia, Sprachwissenschaft und Gesellschaftskritik und gewann zahlreiche bedeutende Fantasy-Preise.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von R. F. Kuang spielt in einem magischen Oxford voller Übersetzer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Madeline Miller erzählt die Geschichte der griechischen Zauberin auf der Insel Aiaia neu?', 'Ariadne', 'Medusa', 'Elektra', 'Circe', 'D', 'medium', '„Ich bin Circe“ beleuchtet die berühmte Zauberin aus Homers Odyssee erstmals aus ihrer eigenen Perspektive.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Madeline Miller erzählt die Geschichte der griechischen Zauberin auf der Insel Aiaia neu?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an der Buch-App „The StoryGraph“, die auf BookTok als Alternative zu Goodreads boomt?', 'Detaillierte Lesestatistiken und Stimmungsfilter', 'Kostenlose Hörbücher für alle Mitglieder', 'Direkter Buchverkauf ohne Versandkosten', 'Ein eingebautes Schreibprogramm für Romane', 'A', 'medium', 'The StoryGraph zeigt Tortendiagramme zu Stimmung, Tempo und Genres und erlaubt sogar Viertel- und Halbsterne bei Bewertungen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an der Buch-App „The StoryGraph“, die auf BookTok als Alternative zu Goodreads boomt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Buch von Emily Henry wagen zwei gegensätzliche Autoren einen Genre-Tausch?', 'Happy Place', 'Beach Read', 'Funny Story', 'People We Meet', 'B', 'medium', 'In „Beach Read“ (Verliebt in deine schönsten Seiten) schreibt eine Liebesroman-Autorin plötzlich ein ernstes Buch – und ihr Nachbar eine Romanze!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Buch von Emily Henry wagen zwei gegensätzliche Autoren einen Genre-Tausch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Fantasy-Universum von Leigh Bardugo rund um „Shadow and Bone“?', 'Cosmere', 'Empyrean', 'Grishaverse', 'Prythian', 'C', 'medium', 'Im Grishaverse beherrschen die sogenannten Grisha die „Kleine Wissenschaft“ und können Elemente, Stoffe oder Körper beeinflussen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Fantasy-Universum von Leigh Bardugo rund um „Shadow and Bone“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man auf BookTok als „Bookish Merch“?', 'Fehlerhafte Erstauflagen', 'Signierte Buchrücken', 'Werbung vor dem Lesen', 'Fanartikel rund um Bücher', 'D', 'medium', 'Von bestickten Buchhüllen und Tassen bis zu passenden Pullovern zeigt Bookish Merch die Liebe zur Lieblingsreihe.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man auf BookTok als „Bookish Merch“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die mutige Protagonistin in Victoria Aveyards Fantasy-Reihe „Die Farben des Blutes“ (Red Queen)?', 'Mare Barrow', 'Aelin Galathynius', 'Alina Starkov', 'Paedyn Gray', 'A', 'medium', 'Mare hat rotes Blut wie die einfache Bevölkerung, entdeckt aber plötzlich elektrische Kräfte, die eigentlich nur der silberblütige Adel besitzt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die mutige Protagonistin in Victoria Aveyards Fantasy-Reihe „Die Farben des Blutes“ (Red Queen)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der beliebte BookTok-Trend „Blind Date with a Book“?', 'Ein Buch im Dunkeln lesen', 'Ein Überraschungsbuch kaufen', 'Ein Buch ohne Titel schreiben', 'Zwei fremde Bücher mischen', 'B', 'medium', 'Buchhandlungen wickeln Bücher in Packpapier ein und schreiben nur ein paar Stichworte oder Tropes darauf – erst zu Hause sieht man den Titel!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der beliebte BookTok-Trend „Blind Date with a Book“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Alex Aster wurde durch kurze TikTok-Clips schon vor Erscheinen viral?', 'Powerless', 'Caraval', 'Lightlark', 'Shatter Me', 'C', 'medium', 'In „Lightlark“ treten sechs Herrscher alle hundert Jahre auf einer geheimnisvollen Insel gegeneinander an, um tödliche Flüche zu brechen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Alex Aster wurde durch kurze TikTok-Clips schon vor Erscheinen viral?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Buchwelt mit dem englischen Begriff „Foreshadowing“ gemeint?', 'Ein düsteres Buchcover', 'Ein langes Nachwort', 'Ein Rückblick am Anfang', 'Hinweise auf Späteres', 'D', 'medium', 'Gutes Foreshadowing legt früh unauffällige Spuren, sodass ein späterer Plot Twist beim zweiten Lesen völlig logisch wirkt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Buchwelt mit dem englischen Begriff „Foreshadowing“ gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Reihe von Cassandra Clare dreht sich um Schattenjäger in New York?', 'Chroniken der Unterwelt', 'Chroniken der Nebelwelt', 'Chroniken der Elfenkrone', 'Chroniken der Sternenzeit', 'A', 'medium', 'Mit „City of Bones“ startete Cassandra Clare ein riesiges Urban-Fantasy-Universum, das auf BookTok bis heute eine riesige Fangemeinde hat.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Reihe von Cassandra Clare dreht sich um Schattenjäger in New York?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das typische Kennzeichen des BookTok-Tropes „Forced Proximity“?', 'Figuren reisen in die Vergangenheit', 'Figuren sitzen zwangsweise zusammen fest', 'Figuren tauschen heimlich die Rollen', 'Figuren schreiben anonyme Briefe', 'B', 'medium', 'Ob eingeschneit in einer Berghütte oder auf gemeinsamer Mission – bei Forced Proximity können sich zwei Figuren einfach nicht aus dem Weg gehen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das typische Kennzeichen des BookTok-Tropes „Forced Proximity“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher satirische Hit von R. F. Kuang handelt vom Diebstahl eines Manuskripts?', 'Babel', 'Atlas Six', 'Yellowface', 'Fourth Wing', 'C', 'medium', '„Yellowface“ nimmt die moderne Buchbranche, Bestsellerlisten und Social-Media-Shitstorms herrlich scharfsinnig aufs Korn.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher satirische Hit von R. F. Kuang handelt vom Diebstahl eines Manuskripts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es auf BookTok, wenn ein Leser zwei Buchfiguren unbedingt als Paar sehen möchte?', 'Spoilern', 'Tabben', 'Bingen', 'Shippen', 'D', 'medium', '„Shippen“ kommt von „relationship“ – und oft kombinieren Fans dafür sogar beide Namen zu einem gemeinsamen Ship-Namen!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es auf BookTok, wenn ein Leser zwei Buchfiguren unbedingt als Paar sehen möchte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Bonnie Garmus handelt von einer Chemikerin mit eigener Kochshow?', 'Eine Frage der Chemie', 'Die Formel des Glücks', 'Das Rezept der Zeit', 'Die Kunst des Kochens', 'A', 'medium', 'Elizabeth Zott nutzt ihre TV-Kochshow in „Eine Frage der Chemie“ (Lessons in Chemistry), um Frauen Mut und Naturwissenschaften näherzubringen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Bonnie Garmus handelt von einer Chemikerin mit eigener Kochshow?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Begriff beschreibt auf BookTok ein Buch mit extrem rasantem Tempo, das man in einem Rutsch durchliest?', 'Slow Burn', 'Fast Paced', 'Soft Magic', 'Low Stakes', 'B', 'medium', 'Fast-Paced-Romane lassen kaum Zeit zum Luft holen und wechseln rasant von einer spannenden Szene zur nächsten.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Begriff beschreibt auf BookTok ein Buch mit extrem rasantem Tempo, das man in einem Rutsch durchliest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Jugendroman von Stephen Chbosky besteht ganz aus Briefen an einen Freund?', 'All die perfekten Tage', 'Der Fänger im Roggen', 'Das also ist mein Leben', 'Tote Mädchen lügen nicht', 'C', 'medium', '„Das also ist mein Leben“ (The Perks of Being a Wallflower) begleitet den schüchternen Charlie durch sein erstes Highschool-Jahr.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Jugendroman von Stephen Chbosky besteht ganz aus Briefen an einen Freund?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die beliebte BookTok-Idee, ein Buch am Jahresende in ein Glas voller kleiner Zettel zu ziehen?', 'Quote Box', 'Book Club', 'Shelf Game', 'TBR Jar', 'D', 'medium', 'Wenn man sich bei einem riesigen SuB nicht entscheiden kann, zieht man einfach zufällig einen Buchtitel aus dem „TBR Jar“ (Lese-Glas).'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die beliebte BookTok-Idee, ein Buch am Jahresende in ein Glas voller kleiner Zettel zu ziehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Jennifer Niven erzählt von Violet und Finch auf einem Schulturm?', 'All die perfekten Tage', 'Am Ende sterben wir', 'Bevor die Welt endet', 'Fünf Schritte zu dir', 'A', 'medium', '„All die verdammt perfekten Tage“ (All the Bright Places) behandelt einfühlsam Freundschaft, Trauer und den Wert jedes einzelnen Tages.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Jennifer Niven erzählt von Violet und Finch auf einem Schulturm?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok ein „Character-Driven“-Roman im Unterschied zu einem „Plot-Driven“-Roman?', 'Es gibt nur eine einzige Figur', 'Die Figuren stehen über der Action', 'Die Figuren fahren viel Auto', 'Das Buch hat keinen roten Faden', 'B', 'medium', 'In Character-Driven-Büchern stehen die innere Entwicklung, Gedanken und Beziehungen der Figuren klar im Mittelpunkt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok ein „Character-Driven“-Roman im Unterschied zu einem „Plot-Driven“-Roman?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Fantasy-Autor ist auf BookTok für sein riesiges „Cosmere“-Universum bekannt?', 'Patrick Rothfuss', 'George R. R. Martin', 'Brandon Sanderson', 'Joe Abercrombie', 'C', 'medium', 'Brandon Sanderson ist berühmt für seine extrem durchdachten Magiesysteme und sein unglaublich hohes Schreibtempo.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Fantasy-Autor ist auf BookTok für sein riesiges „Cosmere“-Universum bekannt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es, wenn ein Buch auf Deutsch einen völlig anderen Titel trägt?', 'Doppelband', 'Sonderausgabe', 'Erstauflage', 'Titeländerung', 'D', 'medium', 'So wurde aus „Legends & Lattes“ im Deutschen „Magie und Milchschaum“ und aus „The Love Hypothesis“ „Die Unwahrscheinlichkeit von Liebe“.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es, wenn ein Buch auf Deutsch einen völlig anderen Titel trägt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Dual POV“ bei modernen BookTok-Romanen?', 'Zwei Figuren erzählen abwechselnd', 'Das Buch hat zwei verschiedene Enden', 'Zwei Autoren schreiben gemeinsam', 'Die Story spielt in zwei Zeitaltern', 'A', 'medium', 'Bei Dual POV (Point of View) wechseln sich die Perspektiven zweier Hauptfiguren ab, sodass man die Gedanken beider Seiten kennt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Dual POV“ bei modernen BookTok-Romanen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Thriller-Autor ist für „Die Therapie“ und „Das Paket“ berühmt?', 'Marc-Uwe Kling', 'Sebastian Fitzek', 'Frank Schätzing', 'Andreas Eschbach', 'B', 'medium', 'Sebastian Fitzek ist bekannt für kurze Kapitel, fiese Cliffhanger und überraschende Wendungen am Ende jedes Buches.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Thriller-Autor ist für „Die Therapie“ und „Das Paket“ berühmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok der Unterschied zwischen „Hard Magic“ und „Soft Magic“ in der Fantasy?', 'Hard Magic ist böse, Soft Magic gut', 'Hard Magic wirkt nur bei Vollmond', 'Hard Magic folgt klaren, festen Regeln', 'Soft Magic funktioniert ohne Zauberstab', 'C', 'medium', 'Bei Hard Magic (wie bei Brandon Sanderson) kennt der Leser genau die Regeln und Grenzen der Magie – Soft Magic bleibt geheimnisvoller.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok der Unterschied zwischen „Hard Magic“ und „Soft Magic“ in der Fantasy?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Jugendreihe von Kiera Cass spielt bei einem königlichen Casting um Prinz Maxon?', 'Red Queen', 'Shatter Me', 'Elfenkrone', 'Selection', 'D', 'medium', '„Selection“ verbindet royale Kleider, Palast-Intrigen und eine dystopische Welt und ist seit Jahren ein riesiger YA-Liebling.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Jugendreihe von Kiera Cass spielt bei einem königlichen Casting um Prinz Maxon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was versteht man auf BookTok unter dem Begriff „Book Swap“?', 'Gegenseitiges Tauschen von Büchern', 'Verkaufen von signierten Ausgaben', 'Umschreiben eines schlechten Endes', 'Tauschen von Buchumschlägen', 'A', 'medium', 'Bei einem Book Swap tauschen Freunde oder Community-Mitglieder ihre bereits gelesenen Bücher – nachhaltig und kostenlos!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was versteht man auf BookTok unter dem Begriff „Book Swap“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Fantasy-Autor schrieb die gefeierte Buch-Magie-Reihe „Die Seiten der Welt“?', 'Frank Schätzing', 'Kai Meyer', 'Markus Heitz', 'Walter Moers', 'B', 'medium', 'In Kai Meyers Trilogie rund um Furia Faerfax spielen magische Bücher, Papierfalter und geheime Bibliotheken die Hauptrolle.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Fantasy-Autor schrieb die gefeierte Buch-Magie-Reihe „Die Seiten der Welt“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok eine „Content Warning“ (bzw. Triggerwarnung) am Anfang eines Buches?', 'Eine Liste aller Hauptfiguren', 'Eine kurze Zusammenfassung von Band 1', 'Ein Hinweis auf sensible Themen im Buch', 'Ein Gutschein für das nächste Buch', 'C', 'medium', 'In der BookTok-Community gelten transparente Content Warnings als wichtiges Zeichen von Rücksichtnahme gegenüber den Lesern.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok eine „Content Warning“ (bzw. Triggerwarnung) am Anfang eines Buches?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Delia Owens über das Marschmädchen Kya wurde ein Millionen-Hit?', 'Wo der Wind singt', 'Am Ufer des Flusses', 'Das Geheimnis der Sümpfe', 'Der Gesang der Flusskrebse', 'D', 'medium', '„Der Gesang der Flusskrebse“ (Where the Crawdads Sing) verbindet Naturbeschreibungen, Erwachsenwerden und einen mysteriösen Kriminalfall.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Delia Owens über das Marschmädchen Kya wurde ein Millionen-Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Erin Morgenstern spielt in einem magischen Schwarz-Weiß-Zirkus?', 'Der Nachtzirkus', 'Der Sternenzirkus', 'Der Schattenmarkt', 'Die Nebelbühne', 'A', 'medium', '„Der Nachtzirkus“ (The Night Circus) ist auf BookTok berühmt für seine zauberhafte Atmosphäre und das magische Duell zweier junger Zauberer.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Erin Morgenstern spielt in einem magischen Schwarz-Weiß-Zirkus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der beliebte BookTok-Trope „Academic Rivals“?', 'Schüler kämpfen gegen Lehrer', 'Zwei wetteifern um Bestnoten', 'Zwei Schulen fusionieren bald', 'Studenten gründen eine Band', 'B', 'medium', 'Bei Academic Rivals liefern sich zwei superkluge Figuren spannende Wortgefechte um den ersten Platz im Jahrgang oder ein Stipendium.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der beliebte BookTok-Trope „Academic Rivals“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Fantasy-Autorin schrieb die auf BookTok gefeierte „GötterFunke“-Reihe?', 'Laura Kneidl', 'Stella Tack', 'Marah Woolf', 'Julia Dippel', 'C', 'medium', 'Marah Woolf gehört zu den erfolgreichsten deutschen Fantasy-Autorinnen und startete ihre Karriere ursprünglich im Self-Publishing.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Fantasy-Autorin schrieb die auf BookTok gefeierte „GötterFunke“-Reihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Besondere an einem „Epistolary Novel“ (Briefroman), einem wiederentdeckten BookTok-Liebling?', 'Er hat keine wörtliche Rede', 'Er spielt immer im Mittelalter', 'Er endet mit einem Gedicht', 'Er besteht aus Briefen oder Chats', 'D', 'medium', 'Moderne Briefromane nutzen Briefe, Tagebücher, E-Mails, Podcasts oder Chatverläufe, um die Geschichte besonders nahbar zu erzählen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Besondere an einem „Epistolary Novel“ (Briefroman), einem wiederentdeckten BookTok-Liebling?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Hit von Casey McQuiston handelt vom US-Präsidentensohn und einem Prinzen?', 'Royal Blue', 'American Royals', 'Crown of Midnight', 'The Royal We', 'A', 'medium', 'Im englischen Original heißt der witzige, herzerwärmende Roman „Red, White & Royal Blue“ und wurde ebenfalls erfolgreich verfilmt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Hit von Casey McQuiston handelt vom US-Präsidentensohn und einem Prinzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man auf BookTok als „Book Slump Cure“?', 'Eine Pause von sozialen Medien', 'Ein leichtes Buch gegen Leseflauten', 'Eine Brille zum schnelleren Lesen', 'Eine Tasse starken schwarzen Kaffee', 'B', 'medium', 'Kurze, witzige oder extrem spannende Bücher helfen oft dabei, nach einer Leseflaute wieder Schwung zu bekommen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man auf BookTok als „Book Slump Cure“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Autorin begeisterte mit dem Jugendthriller „Erebos“ über ein unheimliches Computerspiel?', 'Sebastian Fitzek', 'Andreas Eschbach', 'Ursula Poznanski', 'Kai Meyer', 'C', 'medium', 'Die österreichische Autorin Ursula Poznanski begeisterte mit dem Jugendthriller „Erebos“ eine ganze Generation von Lesern.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Autorin begeisterte mit dem Jugendthriller „Erebos“ über ein unheimliches Computerspiel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit „Aesthetic Video“ rund um ein Buch gemeint?', 'Eine sachliche Preisübersicht', 'Ein Interview mit dem Verlag', 'Eine Vorlesung über Grammatik', 'Ein stimmungsvoller Bild-Clip zum Buch', 'D', 'medium', 'Mit passender Musik, kurzen Zitaten und stimmungsvollen Bildern fangen Aesthetic-Videos das genaue Gefühl eines Buches in Sekunden ein.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit „Aesthetic Video“ rund um ein Buch gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Buch von Lynn Painter handelt von Liz Buxbaum, die das perfekte Abschlussball-Date sucht?', 'Better Than the Movies', 'The Summer I Turned', 'To All the Boys Before', 'Today Tonight Tomorrow', 'A', 'medium', '„Better Than the Movies“ ist eine charmante Liebeserklärung an klassische romantische Komödien und ein riesiger YA-BookTok-Liebling.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Buch von Lynn Painter handelt von Liz Buxbaum, die das perfekte Abschlussball-Date sucht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man es in der Buchcommunity, wenn man ein Buch komplett ohne vorherige Infos oder Klappentext liest?', 'Speed Reading', 'Going in Blind', 'Skim Reading', 'Shadow Reading', 'B', 'medium', 'Gerade bei Thrillern oder Büchern mit berühmten Twists empfehlen BookToker oft „Going in Blind“, damit man völlig unvoreingenommen liest.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man es in der Buchcommunity, wenn man ein Buch komplett ohne vorherige Infos oder Klappentext liest?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Jugendreihe von Rick Riordan über griechische Götter boomt wieder auf BookTok?', 'Magnus Chase', 'Kane-Chroniken', 'Percy Jackson', 'Apollos Reise', 'C', 'medium', 'Percy Jackson, Annabeth und Grover in Camp Half-Blood gehören zu den meistgeliebten Kinder- und Jugendbuchfiguren auf TikTok.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Jugendreihe von Rick Riordan über griechische Götter boomt wieder auf BookTok?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok der Unterschied zwischen einem „Plot Hole“ und einem „Plot Twist“?', 'Ein Plot Hole ist das beste Kapitel', 'Ein Plot Hole ist eine geheime Tür', 'Beide Begriffe bedeuten dasselbe', 'Ein Plot Hole ist ein Logikfehler', 'D', 'medium', 'Während ein Plot Twist eine gewollte Überraschung ist, bezeichnet ein Plot Hole eine unlogische Lücke in der Geschichte.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok der Unterschied zwischen einem „Plot Hole“ und einem „Plot Twist“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die beiden Drachen, mit denen sich Violet Sorrengail in Rebecca Yarros’ „Fourth Wing“ verbindet?', 'Tairn und Andarna', 'Sgaeyl und Deigh', 'Codagh und Baide', 'Teine und Aotrom', 'A', 'hard', 'Dass eine Reiterin sich gleich mit zwei Drachen – dem mächtigen schwarzen Tairn und der goldenen Andarna – verbindet, gilt als historische Sensation.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die beiden Drachen, mit denen sich Violet Sorrengail in Rebecca Yarros’ „Fourth Wing“ verbindet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der legendäre Titel des siebten und letzten Bandes von Sarah J. Maas’ „Throne of Glass“-Reihe?', 'Heir of Fire', 'Kingdom of Ash', 'Queen of Shadows', 'Empire of Storms', 'B', 'hard', '„Kingdom of Ash“ (Herrscherin über Asche und Zorn) bringt die epische Geschichte von Aelin Galathynius nach fast 1.000 Seiten zum Finale.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der legendäre Titel des siebten und letzten Bandes von Sarah J. Maas’ „Throne of Glass“-Reihe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der Todes-Anrufdienst in Adam Silveras „Am Ende sterben wir sowieso“?', 'Last-Call', 'Final-Bell', 'Death-Cast', 'End-Line', 'C', 'hard', 'Death-Cast ruft Menschen kurz nach Mitternacht an, um ihnen mitzuteilen, dass sie innerhalb der nächsten 24 Stunden sterben werden.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der Todes-Anrufdienst in Adam Silveras „Am Ende sterben wir sowieso“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das winzige Tokioter Café in „Bevor der Kaffee kalt wird“?', 'Café Sakura-San', 'Café Hikari-Ya', 'Café Mirai-Do', 'Funiculi Funicula', 'D', 'hard', 'Das kleine Keller-Café trägt den Namen des bekannten neapolitanischen Volksliedes „Funiculì, Funiculà“.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das winzige Tokioter Café in „Bevor der Kaffee kalt wird“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr vergab TikTok erstmals die deutschen „TikTok Book Awards“?', '2023', '2020', '2019', '2025', 'A', 'hard', 'Seit 2023 zeichnet TikTok auf der Frankfurter Buchmesse jährlich unter anderem den BookTok-Bestseller, Creator und Buchhandlung des Jahres aus.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr vergab TikTok erstmals die deutschen „TikTok Book Awards“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher schwer bewachten Festung planen die Krähen ihren großen Einbruch?', 'Die Festung Ravka', 'Der Eishof in Fjerda', 'Die Stadt Novyi Zem', 'Der Palast Shu Han', 'B', 'hard', 'Kaz Brekkers Crew startet zwar in Ketterdam, doch ihr schier unmöglicher Einbruch führt sie in die schwer bewachte Festung des Eishofs in Fjerda!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher schwer bewachten Festung planen die Krähen ihren großen Einbruch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Spruch der Krähen steht auf unzähligen BookTok-Lesezeichen?', 'Kein Sturm, kein Fall', 'Keine Angst, kein Halt', 'Keine Trauer, kein Begräbnis', 'Keine Krone, kein Thron', 'C', 'hard', '„No mourners, no funerals“ – im Deutschen „Keine Trauer, kein Begräbnis“ – ist der Glückwunsch der Diebesbande vor jedem gefährlichen Auftrag.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Spruch der Krähen steht auf unzähligen BookTok-Lesezeichen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem US-Bundesstaat liegt das riesige, rätselhafte Anwesen Hawthorne House aus „The Inheritance Games“?', 'Boston', 'Chicago', 'Seattle', 'Texas', 'D', 'hard', 'Hawthorne House liegt im US-Bundesstaat Texas – ein riesiges Herrenhaus voller Geheimgänge, Bibliotheken und Rätsel.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem US-Bundesstaat liegt das riesige, rätselhafte Anwesen Hawthorne House aus „The Inheritance Games“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das 2025 erschienene „Panem“-Prequel von Suzanne Collins über Haymitch Abernathy?', 'Der Tag bricht an', 'Die Nacht der Asche', 'Das Echo der Arena', 'Der Ruf des Spottölpels', 'A', 'hard', '„Die Tribute von Panem L – Der Tag bricht an“ (Sunrise on the Reaping) erzählt von den 50. Hungerspielen (dem zweiten Jubel-Jubiläum).'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das 2025 erschienene „Panem“-Prequel von Suzanne Collins über Haymitch Abernathy?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man ein ungeöffnetes, noch eingeschweißtes Sammlerbuch im Fachjargon?', 'Erstlesung', 'Originalverpackt', 'Schnittschutz', 'Buchbindung', 'B', 'hard', 'Manche Sammler kaufen begehrte Farbschnitt-Erstauflagen sogar doppelt: eine zum Lesen und eine makellose fürs Regal!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man ein ungeöffnetes, noch eingeschweißtes Sammlerbuch im Fachjargon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine Café, das Viv in Travis Baldrees Cozy-Fantasy eröffnet?', 'Bean & Blade', 'Cup & Sword', 'Legends & Lattes', 'Roast & Runes', 'C', 'hard', 'Viv hängt ihr Schwert an den Nagel und bringt in der Stadt Thune das dort noch völlig unbekannte Getränk Kaffee groß raus!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine Café, das Viv in Travis Baldrees Cozy-Fantasy eröffnet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der echte Geburtsname der Assassinin Celaena Sardothien aus Sarah J. Maas’ „Throne of Glass“?', 'Feyre Archeron', 'Bryce Quinlan', 'Manon Blackbeak', 'Aelin Galathynius', 'D', 'hard', 'Aelin Ashryver Galathynius ist die verschollene Erbin des Königreichs Terrasen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der echte Geburtsname der Assassinin Celaena Sardothien aus Sarah J. Maas’ „Throne of Glass“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Erin Morgenstern spielt in einer geheimen Hafen-Bibliothek?', 'Das Sternenlose Meer', 'Der alte Nachtzirkus', 'Die Mitternachtswelt', 'Die Schattenbibliothek', 'A', 'hard', 'In „Das Sternenlose Meer“ (The Starless Sea) entdeckt Student Zachary ein Buch, in dem eine Szene aus seiner eigenen Kindheit steht.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Erin Morgenstern spielt in einer geheimen Hafen-Bibliothek?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der berühmte alte Spruch über das Verbot, beim Lesen die Buchseiten oben umzuknicken?', 'Katzenpfoten', 'Eselsohren', 'Fuchsschwänze', 'Hasenohren', 'B', 'hard', 'Auf BookTok sorgt kaum ein Thema für so hitzige Debatten wie Eselsohren (Dog-Ears) und das Knicken des Buchrückens (Spine Cracking).'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der berühmte alte Spruch über das Verbot, beim Lesen die Buchseiten oben umzuknicken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der fiktive Ferienort in Jenny Hans „Der Sommer, als ich schön wurde“?', 'Sunny Beach', 'Coral Bay', 'Cousins Beach', 'Harbor Point', 'C', 'hard', 'In Cousins Beach verbringen die Familien Conklin und Fisher jeden Sommer im großen Strandhaus.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der fiktive Ferienort in Jenny Hans „Der Sommer, als ich schön wurde“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche vier Brüder stehen im Herrenhaus von „The Inheritance Games“ im Zentrum?', 'Die Black-Brüder', 'Die Sinclair-Brüder', 'Die Beaufort-Brüder', 'Die Hawthorne-Brüder', 'D', 'hard', 'Nash, Grayson, Jameson und Xander Hawthorne wurden von ihrem Großvater ihr ganzes Leben lang auf Rätsel und Spiele trainiert.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche vier Brüder stehen im Herrenhaus von „The Inheritance Games“ im Zentrum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche bekannte Online-Plattform nutzen Buchblogger, um vorab digitale Leseexemplare anzufragen?', 'NetGalley', 'LovelyBooks', 'StoryGraph', 'Wattpad', 'A', 'hard', 'Auf NetGalley stellen Verlage vorab digitale Rezensionsexemplare für Blogger, Buchhändler und Bibliothekare bereit.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche bekannte Online-Plattform nutzen Buchblogger, um vorab digitale Leseexemplare anzufragen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Schreibplattform brachte spätere BookTok-Hits wie „After“ hervor?', 'Goodreads', 'Wattpad', 'Substack', 'Medium', 'B', 'hard', 'Auf Wattpad veröffentlichen Hobby-Autoren ihre Geschichten kapitelweise kostenlos – viele Verlage suchen dort gezielt nach neuen Talenten.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Schreibplattform brachte spätere BookTok-Hits wie „After“ hervor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der beliebte deutschsprachige Buch-Community-Treffpunkt, der jährlich den „Community Award“ vergibt?', 'Buchtreff', 'Lesekreis', 'LovelyBooks', 'Seitenblick', 'C', 'hard', 'Auf LovelyBooks organisieren Leser und Verlage seit 2006 große Leserunden und küren jedes Jahr die Lieblingsbücher der Community.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der beliebte deutschsprachige Buch-Community-Treffpunkt, der jährlich den „Community Award“ vergibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Taylor Jenkins Reid spielt auf einer großen 80er-Sommerparty?', 'Carrie Soto Is Back', 'Daisy Jones & The Six', 'Evelyn Hugo', 'Malibu Rising', 'D', 'hard', '„Malibu Rising“ verbindet Familiendrama, Surfkultur und Hollywood-Glamour – und enthält kleine Gastauftritte aus Reids anderen Romanen!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Taylor Jenkins Reid spielt auf einer großen 80er-Sommerparty?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das dritte Buch von Rebecca Yarros’ „Empyrean“-Reihe nach „Fourth Wing“ und „Iron Flame“?', 'Onyx Storm', 'Shadow Wing', 'Silver Storm', 'Obsidian Flame', 'A', 'hard', '„Onyx Storm“ erschien im Januar 2025 weltweit gleichzeitig und löste Mitternachts-Verkaufspartys in tausenden Buchhandlungen aus.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das dritte Buch von Rebecca Yarros’ „Empyrean“-Reihe nach „Fourth Wing“ und „Iron Flame“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher magische Ort in Holly Blacks „Elfenkrone“ ist die Heimat der mächtigen Elfenhöfe?', 'Prythian', 'Elfhame', 'Terrasen', 'Ketterdam', 'B', 'hard', 'Auf den Inseln von Elfhame gilt eine wichtige goldene Regel: Elfen können zwar nicht direkt lügen, aber meisterhaft täuschen!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher magische Ort in Holly Blacks „Elfenkrone“ ist die Heimat der mächtigen Elfenhöfe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die gefährliche, lehrerfreie Zauberschule in Naomi Noviks Fantasy-Trilogie?', 'Basgiath', 'Ilvermorny', 'Die Scholomance', 'Brakebills', 'C', 'hard', 'Die Scholomance hat überhaupt keine Lehrer – die magische Schule selbst verteilt Hausaufgaben, während Monster in den Gängen lauern!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die gefährliche, lehrerfreie Zauberschule in Naomi Noviks Fantasy-Trilogie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit dem Begriff „Headcanon“ gemeint?', 'Die offizielle Landkarte im Buch', 'Das allererste Kapitel eines Romans', 'Ein offizielles Interview der Autorin', 'Eine eigene Fan-Theorie über Figuren', 'D', 'hard', 'Ein Headcanon existiert nur im Kopf der Fans, passt aber so gut zu den Figuren, dass man es für sich selbst als wahr annimmt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit dem Begriff „Headcanon“ gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Pierce Brown spielt auf dem Mars in einer nach Farben getrennten Welt?', 'Red Rising', 'Red Queen', 'Dune', 'Scythe', 'A', 'hard', '„Red Rising“ wird auf BookTok oft als epische Mischung aus „Die Tribute von Panem“ und Weltraum-Abenteuer empfohlen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Pierce Brown spielt auf dem Mars in einer nach Farben getrennten Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Sci-Fi-Trilogie von Neal Shusterman handelt von Hütern des Todes in der Zukunft?', 'Arc of Time', 'Scythe', 'Maze Runner', 'Legend', 'B', 'hard', 'In „Scythe – Die Hüter des Todes“ werden Citra und Rowan wider Willen in die Ausbildung zu einem Scythe aufgenommen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Sci-Fi-Trilogie von Neal Shusterman handelt von Hütern des Todes in der Zukunft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das fiktive College in Vermont in Donna Tartts „Die geheime Geschichte“?', 'Welton Academy', 'Maxton Hall', 'Hampden College', 'Brideshead Hall', 'C', 'hard', 'Hampden College wurde von Donna Tartts eigener Studienzeit am Bennington College in Vermont inspiriert.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das fiktive College in Vermont in Donna Tartts „Die geheime Geschichte“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die unsterblichen Bewohner von Prythian in „Das Reich der sieben Höfe“?', 'Grisha', 'Schattenjäger', 'Nephilim', 'Fae', 'D', 'hard', 'Die High Fae herrschen über sieben verschiedene Höfe – darunter der Hof des Frühlings, des Sommers und der Nacht.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die unsterblichen Bewohner von Prythian in „Das Reich der sieben Höfe“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok der Fachbegriff „Retelling“?', 'Neuinterpretation eines Mythos oder Märchens', 'Zusammenfassung eines Buches in 60 Sekunden', 'Übersetzung eines Romans in eine neue Sprache', 'Verfilmung eines Buches für das Kino', 'A', 'hard', 'Viele BookTok-Hits sind Retellings – etwa „Das Lied des Achill“ (Ilias), „Circe“ (Odyssee) oder „Wie die Ruhe vor dem Sturm“ (Märchen).'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok der Fachbegriff „Retelling“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Andy Weir handelt von einem Mann, der ohne Erinnerung im All erwacht?', 'Artemis', 'Der Astronaut', 'Sternenmeer', 'Marsianer', 'B', 'hard', '„Der Astronaut“ (Project Hail Mary) gilt auf BookTok als einer der beliebtesten, witzigsten und herzerwärmendsten Sci-Fi-Romane der letzten Jahre.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Andy Weir handelt von einem Mann, der ohne Erinnerung im All erwacht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Bei welchem BookTok-Trend empfehlen zwölf Freunde je ein Buch für jeden Monat?', 'Book Bingo', 'Shelf Sprint', '12 Friends 12 Books', 'Page Marathon', 'C', 'hard', 'Bei der beliebten Challenge „12 Friends, 12 Books“ (oder 12 Books for 12 Months) empfiehlt jeder Freund genau ein Buch für einen Monat im Jahr!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Bei welchem BookTok-Trend empfehlen zwölf Freunde je ein Buch für jeden Monat?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Fantasy-Epos von Cornelia Funke dreht sich um den Vorleser und Buchbinder Mo?', 'Drachenreiter', 'Reckless', 'Herr der Diebe', 'Tintenherz', 'D', 'hard', 'In „Tintenherz“ kann Mo Figuren beim lauten Vorlesen buchstäblich aus Büchern heraus in die echte Welt lesen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Fantasy-Epos von Cornelia Funke dreht sich um den Vorleser und Buchbinder Mo?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was unterscheidet eine Flexcover-Ausgabe von einem klassischen Hardcover?', 'Biegsamer, festerer Einband', 'Einband aus dünnem Stoff', 'Keine eigenen Seitenzahlen', 'Doppelt so dickes Papier', 'A', 'hard', 'Flexcover (oder Klappenbroschur) liegt genau zwischen festem Hardcover und leichtem Taschenbuch und ist besonders robust für unterwegs.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was unterscheidet eine Flexcover-Ausgabe von einem klassischen Hardcover?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von V. E. Schwab spielt in vier parallelen Versionen von London?', 'Addie LaRues Leben', 'Vier Farben der Magie', 'Gallants Geheimnis', 'Vicious und Rache', 'B', 'hard', 'In „Vier Farben der Magie“ (A Darker Shade of Magic) gibt es das Graue, das Rote, das Weiße und das versunkene Schwarze London.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von V. E. Schwab spielt in vier parallelen Versionen von London?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Buchgestaltung die dekorativen bedruckten Seiten ganz vorne und hinten im Buchdeckel?', 'Buchrücken', 'Kapitalband', 'Vorsatzpapier', 'Schmutztitel', 'C', 'hard', 'Bei modernen BookTok-Sonderausgaben sind die Vorsatzpapiere (Endpapers) oft aufwendig mit Landkarten oder Charakter-Illustrationen bedruckt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Buchgestaltung die dekorativen bedruckten Seiten ganz vorne und hinten im Buchdeckel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Gabrielle Zevin begleitet zwei Freunde über 30 Jahre als Gamedesigner?', 'Die kleine Buchhandlung am Hafen', 'Der nächste geheime Spiellevel', 'Pixel, Träume und große Herzen', 'Morgen, morgen und wieder morgen', 'D', 'hard', '„Morgen, morgen und wieder morgen“ (Tomorrow, and Tomorrow, and Tomorrow) gewann den Goodreads Choice Award für Belletristik.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Gabrielle Zevin begleitet zwei Freunde über 30 Jahre als Gamedesigner?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok mit dem Begriff „Book Nook“ gemeint?', 'Miniatur-Szene im Bücherregal', 'Kleines Café im Buchladen', 'Digitales Lesezeichen im Buch', 'Gemütliche Ecke auf dem Sofa', 'A', 'hard', 'Ein Book Nook wird zwischen zwei Bücher ins Regal geschoben und zeigt im Kleinformat etwa eine magische Gasse oder eine alte Bibliothek.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok mit dem Begriff „Book Nook“ gemeint?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Thriller von Gillian Flynn machte den unzuverlässigen Erzähler weltberühmt?', 'Girl on the Train', 'Gone Girl', 'Sharp Objects', 'The Silent Patient', 'B', 'hard', 'In „Gone Girl – Das perfekte Opfer“ wechselt die Perspektive zwischen Ehemann Nick und den Tagebucheinträgen seiner verschwundenen Frau Amy.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Thriller von Gillian Flynn machte den unzuverlässigen Erzähler weltberühmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Fantasy-Autor schrieb „Der Name des Windes“ über den Musiker Kvothe?', 'Brandon Sanderson', 'Scott Lynch', 'Patrick Rothfuss', 'Robin Hobb', 'C', 'hard', 'Fans warten seit über einem Jahrzehnt sehnsüchtig auf den dritten und abschließenden Band der Königsmörder-Chronik („The Doors of Stone“).'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Fantasy-Autor schrieb „Der Name des Windes“ über den Musiker Kvothe?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bezeichnet man in der Buchwelt als „Blurbing“ bzw. einen „Blurb“ auf dem Buchcover?', 'Einen Druckfehler auf der Rückseite', 'Ein verstecktes Bild im Farbschnitt', 'Die genaue Seitenzahl im Impressum', 'Ein kurzes Lob-Zitat berühmter Autoren', 'D', 'hard', 'Ein Blurb (Empfehlungszitat) von bekannten Bestseller-Autoren auf dem Cover soll sofort Vertrauen und Neugier wecken.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bezeichnet man in der Buchwelt als „Blurbing“ bzw. einen „Blurb“ auf dem Buchcover?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Kerstin Gier spielt in einem Haus voller sprechender Wasserspeier?', 'Vergissmeinnicht', 'Rubinrot', 'Silber', 'Wolkenschloss', 'A', 'hard', 'In der „Vergissmeinnicht“-Trilogie entdecken Quinn und Matilda eine geheime, fantastische Welt direkt hinter unserer Realität.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Kerstin Gier spielt in einem Haus voller sprechender Wasserspeier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Dystopie von Marie Lu spielt im zukünftigen Los Angeles rund um June und Day?', 'Shatter Me', 'Legend', 'Divergent', 'Red Queen', 'B', 'hard', '„Legend – Fallender Himmel“ war ein großer YA-Bestseller und wird auf BookTok oft Fans von „Panem“ empfohlen.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Dystopie von Marie Lu spielt im zukünftigen Los Angeles rund um June und Day?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die fast leere Seite ganz vorne im Buch, auf der nur der Titel steht?', 'Impressum', 'Inhaltsseite', 'Schmutztitel', 'Buchblock', 'C', 'hard', 'Der Schmutztitel (Vortitel) schützte früher vor dem Binden die eigentliche Titelseite vor Staub und Schmutz in der Druckerei.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die fast leere Seite ganz vorne im Buch, auf der nur der Titel steht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher historische Roman von Kristin Hannah über Krankenschwestern war 2024 ein Hit?', 'Die Nachtigall', 'Die vier Winde', 'Immer für dich da', 'Die Frauen', 'D', 'hard', '„Die Frauen“ (The Women) begeisterte Millionen Leserinnen weltweit und gewann den Goodreads Choice Award für historische Romane.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher historische Roman von Kristin Hannah über Krankenschwestern war 2024 ein Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok ein „Mood Reader“?', 'Man wählt Bücher spontan nach Stimmung', 'Man liest immer genau nach festem Plan', 'Man liest nur bei Regenwetter am Fenster', 'Man bewertet Bücher nur mit Emojis', 'A', 'hard', 'Während Planer feste Monats-TBRs abarbeiten, greifen Mood Reader immer genau zu dem Genre, worauf sie in diesem Moment Lust haben.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok ein „Mood Reader“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das kleine Stoffbändchen, das oben und unten am Buchrücken zwischen Einband und Buchblock klebt?', 'Lesebändchen', 'Kapitalband', 'Schutzband', 'Rückenband', 'B', 'hard', 'Früher verstärkte das Kapitalband die Bindung beim Herausziehen aus dem Regal – heute ist es vor allem ein edles Qualitätsdetail bei Hardcovern.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das kleine Stoffbändchen, das oben und unten am Buchrücken zwischen Einband und Buchblock klebt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches beliebte Buch von TJ Klune erzählt von einem geheimnisvollen Teehaus an der Grenze zum Jenseits?', 'Die Mitternachtsbibliothek', 'Bevor der Kaffee kalt wird', 'Under the Whispering Door', 'Magie und Milchschaum', 'C', 'hard', 'Im Deutschen erschien der berührende Cozy-Fantasy-Roman als „Das unglaubliche Leben des Wallace Price“.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches beliebte Buch von TJ Klune erzählt von einem geheimnisvollen Teehaus an der Grenze zum Jenseits?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Regel sorgt dafür, dass neue Bücher in Deutschland überall gleich viel kosten?', 'Buchsteuer', 'Verlagsrecht', 'Ladenpflicht', 'Buchpreisbindung', 'D', 'hard', 'Die gesetzliche Buchpreisbindung schützt kleine, unabhängige Buchhandlungen vor ruinösen Rabattschlachten großer Online-Konzerne.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Regel sorgt dafür, dass neue Bücher in Deutschland überall gleich viel kosten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von Fredrik Backman über einen grummeligen Rentner rührt BookTok?', 'Ein Mann namens Ove', 'Der Hundertjährige', 'Die kleine Buchhandlung', 'Das Haus am See', 'A', 'hard', '„Ein Mann namens Ove“ bringt Leser gleichzeitig zum Lachen und Weinen und wurde sowohl in Schweden als auch mit Tom Hanks verfilmt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von Fredrik Backman über einen grummeligen Rentner rührt BookTok?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok der Unterschied zwischen einer „Novella“ und einem regulären Roman?', 'Eine Novella ist immer ein Sachbuch', 'Eine Novella ist deutlich kürzer', 'Eine Novella hat keine Kapitel', 'Eine Novella erscheint nur als Hörbuch', 'B', 'hard', 'Viele Fantasy-Autoren veröffentlichen zwischen zwei Hauptbänden einer Reihe eine kurze Novella (etwa 100 bis 150 Seiten) aus Sicht einer Nebenfigur.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok der Unterschied zwischen einer „Novella“ und einem regulären Roman?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Buch von Anthony Doerr verwebt im Krieg die Wege eines blinden Mädchens?', 'Die junge Bücherdiebin von Berlin', 'Das leise Lied der Nachtigall', 'Alles Licht, das wir nicht sehen', 'Der geheime Brief aus Paris', 'C', 'hard', '„Alles Licht, das wir nicht sehen“ (All the Light We Cannot See) gewann den Pulitzer-Preis und wurde als Netflix-Miniserie verfilmt.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Buch von Anthony Doerr verwebt im Krieg die Wege eines blinden Mädchens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Roman von Markus Zusak wird aus der Sicht des Todes erzählt?', 'Der Junge im Pyjama', 'Am Ende sterben wir', 'Das Schicksal verrät', 'Die Bücherdiebin', 'D', 'hard', 'In „Die Bücherdiebin“ entdeckt die junge Liesel Meminger während des Zweiten Weltkriegs die tröstende Macht der Worte.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Roman von Markus Zusak wird aus der Sicht des Todes erzählt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was bedeutet der Begriff „Book Binding“ als beliebter kreativer DIY-Trend auf BookTok?', 'Taschenbücher selbst neu in Hardcover binden', 'Bücher mit buntem Band zusammenknoten', 'Zwei verschiedene Bücher zusammenkleben', 'Alte Seiten zu Geschenkpapier falten', 'A', 'hard', 'Viele Kreative binden ihre liebsten Taschenbücher auf BookTok in edles Buchleinen mit eigener Goldprägung zu einzigartigen Unikaten um.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was bedeutet der Begriff „Book Binding“ als beliebter kreativer DIY-Trend auf BookTok?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Sachbuch von Brianna Wiest nutzt einen Berg als Bild für Selbstsabotage?', 'Die 1%-Methode', 'The Mountain Is You', 'Ikigai für jeden Tag', 'Der Weg zum Gipfel', 'B', 'hard', '„The Mountain Is You“ (Wie du Selbstsabotage in Selbstmeisterschaft verwandelst) ging durch unzählige markierte Zitate auf BookTok viral.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Sachbuch von Brianna Wiest nutzt einen Berg als Bild für Selbstsabotage?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der bekannte US-Buchpreis für junge Erwachsene, der oft als „Oscar der Jugendliteratur“ gilt?', 'Pulitzer-Preis', 'Booker-Preis', 'Printz Award', 'Nobelpreis', 'C', 'hard', 'Der Michael L. Printz Award zeichnet jedes Jahr herausragende Jugendbücher aus – darunter etwa John Greens „Eine wie Alaska“.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der bekannte US-Buchpreis für junge Erwachsene, der oft als „Oscar der Jugendliteratur“ gilt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Roman von Susanna Clarke spielt in einem endlosen Haus voller Statuen?', 'Sternenmeer', 'Nachtzirkus', 'Geheimhaus', 'Piranesi', 'D', 'hard', '„Piranesi“ gewann den Women’s Prize for Fiction und gilt auf BookTok als einzigartiges, rätselhaftes Meisterwerk.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Roman von Susanna Clarke spielt in einem endlosen Haus voller Statuen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist auf BookTok der Fachbegriff „Bookish Burnout“?', 'Erschöpfung durch Lesedruck', 'Kaputter Akku beim E-Reader', 'Verbrennen eines Buches', 'Leeres Regal nach Ausmisten', 'A', 'hard', 'Wenn Leseziele, Rezensionen und Trends zu sehr nach Arbeit statt nach Spaß klingen, hilft oft eine bewusste Lesepause oder ein leichtes Lieblingsbuch.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist auf BookTok der Fachbegriff „Bookish Burnout“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Fantasy-Buch von Rachel Gillig nutzt ein Magiesystem aus zwölf Karten?', 'Divine Rivals', 'One Dark Window', 'Lightlark', 'Powerless', 'B', 'hard', '„One Dark Window“ (Die Schatten von Blunder) besticht durch ein originelles Magiesystem rund um zwölf mächtige Vorsehungs-Karten.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Fantasy-Buch von Rachel Gillig nutzt ein Magiesystem aus zwölf Karten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man den BookTok-Trend, ein ganzes Jahr lang keine neuen Bücher zu kaufen?', 'Book Fast', 'Shelf Detox', 'No-Buy-Year', 'Zero-Read', 'C', 'hard', 'Ein „No-Buy-Year“ für Bücher ist eine echte Geduldsprobe – vor allem, sobald die nächste große Buchmesse oder Farbschnitt-Ausgabe ansteht!'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man den BookTok-Trend, ein ganzes Jahr lang keine neuen Bücher zu kaufen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher neue Fantasy-Roman von Matt Haig von 2026 spielt an Bord eines Zeitreise-Zuges?', 'Die Mitternachtsbibliothek', 'Die Unmöglichkeit des Lebens', 'Der Schattenexpress', 'The Midnight Train', 'D', 'hard', 'In „The Midnight Train“ (2026) reist Wilbur an Bord eines magischen Zuges noch einmal zu den wichtigsten Momenten seines Lebens zurück.'
FROM public.topics t WHERE t.name = 'Booktok'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher neue Fantasy-Roman von Matt Haig von 2026 spielt an Bord eines Zeitreise-Zuges?'
);

COMMIT;
