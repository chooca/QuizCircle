-- 2 neue Spezialthemen: Nostalgie-Quiz & Deep-Lore (je 200 Fragen = 400 Fragen gesamt)

BEGIN;

-- Nostalgie-Quiz (200 Fragen)
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Nostalgie-Quiz', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine digitale Ei aus Japan musste man Ende der 90er ständig füttern und pflegen?', 'Tamagotchi', 'Furby', 'Game Boy', 'Polly Pocket', 'A', 'easy', 'Das 1996 von Bandai vorgestellte Tamagotchi piepte so laut im Unterricht, dass viele Schulen es zeitweise verboten.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine digitale Ei aus Japan musste man Ende der 90er ständig füttern und pflegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches unverwüstliche Handy aus dem Jahr 2000 war berühmt für seinen Akku und das Spiel „Snake“?', 'Siemens C25', 'Nokia 3310', 'Motorola Razr', 'Sony CMD-J5', 'B', 'easy', 'Das Nokia 3310 verkaufte sich über 126 Millionen Mal und ist heute noch als unkaputtbares Internet-Meme legendär.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches unverwüstliche Handy aus dem Jahr 2000 war berühmt für seinen Akku und das Spiel „Snake“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was musste man in den 90ern unbedingt tun, bevor man eine ausgeliehene VHS-Kassette zurückgab?', 'Die Hülle neu beschriften', 'Das Band kurz einfetten', 'Den Film komplett zurückspulen', 'Den Magnetstreifen abkleben', 'C', 'easy', 'In Videotheken klebte fast auf jeder Kassette der mahnende Spruch „Be kind, rewind!“ – sonst drohte eine kleine Strafgebühr.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was musste man in den 90ern unbedingt tun, bevor man eine ausgeliehene VHS-Kassette zurückgab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches markante Geräusch begleitete in den 90ern jede Einwahl ins Internet über die Telefonleitung?', 'Ein leises Summen', 'Ein kurzes Klingeln', 'Ein tiefes Brummen', 'Piepen und Rauschen', 'D', 'easy', 'Solange das 56k-Modem eingewählt war, blieb die normale Festnetz-Telefonleitung für alle anderen im Haus komplett besetzt!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches markante Geräusch begleitete in den 90ern jede Einwahl ins Internet über die Telefonleitung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Chat-Dienst der späten 90er und 2000er meldete neue Nachrichten mit einem „Uh-oh!“?', 'ICQ', 'Skype', 'AIM', 'IRC', 'A', 'easy', 'ICQ (ausgesprochen wie „I seek you“) vergab jedem Nutzer eine eigene persönliche Nummer und eine grüne Blume als Symbol.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Chat-Dienst der späten 90er und 2000er meldete neue Nachrichten mit einem „Uh-oh!“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleine, flauschige Spielzeug-Eule aus dem Jahr 1998 plapperte eine eigene Sprache namens „Furbish“?', 'Tamagotchi', 'Furby', 'Monchhichi', 'Beanie Baby', 'B', 'easy', 'Furbys lösten Weihnachten 1998 einen riesigen Kaufrausch aus – und sorgten nachts für Schreckmomente, wenn sie plötzlich im Schrank zu reden begannen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleine, flauschige Spielzeug-Eule aus dem Jahr 1998 plapperte eine eigene Sprache namens „Furbish“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Sammelmarke mit einer weißen Springmaus tauschten Kinder in den 90ern auf dem Schulhof?', 'Hello Kitty', 'Lillifee', 'Diddl', 'Pucca', 'C', 'easy', 'Diddl-Blöcke mit Duftblättern, Radiergummis und Sammelmappen waren in den 1990ern und frühen 2000ern eine echte Schulhof-Währung.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Sammelmarke mit einer weißen Springmaus tauschten Kinder in den 90ern auf dem Schulhof?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher erst 17-jährige Deutsche gewann 1985 völlig sensationell das Turnier von Wimbledon?', 'Michael Stich', 'Tommy Haas', 'Nicolas Kiefer', 'Boris Becker', 'D', 'easy', 'Boris Beckers sensationeller Wimbledon-Sieg 1985 löste in ganz Deutschland einen beispiellosen Tennis-Boom aus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher erst 17-jährige Deutsche gewann 1985 völlig sensationell das Turnier von Wimbledon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches tragbare Abspielgerät löste in den 90ern den Kassetten-Walkman ab – ruckelte aber beim Joggen oft?', 'Discman', 'iPod', 'MiniDisc', 'Boombox', 'A', 'easy', 'Erst die „Anti-Shock“-Funktion rettete den Discman vor ständigem Springen der CD bei jeder Bodenwelle im Bus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches tragbare Abspielgerät löste in den 90ern den Kassetten-Walkman ab – ruckelte aber beim Joggen oft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches weltberühmte Film-Epos von 1997 mit Leonardo DiCaprio und Kate Winslet brach alle Kinorekorde?', 'Armageddon', 'Titanic', 'Gladiator', 'Pearl Harbor', 'B', 'easy', '„Titanic“ gewann elf Oscars und war der allererste Film der Geschichte, der weltweit über eine Milliarde Dollar einspielte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches weltberühmte Film-Epos von 1997 mit Leonardo DiCaprio und Kate Winslet brach alle Kinorekorde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Quiz-Moderator fragt seit 1999 bei RTL regelmäßig „Sind Sie sicher?“?', 'Thomas Gottschalk', 'Stefan Raab', 'Günther Jauch', 'Jörg Pilawa', 'C', 'easy', '„Wer wird Millionär?“ startete im September 1999 und machte den 50:50-Joker, Telefonjoker und Publikumsjoker zum Kulturgut.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Quiz-Moderator fragt seit 1999 bei RTL regelmäßig „Sind Sie sicher?“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Samstagabend-Show mit Thomas Gottschalk holte jahrzehntelang Weltstars auf die Couch?', 'Verstehen Sie Spaß?', 'Geld oder Liebe', 'Traumhochzeit', 'Wetten, dass..?', 'D', 'easy', 'Bei „Wetten, dass..?“ (gestartet 1981 mit Frank Elstner) überzog Thomas Gottschalk regelmäßig die Sendezeit und holte Weltstars auf die Couch.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Samstagabend-Show mit Thomas Gottschalk holte jahrzehntelang Weltstars auf die Couch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher kleine, behaarte Außerirdische vom Planeten Melmac wohnte in einer 80er-Serie?', 'ALF', 'E.T.', 'Yoda', 'Gizmo', 'A', 'easy', 'ALF (Alien Life Form) war in Deutschland dank der großartigen Synchronstimme von Tommi Piper fast noch beliebter als in den USA.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher kleine, behaarte Außerirdische vom Planeten Melmac wohnte in einer 80er-Serie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche US-Sitcom ab 1994 begleitete Rachel, Monica, Phoebe, Joey, Chandler und Ross?', 'Seinfeld', 'Friends', 'Frasier', 'Scrubs', 'B', 'easy', 'Über zehn Staffeln prägte „Friends“ Frisuren, Mode und Humor einer ganzen Generation – und läuft bis heute weltweit im Stream.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche US-Sitcom ab 1994 begleitete Rachel, Monica, Phoebe, Joey, Chandler und Ross?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Musiksender ging 1993 als Konkurrenz zu MTV in Köln auf Sendung?', 'Deluxe Music', 'VH1', 'VIVA', 'Onyx TV', 'C', 'easy', 'Bei VIVA in Köln starteten unter anderem Stefan Raab, Heike Makatsch, Oliver Pocher und Charlotte Roche ihre TV-Karrieren.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Musiksender ging 1993 als Konkurrenz zu MTV in Köln auf Sendung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was war das Besondere an einer „Telefonkarte“ in den 90er-Jahren?', 'Sie enthielt kostenlose Klingeltöne', 'Sie ersetzte den Personalausweis', 'Sie speicherte 500 Handynummern', 'Sie zahlte Gespräche in Telefonzellen', 'D', 'easy', 'Statt schwerer Münzen steckte man die Chipkarte in den gelben oder magentafarbenen Apparat – viele sammelten seltene Motive der Telekom.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was war das Besondere an einer „Telefonkarte“ in den 90er-Jahren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Tennisspielerin schaffte 1988 den einmaligen „Golden Slam“?', 'Steffi Graf', 'Anke Huber', 'Claudia Kohde', 'Sabine Lisicki', 'A', 'easy', 'Bis heute hat kein anderer Tennisprofi – weder bei den Damen noch bei den Herren – den echten Golden Slam in einem einzigen Kalenderjahr wiederholt!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Tennisspielerin schaffte 1988 den einmaligen „Golden Slam“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die clevere Texterkennung auf alten Handytastaturen fürs schnelle SMS-Tippen?', 'QWERTZ', 'T9', 'SMS-Pro', 'AutoText', 'B', 'easy', 'Mit T9 konnte man SMS sogar blind unter der Schulbank tippen – allerdings schlug es manchmal herrlich skurrile falsche Wörter vor.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die clevere Texterkennung auf alten Handytastaturen fürs schnelle SMS-Tippen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche runden Pappscheiben stapelte man Mitte der 90er auf dem Schulhof zum Wegschleudern?', 'Murmeln', 'Sticker', 'Pogs', 'Jo-Jos', 'C', 'easy', 'Pogs (oder Caps) entstanden ursprünglich aus den Pappdeckeln hawaiianischer Saftflaschen und waren 1994/95 ein riesiger Schulhof-Trend.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche runden Pappscheiben stapelte man Mitte der 90er auf dem Schulhof zum Wegschleudern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Popstar veröffentlichte 1982 mit „Thriller“ das bis heute meistverkaufte Musikalbum aller Zeiten?', 'Prince', 'Elton John', 'George Michael', 'Michael Jackson', 'D', 'easy', 'Das fast 14-minütige Zombie-Musikvideo zu „Thriller“ von Regisseur John Landis setzte 1983 völlig neue Maßstäbe für MTV.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Popstar veröffentlichte 1982 mit „Thriller“ das bis heute meistverkaufte Musikalbum aller Zeiten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was musste man in den 80ern und 90ern in der Drogerie abgeben, um Fotos zu entwickeln?', 'Den Kleinbildfilm', 'Die Speicherkarte', 'Den USB-Stick', 'Die Foto-CD', 'A', 'easy', 'Erst beim Öffnen der Fototasche sah man, ob man aus Versehen den Finger vor der Linse hatte oder alle Augen geschlossen waren!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was musste man in den 80ern und 90ern in der Drogerie abgeben, um Fotos zu entwickeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Boygroup aus Florida stürmte ab 1996 mit „I Want It That Way“ weltweit die Charts?', 'NSYNC', 'Backstreet Boys', 'Take That', 'Westlife', 'B', 'easy', 'Nick, Brian, AJ, Howie und Kevin wurden zu einer der erfolgreichsten Boybands der Musikgeschichte und füllten ganze Stadien.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Boygroup aus Florida stürmte ab 1996 mit „I Want It That Way“ weltweit die Charts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Film von 2001 mit Bully Herbig wurde ein riesiger Kino-Rekordhit?', 'Traumschiff Surprise', '7 Zwerge im Wald', 'Der Schuh des Manitu', 'Keinohrhasen-Film', 'C', 'easy', 'Über 11,7 Millionen Zuschauer strömten 2001 für Abahachi, Ranger und Winnetouch in die deutschen Kinos.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Film von 2001 mit Bully Herbig wurde ein riesiger Kino-Rekordhit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche TV-Castingshow startete 2002 mit Dieter Bohlen und Sieger Alexander Klaws?', 'Popstars', 'The Voice', 'Star Search', 'DSDS', 'D', 'easy', '„Deutschland sucht den Superstar“ (DSDS) holte in seiner ersten Staffel gigantische Einschaltquoten und machte auch Daniel Küblböck berühmt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche TV-Castingshow startete 2002 mit Dieter Bohlen und Sieger Alexander Klaws?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weiße Musikspieler von Apple revolutionierte ab 2001 das Musikhören unterwegs?', 'iPod', 'iPad', 'Walkman', 'Zune', 'A', 'easy', 'Steve Jobs bewarb den ersten iPod mit dem legendären Satz: „1.000 Songs in deiner Hosentasche.“'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weiße Musikspieler von Apple revolutionierte ab 2001 das Musikhören unterwegs?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Rockband aus Magdeburg löste 2005 mit „Durch den Monsun“ eine riesige Fan-Hysterie aus?', 'Silbermond', 'Tokio Hotel', 'Killerpilze', 'Juli', 'B', 'easy', 'Mit Bill und Tom Kaulitz eroberte Tokio Hotel nicht nur Deutschland, sondern auch Frankreich und sogar die USA.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Rockband aus Magdeburg löste 2005 mit „Durch den Monsun“ eine riesige Fan-Hysterie aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches dicke Buch lag in den 80ern und 90ern fast in jedem Auto im Handschuhfach, bevor es Navis gab?', 'Das Telefonbuch', 'Der Duden', 'Der Straßenatlas', 'Das Lexikon', 'C', 'easy', 'Wer auf dem Beifahrersitz saß, musste riesige Faltkarten oder den dicken Autoatlas entziffern – Streit an Autobahnabfahrten inklusive!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches dicke Buch lag in den 80ern und 90ern fast in jedem Auto im Handschuhfach, bevor es Navis gab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche erst 16-jährige US-Sängerin landete 1998/99 mit „…Baby One More Time“ ihren Durchbruch?', 'Christina Aguilera', 'Avril Lavigne', 'Nelly Furtado', 'Britney Spears', 'D', 'easy', 'Britney Spears wurde über Nacht zur prägenden Pop-Ikone der Jahrtausendwende.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche erst 16-jährige US-Sängerin landete 1998/99 mit „…Baby One More Time“ ihren Durchbruch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher pixelige Textdienst im Fernsehen lieferte schon vor dem Internet News auf Seite 100?', 'Videotext', 'Btx-Dienst', 'Smart-TV', 'Pay-TV', 'A', 'easy', 'Der pixelige Videotext (Teletext) startete in Deutschland 1980 – Fußballfans schwören bis heute auf Seite 203 für Bundesliga-Ergebnisse!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher pixelige Textdienst im Fernsehen lieferte schon vor dem Internet News auf Seite 100?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche US-Mystery-Serie der 90er begleitete die FBI-Agenten Fox Mulder und Dana Scully?', 'Twin Peaks', 'Akte X', 'Lost', 'Buffy', 'B', 'easy', 'Das gepfiffene Titelthema von „Akte X“ und der Spruch „Die Wahrheit ist irgendwo da draußen“ sind bis heute absoluter 90er-Kult.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche US-Mystery-Serie der 90er begleitete die FBI-Agenten Fox Mulder und Dana Scully?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche 1989 gestartete Rettungsschwimmer-Serie machte David Hasselhoff zum Strand-Star?', 'Miami Vice', 'Magnum', 'Baywatch', 'Beverly Hills', 'C', 'easy', '„Baywatch“ lief in über 140 Ländern und war zeitweise die meistgesehene Fernsehserie der gesamten Welt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche 1989 gestartete Rettungsschwimmer-Serie machte David Hasselhoff zum Strand-Star?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches runde, glänzende Speichermedium ersetzte ab Ende der 90er die klobige VHS-Videokassette im Wohnzimmer?', 'Diskette', 'MiniDisc', 'LaserDisc', 'DVD', 'D', 'easy', 'Auf der DVD konnte man endlich direkt zu einzelnen Kapiteln springen, Extras ansehen und den Film auf Englisch umschalten.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches runde, glänzende Speichermedium ersetzte ab Ende der 90er die klobige VHS-Videokassette im Wohnzimmer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Stuttgarter Hip-Hop-Band landete 1992 mit „Die da!?!“ den ersten großen Deutschrap-Hit?', 'Fantastische Vier', 'Fettes Brot', 'Freundeskreis', 'Absolute Beginner', 'A', 'easy', 'Smudo, Thomas D, Michi Beck und And.Ypsilon machten deutschen Sprechgesang mit „Die da!?!“ schlagartig radiotauglich.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Stuttgarter Hip-Hop-Band landete 1992 mit „Die da!?!“ den ersten großen Deutschrap-Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was folgte in den 80ern nachts im TV nach der Nationalhymne samt Testbild und Piepton?', 'Der Stromsparmodus', 'Der Sendeschluss', 'Das Standbild-Abo', 'Die Nachtschleife', 'B', 'easy', 'Bevor die Sender rund um die Uhr sendeten, erklang nachts noch die Nationalhymne, danach folgten Testbild und ein durchgehender Piepton.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was folgte in den 80ern nachts im TV nach der Nationalhymne samt Testbild und Piepton?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Formel-1-Star gewann 1994 im Benetton seinen allerersten Weltmeistertitel?', 'Sebastian Vettel', 'Ralf Schumacher', 'Michael Schumacher', 'Heinz-Harald Frentzen', 'C', 'easy', 'Michael Schumachers sieben WM-Titel machten die Formel 1 in den 90ern und frühen 2000ern zu einem sonntäglichen Pflichttermin in Millionen Wohnzimmern.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Formel-1-Star gewann 1994 im Benetton seinen allerersten Weltmeistertitel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die kleine, viereckige Speicher-Scheibe mit 1,44 Megabyte aus den 90ern?', 'Speicherkarte', 'USB-Stick', 'CD-Rohling', 'Diskette', 'D', 'easy', 'Obwohl fast niemand mehr ein Diskettenlaufwerk besitzt, dient das kleine Symbol der 3,5-Zoll-Diskette bis heute weltweit als „Speichern“-Icon!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die kleine, viereckige Speicher-Scheibe mit 1,44 Megabyte aus den 90ern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher britische Popstar sang 1997 nach seinem Take-That-Ausstieg die Ballade „Angels“?', 'Robbie Williams', 'Gary Barlow', 'George Michael', 'Ed Sheeran', 'A', 'easy', '„Angels“ rettete Robbie Williams’ damals noch wackelige Solokarriere und wurde zu einer der größten Mitsing-Hymnen überhaupt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher britische Popstar sang 1997 nach seinem Take-That-Ausstieg die Ballade „Angels“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Reality-Show sperrte im Jahr 2000 erstmals Freiwillige für 100 Tage in einen Container?', 'Dschungelcamp', 'Big Brother', 'Bauer sucht Frau', 'Sommerhaus', 'B', 'easy', 'Die erste Staffel von „Big Brother“ mit Zlatko und Jürgen löste riesige Medien- und Ethikdebatten aus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Reality-Show sperrte im Jahr 2000 erstmals Freiwillige für 100 Tage in einen Container?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche 90er-Sitcom machte Will Smith als frechen Teenager in einer reichen Villa berühmt?', 'Alle unter einem Dach', 'Schrecklich nette Familie', 'Der Prinz von Bel-Air', 'Full House in L.A.', 'C', 'easy', 'Bis heute können Millionen Fans den Rap-Titelsong von „Der Prinz von Bel-Air“ auswendig mitrappen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche 90er-Sitcom machte Will Smith als frechen Teenager in einer reichen Villa berühmt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches riesige Techno-Fest zog in den 90ern über eine Million Feiernde nach Berlin?', 'Rock am Ring', 'Wacken Open Air', 'Nature One', 'Loveparade', 'D', 'easy', '1989 startete die Loveparade mit nur 150 Menschen auf dem Kurfürstendamm und wuchs in den 90ern zu einem der größten Straßenfeste der Welt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches riesige Techno-Fest zog in den 90ern über eine Million Feiernde nach Berlin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Sänger schuf 2002 mit „Mensch“ das meistverkaufte deutschsprachige Album?', 'Herbert Grönemeyer', 'Udo Lindenberg', 'Marius Westernhagen', 'Xavier Naidoo', 'A', 'easy', '„Mensch“ verkaufte sich allein in Deutschland über drei Millionen Mal und verarbeitete Grönemeyers Trauer nach dem Verlust seiner Frau und seines Bruders.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Sänger schuf 2002 mit „Mensch“ das meistverkaufte deutschsprachige Album?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Speichermedium musste man Ende der 90er am PC „brennen“, um Mixes zu verschenken?', 'Eine Musikkassette', 'Einen CD-Rohling', 'Eine Schallplatte', 'Einen USB-Stick', 'B', 'easy', 'Brach der Brennvorgang bei 98 Prozent mit einem „Buffer Underrun“ ab, war der kostbare CD-Rohling nur noch als Bierdeckel zu gebrauchen!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Speichermedium musste man Ende der 90er am PC „brennen“, um Mixes zu verschenken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches riesige, bunte Weltausstellungs-Event fand im Jahr 2000 erstmals in Deutschland statt?', 'Expo in München', 'Expo in Berlin', 'Expo in Hannover', 'Expo in Hamburg', 'C', 'easy', 'Unter dem Motto „Mensch – Natur – Technik“ lockte die Expo 2000 mit Maskottchen „Twipsy“ rund 18 Millionen Besucher nach Hannover.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches riesige, bunte Weltausstellungs-Event fand im Jahr 2000 erstmals in Deutschland statt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher TV-Werbetrend der 2000er verkaufte per SMS teure Klingeltöne wie den „Crazy Frog“?', 'MTV-Shop', 'VIVA-Club', 'Nokia-Store', 'Jamba-Sparabo', 'D', 'easy', 'Zwischen fast jedem Musikvideo auf MTV und VIVA liefen Spots für das Jamba-Sparabo mit dem Crazy Frog, dem kleinen Küken Sweety oder dem Nacktmull.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher TV-Werbetrend der 2000er verkaufte per SMS teure Klingeltöne wie den „Crazy Frog“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kolumbianische Sängerin landete 2001/2002 mit „Whenever, Wherever“ ihren weltweiten Durchbruch?', 'Shakira', 'Jennifer Lopez', 'Nelly Furtado', 'Beyoncé', 'A', 'easy', '„Whenever, Wherever“ war Shakiras erste englischsprachige Single und stand wochenlang auf Platz 1 in ganz Europa.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kolumbianische Sängerin landete 2001/2002 mit „Whenever, Wherever“ ihren weltweiten Durchbruch?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die sprechende Büroklammer, die ab 1997 in Microsoft Word ständig ungefragt erschien?', 'Büro-Benny', 'Karl Klammer', 'Paper-Paul', 'Word-Willi', 'B', 'easy', 'Kaum tippte man „Sehr geehrte Damen und Herren“, ploppte Karl Klammer (englisch Clippy) auf: „Sie scheinen einen Brief zu schreiben – möchten Sie Hilfe?“'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die sprechende Büroklammer, die ab 1997 in Microsoft Word ständig ungefragt erschien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Film von 2003 erzählt von Alex, der seiner kranken Mutter eine heile DDR vorspielt?', 'Sonnenallee', 'Lola rennt', 'Good Bye, Lenin!', 'Das Wunder von Bern', 'C', 'easy', 'Auf der Jagd nach echten Spreewaldgurken und alten Mocca-Fix-Dosen schuf Wolfgang Becker eine der beliebtesten deutschen Tragikomödien.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Film von 2003 erzählt von Alex, der seiner kranken Mutter eine heile DDR vorspielt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Kult-Seifenoper läuft seit 1992 werktäglich bei RTL und prägte Generationen von Teenagern?', 'Marienhof', 'Lindenstraße', 'Unter uns', 'GZSZ', 'D', 'easy', '„Gute Zeiten, schlechte Zeiten“ (GZSZ) machte Schauspieler wie Wolfgang Bahro (Jo Gerner) zu dauerhaften TV-Legenden.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Kult-Seifenoper läuft seit 1992 werktäglich bei RTL und prägte Generationen von Teenagern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kinderlied von 2004 über ein kleines grünes Nil-Krokodil stürmte die Charts?', 'Schnappi', 'Tabaluga', 'Kroko-Doc', 'Gummibär', 'A', 'easy', 'Gesungen von der damals neunjährigen Joy Gruttmann für „Die Sendung mit der Maus“, ging „Schnappi, das kleine Krokodil“ über das frühe Internet viral.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kinderlied von 2004 über ein kleines grünes Nil-Krokodil stürmte die Charts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche US-Rockband um Chester Bennington landete 2000/2001 mit „In the End“ einen Welthit?', 'Green Day', 'Linkin Park', 'Blink-182', 'Limp Bizkit', 'B', 'easy', 'Linkin Park verband Rock, Rap und elektronische Beats und prägte damit den Sound der frühen 2000er-Jahre.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche US-Rockband um Chester Bennington landete 2000/2001 mit „In the End“ einen Welthit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches soziale Netzwerk mit pinkem Design war ab 2005 das deutsche „Facebook“ für Studierende und Schüler?', 'MySpace', 'Lokalisten', 'studiVZ', 'Wer-kennt-wen', 'C', 'easy', 'Bei studiVZ und schülerVZ konnte man Freunde „gruscheln“ und legendären Spaßgruppen beitreten – bevor Facebook es ab 2009 verdrängte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches soziale Netzwerk mit pinkem Design war ab 2005 das deutsche „Facebook“ für Studierende und Schüler?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was fürchteten IT-Experten rund um den Jahreswechsel 1999/2000 beim berühmten „Y2K-Bug“?', 'Neuer Computervirus', 'Ausfall aller Handys', 'Schmelzen von Monitoren', '2-stellige Jahreszahlen', 'D', 'easy', 'Weil alte Programme Jahre nur zweistellig speicherten („99“), fürchtete man, Computer würden „00“ als 1900 lesen – dank massiver Vorarbeit blieb das Chaos aus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was fürchteten IT-Experten rund um den Jahreswechsel 1999/2000 beim berühmten „Y2K-Bug“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Pop-Sängerin landete 1983 mit „99 Luftballons“ einen weltweiten Nummer-eins-Hit?', 'Nena', 'Sandra', 'Nina Hagen', 'Blümchen', 'A', 'easy', '„99 Luftballons“ erreichte sogar Platz 2 der US-Billboard-Charts und ist bis heute einer der weltweit bekanntesten deutschsprachigen Songs.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Pop-Sängerin landete 1983 mit „99 Luftballons“ einen weltweiten Nummer-eins-Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Politiker war von 1982 bis 1998 volle 16 Jahre lang Bundeskanzler und „Kanzler der Einheit“?', 'Helmut Schmidt', 'Helmut Kohl', 'Gerhard Schröder', 'Willy Brandt', 'B', 'easy', 'Helmut Kohl prägte die deutsche Nachkriegsgeschichte maßgeblich durch die Wiedervereinigung 1990 und die Einführung des Euro.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Politiker war von 1982 bis 1998 volle 16 Jahre lang Bundeskanzler und „Kanzler der Einheit“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beliebte, 1985 gestartete ARD-Wochenserie spielte 35 Jahre lang jeden Sonntag in München?', 'Schwarzwaldklinik', 'Marienhof', 'Lindenstraße', 'Großstadtrevier', 'C', 'easy', 'Die „Lindenstraße“ mit Mutter Beimer und Hans Beimer griff von 1985 bis 2020 wöchentlich aktuelle gesellschaftliche Themen auf.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beliebte, 1985 gestartete ARD-Wochenserie spielte 35 Jahre lang jeden Sonntag in München?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sci-Fi-Film von 1982 erzählte von einem Alien, das „nach Hause telefonieren“ wollte?', 'Star Wars: Imperium', 'Alf – Der Kinofilm', 'Unheimliche Begegnung', 'E.T. – Der Außerirdische', 'D', 'easy', 'Steven Spielbergs „E.T.“ mit der ikonischen Fahrradszene vor dem Vollmond rührte Millionen Kinobesucher zu Tränen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sci-Fi-Film von 1982 erzählte von einem Alien, das „nach Hause telefonieren“ wollte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches runde gelbe Gesicht wurde Anfang der 90er zum Kultsymbol der Techno-Szene?', 'Der Smiley', 'Der Pac-Man', 'Die Sonne', 'Der Stern', 'A', 'easy', 'Der gelbe Smiley wurde schon 1963 von Harvey Ball entworfen, erlebte aber in der Acid-House- und Techno-Szene der späten 80er und 90er seinen großen Boom.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches runde gelbe Gesicht wurde Anfang der 90er zum Kultsymbol der Techno-Szene?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Fußball-Weltmeisterschaft 1990 gewann Deutschland unter Teamchef Franz Beckenbauer in Rom?', 'WM in Mexiko', 'WM in Italien', 'WM in den USA', 'WM in Frankreich', 'B', 'easy', 'Andreas Brehme verwandelte im Finale 1990 gegen Argentinien den entscheidenden Elfmeter zum 1:0 – unvergessen bleibt Beckenbauers einsamer Spaziergang über den Rasen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Fußball-Weltmeisterschaft 1990 gewann Deutschland unter Teamchef Franz Beckenbauer in Rom?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kult-Getränk in silberner Aludose startete 1987 aus Österreich seinen Siegeszug?', 'Club-Mate', 'Afri-Cola', 'Red Bull', 'Capri-Sonne', 'C', 'easy', 'Dietrich Mateschitz brachte das thailändische Rezept Krating Daeng nach Europa und schuf mit Red Bull die gesamte Energy-Drink-Kategorie.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kult-Getränk in silberner Aludose startete 1987 aus Österreich seinen Siegeszug?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Fantasy-Filmtrilogie von Peter Jackson füllte von 2001 bis 2003 jeden Dezember die Kinos?', 'Harry Potter', 'Star Wars', 'Matrix-Reihe', 'Herr der Ringe', 'D', 'easy', 'Alle drei Teile von „Der Herr der Ringe“ wurden am Stück in Neuseeland gedreht und gewannen zusammen sensationelle 17 Oscars.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Fantasy-Filmtrilogie von Peter Jackson füllte von 2001 bis 2003 jeden Dezember die Kinos?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleine Plastiktüte voller neuer Münzen kauften Millionen Deutsche im Dezember 2001?', 'Das Euro-Starterkit', 'Die D-Mark-Box', 'Das Münz-Abo', 'Die Spar-Tüte', 'A', 'easy', 'Für genau 20 D-Mark bekam man im Euro-Starterkit 20 neue Euro- und Cent-Münzen im Wert von 10,23 Euro zum ersten Kennenlernen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleine Plastiktüte voller neuer Münzen kauften Millionen Deutsche im Dezember 2001?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches markante Geräusch machte ein altes Festnetztelefon aus den 80ern, wenn man eine Nummer wählte?', 'Kurze Pieptöne', 'Klickende Wählscheibe', 'Leises Vibrieren', 'Rauschende Leitung', 'B', 'easy', 'Bei einem Wählscheibentelefon dauerte eine Nummer mit vielen Nullen eine gefühlte Ewigkeit – und man musste das Spiralkabel bis ins Nachbarzimmer dehnen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches markante Geräusch machte ein altes Festnetztelefon aus den 80ern, wenn man eine Nummer wählte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Rapper gewann 2003 mit „Lose Yourself“ als erster Rapper einen Musik-Oscar?', '50 Cent', 'Snoop Dogg', 'Eminem', 'Jay-Z', 'C', 'easy', 'Eminem rechnete selbst gar nicht mit dem Gewinn, blieb zu Hause bei seiner Tochter – und holte seinen legendären Oscar-Auftritt erst 17 Jahre später nach!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Rapper gewann 2003 mit „Lose Yourself“ als erster Rapper einen Musik-Oscar?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sommer-Trend rollte in den 90ern auf vier hintereinander liegenden Rollen durch Parks?', 'Longboarden', 'Rollschuhtanz', 'E-Scooter', 'Inlineskating', 'D', 'easy', 'Mit Knieschonern, Handgelenkschützern und neonbunten Rollen war Inlineskating der absolute Sommer-Trendsporte der 1990er-Jahre.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sommer-Trend rollte in den 90ern auf vier hintereinander liegenden Rollen durch Parks?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Arztserie mit Professor Brinkmann lockte ab 1985 fast 28 Millionen Zuschauer?', 'Die Schwarzwaldklinik', 'In aller Freundschaft', 'Der Bergdoktor', 'Praxis Bülowbogen', 'A', 'easy', 'Die Schwarzwaldklinik machte das Glottertal zum Pilgerort und brachte Hauptdarsteller Klausjürgen Wussow unzählige echte Arzt-Anfragen ein.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Arztserie mit Professor Brinkmann lockte ab 1985 fast 28 Millionen Zuschauer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1984 erschienene Geisterjäger-Komödie prägte den Ohrwurm „Who you gonna call?“?', 'Gremlins', 'Ghostbusters', 'Beetlejuice', 'Men in Black', 'B', 'easy', 'Mit Protonenpacks, dem grünen Geist Slimer und dem riesigen Marshmallow-Mann wurde „Ghostbusters“ zum absoluten 80er-Kultfilm.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1984 erschienene Geisterjäger-Komödie prägte den Ohrwurm „Who you gonna call?“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher MTV-Sendung führten Popstars stolz durch ihre luxuriösen Villen und Kühlschränke?', 'Pimp My Ride', 'Jackass', 'MTV Cribs', 'TRL Live', 'C', 'easy', '„Welcome to my crib!“ – Anfang der 2000er staunte die ganze Jugend über riesige Villen, Heimkinos und vollgepackte Garagen der Popstars.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher MTV-Sendung führten Popstars stolz durch ihre luxuriösen Villen und Kühlschränke?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte deutsche Popsängerin und Band aus Gießen sang 2004 den Sommerhit „Perfekte Welle“?', 'Silbermond', 'Mia.', 'Rosenstolz', 'Juli', 'D', 'easy', 'Gemeinsam mit Silbermond und Wir sind Helden löste Juli 2004 eine riesige neue Welle deutschsprachiger Pop-Rock-Musik aus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte deutsche Popsängerin und Band aus Gießen sang 2004 den Sommerhit „Perfekte Welle“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche schwere Atomkatastrophe erschütterte im April 1986 Europa nach einer Explosion?', 'Tschernobyl', 'Fukushima', 'Seveso', 'Bhopal', 'A', 'easy', 'Nach dem Super-GAU im Kernkraftwerk Tschernobyl durften Kinder wochenlang nicht in Sandkästen spielen, und Eltern prüften Gemüse auf Strahlenwerte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche schwere Atomkatastrophe erschütterte im April 1986 Europa nach einer Explosion?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Klapphandy-Ikone von 2004 war hauchdünn, aus Metall und ein absolutes Statussymbol?', 'Nokia 3310', 'Motorola Razr V3', 'Siemens S55', 'Sony Ericsson K750', 'B', 'easy', 'Das Rasierklingen-dünne Motorola Razr V3 verkaufte sich über 130 Millionen Mal – kein Telefonat ließ sich cooler beenden als durch Zuklappen!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Klapphandy-Ikone von 2004 war hauchdünn, aus Metall und ein absolutes Statussymbol?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte US-Zeichentrickfamilie aus Springfield läuft seit 1989 im Fernsehen und hält alle Rekorde?', 'Family Guy', 'South Park', 'Die Simpsons', 'Futurama', 'C', 'easy', 'Homer, Marge, Bart, Lisa und Maggie gehören seit über drei Jahrzehnten zu den prägendsten Figuren der weltweiten TV-Kultur.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte US-Zeichentrickfamilie aus Springfield läuft seit 1989 im Fernsehen und hält alle Rekorde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Spielzeug-Pferdchen mit langer bunter Mähne war ab den 80ern ein Kinderzimmer-Hit?', 'Polly Pocket', 'Barbie-Pferd', 'Bibi-Pony', 'Mein kleines Pony', 'D', 'easy', '„My Little Pony“ von Hasbro begeisterte ab 1982 Millionen Kinder mit glitzernden Symbolen („Cutie Marks“) auf der Flanke.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Spielzeug-Pferdchen mit langer bunter Mähne war ab den 80ern ein Kinderzimmer-Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche 1998 gegründete Suchmaschine verdrängte ab 2000 ältere Portale wie Yahoo und AltaVista?', 'Google', 'Bing', 'Lycos', 'Fireball', 'A', 'easy', 'Während andere Suchportale überladen waren, überzeugte Google mit einer radikal leeren weißen Seite und blitzschnellen, treffsicheren Ergebnissen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche 1998 gegründete Suchmaschine verdrängte ab 2000 ältere Portale wie Yahoo und AltaVista?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Microsoft-Betriebssystem von 2001 ist untrennbar mit einer grünen Hügel-Wiese verbunden?', 'Windows 95', 'Windows XP', 'Windows 98', 'Windows Vista', 'B', 'easy', 'Das Hintergrundbild „Bliss“ von Fotograf Charles O’Rear im kalifornischen Sonoma County gilt als das meistgesehene Foto der Menschheitsgeschichte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Microsoft-Betriebssystem von 2001 ist untrennbar mit einer grünen Hügel-Wiese verbunden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1984 erschienene Pop-Hymne von Madonna machte sie weltweit zur „Queen of Pop“?', 'Vogue', 'Frozen', 'Like a Virgin', 'Hung Up', 'C', 'easy', 'Mit ihrem legendären Auftritt im Brautkleid bei den allerersten MTV Video Music Awards 1984 schrieb Madonna Popgeschichte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1984 erschienene Pop-Hymne von Madonna machte sie weltweit zur „Queen of Pop“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Sammelalbum füllten Fußballfans vor jeder WM und EM auf dem Schulhof mit Tauschbildern?', 'Topps-Ordner', 'Kicker-Heft', 'Bravo-Mappe', 'Panini-Album', 'D', 'easy', '„Hab ich, hab ich, brauch ich!“ – das Tauschen doppelter Panini-Sticker gehört seit den 1970ern zu jedem großen Fußballsommer.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Sammelalbum füllten Fußballfans vor jeder WM und EM auf dem Schulhof mit Tauschbildern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches extrem schwere Fernsehgerät stand bis Mitte der 2000er vor den Flachbildschirmen?', 'Röhrenfernseher', 'Plasma-Schirm', 'Beamer-Box', 'LCD-Kasten', 'A', 'easy', 'Ein großer Röhrenfernseher wog locker 40 bis 60 Kilogramm und knisterte beim Ausschalten noch herrlich statisch auf der gewölbten Glasfläche.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches extrem schwere Fernsehgerät stand bis Mitte der 2000er vor den Flachbildschirmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Radsportler gewann 1997 als bisher einziger Deutscher die Tour de France?', 'Erik Zabel', 'Jan Ullrich', 'Jens Voigt', 'Rudi Altig', 'B', 'easy', 'Jan Ullrichs Gelbes Trikot 1997 sorgte in Deutschland für eine Welle aus Rennrädern – später überschatteten Doping-Skandale die Ära.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Radsportler gewann 1997 als bisher einziger Deutscher die Tour de France?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Kanzlerin trat im November 2005 als erste Frau an die Spitze der Bundesregierung?', 'Ursula von der Leyen', 'Rita Süssmuth', 'Angela Merkel', 'Annegret Kramp', 'C', 'easy', 'Angela Merkel regierte genau wie Helmut Kohl 16 Jahre lang bis Dezember 2021.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Kanzlerin trat im November 2005 als erste Frau an die Spitze der Bundesregierung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1999 gestartete Comedy-Late-Night-Show von Stefan Raab lief 16 Jahre lang auf ProSieben?', 'Harald Schmidt', 'Samstag Nacht', 'Die Wochenshow', 'TV total', 'D', 'easy', 'Mit seinem legendären Nippelboard, TV-Pannen und Events wie der Wok-WM prägte Stefan Raab das deutsche Fernsehen der 2000er.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1999 gestartete Comedy-Late-Night-Show von Stefan Raab lief 16 Jahre lang auf ProSieben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Slogan begleitete 1993 die Umstellung Deutschlands auf fünfstellige Postleitzahlen?', 'Fünf ist Trümpf', 'Alle Neune neu', 'Fünf für alle', 'Post wird fünf', 'A', 'medium', 'Nach der Wiedervereinigung gab es in Ost und West viele doppelte vierstellige Postleitzahlen – das gelbe Hand-Maskottchen „Rolf“ erklärte ab 1993 die neuen fünf Stellen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Slogan begleitete 1993 die Umstellung Deutschlands auf fünfstellige Postleitzahlen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Musik-Tauschbörse von Shawn Fanning (1999) versetzte die gesamte Musikindustrie in Panik?', 'Spotify', 'Napster', 'iTunes', 'Deezer', 'B', 'medium', 'Über Napster tauschten Millionen Nutzer kostenlos MP3-Dateien – nach Prozessen von Bands wie Metallica musste der Dienst 2001 abgeschaltet werden.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Musik-Tauschbörse von Shawn Fanning (1999) versetzte die gesamte Musikindustrie in Panik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher riesige Medienskandal erschütterte 1983 das Hamburger Magazin „Stern“?', 'Gefälschte Mondfotos', 'Geheime Wahlspenden', 'Gefälschte Hitler-Tagebücher', 'Gestohlene Stasi-Akten', 'C', 'medium', 'Der Stern zahlte über neun Millionen D-Mark an den Fälscher Konrad Kujau, bevor das Bundesarchiv die 60 Kladden binnen Tagen als plumpe Fälschung entlarvte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher riesige Medienskandal erschütterte 1983 das Hamburger Magazin „Stern“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche beiden Reform-Begriffe von Michail Gorbatschow prägten ab 1985 den Wandel im Osten?', 'Détente und Ostpolitik', 'Solidarność und Freiheit', 'Wandel und Annäherung', 'Glasnost und Perestroika', 'D', 'medium', '„Glasnost“ (Offenheit) und „Perestroika“ (Umbau) öffneten die Sowjetunion und machten den friedlichen Mauerfall 1989 überhaupt erst möglich.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche beiden Reform-Begriffe von Michail Gorbatschow prägten ab 1985 den Wandel im Osten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher spektakuläre Playback-Skandal kostete das Pop-Duo „Milli Vanilli“ 1990 seinen gewonnenen Grammy?', 'Sie hatten keine einzige Zeile selbst gesungen', 'Sie hatten alle Melodien komplett gestohlen', 'Sie traten nie wirklich auf einer Bühne auf', 'Sie fälschten ihre eigenen Plattenverkäufe', 'A', 'medium', 'Produzent Frank Farian ließ Rob und Fab nur tanzen und die Lippen bewegen – als bei einem Live-Auftritt das Band hängen blieb, flog der Schwindel auf.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher spektakuläre Playback-Skandal kostete das Pop-Duo „Milli Vanilli“ 1990 seinen gewonnenen Grammy?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr trat in Deutschland erstmals das umstrittene „Dosenpfand“ auf Einweggetränke in Kraft?', '1998', '2003', '1995', '2007', 'B', 'medium', 'Zum Start am 1. Januar 2003 gab es noch kein einheitliches Rücknahmesystem, weshalb Kunden wochenlang spezielle Pfandmarken sammeln mussten.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr trat in Deutschland erstmals das umstrittene „Dosenpfand“ auf Einweggetränke in Kraft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches tragische Zugunglück am 3. Juni 1998 war das schwerste in der deutschen Geschichte?', 'Unglück von Brühl', 'Unglück von Lathen', 'ICE-Unglück von Eschede', 'Unglück von Bad Aibling', 'C', 'medium', 'Ein gebrochener Radreifen brachte den ICE 884 bei 200 km/h zum Entgleisen und riss eine Straßenbrücke ein – 101 Menschen kamen ums Leben.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches tragische Zugunglück am 3. Juni 1998 war das schwerste in der deutschen Geschichte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches verheerende Naturereignis am 26. Dezember 2004 im Indischen Ozean forderte über 220.000 Menschenleben?', 'Hurrikan Katrina', 'Elbhochwasser', 'Vulkanausbruch Pinatubo', 'Weihnachts-Tsunami', 'D', 'medium', 'Ein gewaltiges Seebeben vor Sumatra löste bis zu 30 Meter hohe Tsunami-Wellen aus und führte danach zum Aufbau moderner Tsunami-Frühwarnsysteme.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches verheerende Naturereignis am 26. Dezember 2004 im Indischen Ozean forderte über 220.000 Menschenleben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Bundeskanzler regierte von 1998 bis 2005 in der ersten rot-grünen Koalition?', 'Gerhard Schröder', 'Helmut Kohl', 'Oskar Lafontaine', 'Joschka Fischer', 'A', 'medium', 'Gerhard Schröders rot-grüne Koalition beschloss unter anderem den Atomausstieg, die Ökosteuer, die Eingetragene Lebenspartnerschaft und die Hartz-Reformen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Bundeskanzler regierte von 1998 bis 2005 in der ersten rot-grünen Koalition?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1986 explodierte US-Raumfähre schockte Millionen Fernsehzuschauer live beim Start?', 'Discovery', 'Challenger', 'Atlantis', 'Endeavour', 'B', 'medium', '73 Sekunden nach dem Start am 28. Januar 1986 brach die Challenger wegen eines vereisten Dichtungsrings auseinander – an Bord war auch die Lehrerin Christa McAuliffe.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1986 explodierte US-Raumfähre schockte Millionen Fernsehzuschauer live beim Start?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Für welchen Internetanbieter rief Boris Becker 1999 im legendären Werbespot „Ich bin drin!“?', 'T-Online', 'CompuServe', 'AOL', 'Freenet', 'C', 'medium', 'AOL verschickte Ende der 90er Millionen kostenloser Zugangs-CDs in Zeitschriften und Briefkästen – viele nutzten sie als glitzernde Deko oder Untersetzer.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Für welchen Internetanbieter rief Boris Becker 1999 im legendären Werbespot „Ich bin drin!“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher tragische Unfall in einem Straßentunnel in Paris im August 1997 löste weltweite Trauer aus?', 'Tod von Freddie Mercury', 'Tod von Ayrton Senna', 'Tod von Kurt Cobain', 'Tod von Prinzessin Diana', 'D', 'medium', 'Über zwei Milliarden Menschen weltweit verfolgten die Beisetzung von Lady Diana und Elton Johns neu getextetes „Candle in the Wind“.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher tragische Unfall in einem Straßentunnel in Paris im August 1997 löste weltweite Trauer aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Schlager-Entertainer trat 1998 mit Nussecken beim ESC an und kletterte aufs Gerüst?', 'Guildo Horn', 'Stefan Raab', 'Jürgen Drews', 'Helge Schneider', 'A', 'medium', 'Produziert von Stefan Raab belegte Guildo Horn mit seinen Nussecken einen sensationellen 7. Platz und machte den ESC in Deutschland wieder richtig cool.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Schlager-Entertainer trat 1998 mit Nussecken beim ESC an und kletterte aufs Gerüst?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Rinderkrankheit sorgte ab Ende der 90er und im Jahr 2000 europaweit für leere Fleischtheken?', 'Vogelgrippe', 'BSE', 'Schweinepest', 'SARS', 'B', 'medium', 'Nach dem ersten deutschen BSE-Fall („Rinderwahnsinn“) im November 2000 wurde Tiermehl im Futter verboten und flächendeckende Schnelltests eingeführt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Rinderkrankheit sorgte ab Ende der 90er und im Jahr 2000 europaweit für leere Fleischtheken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche große deutsche Flusskatastrophe sorgte im August 2002 in Dresden für Sandsäcke?', 'Oderhochwasser', 'Rheinhochwasser', 'Elbhochwasser', 'Donauhochwasser', 'C', 'medium', 'Das „Jahrhunderthochwasser“ der Elbe 2002 überflutete den Dresdner Hauptbahnhof und den Zwinger und war sogar mitentscheidend für die Bundestagswahl 2002.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche große deutsche Flusskatastrophe sorgte im August 2002 in Dresden für Sandsäcke?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches frühe Netzwerk von 2003 ließ Teens ihre Seite mit Glitzer-GIFs und Musik schmücken?', 'Facebook', 'Twitter', 'Instagram', 'MySpace', 'D', 'medium', 'Bei MySpace war die gefürchtete „Top 8“-Freundesliste echtes soziales Dynamit – und zahllose Bands wie Arctic Monkeys und Lily Allen wurden dort entdeckt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches frühe Netzwerk von 2003 ließ Teens ihre Seite mit Glitzer-GIFs und Musik schmücken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Präsident geriet 1998 wegen der „Lewinsky-Affäre“ in ein spektakuläres Amtsenthebungsverfahren?', 'Bill Clinton', 'George H. W. Bush', 'Ronald Reagan', 'George W. Bush', 'A', 'medium', 'Der US-Senat sprach Bill Clinton 1999 frei, sodass er seine zweite Amtszeit trotz weltweiter Schlagzeilen regulär zu Ende führte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Präsident geriet 1998 wegen der „Lewinsky-Affäre“ in ein spektakuläres Amtsenthebungsverfahren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte grüne Kreissymbol erschien ab 1990 auf fast jeder Verpackung in Deutschland?', 'Der Blaue Engel', 'Der Grüne Punkt', 'Das Bio-Siegel', 'Das Pfand-Logo', 'B', 'medium', 'Mit dem Dualen System und dem Gelben Sack begann 1990/91 die systematische Mülltrennung von Verpackungen in deutschen Haushalten.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte grüne Kreissymbol erschien ab 1990 auf fast jeder Verpackung in Deutschland?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Fußball-Wettskandal erschütterte 2005 kurz vor der Heim-WM den deutschen Fußball?', 'Bundesliga-Skandal', 'Calciopoli-Skandal', 'Hoyzer-Skandal', 'Bosman-Skandal', 'C', 'medium', 'Schiedsrichter Robert Hoyzer gestand, Spiele im DFB-Pokal und unteren Ligen für Wettbetrüger manipuliert zu haben – darunter das 4:2 von Paderborn gegen den HSV.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Fußball-Wettskandal erschütterte 2005 kurz vor der Heim-WM den deutschen Fußball?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Boxweltmeister machte Boxen in den 90ern bei RTL zum TV-Straßenfeger?', 'Max Schmeling', 'Wladimir Klitschko', 'Arthur Abraham', 'Henry Maske', 'D', 'medium', '„Gentleman“ Henry Maske boxte zur unvergesslichen Einlaufmusik „Conquest of Paradise“ von Vangelis vor über 17 Millionen TV-Zuschauern.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Boxweltmeister machte Boxen in den 90ern bei RTL zum TV-Straßenfeger?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches europäische Abkommen schaffte ab 1995 reguläre Grenzkontrollen im Reiseverkehr ab?', 'Schengen-Abkommen', 'Maastricht-Vertrag', 'Vertrag von Nizza', 'Vertrag von Rom', 'A', 'medium', 'Statt langer Staus an Schlagbäumen im Sommerurlaub konnten Reisende ab März 1995 frei durch den Schengen-Raum fahren.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches europäische Abkommen schaffte ab 1995 reguläre Grenzkontrollen im Reiseverkehr ab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Polit-Skandal erschütterte 1987 Schleswig-Holstein kurz vor der Landtagswahl?', 'Flick-Affäre', 'Barschel-Affäre', 'Spiegel-Affäre', 'Spenden-Affäre', 'B', 'medium', 'Ministerpräsident Uwe Barschel gab sein berühmtes „Ehrenwort“, nichts von den Intrigen gegen Björn Engholm gewusst zu haben – kurz darauf starb er mysteriös in Genf.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Polit-Skandal erschütterte 1987 Schleswig-Holstein kurz vor der Landtagswahl?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte Webbrowser mit dem großen blauen „N“ war Mitte der 90er der meistgenutzte Browser im Netz?', 'Opera Browser', 'Mosaic Browser', 'Netscape Navigator', 'Safari Browser', 'C', 'medium', 'Der Netscape Navigator verlor erst im berühmten „Browserkrieg“ gegen Microsofts fest in Windows eingebauten Internet Explorer seine Vorherrschaft.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte Webbrowser mit dem großen blauen „N“ war Mitte der 90er der meistgenutzte Browser im Netz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches kleine Funkgerät am Gürtel piepte in den 90ern und zeigte kurze Textzeilen wie „Scall“?', 'Walkie-Talkie', 'Autotelefon', 'Funkwecker', 'Pager', 'D', 'medium', 'Noch vor dem Handy-Durchbruch nutzten Jugendliche Pager wie Scall oder Skyper – wollte man antworten, musste man sich die nächste Telefonzelle suchen!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches kleine Funkgerät am Gürtel piepte in den 90ern und zeigte kurze Textzeilen wie „Scall“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche erst 14-jährige deutsche Schwimmerin holte 1992 in Barcelona vier Olympiamedaillen?', 'Franziska van Almsick', 'Britta Steffen', 'Kristin Otto', 'Sandra Völker', 'A', 'medium', '„Franzi“ gewann in ihrer Karriere zehn olympische Medaillen und war in den 90ern eines der bekanntesten Werbegesichter Deutschlands.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche erst 14-jährige deutsche Schwimmerin holte 1992 in Barcelona vier Olympiamedaillen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr startete die umstrittene deutsche Rechtschreibreform von „daß“ zu „dass“?', '1992', '1996', '2001', '1989', 'B', 'medium', 'Die Reform von 1996 regelte „ss“ und „ß“ neu (Fluss statt Fluß) – mehrere große Zeitungen wehrten sich anfangs jahrelang dagegen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr startete die umstrittene deutsche Rechtschreibreform von „daß“ zu „dass“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Großstaat zerfiel im Dezember 1991 offiziell in 15 unabhängige Republiken?', 'Jugoslawien', 'Tschechoslowakei', 'Sowjetunion', 'Ostblock-Bund', 'C', 'medium', 'Am 25. Dezember 1991 trat Michail Gorbatschow zurück, und über dem Kreml wurde erstmals wieder die russische Trikolore gehisst.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Großstaat zerfiel im Dezember 1991 offiziell in 15 unabhängige Republiken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Horrorfilm von 1999 wirkte wie echte, im Wald gefundene Amateur-Videokassetten?', 'Scream-Film', 'The Ring-Film', 'Sixth Sense', 'Blair Witch Project', 'D', 'medium', 'Durch eine geniale frühe Internet-Kampagne glaubten anfangs viele Zuschauer wirklich, die drei Filmstudenten seien im Wald von Maryland verschwunden!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Horrorfilm von 1999 wirkte wie echte, im Wald gefundene Amateur-Videokassetten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Nach der Trennung welcher Boyband 1996 wurden in Großbritannien sogar Sorgentelefone geschaltet?', 'Take That', 'East 17', 'Boyzone', 'Caught in the Act', 'A', 'medium', 'Nach dem Ausstieg von Robbie Williams gaben Gary, Mark, Howard und Jason am 13. Februar 1996 das Aus bekannt – zehn Jahre später folgte ein riesiges Comeback.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Nach der Trennung welcher Boyband 1996 wurden in Großbritannien sogar Sorgentelefone geschaltet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher tragische Unfall im Juli 2000 bei Paris besiegelte das Ende der Concorde?', 'Zusammenstoß im Nebel', 'Absturz direkt nach Start', 'Blitzschlag über dem Meer', 'Ausfall im Landeanflug', 'B', 'medium', 'Ein Metallteil auf der Startbahn ließ einen Reifen platzen und einen Tank aufreißen – nach dem Absturz von Air-France-Flug 4590 wurde die Concorde 2003 ausgemustert.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher tragische Unfall im Juli 2000 bei Paris besiegelte das Ende der Concorde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Werbespruch des Elektronikmarkts Saturn prägte ab 2002 jahrelang das deutsche Konsumgefühl?', 'Ich bin doch nicht blöd', 'Quadratisch und gut', 'Geiz ist geil', 'Nichts ist unmöglich', 'C', 'medium', '„Geiz ist geil“ wurde so erfolgreich und gleichzeitig umstritten, dass Saturn den Slogan nach fünf Jahren bewusst wieder beendete.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Werbespruch des Elektronikmarkts Saturn prägte ab 2002 jahrelang das deutsche Konsumgefühl?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches verheerende Umweltdrama im März 1989 vor Alaska gilt als eine der größten Ölpest-Katastrophen auf See?', 'Deepwater Horizon', 'Prestige-Unglück', 'Erika-Havarie', 'Exxon Valdez', 'D', 'medium', 'Der Öltanker Exxon Valdez lief im Prinz-William-Sund auf ein Riff und verlor rund 40 Millionen Liter Rohöl – danach wurden Doppelhüllentanker Pflicht.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches verheerende Umweltdrama im März 1989 vor Alaska gilt als eine der größten Ölpest-Katastrophen auf See?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher französische Kino-Liebling von 2001 mit Audrey Tautou verzauberte ganz Europa?', 'Die Welt der Amélie', 'Ziemlich beste Freunde', 'Chocolat in Frankreich', 'Monsieur Mathieu', 'A', 'medium', 'Amélie Poulain mit ihren kleinen guten Taten im Pariser Viertel Montmartre machte das Café „Les Deux Moulins“ zum weltweiten Pilgerort.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher französische Kino-Liebling von 2001 mit Audrey Tautou verzauberte ganz Europa?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche zweifache Olympiasiegerin im Eiskunstlauf (1984 und 1988) war einer der größten Sportstars der DDR?', 'Anni Friesinger', 'Katarina Witt', 'Heike Drechsler', 'Gunda Niemann', 'B', 'medium', 'Katarina Witts „Carmen“-Kür bei den Olympischen Spielen 1988 in Calgary gilt bis heute als einer der berühmtesten Auftritte im Eiskunstlauf.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche zweifache Olympiasiegerin im Eiskunstlauf (1984 und 1988) war einer der größten Sportstars der DDR?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche globale Börsenkrise begann im März 2000 mit dem Absturz vieler Internet-Aktien?', 'Immobilienkrise', 'Ölpreiskrise', 'Dotcom-Blase', 'Asienkrise', 'C', 'medium', 'In Deutschland riss das Platzen der Dotcom-Blase den einst gefeierten „Neuen Markt“ in Frankfurt mit in die Tiefe.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche globale Börsenkrise begann im März 2000 mit dem Absturz vieler Internet-Aktien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher verheerende Hurrikan überflutete im August 2005 weite Teile von New Orleans?', 'Hurrikan Andrew', 'Hurrikan Sandy', 'Hurrikan Irma', 'Hurrikan Katrina', 'D', 'medium', 'Hurrikan Katrina richtete über 125 Milliarden Dollar Schaden an und legte schmerzhafte soziale Missstände bei der Rettung der Bevölkerung offen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher verheerende Hurrikan überflutete im August 2005 weite Teile von New Orleans?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Polit-Skandal von 1999 drehte sich um schwarze Kassen und anonyme Parteispenden?', 'CDU-Spendenaffäre', 'Flick-Affäre', 'Amigo-Affäre', 'Bonusmeilen-Affäre', 'A', 'medium', 'In der Folge trat Wolfgang Schäuble als Parteivorsitzender zurück, und die bisherige Generalsekretärin Angela Merkel übernahm 2000 die CDU-Spitze.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Polit-Skandal von 1999 drehte sich um schwarze Kassen und anonyme Parteispenden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher TV-Scherz von Stefan Raab machte 1999 einen Nachbarschaftsstreit zum Nummer-1-Hit?', 'Wadde hadde dudde da', 'Maschendrahtzaun', 'Böörti Böörti Vogts', 'Hier kommt die Maus', 'B', 'medium', 'Aus Regina Zindlers sächsischer Aussprache von „Maschendrahtzaun“ in einer Gerichtsshow bastelte Raab einen Country-Song, der über eine Million Mal verkauft wurde.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher TV-Scherz von Stefan Raab machte 1999 einen Nachbarschaftsstreit zum Nummer-1-Hit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Musikformat von Sony (ab 1992) nutzte winzige geschützte Scheiben zum Selbstbespielen?', 'LaserDisc', 'Zip-Disk', 'MiniDisc', 'DAT-Tape', 'C', 'medium', 'Die MiniDisc war robust, leicht zu schneiden und in Japan riesig beliebt – in Europa wurde sie bald von billigen CD-Brennern und MP3-Playern überholt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Musikformat von Sony (ab 1992) nutzte winzige geschützte Scheiben zum Selbstbespielen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Klon-Tier wurde 1996 in Schottland als erstes Säugetier aus einer Körperzelle geboren?', 'Kuh Bella', 'Hund Snuppy', 'Katze Copycat', 'Schaf Dolly', 'D', 'medium', 'Klonschaf Dolly (benannt nach Country-Star Dolly Parton) löste weltweit gewaltige ethische Debatten über Gentechnik aus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Klon-Tier wurde 1996 in Schottland als erstes Säugetier aus einer Körperzelle geboren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches 1990 gestartete Weltraumteleskop lieferte erstmals scharfe Farbfotos ferner Galaxien?', 'Hubble-Teleskop', 'James-Webb-Teleskop', 'Kepler-Teleskop', 'Spitzer-Teleskop', 'A', 'medium', 'Anfangs lieferte Hubble wegen eines winzigen Schleiffehlers am Spiegel nur unscharfe Bilder – erst Astronauten verpassten ihm 1993 im All eine „Brille“!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches 1990 gestartete Weltraumteleskop lieferte erstmals scharfe Farbfotos ferner Galaxien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher spanische Sommer-Ohrwurm von drei Schwestern sorgte 2002 für einen Kult-Handtanz?', 'Macarena', 'The Ketchup Song', 'Chihuahua', 'Mambo No. 5', 'B', 'medium', '„Aserejé“ von Las Ketchup (The Ketchup Song) verkaufte sich über sieben Millionen Mal – der scheinbare Fantasie-Refrain ist eigentlich eine verballhornte Version von „Rapper’s Delight“.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher spanische Sommer-Ohrwurm von drei Schwestern sorgte 2002 für einen Kult-Handtanz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sommerhit von O-Zone (2004) prägte das weltberühmte „Numa Numa“-Webcamvideo?', 'Blue Da Ba Dee', 'Cotton Eye Joe', 'Dragostea Din Tei', 'Boten Anna', 'C', 'medium', 'Gary Brolsmas fröhliches Webcam-Playback zu „Dragostea Din Tei“ war Ende 2004 eines der allerersten großen viralen Videos noch vor YouTube.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sommerhit von O-Zone (2004) prägte das weltberühmte „Numa Numa“-Webcamvideo?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sci-Fi-Film von 1999 mit Keanu Reeves revolutionierte mit Zeitlupe das Actionkino?', 'Terminator 2', 'Fight Club', 'Inception', 'Matrix', 'D', 'medium', 'Die rote oder blaue Pille, grüne fallende Zeichen und Neo im schwarzen Mantel machten „Matrix“ zu einem der einflussreichsten Filme der Jahrtausendwende.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sci-Fi-Film von 1999 mit Keanu Reeves revolutionierte mit Zeitlupe das Actionkino?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Terrorereignis am 11. September 2001 veränderte Weltpolitik und Flugreisen für immer?', 'Anschläge auf New York', 'Anschläge auf Madrid', 'Anschläge auf London', 'Anschlag in Oklahoma', 'A', 'medium', 'Nach den Anschlägen auf das World Trade Center und das Pentagon wurden weltweit strenge Flughafenkontrollen und Sicherheitsregeln im Cockpit eingeführt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Terrorereignis am 11. September 2001 veränderte Weltpolitik und Flugreisen für immer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Aktie wurde 1996 mit Manfred Krug als sichere „Volksaktie“ beworben?', 'Post-Aktie', 'Telekom-Aktie', 'Siemens-Aktie', 'Lufthansa-Aktie', 'B', 'medium', 'Nach einem kurzen Höhenflug auf über 100 Euro im Jahr 2000 stürzte die T-Aktie tief ab und prägte jahrelang die deutsche Aktienskepsis.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Aktie wurde 1996 mit Manfred Krug als sichere „Volksaktie“ beworben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches politische Großereignis am 1. Mai 2004 vergrößerte die EU auf einen Schlag um zehn Länder?', 'Schengen-Start', 'Euro-Einführung', 'EU-Osterweiterung', 'Brexit-Abkommen', 'C', 'medium', 'Polen, Tschechien, Ungarn, die baltischen Staaten, Slowakei, Slowenien, Malta und Zypern traten 2004 gemeinsam bei und überwanden die alte Ost-West-Teilung Europas.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches politische Großereignis am 1. Mai 2004 vergrößerte die EU auf einen Schlag um zehn Länder?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Sofortbild-Kamera spuckte in den 80ern das Foto direkt zum Trocknen aus?', 'Kodak Instamatic', 'Agfa Clack', 'Leica M6', 'Polaroid', 'D', 'medium', 'Übrigens riet Polaroid selbst vom heftigen Wedeln ab – obwohl OutKast 2003 in „Hey Ya!“ alle zum „Shake it like a Polaroid picture“ animierten!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Sofortbild-Kamera spuckte in den 80ern das Foto direkt zum Trocknen aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches historische Ereignis am 1. Juli 1997 beendete die britische Kolonialzeit in Asien?', 'Rückgabe Hongkongs', 'Rückgabe Macaus', 'Unabhängigkeit Singapurs', 'Teilung Koreas', 'A', 'medium', 'Großbritannien übergab Hongkong 1997 unter dem Prinzip „Ein Land, zwei Systeme“ feierlich an die Volksrepublik China.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches historische Ereignis am 1. Juli 1997 beendete die britische Kolonialzeit in Asien?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche deutsche Sozialreform legte im Januar 2005 Arbeitslosen- und Sozialhilfe zusammen?', 'Riester-Rente', 'Hartz IV', 'Bafög-Reform', 'Mütterrente', 'B', 'medium', 'Benannt nach VW-Manager Peter Hartz löste Hartz IV heftige Montagsdemonstrationen aus und wurde erst 2023 vom Bürgergeld abgelöst.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche deutsche Sozialreform legte im Januar 2005 Arbeitslosen- und Sozialhilfe zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche russische Raumstation kreiste 15 Jahre lang, bevor sie 2001 im Pazifik verglühte?', 'Skylab', 'Saljut 7', 'Mir', 'Tiangong', 'C', 'medium', 'Die Raumstation Mir („Frieden“) war das erste modular aufgebaute Weltraumlabor und wichtigster Wegbereiter für die heutige ISS.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche russische Raumstation kreiste 15 Jahre lang, bevor sie 2001 im Pazifik verglühte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches PC-Büroprogramm-Paket eroberte ab den 90ern mit Word, Excel und PowerPoint die Büros?', 'StarOffice', 'Lotus SmartSuite', 'WordPerfect', 'Microsoft Office', 'D', 'medium', 'Die Einführung von Windows 95 begleitete Microsoft mit den Rolling Stones („Start Me Up“) und einem von Brian Eno komponierten Startsound.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches PC-Büroprogramm-Paket eroberte ab den 90ern mit Word, Excel und PowerPoint die Büros?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nannte man den FC Schalke 04 nach dem dramatischen Vier-Minuten-Finale im Mai 2001?', 'Meister der Herzen', 'Wunder von Bern', 'Schande von Gijón', 'Nacht von Sevilla', 'A', 'medium', 'In Hamburg traf Patrik Andersson per indirektem Freistoß in der 94. Minute zum 1:1 für Bayern München und schnappte dem schon feiernden Schalke die Schale weg.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nannte man den FC Schalke 04 nach dem dramatischen Vier-Minuten-Finale im Mai 2001?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher absichtlich falsche Werbespruch von Verona Feldbusch wurde 1999 zum Kult?', 'Nichts geht mehr', 'Da werden Sie geholfen', 'Ich bin drin', 'Einfach machen', 'B', 'medium', 'Neben dem Iglo-„Blubb“ sorgte Verona Feldbusch 1999 in der Auskunft-Werbung (11880) mit dem absichtlich falschen „Da werden Sie geholfen“ für Kult.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher absichtlich falsche Werbespruch von Verona Feldbusch wurde 1999 zum Kult?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher US-Bilanzskandal von 2001 brachte einen gefeierten Energiekonzern aus Texas zu Fall?', 'Wirecard-Skandal', 'Lehman-Pleite', 'Enron-Skandal', 'WorldCom-Fall', 'C', 'medium', 'Der Kollaps von Enron riss auch die traditionsreiche Wirtschaftsprüfungsgesellschaft Arthur Andersen mit in den Untergang und führte zu strengeren US-Bilanzgesetzen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher US-Bilanzskandal von 2001 brachte einen gefeierten Energiekonzern aus Texas zu Fall?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Teenie-Komödie von 1999 rund um einen warmen Apfelkuchen prägte die frühen 2000er?', 'Scary Movie', 'Clueless', 'Road Trip', 'American Pie', 'D', 'medium', '„American Pie“ löste eine ganze Welle an Highschool-Komödien aus und machte den Spruch „Einmal, im Ferienlager…“ weltberühmt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Teenie-Komödie von 1999 rund um einen warmen Apfelkuchen prägte die frühen 2000er?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Skandal-Moment im WM-Finale 2006 in Berlin beendete Zinédine Zidanes Karriere?', 'Kopfstoß gegen Materazzi', 'Handtor im Strafraum', 'Streit mit dem Trainer', 'Verschossener Elfmeter', 'A', 'medium', 'In der 110. Minute der Verlängerung sah Frankreichs Superstar Rot – Italien gewann das Finale im Berliner Olympiastadion anschließend im Elfmeterschießen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Skandal-Moment im WM-Finale 2006 in Berlin beendete Zinédine Zidanes Karriere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Moderator prägte ab 1995 mit zynischem Witz bei Sat.1 das Late-Night-TV?', 'Stefan Raab', 'Harald Schmidt', 'Anke Engelke', 'Thomas Koschwitz', 'B', 'medium', 'Gemeinsam mit Sidekick Manuel Andrack und Bandleader Helmut Zerlett setzte Harald Schmidt Maßstäbe für deutsches Late-Night-Fernsehen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Moderator prägte ab 1995 mit zynischem Witz bei Sat.1 das Late-Night-TV?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kleinen, mit Kügelchen gefüllten Plüschtiere lösten Ende der 90er eine Sammlerblase aus?', 'Monchhichis', 'Steiff-Tiere', 'Beanie Babies', 'Trolls', 'C', 'medium', 'Beanie Babies lösten Ende der 90er eine echte Spekulationsblase aus – manche Erwachsene kauften sie als angebliche Altersvorsorge, bevor der Markt platzte!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kleinen, mit Kügelchen gefüllten Plüschtiere lösten Ende der 90er eine Sammlerblase aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher beliebte MP3-Player für Windows (ab 1997) war berühmt für tausende bunte „Skins“?', 'iTunes', 'Media Player', 'VLC Player', 'Winamp', 'D', 'medium', 'Mit tausenden selbst gebastelten „Skins“ und einer praktischen Playlist war Winamp für Millionen MP3-Sammler der späten 90er der absolute Lieblingsplayer.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher beliebte MP3-Player für Windows (ab 1997) war berühmt für tausende bunte „Skins“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautete der exakte Text der allerersten SMS der Welt im Dezember 1992?', 'Merry Christmas', 'Hello World', 'Test 123', 'Happy New Year', 'A', 'hard', 'Am 3. Dezember 1992 tippte Papworth „Merry Christmas“ an einem PC und schickte die Nachricht auf ein zwei Kilogramm schweres Orbitel-Mobiltelefon.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautete der exakte Text der allerersten SMS der Welt im Dezember 1992?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautete der offizielle, auf fünf Nachkommastellen feste Euro-Kurs für die D-Mark?', '1,92450 DM', '1,95583 DM', '1,98750 DM', '1,90583 DM', 'B', 'hard', 'Genau 1,95583 D-Mark ergaben einen Euro – Millionen Deutsche trugen Anfang 2002 kleine Umrechnungstabellen und Taschenrechner beim Einkaufen mit sich herum.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautete der offizielle, auf fünf Nachkommastellen feste Euro-Kurs für die D-Mark?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche drei Kassettensysteme kämpften Anfang der 1980er im „Formatkrieg“ um Wohnzimmer?', 'VHS, DVD und Blu-ray', 'VHS, MiniDV und LaserDisc', 'VHS, Betamax und Video 2000', 'VHS, U-Matic und Super 8', 'C', 'hard', 'Obwohl Sonys Betamax und Philips’ Video 2000 (mit wendbarer Kassette!) technisch teils besser waren, siegte JVC mit VHS dank günstigerer Lizenzen und längerer Laufzeit.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche drei Kassettensysteme kämpften Anfang der 1980er im „Formatkrieg“ um Wohnzimmer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Medienskandal erschütterte 1988 Deutschland durch Live-Interviews mit Geiselnehmern?', 'Barschel-Affäre', 'Spiegel-Affäre', 'Ramstein-Unglück', 'Gladbeck-Geiseldrama', 'D', 'hard', 'Beim Geiseldrama von Gladbeck drängten sich Journalisten direkt an die Autos der Täter – als Konsequenz verschärfte der Deutsche Presserat seine Richtlinien drastisch.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Medienskandal erschütterte 1988 Deutschland durch Live-Interviews mit Geiselnehmern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Eiskunstlauf-Skandal sorgte kurz vor Olympia 1994 weltweit für Entsetzen?', 'Anschlag auf Nancy Kerrigan', 'Punktebetrug in Salt Lake', 'Dopingfall von Ben Johnson', 'Streit im deutschen Eistanz', 'A', 'hard', 'Der Ex-Mann von Rivalin Tonya Harding ließ Nancy Kerrigan mit einer Eisenstange aufs Knie schlagen – trotzdem gewann Kerrigan Wochen später in Lillehammer Silber.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Eiskunstlauf-Skandal sorgte kurz vor Olympia 1994 weltweit für Entsetzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher 1993 erschienene Webbrowser machte das Web durch direkte Bilder massentauglich?', 'Internet Explorer', 'Mosaic-Browser', 'Google Chrome', 'Mozilla Firefox', 'B', 'hard', 'Marc Andreessen entwickelte Mosaic an der University of Illinois – kurz darauf gründete er Netscape und leitete den weltweiten Internetboom ein.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher 1993 erschienene Webbrowser machte das Web durch direkte Bilder massentauglich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sprinter lief 1988 in Seoul 9,79 Sekunden und verlor Gold kurz darauf wegen Dopings?', 'Carl Lewis', 'Linford Christie', 'Ben Johnson', 'Donovan Bailey', 'C', 'hard', 'Der Fall Ben Johnson (positiv auf das Anabolikum Stanozolol) gilt als der bis dahin größte Dopingskandal der Olympischen Geschichte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sprinter lief 1988 in Seoul 9,79 Sekunden und verlor Gold kurz darauf wegen Dopings?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher langsame, teure Mobilfunk-Standard (ab 1999) zeigte schlichte Textseiten auf Handys?', 'UMTS', 'LTE', 'DSL', 'WAP', 'D', 'hard', 'WAP (Wireless Application Protocol) war extrem teuer pro Minute – wer auf seinem Nokia versehentlich die Internet-Taste drückte, drückte in Panik sofort zehnmal auf „Auflegen“!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher langsame, teure Mobilfunk-Standard (ab 1999) zeigte schlichte Textseiten auf Handys?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher tragische Flugtag-Unfall im August 1988 führte zum Verbot riskanter Kunstflüge?', 'Flugtagunglück Ramstein', 'Absturz von Überlingen', 'Unglück von Frankfurt', 'Katastrophe von Remscheid', 'A', 'hard', 'Bei einer Kollision der italienischen Kunstflugstaffel Frecce Tricolori auf der US-Air-Base Ramstein starben 70 Menschen – danach wurde die Notfallseelsorge in Deutschland aufgebaut.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher tragische Flugtag-Unfall im August 1988 führte zum Verbot riskanter Kunstflüge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Großprojekt meldete im April 2003 die Entschlüsselung des menschlichen Erbguts?', 'CERN-Projekt', 'Humangenomprojekt', 'Apollo-Bioprojekt', 'CRISPR-Initiative', 'B', 'hard', 'Das 1990 gestartete Human Genome Project entschlüsselte rund drei Milliarden Basenpaare der menschlichen DNA – im Wettlauf mit Craig Venters Privatfirma Celera.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Großprojekt meldete im April 2003 die Entschlüsselung des menschlichen Erbguts?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß das freundliche, gelbe Hand-Maskottchen der Deutschen Bundespost zur Postleitzahlen-Umstellung 1993?', 'Paul', 'Fritz', 'Rolf', 'Max', 'C', 'hard', 'Rolf mit seinen fünf Fingern stand auf Postkarten, Plakaten und dicken gelben Postleitzahlenbüchern, die jeder deutsche Haushalt 1993 kostenlos erhielt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß das freundliche, gelbe Hand-Maskottchen der Deutschen Bundespost zur Postleitzahlen-Umstellung 1993?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Nokia-Gaming-Handy von 2003 bekam wegen seiner seltsamen Form den Namen „Taco-Phone“?', 'Nokia 7650', 'Nokia 8110', 'Nokia Communicator', 'Nokia N-Gage', 'D', 'hard', 'Beim ersten Nokia N-Gage lagen Mikrofon und Lautsprecher an der schmalen Seitenkante, sodass Telefonierende aussahen, als hielten sie sich einen Taco ans Ohr!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Nokia-Gaming-Handy von 2003 bekam wegen seiner seltsamen Form den Namen „Taco-Phone“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche DVD-Regionalcode-Nummer galt ab Ende der 90er für Kauf-DVDs in Deutschland, Westeuropa und Japan?', 'Regionalcode 2', 'Regionalcode 1', 'Regionalcode 4', 'Regionalcode 5', 'A', 'hard', 'US-DVDs trugen Regionalcode 1 – weil Kinofilme damals in Europa oft Monate später starteten, sollten Regionalcodes günstige US-Importe blockieren.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche DVD-Regionalcode-Nummer galt ab Ende der 90er für Kauf-DVDs in Deutschland, Westeuropa und Japan?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches deutsche Börsensegment stieg 1997–2000 steil an und schloss 2003 nach 96 % Absturz?', 'MDAX', 'Neuer Markt', 'SDAX', 'TecDAX', 'B', 'hard', 'Der NEMAX 50 am Neuen Markt in Frankfurt stieg bis März 2000 auf fast 9.600 Punkte – nach dem Platzen der Dotcom-Blase fiel er unter 350 Punkte!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches deutsche Börsensegment stieg 1997–2000 steil an und schloss 2003 nach 96 % Absturz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche frühe Spaß-Webseite von 1998 zeigte endlos tanzende animierte Hamster?', 'Dancing Baby', 'Nyan Cat', 'Hampster Dance', 'Badger Badger', 'C', 'hard', 'Deidre LaCarte erstellte die Seite als Wette für ihren echten Hamster Hampton – das beschleunigte „Dee-da-dee“-Lied schaffte es 2000 sogar in die Charts!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche frühe Spaß-Webseite von 1998 zeigte endlos tanzende animierte Hamster?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches 100-MB-Wechselmedium von Iomega rettete Ende der 90er vor zu kleinen Disketten?', 'DAT-Band', 'CompactFlash', 'SmartMedia', 'Zip-Diskette', 'D', 'hard', 'Die blaue Iomega Zip-Diskette fasste so viel wie 70 normale Disketten – gefürchtet war allerdings das berüchtigte „Click of Death“, das Laufwerk und Daten zerstörte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches 100-MB-Wechselmedium von Iomega rettete Ende der 90er vor zu kleinen Disketten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher bekannte Spitzname bezeichnete in Westdeutschland das silberfarbene 5-Mark-Stück?', 'Heiermann', 'Sechser', 'Groschen', 'Zwickel', 'A', 'hard', 'Ein Groschen war das 10-Pfennig-Stück, ein Zwickel das 2-Mark-Stück und der „Heiermann“ das beliebte silberfarbene 5-Mark-Stück.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher bekannte Spitzname bezeichnete in Westdeutschland das silberfarbene 5-Mark-Stück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher historische Friedensvertrag von 1995 beendete den blutigen Bosnienkrieg nach dem Zerfall Jugoslawiens?', 'Oslo-Abkommen', 'Abkommen von Dayton', 'Vertrag von Maastricht', 'Gute-Freitag-Abkommen', 'B', 'hard', 'Das auf einer US-Luftwaffenbasis in Ohio ausgehandelte Abkommen von Dayton teilte Bosnien und Herzegowina in zwei Landesteile und beendete den dreieinhalbjährigen Krieg.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher historische Friedensvertrag von 1995 beendete den blutigen Bosnienkrieg nach dem Zerfall Jugoslawiens?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches historische Friedensabkommen von 1998 beendete weitgehend den Nordirlandkonflikt?', 'Oslo-Abkommen', 'Abkommen von Dayton', 'Karfreitagsabkommen', 'Schengen-Abkommen', 'C', 'hard', 'Das Karfreitagsabkommen (Good Friday Agreement) vom 10. April 1998 schuf eine gemeinsame Regionalregierung und öffnete die Grenze zwischen Nordirland und Irland.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches historische Friedensabkommen von 1998 beendete weitgehend den Nordirlandkonflikt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher holprige Spiel-Spruch aus „Zero Wing“ wurde 2001 zum weltweiten Internet-Meme?', 'The cake is a lie in Portal', 'Leeroy Jenkins stürmt los!', 'It’s over 9000 bei Vegeta!', 'All your base are belong to us', 'D', 'hard', 'Der herrlich holprige englische Satz „All your base are belong to us“ tauchte Anfang 2001 plötzlich überall auf Flash-Videos, Straßen-Schildern und T-Shirts auf.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher holprige Spiel-Spruch aus „Zero Wing“ wurde 2001 zum weltweiten Internet-Meme?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Nachrichtensendung sprach Dagmar Berghoff ab 1976 als erste Frau im deutschen TV?', 'Tagesschau', 'Tagesthemen', 'Wochenspiegel', 'Bericht aus Bonn', 'A', 'hard', 'Dagmar Berghoff war ab 1976 die erste Sprecherin der Tagesschau und prägte als „Miss Tagesschau“ fast 24 Jahre lang die 20-Uhr-Nachrichten bis Ende 1999.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Nachrichtensendung sprach Dagmar Berghoff ab 1976 als erste Frau im deutschen TV?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche US-Raumfähre zerbrach im Februar 2003 beim Wiedereintritt kurz vor der Landung?', 'Challenger', 'Columbia', 'Discovery', 'Atlantis', 'B', 'hard', 'Ein beim Start abgebrochenes Stück Schaumstoff hatte den Hitzeschild am linken Flügel der Columbia beschädigt – alle sieben Astronauten starben.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche US-Raumfähre zerbrach im Februar 2003 beim Wiedereintritt kurz vor der Landung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche historische Währung galt in Frankreich, Belgien und Luxemburg bis zur Einführung des Euro im Jahr 2002?', 'Lira', 'Peseta', 'Franc', 'Gulden', 'C', 'hard', 'Zusammen mit dem österreichischen Schilling, der italienischen Lira, der spanischen Peseta und dem niederländischen Gulden verabschiedete sich der Franc 2002.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche historische Währung galt in Frankreich, Belgien und Luxemburg bis zur Einführung des Euro im Jahr 2002?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher italienische Lebensmittelriese sorgte 2003 für Europas größten Bilanzskandal?', 'Barilla', 'Ferrero', 'Lavazza', 'Parmalat', 'D', 'hard', 'Parmalat hatte angebliche Milliarden-Guthaben auf den Kaimaninseln schlicht per Scanner und Kopierer auf gefälschten Bankbriefbögen erfunden!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher italienische Lebensmittelriese sorgte 2003 für Europas größten Bilanzskandal?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche digitale Telefonleitung erlaubte in den 90ern erstmals Surfen und Telefonieren zugleich?', 'ISDN', 'UMTS', 'GPRS', 'EDGE', 'A', 'hard', 'Mit ISDN hatte man zwei 64-kbit/s-Kanäle – wer richtig angeben wollte, schaltete für teures Geld „Kanalbündelung“ ein und surfte mit 128 kbit/s!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche digitale Telefonleitung erlaubte in den 90ern erstmals Surfen und Telefonieren zugleich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche letzte Spielkonsole von SEGA erschien 1999 mit Modem und Display im Controller?', 'SEGA Saturn', 'SEGA Dreamcast', 'SEGA Mega Drive', 'SEGA Master System', 'B', 'hard', 'Die Dreamcast war ihrer Zeit mit Online-Gaming und der Visual Memory Unit weit voraus – unterlag aber dennoch dem Hype um die PlayStation 2.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche letzte Spielkonsole von SEGA erschien 1999 mit Modem und Display im Controller?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Polit-Skandal der 80er drehte sich um verdeckte Spenden eines Konzerns?', 'Amigo-Affäre', 'Barschel-Affäre', 'Flick-Affäre', 'Starfighter-Affäre', 'C', 'hard', 'Die Flick-Affäre kostete Wirtschaftsminister Otto Graf Lambsdorff und Bundestagspräsident Rainer Barzel ihre Ämter und verschärfte das Parteiengesetz.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Polit-Skandal der 80er drehte sich um verdeckte Spenden eines Konzerns?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche warme Speise wurde 1994 in Kalifornien als eine der allerersten Waren online bestellt?', 'Eine Musik-CD', 'Ein Paar Sneaker', 'Ein Taschenbuch', 'Eine Peperoni-Pizza', 'D', 'hard', 'Im August 1994 startete Pizza Hut in Santa Cruz (Kalifornien) „PizzaNet“ – eine große Pizza mit Peperoni, Pilzen und Extra-Käse schrieb E-Commerce-Geschichte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche warme Speise wurde 1994 in Kalifornien als eine der allerersten Waren online bestellt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches alkoholfreie Bier prägte 1995 den Slogan „Nicht immer, aber immer öfter“?', 'Clausthaler', 'Jever Fun', 'Erdinger', 'Beck’s Blue', 'A', 'hard', 'Der eingängige Werbeslogan von Clausthaler wanderte direkt in die deutsche Alltagssprache.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches alkoholfreie Bier prägte 1995 den Slogan „Nicht immer, aber immer öfter“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Atemwegserkrankung breitete sich 2003 erstmals durch ein Coronavirus von China aus?', 'MERS', 'SARS', 'Ebola', 'Zika', 'B', 'hard', 'SARS-CoV-1 löste 2003 weltweit strenge Fieberkontrollen an Flughäfen aus, konnte aber innerhalb weniger Monate vollständig eingedämmt werden.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Atemwegserkrankung breitete sich 2003 erstmals durch ein Coronavirus von China aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem Jahr beendeten freie Wahlen offiziell das Apartheid-System in Südafrika?', '1990', '1992', '1994', '1996', 'C', 'hard', 'Nach 27 Jahren Haft wurde Nelson Mandela im Mai 1994 als erster demokratisch gewählter schwarzer Präsident Südafrikas vereidigt.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem Jahr beendeten freie Wahlen offiziell das Apartheid-System in Südafrika?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche 3D-Animation verbreitete sich 1996 per E-Mail und tanzte sogar in „Ally McBeal“?', 'Hampster Dance', 'Crazy Frog', 'Badger Dance', 'Dancing Baby', 'D', 'hard', 'Das „Dancing Baby“ (auch „Ooga-Chaka Baby“) entstand eigentlich als bloße Demo-Datei für eine 3D-Software und wurde eines der allerersten viralen Memes.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche 3D-Animation verbreitete sich 1996 per E-Mail und tanzte sogar in „Ally McBeal“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Mobilfunkstandard brachte Deutschland im Jahr 2000 über 50 Milliarden Euro ein?', 'UMTS', 'GSM', 'LTE', 'GPRS', 'A', 'hard', 'Die UMTS-Auktion im Sommer 2000 war eine der teuersten Versteigerungen der Wirtschaftsgeschichte – die versprochenen schnellen Videotelefonate setzten sich aber erst Jahre später mit Smartphones durch.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Mobilfunkstandard brachte Deutschland im Jahr 2000 über 50 Milliarden Euro ein?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Maßeinheit für Radioaktivität lernte ganz Deutschland nach Tschernobyl 1986 kennen?', 'Röntgen', 'Becquerel', 'Newton', 'Pascal', 'B', 'hard', 'In den Nachrichten im Mai 1986 ging es täglich um Becquerel pro Kilogramm in Spinat, Milch und Waldpilzen (benannt nach Physiker Henri Becquerel).'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Maßeinheit für Radioaktivität lernte ganz Deutschland nach Tschernobyl 1986 kennen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Sender startete am 1. Januar 1984 als allererster privater TV-Sender Deutschlands?', 'RTL plus', 'ProSieben', 'Sat.1', 'Tele 5', 'C', 'hard', 'Nur einen einzigen Tag später – am 2. Januar 1984 – ging auch RTL plus aus Luxemburg auf Sendung und läutete das Zeitalter des Privatfernsehens ein.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Sender startete am 1. Januar 1984 als allererster privater TV-Sender Deutschlands?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches 30 cm große, glänzende Film-Medium der 80er musste mitten im Film umgedreht werden?', 'MiniDisc', 'Betamax', 'Blu-ray', 'LaserDisc', 'D', 'hard', 'Die LaserDisc bot viel schärferes Bild als VHS, war aber teuer und musste mitten im Film oft wie eine Schallplatte umgedreht werden!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches 30 cm große, glänzende Film-Medium der 80er musste mitten im Film umgedreht werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche Regisseur schuf 1998 den rasanten Berlin-Thriller „Lola rennt“?', 'Tom Tykwer', 'Wolfgang Becker', 'Fatih Akin', 'Florian Henckel', 'A', 'hard', 'Franka Potente mit knallroten Haaren, Techno-Beats und drei verschiedenen 20-Minuten-Durchläufen machten „Lola rennt“ zum modernen Klassiker.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche Regisseur schuf 1998 den rasanten Berlin-Thriller „Lola rennt“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Deutsche gewann 1991 im rein deutschen Wimbledon-Finale gegen Boris Becker?', 'Tommy Haas', 'Michael Stich', 'Carl-Uwe Steeb', 'Rainer Schüttler', 'B', 'hard', 'Im Jahr 1992 gewannen Boris Becker und Michael Stich dann gemeinsam als Doppel die olympische Goldmedaille in Barcelona.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Deutsche gewann 1991 im rein deutschen Wimbledon-Finale gegen Boris Becker?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche rot-grüne Reform von 1999 erhöhte Steuern auf Benzin und Strom für die Rente?', 'Soli-Reform', 'Riester-Reform', 'Ökosteuer', 'MwSt-Novelle', 'C', 'hard', 'Die Ökosteuer sollte Energieverbrauch teurer und menschliche Arbeit durch niedrigere Rentenbeiträge günstiger machen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche rot-grüne Reform von 1999 erhöhte Steuern auf Benzin und Strom für die Rente?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Skispringer gewann 2001/02 als Erster alle vier Springen der Vierschanzentournee?', 'Martin Schmitt', 'Jens Weißflog', 'Dieter Thoma', 'Sven Hannawald', 'D', 'hard', 'Zusammen mit Martin Schmitt löste Sven Hannawald um die Jahrtausendwende einen riesigen Skisprung-Boom im deutschen Fernsehen aus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Skispringer gewann 2001/02 als Erster alle vier Springen der Vierschanzentournee?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Fotograf schoss 1996 zufällig in Kalifornien das spätere Windows-XP-Bild „Bliss“?', 'Charles O’Rear', 'Ansel Adams', 'Steve McCurry', 'Annie Leibovitz', 'A', 'hard', 'Weil die grünen Weinhügel nach einem Reblausbefall damals gerade leer waren, entstand das perfekte grüne Gras-Foto ganz ohne Photoshop!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Fotograf schoss 1996 zufällig in Kalifornien das spätere Windows-XP-Bild „Bliss“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches große deutsche Musikfestival feierte 1985 am Nürburgring seine allererste Premiere?', 'Wacken Open Air', 'Rock am Ring', 'Hurricane Festival', 'Southside Festival', 'B', 'hard', 'Bei der allerersten Ausgabe von Rock am Ring 1985 spielten unter anderem U2, Joe Cocker, Foreigner und Marius Müller-Westernhagen.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches große deutsche Musikfestival feierte 1985 am Nürburgring seine allererste Premiere?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches US-Gerichtsverfahren von 1995 mit einer weißen Bronco-Verfolgung fesselte die Welt?', 'Enron-Prozess', 'Watergate-Prozess', 'O.-J.-Simpson-Prozess', 'Microsoft-Prozess', 'C', 'hard', 'Der monatelang live im Fernsehen übertragene Prozess gegen Football-Star O. J. Simpson veränderte die amerikanische Medienkultur dauerhaft.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches US-Gerichtsverfahren von 1995 mit einer weißen Bronco-Verfolgung fesselte die Welt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1995 gestartete Online-Auktionsplattform hieß im allerersten Jahr noch schlicht „AuctionWeb“?', 'Amazon', 'Alibaba', 'Hood', 'eBay', 'D', 'hard', 'Der allererste verkaufte Gegenstand auf eBay (1995) war ein kaputter Laserpointer für 14,83 Dollar – der Käufer sammelte tatsächlich kaputte Laserpointer!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1995 gestartete Online-Auktionsplattform hieß im allerersten Jahr noch schlicht „AuctionWeb“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher werbefreie öffentlich-rechtliche TV-Sender speziell für Kinder startete 1997?', 'KiKA', 'Super RTL', 'Nickelodeon', 'Toggo TV', 'A', 'hard', 'Der Kinderkanal (KiKA) von ARD und ZDF sendet aus Erfurt und brachte unter anderem Bernd das Brot in die nächtliche Endlosschleife.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher werbefreie öffentlich-rechtliche TV-Sender speziell für Kinder startete 1997?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches digitale Antennenfernsehen löste ab 2003 das analoge Rauschen auf Zimmerantennen ab?', 'DAB+', 'DVB-T', 'HDTV', 'IPTV', 'B', 'hard', 'Berlin-Brandenburg war 2003 die allererste Region weltweit, die komplett vom analogen Antennenfernsehen auf DVB-T umstellte.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches digitale Antennenfernsehen löste ab 2003 das analoge Rauschen auf Zimmerantennen ab?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Dienst von 2003 revolutionierte internationale Videotelefonate per Computer?', 'ICQ', 'TeamSpeak', 'Skype', 'Viber', 'C', 'hard', 'Mit seinem unverwechselbaren blubbernden Klingelton war Skype über ein Jahrzehnt das Synonym für kostenlose Videotelefonie rund um den Globus.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Dienst von 2003 revolutionierte internationale Videotelefonate per Computer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Friedensabkommen von 1993 führte zum Handschlag von Rabin und Arafat in Washington?', 'Camp-David-Abkommen', 'Abkommen von Dayton', 'Genfer Initiative', 'Oslo-Abkommen', 'D', 'hard', 'Für das Oslo-Abkommen erhielten Jitzchak Rabin, Schimon Peres und Jassir Arafat 1994 gemeinsam den Friedensnobelpreis.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Friedensabkommen von 1993 führte zum Handschlag von Rabin und Arafat in Washington?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche TV-Comedy-Show auf RTL prägte ab 1993 Sprüche wie „Zwei Stühle – eine Meinung“?', 'RTL Samstag Nacht', 'Die Wochenshow', 'Switch Reloaded', 'Schillerstraße', 'A', 'hard', 'RTL Samstag Nacht (1993–1998) nach dem Vorbild von „Saturday Night Live“ machte Wigald Boning, Olli Dittrich, Stefan Jürgens und Esther Schweins zu Stars.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche TV-Comedy-Show auf RTL prägte ab 1993 Sprüche wie „Zwei Stühle – eine Meinung“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Bundestrainer holte 1996 bei der EM in England Deutschlands letzten EM-Titel?', 'Franz Beckenbauer', 'Berti Vogts', 'Erich Ribbeck', 'Rudi Völler', 'B', 'hard', 'Im Halbfinale 1996 schlug Deutschland Gastgeber England im legendären Elfmeterschießen von Wembley, im Finale Tschechien mit 2:1 n. V.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Bundestrainer holte 1996 bei der EM in England Deutschlands letzten EM-Titel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß Bob Geldofs weltweites Nachfolge-Benefizkonzert im Juli 2005 zum G8-Gipfel?', 'Live Earth', 'Global Citizen', 'Live 8', 'Band Aid 20', 'C', 'hard', 'Live 8 fand 2005 parallel zum G8-Gipfel in zehn Städten (darunter an der Berliner Siegessäule) statt und brachte unter anderem Pink Floyd noch einmal auf eine Bühne.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß Bob Geldofs weltweites Nachfolge-Benefizkonzert im Juli 2005 zum G8-Gipfel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche neue fünfte Säule der deutschen Sozialversicherung wurde 1995 eingeführt?', 'Unfallversicherung', 'Krankenversicherung', 'Arbeitslosenkasse', 'Pflegeversicherung', 'D', 'hard', 'Zur Gegenfinanzierung der neuen Pflegeversicherung wurde 1995 in fast allen deutschen Bundesländern (außer Sachsen) der Buß- und Bettag als freier Feiertag gestrichen!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche neue fünfte Säule der deutschen Sozialversicherung wurde 1995 eingeführt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher deutsche TV-Entertainer trat 2000 mit „Wadde hadde dudde da?“ beim ESC an?', 'Stefan Raab', 'Guildo Horn', 'Max Mutzke', 'Helge Schneider', 'A', 'hard', 'Im glitzernden Schlaghosen-Anzug holte Stefan Raab völlig überraschend den 5. Platz beim Eurovision Song Contest.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher deutsche TV-Entertainer trat 2000 mit „Wadde hadde dudde da?“ beim ESC an?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Windows-Puzzlespiel von 1990 forderte das sichere Aufdecken eines Minenfelds?', 'Solitaire', 'Minesweeper', 'FreeCell', 'Pinball', 'B', 'hard', 'Minesweeper brachte Millionen PC-Nutzern spielerisch den schnellen Umgang mit Links- und Rechtsklick auf der Computermaus bei.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Windows-Puzzlespiel von 1990 forderte das sichere Aufdecken eines Minenfelds?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Bundespräsident hielt 1997 im Berliner Adlon die berühmte „Ruck-Rede“?', 'Richard von Weizsäcker', 'Johannes Rau', 'Roman Herzog', 'Horst Köhler', 'C', 'hard', 'Roman Herzog forderte in seiner berühmten Berliner Rede mehr Mut zu Reformen, Innovationen und Eigenverantwortung.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Bundespräsident hielt 1997 im Berliner Adlon die berühmte „Ruck-Rede“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Pixar-Film von 1995 war der allererste komplett computeranimierte Spielfilm?', 'Findet Nemo', 'Shrek-Film', 'Großes Krabbeln', 'Toy Story', 'D', 'hard', 'Mit Cowboy Woody und Space Ranger Buzz Lightyear („Bis zur Unendlichkeit und noch viel weiter!“) läutete Pixar 1995 eine neue Ära des Animationsfilms ein.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Pixar-Film von 1995 war der allererste komplett computeranimierte Spielfilm?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches PC-Aufbauspiel von 1998 begründete eine der erfolgreichsten deutschen Spielereihen?', 'Anno 1602', 'Die Siedler', 'Age of Empires', 'SimCity 2000', 'A', 'hard', '„Anno 1602 – Erschaffung einer neuen Welt“ verkaufte sich millionenfach – alle Titel der Reihe haben übrigens die Quersumme 9!'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches PC-Aufbauspiel von 1998 begründete eine der erfolgreichsten deutschen Spielereihen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß die 1999 in den USA berühmte Protestwelle gegen die WTO-Welthandelskonferenz?', 'Occupy Wall Street', 'Battle of Seattle', 'G8-Protest Genua', 'Fridays for Future', 'B', 'hard', 'Bei der „Battle of Seattle“ 1999 demonstrierten Zehntausende aus Gewerkschaften, Umweltgruppen und Initiativen gegen unfaire Welthandelsregeln.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß die 1999 in den USA berühmte Protestwelle gegen die WTO-Welthandelskonferenz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Spielberg-Film von 1993 brachte erstmals fotorealistische Computer-Dinosaurier?', 'Terminator 2', 'Independence Day', 'Jurassic Park', 'Godzilla', 'C', 'hard', 'Das zitternde Wasserglas im Jeep, das Brüllen des T. rex und John Williams’ Musik machten „Jurassic Park“ zum Meilenstein der Filmtechnik.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Spielberg-Film von 1993 brachte erstmals fotorealistische Computer-Dinosaurier?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Umwelt-Skandal von 1995 führte zum massiven Tankstellen-Boykott gegen Shell?', 'Exxon Valdez', 'Deepwater Horizon', 'Seveso-Giftwolke', 'Brent Spar', 'D', 'hard', 'Shell wollte die ausgediente Ölplattform Brent Spar einfach in der Nordsee versenken – nach weltweiten Greenpeace-Protesten und deutschen Boykotten lenkte der Konzern ein.'
FROM public.topics t WHERE t.name = 'Nostalgie-Quiz'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Umwelt-Skandal von 1995 führte zum massiven Tankstellen-Boykott gegen Shell?'
);

-- Deep-Lore (200 Fragen)
INSERT INTO public.topics (name, is_active, is_special)
VALUES ('Deep-Lore', TRUE, TRUE)
ON CONFLICT (name) DO UPDATE SET is_active = TRUE, is_special = TRUE;

INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Aus welchem besonderen Kristall schöpfen Lichtschwerter in „Star Wars“ ihre Energie?', 'Kyberkristall', 'Dilithiumkristall', 'Energonkristall', 'Tiberiumkristall', 'A', 'easy', 'Jedi-Padawane suchen sich ihren eigenen Kyberkristall auf dem Eisplaneten Ilum – erst durch die Macht erhält der Kristall seine individuelle Farbe.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Aus welchem besonderen Kristall schöpfen Lichtschwerter in „Star Wars“ ihre Energie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das berühmte blaue Polizei-Notrufzellen-Raumschiff des Doktors in „Doctor Who“?', 'Nostromo', 'TARDIS', 'Serenity', 'Normandy', 'B', 'easy', 'TARDIS steht für „Time And Relative Dimension In Space“ – weil ihr Chamäleon-Schaltkreis klemmt, bleibt sie außen eine britische Polizeizelle der 1960er und ist innen riesig.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das berühmte blaue Polizei-Notrufzellen-Raumschiff des Doktors in „Doctor Who“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte HTTP-Fehlercode im Web meldet scherzhaft „I’m a teapot“?', 'HTTP 404', 'HTTP 500', 'HTTP 418', 'HTTP 301', 'C', 'easy', 'HTTP 418 entstand 1998 als offizieller Aprilscherz im Internet-Standard RFC 2324 für das „Hyper Text Coffee Pot Control Protocol“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte HTTP-Fehlercode im Web meldet scherzhaft „I’m a teapot“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Tier ist das offizielle Maskottchen des Betriebssystems Linux?', 'Ein roter Fuchs', 'Ein grüner Frosch', 'Ein grauer Elefant', 'Ein kleiner Pinguin', 'D', 'easy', 'Der pummelige Pinguin heißt „Tux“ – angeblich wählte Linus Torvalds ihn, nachdem er im Zoo in Canberra einmal von einem Zwergpinguin gebissen wurde.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Tier ist das offizielle Maskottchen des Betriebssystems Linux?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, unmögliche Test-Simulation trickst James T. Kirk in „Star Trek“ aus?', 'Kobayashi Maru', 'Oberste Direktive', 'Omega-Direktive', 'Kessel-Flug', 'A', 'easy', 'Der Kobayashi-Maru-Test prüft den Charakter im Angesicht einer sicheren Niederlage – Kirk programmierte die Simulation heimlich um, weil er nicht an ausweglose Szenarien glaubt.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, unmögliche Test-Simulation trickst James T. Kirk in „Star Trek“ aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche magische Metall-Legierung bildet in „Der Herr der Ringe“ Frodos unzerstörbares Kettenhemd?', 'Adamantium', 'Mithril', 'Vibranium', 'Beskar', 'B', 'easy', 'Das silbrig glänzende Mithril wurde von den Zwergen in Moria abgebaut, war federleicht und dennoch härter als Drachenschuppen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche magische Metall-Legierung bildet in „Der Herr der Ringe“ Frodos unzerstörbares Kettenhemd?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl entspricht im binären Zahlensystem der Computer genau der dezimalen Zahl 8?', '1010', '1100', '1000', '0111', 'C', 'easy', 'Im Binärsystem stehen die Stellen für Zweierpotenzen (8, 4, 2, 1) – deshalb ergibt 1000 genau 8.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl entspricht im binären Zahlensystem der Computer genau der dezimalen Zahl 8?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche furchterregenden Cyborg-Gegner in „Star Trek“ begrüßen Schiffe mit „Widerstand ist zwecklos“?', 'Klingonen', 'Romulaner', 'Ferengi', 'Die Borg', 'D', 'easy', 'Die Borg bilden ein kollektives Schwarmbewusstsein in gigantischen Würfel-Raumschiffen und assimilieren fremde Technologien und Lebewesen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche furchterregenden Cyborg-Gegner in „Star Trek“ begrüßen Schiffe mit „Widerstand ist zwecklos“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man beim Programmieren die Technik, einem stillen Spielzeug seinen Code laut zu erklären?', 'Rubber Duck Debugging', 'Ghost Code Review', 'Silent Pair Coding', 'Shadow Scripting', 'A', 'easy', 'Wenn man einer kleinen Quietscheente Zeile für Zeile erklärt, was der Code eigentlich tun soll, fällt einem der eigene Denkfehler oft von selbst auf!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man beim Programmieren die Technik, einem stillen Spielzeug seinen Code laut zu erklären?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl nennt man in der Mathematik eine 1 gefolgt von genau hundert Nullen?', 'Trilliarde', 'Googol', 'Zentillion', 'Myriade', 'B', 'easy', 'Ein neunjähriger Neffe des Mathematikers Edward Kasner erfand 1938 das Wort „Googol“ – später diente ein leichter Tippfehler davon als Name für Google!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl nennt man in der Mathematik eine 1 gefolgt von genau hundert Nullen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches extrem widerstandsfähige Metall schmieden die Mandalorianer in „Star Wars“ für ihre Rüstungen?', 'Durastahl', 'Mithril', 'Beskar', 'Orichalcum', 'C', 'easy', 'Reines Beskar (Mandalorianisches Eisen) hält sogar direkten Treffern von Blastern und Lichtschwertern stand.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches extrem widerstandsfähige Metall schmieden die Mandalorianer in „Star Wars“ für ihre Rüstungen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte IP-Adresse führt im Netzwerk immer wieder zurück auf den eigenen Computer?', '192.168.0.1', '255.255.255.0', '8.8.8.8', '127.0.0.1', 'D', 'easy', 'Die Loopback-Adresse 127.0.0.1 (localhost) inspirierte das klassische Nerd-T-Shirt: „There’s no place like 127.0.0.1“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte IP-Adresse führt im Netzwerk immer wieder zurück auf den eigenen Computer?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das nahrhafte, dünne Wegbrot der Elben aus „Der Herr der Ringe“?', 'Lembas', 'Miruvor', 'Athelas', 'Entwasser', 'A', 'easy', 'In Mallorn-Blätter eingewickelt bleibt Lembas monatelang frisch – schon ein einziger kleiner Bissen soll einen Wanderer einen ganzen Tag lang sättigen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das nahrhafte, dünne Wegbrot der Elben aus „Der Herr der Ringe“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Gedankenexperiment der Quantenphysik nutzt eine Kiste mit Giftampulle?', 'Laplaces Dämon', 'Schrödingers Katze', 'Maxwells Dämon', 'Ockhams Messer', 'B', 'easy', 'Schrödinger wollte 1935 eigentlich zeigen, wie absurd die Quanten-Überlagerung („gleichzeitig tot und lebendig“) auf große Alltagsgegenstände übertragen wirkt.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Gedankenexperiment der Quantenphysik nutzt eine Kiste mit Giftampulle?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berüchtigte geheime Befehl vernichtete in „Star Wars: Episode III“ fast den gesamten Jedi-Orden?', 'Order 99', 'Order 42', 'Order 66', 'Order 01', 'C', 'easy', 'Durch geheime Inhibitor-Chips im Kopf wandten sich die Klonkrieger auf Kanzler Palpatines Kommando „Führt die Order 66 aus“ blitzartig gegen ihre Jedi-Generäle.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berüchtigte geheime Befehl vernichtete in „Star Wars: Episode III“ fast den gesamten Jedi-Orden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lange braucht ein Lichtstrahl von der Oberfläche unserer Sonne ungefähr bis zur Erde?', 'Etwa 1 Minute', 'Etwa 24 Minuten', 'Etwa 42 Sekunden', 'Etwa 8 Minuten', 'D', 'easy', 'Genauer sind es rund 8 Minuten und 20 Sekunden – wenn wir die Sonne anschauen, sehen wir also immer in ihre nahe Vergangenheit.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lange braucht ein Lichtstrahl von der Oberfläche unserer Sonne ungefähr bis zur Erde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Mit welchem berüchtigten Befehl verlässt man den Texteditor „Vim“ im Terminal ohne zu speichern?', ':q!', 'exit', 'Ctrl+X', '/quit', 'A', 'easy', 'Die Frage „Wie beende ich Vim?“ zählt seit Jahrzehnten zu den meistgesuchten Programmierer-Fragen auf Stack Overflow.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Mit welchem berüchtigten Befehl verlässt man den Texteditor „Vim“ im Terminal ohne zu speichern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet die offizielle Kennung des berühmten Raumschiffs Enterprise aus „Star Trek“?', 'NX-01', 'NCC-1701', 'USS-2001', 'NCC-74656', 'B', 'easy', 'NCC-1701 ziert die Untertassensektion der Enterprise (und später mit Buchstaben von A bis G) – NCC-74656 gehört hingegen zur USS Voyager.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet die offizielle Kennung des berühmten Raumschiffs Enterprise aus „Star Trek“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches mysteriöse Band in der Mathematik besitzt tatsächlich nur eine einzige Fläche und eine einzige Kante?', 'Torusring', 'Eulerband', 'Möbiusband', 'Fermatring', 'C', 'easy', 'Dreht man einen Papierstreifen vor dem Zusammenkleben um 180 Grad, entsteht ein Möbiusband – schneidet man es mittig längs durch, bleibt es erstaunlicherweise ein einziger langer Ring!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches mysteriöse Band in der Mathematik besitzt tatsächlich nur eine einzige Fläche und eine einzige Kante?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Spruch der „Bene Gesserit“ in „Dune“ beginnt mit „Ich darf keine Angst haben“?', 'Eid der Fremen', 'Kanon von Arrakis', 'Schwur des Imperiums', 'Litanei gegen die Angst', 'D', 'easy', '„Die Angst tötet das Bewusstsein“ – Paul Atreides sagt die Litanei auf, während er seine Hand in die schmerzhafte Gom-Jabbar-Kiste hält.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Spruch der „Bene Gesserit“ in „Dune“ beginnt mit „Ich darf keine Angst haben“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Fehler in einem Computer von 1947 inspirierte den Ausdruck „Debugging“?', 'Eine echte Motte im Relais', 'Eine Maus im Stromkabel', 'Ein Käfer auf der Tastatur', 'Eine Spinne im Bildschirm', 'A', 'easy', 'Computerpionierin Grace Hoppers Team fand eine Motte im Mark-II-Rechner, klebte sie ins Logbuch und notierte den „ersten echten Fall eines gefundenen Bugs“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Fehler in einem Computer von 1947 inspirierte den Ausdruck „Debugging“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher rote Farbcode entspricht im Webdesign der hexadezimalen Schreibweise „#FF0000“?', 'Reines Grün', 'Reines Rot', 'Reines Blau', 'Reines Weiß', 'B', 'easy', 'Hex-Farben bestehen aus drei Zweierblöcken für Rot, Grün und Blau (RGB) – FF ist der Höchstwert 255, also maximales Rot ohne Grün oder Blau.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher rote Farbcode entspricht im Webdesign der hexadezimalen Schreibweise „#FF0000“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Prinzip der Sith in „Star Wars“ besagt, dass es stets nur Meister und Schüler gibt?', 'Kodex der Zwei', 'Gesetz der Schatten', 'Regel der Zwei', 'Pakt der Dunkelheit', 'C', 'easy', 'Eingeführt von Darth Bane verhindert die Regel der Zwei, dass sich die Sith wie früher ständig in Machtkämpfen gegenseitig auslöschen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Prinzip der Sith in „Star Wars“ besagt, dass es stets nur Meister und Schüler gibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, unheimliche Alien-Statue in „Doctor Who“ bewegt sich nur dann, wenn niemand sie ansieht?', 'Daleks', 'Cybermen', 'Sontaraner', 'Weinende Engel', 'D', 'easy', 'Die Weinenden Engel sind „quantenverschränkt“: Solange sie beobachtet werden, erstarren sie zu Stein – einmal kurz blinzeln kann schon tödlich sein!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, unheimliche Alien-Statue in „Doctor Who“ bewegt sich nur dann, wenn niemand sie ansieht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das offizielle Datum am 1. Januar 1970 um 00:00 Uhr UTC in der Informatik?', 'Unix-Epoche', 'Turing-Start', 'Binary Day', 'Kernel-Null', 'A', 'easy', 'Unix-Systeme zählen die Zeit einfach als Sekunden seit dem 1. Januar 1970 – deshalb zeigen fehlerhafte Uhren im Netz manchmal plötzlich das Jahr 1970 an.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das offizielle Datum am 1. Januar 1970 um 00:00 Uhr UTC in der Informatik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welchem Planeten unseres Sonnensystems dauert ein einziger Tag (eine Drehung) länger als ein ganzes Jahr?', 'Merkur', 'Venus', 'Mars', 'Uranus', 'B', 'easy', 'Die Venus dreht sich extrem langsam (und zudem rückwärts) in 243 Erdtagen einmal um sich selbst, umrundet die Sonne aber schon in 225 Erdtagen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welchem Planeten unseres Sonnensystems dauert ein einziger Tag (eine Drehung) länger als ein ganzes Jahr?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die fünf mächtigen Zauberer (darunter Gandalf und Saruman) in Tolkiens „Herr der Ringe“-Lore?', 'Valar', 'Noldor', 'Istari', 'Dúnedain', 'C', 'easy', 'Die fünf Istari waren eigentlich Maiar-Geisterwesen aus dem Westen: Gandalf der Graue, Saruman der Weiße, Radagast der Braune und zwei Blaue Zauberer.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die fünf mächtigen Zauberer (darunter Gandalf und Saruman) in Tolkiens „Herr der Ringe“-Lore?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der tiefste mögliche Kältepunkt im gesamten Universum („absoluter Nullpunkt“)?', 'Minus 100 Grad', 'Minus 459 Grad', 'Minus 196 Grad', 'Minus 273,15 Grad', 'D', 'easy', 'Bei 0 Kelvin (−273,15 °C) stehen fast alle thermischen Teilchenbewegungen still – kälter geht es physikalisch nicht.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der tiefste mögliche Kältepunkt im gesamten Universum („absoluter Nullpunkt“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht das berühmte „L33t“-Kürzel („1337“) aus der frühen Hacker- und Gaming-Kultur?', 'Elite', 'Level', 'Limit', 'Logic', 'A', 'easy', 'In Leetspeak werden Buchstaben durch ähnlich aussehende Ziffern ersetzt (1=L, 3=E, 7=T) – ursprünglich, um automatische Wortfilter in Foren zu umgehen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht das berühmte „L33t“-Kürzel („1337“) aus der frühen Hacker- und Gaming-Kultur?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in „Star Trek“ scherzhaft unbedeutende Crewmitglieder, die auf Außenmissionen sofort sterben?', 'Bluecoats', 'Redshirts', 'Starflukes', 'Warpkids', 'B', 'easy', 'In der Originalserie trugen Sicherheitsoffiziere rote Uniformen und überlebten Missionen mit Kirk und Spock auffällig selten – heute ein fester Filmbegriff.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in „Star Trek“ scherzhaft unbedeutende Crewmitglieder, die auf Außenmissionen sofort sterben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Botschaft schickte die NASA 1977 an Bord der Raumsonden Voyager 1 und 2 ins tiefe All?', 'Silberne Tafel', 'Gläserne Kapsel', 'Golden Record', 'Platin-Platte', 'C', 'easy', 'Auf der vergoldeten Kupfer-Schallplatte sind Grüße in 55 Sprachen, Walgesänge, Bach, Chuck Berry und eine Sternenkarte zur Erde gespeichert.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Botschaft schickte die NASA 1977 an Bord der Raumsonden Voyager 1 und 2 ins tiefe All?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das zerbrochene Schwert, das später für Aragorn zu Andúril neu geschmiedet wird?', 'Stich', 'Glamdring', 'Orkrist', 'Narsil', 'D', 'easy', 'Die Elben von Bruchtal schmiedeten die Bruchstücke von Narsil neu und gaben der Klinge den neuen Namen „Andúril – Flamme des Westens“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das zerbrochene Schwert, das später für Aragorn zu Andúril neu geschmiedet wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür steht die IT-Abkürzung „CAPTCHA“ bei den lästigen Ampel- und Zebrastreifen-Bildrätseln im Netz?', 'Test zur Unterscheidung von Mensch und Bot', 'Verfahren zum Speichern sicherer Passwörter', 'Protokoll für verschlüsselte Chatnachrichten', 'Werkzeug zum Komprimieren großer Fotos', 'A', 'easy', 'CAPTCHA steht umständlich für „Completely Automated Public Turing test to tell Computers and Humans Apart“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür steht die IT-Abkürzung „CAPTCHA“ bei den lästigen Ampel- und Zebrastreifen-Bildrätseln im Netz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl ergibt sich, wenn man im Hexadezimalsystem (Basis 16) die Ziffer „F“ ins Dezimalsystem umrechnet?', '16', '15', '14', '10', 'B', 'easy', 'Das Hexadezimalsystem zählt 0–9 und dann A=10, B=11, C=12, D=13, E=14, F=15.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl ergibt sich, wenn man im Hexadezimalsystem (Basis 16) die Ziffer „F“ ins Dezimalsystem umrechnet?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Internet-Running-Gag fragt, ob ein Shooter von 1993 auf jedem Gerät läuft?', 'Will it run Crysis?', 'Can it play Tetris?', 'Can it run Doom?', 'Does it boot Linux?', 'C', 'easy', 'Tüftler haben den Ego-Shooter „DOOM“ inzwischen tatsächlich auf Schwangerschaftstests, Taschenrechnern, Druckern, Traktoren und sogar in PDF-Dateien laufen lassen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Internet-Running-Gag fragt, ob ein Shooter von 1993 auf jedem Gerät läuft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches berühmte Foto der Erde aus sechs Milliarden Kilometern Entfernung nannte Carl Sagan „Pale Blue Dot“?', 'Apollo-8-Aufnahme', 'Hubble-Aufnahme', 'Mars-Rover-Bild', 'Voyager-1-Foto', 'D', 'easy', 'Auf Carl Sagans Drängen drehte die NASA 1990 die Kamera von Voyager 1 noch einmal zurück – unsere gesamte Erde ist darauf nur ein winziger, blassblauer Pixel.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches berühmte Foto der Erde aus sechs Milliarden Kilometern Entfernung nannte Carl Sagan „Pale Blue Dot“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das legendäre Platzhalter-Wortpaar, das Programmierer in Beispielcode nutzen?', 'foo und bar', 'max und moritz', 'alpha und beta', 'tik und tok', 'A', 'easy', '„foo“, „bar“ und „baz“ (metasyntaktische Variablen) stammen ursprünglich aus Comics der 1930er und dem Militär-Slang „FUBAR“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das legendäre Platzhalter-Wortpaar, das Programmierer in Beispielcode nutzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weltberühmte Preis gilt in der Informatik als das direkte Gegenstück zum Nobelpreis?', 'Fields-Medaille', 'Turing Award', 'Abel-Preis', 'Lovelace-Preis', 'B', 'easy', 'Der nach Alan Turing benannte Preis wird seit 1966 vergeben und ist heute mit einer Million US-Dollar dotiert.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weltberühmte Preis gilt in der Informatik als das direkte Gegenstück zum Nobelpreis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches gigantische Feuerwesen in Moria stellt sich Gandalf auf der Brücke entgegen?', 'Nazgûl', 'Smaug', 'Balrog', 'Kankra', 'C', 'easy', '„Durins Fluch“ ist ein uralter Balrog – genau wie Gandalf und Sauron ursprünglich ein göttliches Maiar-Wesen aus der Frühzeit Mittelerdes.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches gigantische Feuerwesen in Moria stellt sich Gandalf auf der Brücke entgegen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Paradoxon fragt, was passiert, wenn man die eigene Großmutter vor der Geburt trifft?', 'Zwillingsparadoxon', 'Fermi-Paradoxon', 'Bootstrap-Paradoxon', 'Großvaterparadoxon', 'D', 'easy', 'Das Großvaterparadoxon ist das klassische Logikproblem jeder Zeitreise-Geschichte – Science-Fiction löst es oft durch parallele Zeitlinien (Multiversen).'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Paradoxon fragt, was passiert, wenn man die eigene Großmutter vor der Geburt trifft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Standard-Portnummer im Internet nutzt unverschlüsseltes HTTP, während HTTPS über Port 443 läuft?', 'Port 80', 'Port 22', 'Port 21', 'Port 25', 'A', 'easy', 'Die wichtigsten Merksätze für Netzwerk-Nerds: 21 = FTP, 22 = SSH, 25 = SMTP (Mail), 80 = HTTP und 443 = HTTPS.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Standard-Portnummer im Internet nutzt unverschlüsseltes HTTP, während HTTPS über Port 443 läuft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche fiktive Krieger-Sprache aus „Star Trek“ erfand Linguist Marc Okrand mit Grammatik?', 'Vulkanisch', 'Klingonisch', 'Elbisch', 'Huttisch', 'B', 'easy', 'Auf Klingonisch („tlhIngan Hol“) gibt es heute sogar komplette Übersetzungen von Shakespeares „Hamlet“ – und man kann es auf Duolingo lernen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche fiktive Krieger-Sprache aus „Star Trek“ erfand Linguist Marc Okrand mit Grammatik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie verhält sich die unendliche Dezimalzahl 0,999… mathematisch exakt zur Zahl 1?', 'Winzig kleiner als 1', 'Nur gerundet gleich 1', 'Exakt gleich 1', 'Größer als 1', 'C', 'easy', 'Da 1/3 = 0,333… ist, ergibt 3 × 1/3 sowohl 1 als auch 0,999… – es passt keine einzige reelle Zahl dazwischen, sie sind also identisch!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie verhält sich die unendliche Dezimalzahl 0,999… mathematisch exakt zur Zahl 1?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches mysteriöse, runde Sternentor aus einer Sci-Fi-Kultserie ermöglicht Wurmlochreisen zu fernen Planeten?', 'Warp-Gate', 'Mass Relay', 'Slipspace', 'Stargate', 'D', 'easy', 'Über sieben Symbole (Chevrons) wählt man beim Stargate wie bei einer kosmischen Telefonnummer die Adresse eines anderen Planeten.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches mysteriöse, runde Sternentor aus einer Sci-Fi-Kultserie ermöglicht Wurmlochreisen zu fernen Planeten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche fiktive Schrift prangt in „Star Wars“ statt unseres Alphabets auf allen Displays?', 'Aurebesh', 'Tengwar', 'Klingonisch', 'Galaktisch', 'A', 'easy', 'Der Name Aurebesh leitet sich wie „Alphabet“ von den ersten beiden Buchstaben ab: Aurek und Besh – echte Fans können alle Schilder in den Filmen flüssig entziffern!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche fiktive Schrift prangt in „Star Wars“ statt unseres Alphabets auf allen Displays?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Phänomen zieht Objekte nahe einem Schwarzen Loch wie eine dünne Nudel in die Länge?', 'Zeitdilatation', 'Spaghettifizierung', 'Gravitationslinse', 'Ereignishorizont', 'B', 'easy', 'Weil die Schwerkraft an den Füßen extrem viel stärker zieht als am Kopf, dehnen die Gezeitenkräfte jedes Objekt zu einem hauchdünnen Faden.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Phänomen zieht Objekte nahe einem Schwarzen Loch wie eine dünne Nudel in die Länge?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man eine brandneue IT-Sicherheitslücke, für die es noch keinen Patch gibt?', 'Backdoor', 'Trojaner', 'Zero-Day', 'Firewall', 'C', 'easy', '„Zero-Day“ bedeutet, dass Entwickler genau null Tage Vorwarnzeit hatten, bevor die Lücke bekannt oder bereits aktiv ausgenutzt wurde.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man eine brandneue IT-Sicherheitslücke, für die es noch keinen Patch gibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Super-Soldaten-Programm in „Halo“, aus dem Master Chief John-117 stammt?', 'ODST-Programm', 'Spectre-Programm', 'Astartes-Programm', 'Spartan-Programm', 'D', 'easy', 'In seiner grünen Mjolnir-Rüstung und begleitet von der KI Cortana kämpft der Master Chief gegen die außerirdische Allianz (Covenant).'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Super-Soldaten-Programm in „Halo“, aus dem Master Chief John-117 stammt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche sieben Seher-Steine in „Der Herr der Ringe“ wurden von Sauron korrumpiert?', 'Palantíri', 'Silmaril', 'Arkensteine', 'Phiole', 'A', 'easy', 'Die sieben Palantíri wurden von den Elben geschaffen – Saruman und Denethor nutzten sie und wurden dabei von Saurons Willen getäuscht.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche sieben Seher-Steine in „Der Herr der Ringe“ wurden von Sauron korrumpiert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „nicht-newtonsche Flüssigkeit“ wie eine Mischung aus Maisstärke und Wasser?', 'Sie gefriert bei Wärme sofort', 'Sie wird bei hartem Schlag fest', 'Sie schwebt über Magneten', 'Sie leuchtet im Dunkeln blau', 'B', 'easy', 'Langsam hineingreifen lässt die Stärke-Mischung („Oobleck“) flüssig bleiben – schlägt man fest darauf oder rennt darüber, verhält sie sich blitzartig fest wie Beton!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „nicht-newtonsche Flüssigkeit“ wie eine Mischung aus Maisstärke und Wasser?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Bug im ersten „Pokémon“ ließ an der Zinnoberinsel ein Glitch-Wesen erscheinen?', 'Mewthree', 'Glitchchu', 'MissingNo.', 'ErrorMon', 'C', 'easy', 'MissingNo. (Missing Number) entstand durch Speicherfehler, vervielfachte aber das sechste Item im Beutel auf über 128 Stück – perfekt für endlose Meisterbälle!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Bug im ersten „Pokémon“ ließ an der Zinnoberinsel ein Glitch-Wesen erscheinen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher legendäre Spruch in „Warhammer 40.000“ fasst die düstere Grundstimmung der fernen Zukunft zusammen?', 'Möge die Macht sein', 'Lebe lang und in Frieden', 'Der Winter naht bald', 'Es gibt nur noch Krieg', 'D', 'easy', '„In der düsteren Finsternis der fernen Zukunft gibt es nur noch Krieg“ – dieser Satz prägte sogar den gesamten Subgenre-Begriff „Grimdark“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher legendäre Spruch in „Warhammer 40.000“ fasst die düstere Grundstimmung der fernen Zukunft zusammen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Test in „Blade Runner“ entlarvt künstliche Replikanten anhand kleinster Pupillenreaktionen?', 'Voight-Kampff-Test', 'Turing-Empathie-Test', 'Asimov-Reaktionstest', 'Gom-Jabbar-Test', 'A', 'easy', 'Der Test misst unbewusste emotionale Reaktionen auf moralisch aufgeladene Fragen – etwa, warum man einer umgedrehten Schildkröte in der Wüste nicht hilft.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Test in „Blade Runner“ entlarvt künstliche Replikanten anhand kleinster Pupillenreaktionen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher edle Niederschlag fällt laut Forschung tief in den Atmosphären von Neptun und Uranus?', 'Flüssiges Gold', 'Echte Diamanten', 'Heißes Quecksilber', 'Fester Schwefel', 'B', 'easy', 'Durch den extremen Druck und die Hitze tief in den Eisriesen wird Kohlenstoff aus Methan zu winzigen, glitzernden Diamanten zusammengepresst, die ins Innere regnen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher edle Niederschlag fällt laut Forschung tief in den Atmosphären von Neptun und Uranus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das berühmte Sternensystem bzw. der Heimatplanet des Doktors in „Doctor Who“?', 'Skaro', 'Vulcan', 'Gallifrey', 'Coruscant', 'C', 'easy', 'Gallifrey im Sternbild Kasterborous ist die Heimat der Time Lords, die zwei Herzen haben und sich statt zu sterben in einen neuen Körper regenerieren können.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das berühmte Sternensystem bzw. der Heimatplanet des Doktors in „Doctor Who“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1970 von John Conway erfundene Zell-Simulation zeigt komplexe Muster aus vier simplen Regeln?', 'Turing-Maschine', 'Mandelbrot-Spiel', 'Chaos-Gitter', 'Game of Life', 'D', 'easy', 'Conways „Game of Life“ ist ein Null-Spieler-Spiel – aus simplen lebenden und toten Quadraten entstehen „Gleiter“, „Kanonen“ und sogar komplette virtuelle Computer!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1970 von John Conway erfundene Zell-Simulation zeigt komplexe Muster aus vier simplen Regeln?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher geheime, mythische Level in „Diablo II“ entstand erst durch hartnäckige Fan-Gerüchte?', 'Das Kuh-Level', 'Das Schaf-Level', 'Das Drachen-Level', 'Das Käse-Level', 'A', 'easy', 'Nach hartnäckigen Gerüchten über ein Kuh-Level im ersten Diablo baute Blizzard in Diablo II tatsächlich das „Geheime Kuh-Level“ voller Hellebarden schwingender Kühe ein.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher geheime, mythische Level in „Diablo II“ entstand erst durch hartnäckige Fan-Gerüchte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die „Oberste Direktive“ (Prime Directive) der Sternenflotte in „Star Trek“?', 'Niemals schneller als Warp 9 fliegen', 'Nichteinmischung in fremde Kulturen', 'Immer Frieden mit Klingonen halten', 'Alle fremden Planeten sofort kartieren', 'B', 'easy', 'Die Oberste Direktive verbietet es Sternenflotten-Crews streng, sich in die natürliche Entwicklung von Zivilisationen einzumischen, die noch keinen Warp-Antrieb besitzen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die „Oberste Direktive“ (Prime Directive) der Sternenflotte in „Star Trek“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Supercomputer berechnete in „Per Anhalter durch die Galaxis“ die Antwort „42“?', 'HAL 9000', 'Skynet', 'Deep Thought', 'Multivac', 'C', 'easy', 'Deep Thought rechnete siebeneinhalb Millionen Jahre lang für die Antwort „42“ – musste aber zugeben, dass niemand die eigentliche Frage genau kennt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Supercomputer berechnete in „Per Anhalter durch die Galaxis“ die Antwort „42“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der komplett zugebaute Stadtplanet, der Hauptstadt der Republik in „Star Wars“ ist?', 'Naboo', 'Tatooine', 'Alderaan', 'Coruscant', 'D', 'easy', 'Coruscant ist eine sogenannte Ökumenopolis mit über 5.000 übereinander gebauten Ebenen – die untersten Ebenen haben seit Jahrtausenden kein echtes Sonnenlicht gesehen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der komplett zugebaute Stadtplanet, der Hauptstadt der Republik in „Star Wars“ ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher KI-Bordcomputer aus „2001: Odyssee im Weltraum“ sagt „Es tut mir leid, Dave“?', 'HAL 9000', 'GLaDOS', 'SHODAN', 'JARVIS', 'A', 'easy', 'Nerd-Gerücht: Jeder Buchstabe von HAL steht im Alphabet genau einen Platz vor I-B-M – Autor Arthur C. Clarke betonte jedoch stets, das sei reiner Zufall gewesen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher KI-Bordcomputer aus „2001: Odyssee im Weltraum“ sagt „Es tut mir leid, Dave“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher hautenge Anzug der Fremen auf Arrakis recycelt fast die gesamte Körperfeuchtigkeit?', 'Cryosuit', 'Destillanzug', 'Sandpanzer', 'Wüstenmantel', 'B', 'easy', 'Ein gut eingestellter Destillanzug (Stillsuit) sorgt dafür, dass ein Fremen selbst in der glühenden Wüste weniger als einen Fingerhut Wasser pro Tag verliert.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher hautenge Anzug der Fremen auf Arrakis recycelt fast die gesamte Körperfeuchtigkeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie viele Bytes ergeben im klassischen Binär-Verständnis der Informatik exakt ein Kibibyte (früher Kilobyte)?', '1.000 Bytes', '512 Bytes', '1.024 Bytes', '2.048 Bytes', 'C', 'easy', 'Da Computer in Zweierpotenzen rechnen, entspricht 2 hoch 10 genau 1.024 – genau deshalb zeigt eine „1 TB“-Festplatte unter Windows immer etwas weniger an!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie viele Bytes ergeben im klassischen Binär-Verständnis der Informatik exakt ein Kibibyte (früher Kilobyte)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches extrem dichte Sternen-Überbleibsel wiegt pro Teelöffel mehrere Milliarden Tonnen?', 'Roter Riese', 'Brauner Zwerg', 'Weißer Zwerg', 'Neutronenstern', 'D', 'easy', 'In einem Neutronenstern wird die Masse einer ganzen Sonne auf eine Kugel von nur rund 20 Kilometern Durchmesser (etwa die Größe einer Großstadt) zusammengepresst.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches extrem dichte Sternen-Überbleibsel wiegt pro Teelöffel mehrere Milliarden Tonnen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1983 begonnene Open-Source-Software-Initiative trägt das rekursive Akronym „GNU’s Not Unix“?', 'GNU-Projekt', 'BSD-Projekt', 'MIT-Projekt', 'POSIX-System', 'A', 'easy', 'Richard Stallman startete das GNU-Projekt für freie Software – zusammen mit Linus Torvalds’ Linux-Kernel entstand daraus das heutige GNU/Linux.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1983 begonnene Open-Source-Software-Initiative trägt das rekursive Akronym „GNU’s Not Unix“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Film-Schrei von 1951 steckt als Insider-Witz in fast jedem „Star Wars“-Film?', 'THX-Ton', 'Wilhelmsschrei', 'Tarzan-Schrei', 'Buzzer-Ton', 'B', 'easy', 'Sounddesigner Ben Burtt baute den Wilhelmsschrei 1977 ein, als ein Sturmtruppler im Todesstern in den Abgrund fällt – seither ist er das Kult-Easter-Egg Hollywoods.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Film-Schrei von 1951 steckt als Insider-Witz in fast jedem „Star Wars“-Film?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man die besondere mathematische Größe „i“, deren Quadrat exakt −1 ergibt?', 'Eulersche Einheit', 'Reelle Einheit', 'Imaginäre Einheit', 'Rationale Einheit', 'C', 'easy', 'Obwohl „imaginär“ nach Fantasie klingt, sind komplexe Zahlen aus Elektrotechnik, Signalverarbeitung und Quantenmechanik absolut nicht wegzudenken.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man die besondere mathematische Größe „i“, deren Quadrat exakt −1 ergibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches flauschige kleine Wesen in „Star Trek“ vermehrt sich rasant beim kleinsten Krümel?', 'Porg', 'Ewok', 'Mogwai', 'Tribble', 'D', 'easy', 'Die Kultfolge „Kennen Sie Tribbles?“ (1967) zeigte die Enterprise bis unter die Decke voller schnurrender Fellkugeln – Klingonen hassen Tribbles übrigens abgrundtief.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches flauschige kleine Wesen in „Star Trek“ vermehrt sich rasant beim kleinsten Krümel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Sci-Fi-Kultreihe wird die Erde für eine Hyperraum-Umgehungsstraße gesprengt?', 'Per Anhalter durch die Galaxis', 'Die Chroniken der Scheibenwelt', 'Der Wüstenplanet Arrakis', 'Die Foundation-Trilogie', 'A', 'easy', 'Die Pläne für die Sprengung lagen laut den Vogonen ja schließlich seit fünfzig Erdenjahren im Planungsamt auf Alpha Centauri zur Einsicht aus!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Sci-Fi-Kultreihe wird die Erde für eine Hyperraum-Umgehungsstraße gesprengt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berüchtigte Linux-Befehl löscht als gefährlicher Scherz das gesamte System ab Wurzel?', 'format C:', 'rm -rf /', 'kill -9 all', 'drop table *', 'B', 'easy', 'Moderne Linux-Systeme bauen inzwischen eine Sicherheitsbremse („--no-preserve-root“) ein, damit niemand versehentlich sein gesamtes System weglöscht.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berüchtigte Linux-Befehl löscht als gefährlicher Scherz das gesamte System ab Wurzel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die riesige Raumstation in „Mass Effect“, die das politische Zentrum der Galaxie ist?', 'Babylon 5', 'Deep Space 9', 'Die Citadel', 'Todesstern', 'C', 'easy', 'Erst im Verlauf der Geschichte entdeckt Commander Shepard, dass die gigantische Citadel in Wahrheit eine uralte Falle der Reaper ist.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die riesige Raumstation in „Mass Effect“, die das politische Zentrum der Galaxie ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches rätselhafte Funksignal aus dem All empfing das Big-Ear-Teleskop im August 1977?', 'Alpha-Signal', 'SETI-Echo', 'Pulsar-Ruf', 'Wow!-Signal', 'D', 'easy', 'Astronom Jerry Ehman kreiste die Zeichenfolge „6EQUJ5“ auf dem Computerausdruck rot ein und schrieb begeistert „Wow!“ an den Rand – das Signal wiederholte sich nie.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches rätselhafte Funksignal aus dem All empfing das Big-Ear-Teleskop im August 1977?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der sogenannte „Tripelpunkt“ von Wasser in der Physik?', 'Eis, Wasser und Dampf existieren zugleich', 'Wasser kocht dreimal so schnell wie normal', 'Eis schmilzt erst ab dreißig Grad Celsius', 'Drei Wassermoleküle bilden ein Kristall', 'A', 'easy', 'Bei exakt 0,01 °C und niedrigem Druck (611,657 Pascal) kann Wasser in einem Gefäß gleichzeitig gefrieren, schmelzen und sprudelnd kochen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der sogenannte „Tripelpunkt“ von Wasser in der Physik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welcher Online-Rollenspiel-Welt von Blizzard kämpfen Allianz und Horde auf Azeroth?', 'Elder Scrolls', 'World of Warcraft', 'Final Fantasy XIV', 'Guild Wars 2', 'B', 'easy', 'In World of Warcraft ereignete sich 2005 sogar eine echte virtuelle Seuche („Corrupted Blood“), die später von echten Epidemiologen wissenschaftlich ausgewertet wurde!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welcher Online-Rollenspiel-Welt von Blizzard kämpfen Allianz und Horde auf Azeroth?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Satz von Android Roy Batty am Ende von „Blade Runner“ wurde improvisiert?', 'Ich komme wieder', 'Möge die Macht sein', 'Tränen im Regen', 'Lebe lang in Frieden', 'C', 'easy', '„All diese Momente werden verloren sein in der Zeit, so wie Tränen im Regen“ – der kurze Monolog gilt als eine der poetischsten Szenen der gesamten Sci-Fi-Geschichte.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Satz von Android Roy Batty am Ende von „Blade Runner“ wurde improvisiert?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man ein geometrisches Muster, das sich beim Hineinzoomen unendlich selbst ähnelt?', 'Matrix', 'Vektor', 'Polygon', 'Fraktal', 'D', 'easy', 'Das berühmteste Fraktal ist die Mandelbrot-Menge („Apfelmännchen“) – auch Romanesco-Blumenkohl, Farne und Schneeflocken zeigen fraktale Strukturen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man ein geometrisches Muster, das sich beim Hineinzoomen unendlich selbst ähnelt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche fröhliche Figur in „Der Herr der Ringe“ ist komplett immun gegen den Einen Ring?', 'Tom Bombadil', 'Elrond von Bruchtal', 'Baumbart der Ent', 'Galadriel von Lorien', 'A', 'easy', 'Tom Bombadil taucht nur in den Büchern auf, steckt den Ring scherzhaft auf den Finger ohne unsichtbar zu werden – Tolkien ließ seine wahre Natur bewusst ein Geheimnis.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche fröhliche Figur in „Der Herr der Ringe“ ist komplett immun gegen den Einen Ring?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche 1963 eingeführte Zeichentabelle ordnet jedem Buchstaben eine feste Zahl (A = 65) zu?', 'HTML', 'ASCII', 'JSON', 'HTTP', 'B', 'easy', 'ASCII (American Standard Code for Information Interchange) umfasste 128 Zeichen und bildet bis heute das kompatible Fundament von UTF-8 und Unicode.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche 1963 eingeführte Zeichentabelle ordnet jedem Buchstaben eine feste Zahl (A = 65) zu?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Schiff schaffte laut Han Solo in „Star Wars“ den Kessel-Flug unter zwölf Parsec?', 'X-Wing-Jäger', 'Sternenzerstörer', 'Millennium Falke', 'Slave I', 'C', 'easy', 'Da „Parsec“ eigentlich ein Längenmaß (rund 3,26 Lichtjahre) und keine Zeit ist, erklärte die Lore später clever: Han fand eine gefährlich kurze Abkürzung nahe an Schwarzen Löchern!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Schiff schaffte laut Han Solo in „Star Wars“ den Kessel-Flug unter zwölf Parsec?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Satz der Stadtwachen in „Skyrim“ wurde 2011 zu einem riesigen Gaming-Meme?', 'Kuchen ist eine Lüge', 'Bleib eine Weile hier', 'Widerstand ist zwecklos', 'Pfeil ins Knie bekommen', 'D', 'easy', '„Früher war ich auch ein Abenteurer, aber dann habe ich einen Pfeil ins Knie bekommen“ – Fans hörten den Satz in Himmelsrand tausendfach.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Satz der Stadtwachen in „Skyrim“ wurde 2011 zu einem riesigen Gaming-Meme?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das „Jahr-2038-Problem“ in älteren 32-Bit-Unix-Computern und eingebetteten Systemen?', 'Der 32-Bit-Sekundenzähler läuft über', 'Alle IPv4-Adressen laufen 2038 aus', 'Der GPS-Kalender endet im Jahr 2038', 'Alle SSL-Zertifikate werden ungültig', 'A', 'medium', 'Am 19. Januar 2038 um 03:14:07 Uhr UTC erreicht der vorzeichenbehaftete 32-Bit-Unix-Zeitstempel sein Maximum (2.147.483.647) und springt auf 1901 zurück – 64-Bit-Systeme sind sicher.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das „Jahr-2038-Problem“ in älteren 32-Bit-Unix-Computern und eingebetteten Systemen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was regelt der legendäre Internet-Standard „RFC 1149“ vom 1. April 1990 auf völlig ernsthaft-technische Weise?', 'Datenübertragung per Rauchzeichen', 'Internetprotokoll über Brieftauben', 'Verschlüsselung durch Kaffeefilter', 'WLAN-Routing über alte Schallplatten', 'B', 'medium', '2001 setzten norwegische Linux-Nutzer RFC 1149 tatsächlich real um: Sie sendeten neun Ping-Pakete auf Papier an Brieftauben – hoher Ping, aber überraschend hohe Bandbreite mit SD-Karten!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was regelt der legendäre Internet-Standard „RFC 1149“ vom 1. April 1990 auf völlig ernsthaft-technische Weise?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Zahl 1729 trägt den Spitznamen „Hardy-Ramanujan-Zahl“ (Taxicab-Zahl)?', 'Größte Primzahl unter 2.000', 'Einzige Zahl mit sieben Teilern', 'Kleinste doppelte Kubiksumme', 'Erste Zahl nach Fibonacci', 'C', 'medium', 'Als Hardy im Krankenhaus die Taxinummer 1729 „langweilig“ nannte, konterte Genie Ramanujan sofort: 1729 = 1³ + 12³ = 9³ + 10³!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Zahl 1729 trägt den Spitznamen „Hardy-Ramanujan-Zahl“ (Taxicab-Zahl)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das einseitige 3D-Objekt der Topologie, bei dem Innen und Außen ineinander übergehen?', 'Möbius-Kugel', 'Eulerscher Würfel', 'Riemann-Zylinder', 'Kleinsche Flasche', 'D', 'medium', 'Im dreidimensionalen Raum muss die Kleinsche Flasche (benannt nach Felix Klein 1882) sich selbst durchdringen – erst in vier Dimensionen existiert sie ganz ohne Schnittpunkt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das einseitige 3D-Objekt der Topologie, bei dem Innen und Außen ineinander übergehen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Code nach George Lucas’ Erstlingsfilm steckt als Easter Egg in vielen Filmen?', 'THX 1138', 'NCC 1701', 'A113', '4 8 15 16', 'A', 'medium', 'THX 1138 war der Titel von George Lucas’ allererstem Sci-Fi-Spielfilm von 1971 – während „A113“ das berühmte Klassenzimmer-Easter-Egg in Pixar-Filmen ist!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Code nach George Lucas’ Erstlingsfilm steckt als Easter Egg in vielen Filmen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher extreme Sonnensturm von 1859 ließ Telegrafen funken und Polarlichter im Süden leuchten?', 'Tunguska-Ereignis', 'Carrington-Ereignis', 'Krakatau-Impuls', 'Hale-Bopp-Sturm', 'B', 'medium', 'Träfe ein Sonnensturm von der Stärke des Carrington-Ereignisses heute unvorbereitet die Erde, könnten Satelliten, GPS und Stromnetze massiv gestört werden.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher extreme Sonnensturm von 1859 ließ Telegrafen funken und Polarlichter im Süden leuchten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert im klassischen Arcade-Spiel „Pac-Man“, wenn ein Meisterspieler exakt Level 256 erreicht?', 'Ein geheimes Endvideo startet', 'Die vier Geister verschwinden', 'Der halbe Bildschirm zerfällt im Bug', 'Das Spiel startet wieder bei Level 1', 'C', 'medium', 'Der legendäre „Kill Screen“ entsteht durch einen 8-Bit-Integer-Überlauf (255 + 1 = 0), sodass das Spiel 256 Früchte zeichnen will und den Grafikspeicher überschreibt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert im klassischen Arcade-Spiel „Pac-Man“, wenn ein Meisterspieler exakt Level 256 erreicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches erstaunliche Paradoxon über Unendlichkeit zeigt David Hilberts Gedankenexperiment „Hilberts Hotel“?', 'Kein Hotel hat über 1.000 Zimmer', 'Unendlich plus eins ist immer null', 'Gerade Zahlen sind größer als alle', 'Ein volles unendliches Hotel hat Platz', 'D', 'medium', 'Zieht jeder Gast von Zimmer n einfach in Zimmer n+1 (oder für unendlich viele neue Gäste in Zimmer 2n), werden im komplett belegten Hotel sofort wieder Zimmer frei!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches erstaunliche Paradoxon über Unendlichkeit zeigt David Hilberts Gedankenexperiment „Hilberts Hotel“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche seltsame Eigenschaft zeigt „suprafluides Helium“, wenn es unter 2,17 Kelvin abgekühlt wird?', 'Es fließt völlig reibungsfrei Wände hinauf', 'Es wird härter als echter Diamant', 'Es verwandelt sich sofort in Licht', 'Es sinkt schwerer als Blei nach unten', 'A', 'medium', 'Suprafluides Helium besitzt null Viskosität (innere Reibung) – es kriecht als hauchdünner Film über den Rand eines Bechers heraus und tropft unten ab!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche seltsame Eigenschaft zeigt „suprafluides Helium“, wenn es unter 2,17 Kelvin abgekühlt wird?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was war das Ziel beim Problem der „Sieben Brücken von Königsberg“, das Euler 1736 löste?', 'Alle Brücken gleichzeitig zu überqueren', 'Jede Brücke genau einmal zu überqueren', 'Die kürzeste Brücke ohne Messen zu finden', 'Eine achte Brücke genau mittig zu bauen', 'B', 'medium', 'Euler bewies elegant, dass ein solcher Rundweg unmöglich ist, weil an allen vier Ufern eine ungerade Anzahl Brücken ankommt.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was war das Ziel beim Problem der „Sieben Brücken von Königsberg“, das Euler 1736 löste?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche 1961 formulierte Gleichung schätzt die Zahl intelligenter Zivilisationen der Milchstraße?', 'Fermi-Formel', 'Hubble-Gleichung', 'Drake-Gleichung', 'Kepler-Formel', 'C', 'medium', 'Die Drake-Gleichung multipliziert Faktoren wie Sternentstehungsrate, Planeten mit Leben und Lebensdauer technischer Zivilisationen – viele Faktoren sind bis heute große Unbekannte.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche 1961 formulierte Gleichung schätzt die Zahl intelligenter Zivilisationen der Milchstraße?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche riesige Ur-Spinne in Tolkiens Mythen vernichtete die Zwei Bäume von Valinor?', 'Kankra', 'Ancalagon', 'Glaurung', 'Ungoliant', 'D', 'medium', 'Kankra (Shelob) aus „Der Herr der Ringe“ ist nur die letzte kleine Tochter der gigantischen Licht-Verschlingerin Ungoliant.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche riesige Ur-Spinne in Tolkiens Mythen vernichtete die Zwei Bäume von Valinor?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche esoterische Spaß-Programmiersprache von 1993 besteht aus nur exakt acht Zeichen?', 'Brainfuck', 'Whitespace', 'Malbolge', 'LOLCODE', 'A', 'medium', 'Urban Müller schuf Brainfuck mit nur den acht Symbolen > < + - . , [ ] – trotzdem ist die Sprache vollständig Turing-mächtig!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche esoterische Spaß-Programmiersprache von 1993 besteht aus nur exakt acht Zeichen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt der 1976 per Computer bewiesene „Vier-Farben-Satz“ für jede ebene Landkarte?', 'Jedes Land grenzt an höchstens vier Nachbarn', 'Vier Farben reichen immer ohne gleiche Nachbarn', 'Karten brauchen mindestens vier verschiedene Farben', 'Nach vier Färbungen wiederholt sich jedes Muster', 'B', 'medium', 'Der Vier-Farben-Satz war der erste berühmte mathematische Satz, dessen Beweis tausende Einzelfälle per Computer durchprüfen musste.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt der 1976 per Computer bewiesene „Vier-Farben-Satz“ für jede ebene Landkarte?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Unter welchem kurzen Namen ist das ungelöste Collatz-Rätsel (halbieren oder mal 3 plus 1) bekannt?', 'Goldbach-Vermutung', 'Riemann-Hypothese', '3n+1-Problem', 'ABC-Vermutung', 'C', 'medium', 'Egal mit welcher positiven Zahl man startet, scheint die Folge immer bei 1 zu landen – trotzdem hat seit 1937 niemand beweisen können, ob das wirklich für ALLE Zahlen gilt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Unter welchem kurzen Namen ist das ungelöste Collatz-Rätsel (halbieren oder mal 3 plus 1) bekannt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Woraus besteht der berühmte grüne Zeichenregen in „The Matrix“ (1999) in Wahrheit?', 'Binärcode aus Windows 95', 'Gedichte von William Gibson', 'Morsecode aus dem All', 'Japanische Sushi-Rezepte', 'D', 'medium', 'Designer Simon Whiteley verriet Jahre später: Er scannte einfach die japanischen Katakana-Zeichen aus dem Sushi-Kochbuch seiner Frau ein und spiegelte sie!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Woraus besteht der berühmte grüne Zeichenregen in „The Matrix“ (1999) in Wahrheit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist die „Kaprekar-Konstante“ 6174 bei beliebigen vierstelligen Zahlen (mit nicht lauter gleichen Ziffern)?', 'Zifferndifferenz endet bei 6174', 'Summe vierstelliger Primzahlen', 'Erste Zahl ohne kleine Teiler', 'Exaktes Verhältnis Pi zu Euler', 'A', 'medium', 'Sortiere die Ziffern absteigend minus aufsteigend und wiederhole das – nach spätestens sieben Schritten landest du garantiert bei 6174 (7641 − 1467 = 6174)!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist die „Kaprekar-Konstante“ 6174 bei beliebigen vierstelligen Zahlen (mit nicht lauter gleichen Ziffern)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Gaming-Mythos ließ den friedlichen Gandhi in „Civilization“ plötzlich Atomwaffen werfen?', 'Der Peace-Timer-Bug', 'Der Nuclear-Gandhi-Mythos', 'Der 8-Bit-Kriegs-Crash', 'Der Null-Diplomatie-Glitch', 'B', 'medium', 'Lustige Pointe: Sid Meier klärte 2020 in seiner Biografie auf, dass der berühmte Integer-Underflow in Civ 1 gar nicht existierte – das Meme war aber so kultig, dass Civ V Gandhi extra atomfreudig machte!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Gaming-Mythos ließ den friedlichen Gandhi in „Civilization“ plötzlich Atomwaffen werfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das bunte Konsolen-Interface der Raumschiffe in „Star Trek: The Next Generation“?', 'SOLARIS', 'JARVIS', 'LCARS', 'NEXUS', 'C', 'medium', 'LCARS („Library Computer Access/Retrieval System“) mit seinen abgerundeten bunten Blöcken wurde von Michael Okuda entworfen und inspirierte sogar frühe Tablet-Designs.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das bunte Konsolen-Interface der Raumschiffe in „Star Trek: The Next Generation“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt „Benfords Gesetz“ bei echten weltweiten Datensätzen wie Flusslängen oder Bilanzen?', 'Alle Anfangsziffern kommen gleich oft vor', 'Die 9 ist die häufigste Anfangsziffer', 'Gerade Ziffern tauchen doppelt so oft auf', 'Die 1 steht bei rund 30 Prozent am Anfang', 'D', 'medium', 'Weil Zahlen logarithmisch wachsen, beginnen natürliche Datensätze zu 30,1 % mit 1 und nur zu 4,6 % mit 9 – Finanzprüfer nutzen Benfords Gesetz tatsächlich zum Aufdecken gefälschter Bilanzen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt „Benfords Gesetz“ bei echten weltweiten Datensätzen wie Flusslängen oder Bilanzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der IT-Sicherheit eine sogenannte „Fork Bomb“ auf Linux-Rechnern?', 'Prozess, der sich endlos selbst kopiert', 'Virus, der gezielt Festplatten löscht', 'Fehler beim gleichzeitigen Drucken', 'Angriff auf offene WLAN-Passwörter', 'A', 'medium', 'Eine Fork Bomb startet ununterbrochen neue Kopien ihrer selbst, bis Arbeitsspeicher und CPU binnen Sekunden komplett einfrieren.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der IT-Sicherheit eine sogenannte „Fork Bomb“ auf Linux-Rechnern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Spruch beschreibt „Conways Gesetz“ (1967) in der Software-Entwicklung?', 'Jedes Programm enthält mindestens einen Bug', 'Software spiegelt die Teamstruktur wider', 'Doppelte Entwickler halbieren die Bauzeit', 'Alter Code stirbt niemals vollständig aus', 'B', 'medium', 'Melvin Conway beobachtete: Entwerfen vier getrennte Teams einen Compiler, entsteht fast automatisch ein 4-Pass-Compiler – Organisation formt Architektur.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Spruch beschreibt „Conways Gesetz“ (1967) in der Software-Entwicklung?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in „Dune“ den großen historischen Kreuzzug, nach dem alle „denkenden Maschinen“ verboten wurden?', 'Krieg der Häuser', 'Arrakis-Aufstand', 'Butlers Djihad', 'Sardaukar-Feldzug', 'C', 'medium', 'Weil künstliche Intelligenzen nach Butlers Djihad streng verboten blieben, trainierte die Menschheit stattdessen menschliche Supercomputer – die Mentaten.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in „Dune“ den großen historischen Kreuzzug, nach dem alle „denkenden Maschinen“ verboten wurden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher 1936 von Alan Turing bewiesene Satz zeigt, dass kein Programm Endlosschleifen prüft?', 'P-NP-Problem', 'Turing-Schranke', 'Shannon-Limit', 'Halteproblem', 'D', 'medium', 'Das Halteproblem zeigt fundamental: Es gibt klar definierte mathematische Fragen, die selbst der schnellste Computer der Zukunft niemals allgemein lösen kann.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher 1936 von Alan Turing bewiesene Satz zeigt, dass kein Programm Endlosschleifen prüft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Elite-Klonkrieger-Einheit trug in „Star Wars“ blaue Rüstungen unter Anakin?', 'Die 501. Legion', 'Die 212. Garde', 'Die 104. Einheit', 'Die 327. Flotte', 'A', 'medium', 'Witziger Lore-Ursprung: Die 501st Legion war ursprünglich gar kein Film-Kanon, sondern ein riesiger Fan-Kostümclub, den George Lucas aus Dankbarkeit offiziell in die Filme übernahm!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Elite-Klonkrieger-Einheit trug in „Star Wars“ blaue Rüstungen unter Anakin?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was beschreibt das „Küstenlinien-Paradoxon“ in der Mathematik (benannt nach Lewis Fry Richardson)?', 'Alle Inseln schrumpfen bei Flut exakt gleich', 'Küstenlänge wächst mit feinerem Maßstab', 'Küsten sind immer kürzer als die Luftlinie', 'Jede Insel hat exakt doppelt so viel Ufer', 'B', 'medium', 'Je kleiner man das Messlineal wählt, desto mehr winzige Buchten, Felsen und Sandkörner misst man mit – die gemessene Länge einer Küste wächst daher scheinbar ins Unendliche!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was beschreibt das „Küstenlinien-Paradoxon“ in der Mathematik (benannt nach Lewis Fry Richardson)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kultige Hexadezimalzahl nutzen Programmierer gern als lesbaren Platzhalter im Speicher?', '0xCAFE0000', '0x12345678', '0xDEADBEEF', '0xFFFFFFFF', 'C', 'medium', 'Da das Hexadezimalsystem die Buchstaben A bis F enthält, lassen sich lesbare „Hexspeak“-Wörter wie 0xDEADBEEF oder 0xCAFEBABE (bei Java-Klassendateien!) im Speicher verstecken.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kultige Hexadezimalzahl nutzen Programmierer gern als lesbaren Platzhalter im Speicher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche 1974 beschriebene Strahlung lässt Schwarze Löcher extrem langsam verdampfen?', 'Tscherenkow-Strahlung', 'Synchrotronstrahlung', 'Bremsstrahlung', 'Hawking-Strahlung', 'D', 'medium', 'Durch Quantenfluktuationen direkt am Ereignishorizont verliert ein Schwarzes Loch winzige Mengen Energie – für ein Sonnenmasse-Loch dauert das komplette Verdampfen aber unvorstellbare 10⁶⁷ Jahre.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche 1974 beschriebene Strahlung lässt Schwarze Löcher extrem langsam verdampfen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt das Frachtraumschiff von Captain Malcolm Reynolds in der Sci-Fi-Kultserie „Firefly“?', 'Serenity', 'Rocinante', 'Nostromo', 'Galactica', 'A', 'medium', 'Captain Malcolm Reynolds fliegt das Frachtschiff Serenity (Firefly-Klasse) – obwohl die Serie nach nur einer Staffel abgesetzt wurde, erkämpften Fans den Kinofilm „Serenity“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt das Frachtraumschiff von Captain Malcolm Reynolds in der Sci-Fi-Kultserie „Firefly“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche realistische Sci-Fi-Serie begleitet die Crew des gekaperten Mars-Schiffs „Rocinante“?', 'Galactica', 'The Expanse', 'Babylon 5', 'Altered Carbon', 'B', 'medium', '„The Expanse“ wird von Physik-Nerds besonders dafür gefeiert, dass Raumschiffe realistisch ohne künstliche Schwerkraft, mit Schub-Gravitation und ohne Sound im Vakuum kämpfen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche realistische Sci-Fi-Serie begleitet die Crew des gekaperten Mars-Schiffs „Rocinante“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte Satz beschreibt „Brooks’ Gesetz“ aus dem Software-Klassiker von 1975?', 'Jede Software braucht doppelt so viel RAM', 'Guter Code schreibt sich nur nachts', 'Mehr Leute machen späte Projekte noch später', 'Ein Programmierer ersetzt zehn Manager', 'C', 'medium', 'Fred Brooks formulierte treffend: Neun Frauen können ein Baby auch nicht in einem Monat zur Welt bringen – Einarbeitung und Kommunikationsaufwand bremsen ein verspätetes Projekt zusätzlich.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte Satz beschreibt „Brooks’ Gesetz“ aus dem Software-Klassiker von 1975?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Mersenne-Primzahl“, mit der heute die größten Primzahlen gefunden werden?', 'Eine Primzahl, die rückwärts gleich ist', 'Eine Primzahl mit genau tausend Stellen', 'Eine Primzahl direkt nach einer Quadratzahl', 'Eine Primzahl der Form 2 hoch p minus 1', 'D', 'medium', 'Benannt nach dem Mönch Marin Mersenne sucht das weltweite Freiwilligenprojekt GIMPS nach immer größeren Mersenne-Primzahlen – der aktuelle Rekord hat über 41 Millionen Ziffern!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Mersenne-Primzahl“, mit der heute die größten Primzahlen gefunden werden?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches fiktive Werkzeug des Doktors in „Doctor Who“ öffnet fast alles, scheitert aber an Holz?', 'Schallschraubenzieher', 'Laser-Dietrich', 'Quanten-Schlüssel', 'Phasen-Scanner', 'A', 'medium', 'Der Sonic Screwdriver (Schallschraubenzieher) ist seit 1968 das Schweizer Taschenmesser des Doktors – seine alberne Schwäche gegen gewöhnliches Holz ist ein ewiger Running Gag.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches fiktive Werkzeug des Doktors in „Doctor Who“ öffnet fast alles, scheitert aber an Holz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher berühmte, 1989 entdeckte IT-Sicherheitsangriff heißt „Man-in-the-Middle-Angriff“?', 'Ein Virus sperrt den mittleren Bildschirm', 'Angreifer schaltet sich heimlich zwischen zwei', 'Ein Hacker errät das mittlere Passwortzeichen', 'Server fallen exakt um 12 Uhr mittags aus', 'B', 'medium', 'Bei einem Man-in-the-Middle-Angriff (etwa in offenen Fake-WLANs) liest oder verändert ein Angreifer heimlich die Kommunikation zwischen Sender und Empfänger – HTTPS schützt davor.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher berühmte, 1989 entdeckte IT-Sicherheitsangriff heißt „Man-in-the-Middle-Angriff“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches fiktive Metall im Marvel-Universum bildet Captain Americas Schild und Wakandas Technik?', 'Adamantium', 'Uru', 'Vibranium', 'Mithril', 'C', 'medium', 'Vibranium kam per Meteorit nach Wakanda und absorbiert Bewegungsenergie – Wolverines Krallen bestehen hingegen aus der künstlichen Legierung Adamantium.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches fiktive Metall im Marvel-Universum bildet Captain Americas Schild und Wakandas Technik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das „Bootstrap-Paradoxon“ in Zeitreise-Geschichten wie „Dark“ oder „Terminator“?', 'Zeitreisende vergessen sofort ihren Namen', 'Die Zeit läuft im Weltraum rückwärts', 'Man kann nur exakt einen Tag zurückreisen', 'Ein Objekt existiert ganz ohne echten Ursprung', 'D', 'medium', 'Reist jemand mit Beethovens Noten zurück ins Jahr 1800 und gibt sie Beethoven, der sie nur abschreibt – wer hat die Sinfonie dann eigentlich jemals komponiert?'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das „Bootstrap-Paradoxon“ in Zeitreise-Geschichten wie „Dark“ oder „Terminator“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher weltberühmte Satz steht traditionsgemäß im allerersten Testprogramm fast jedes Programmierers?', 'Hello, World!', 'Start Program', 'Test 1234', 'Welcome User', 'A', 'medium', 'Brian Kernighan machte „Hello, World!“ 1978 im legendären C-Lehrbuch von Kernighan & Ritchie weltweit zum inoffiziellen Initiationsritus jeder Programmiersprache.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher weltberühmte Satz steht traditionsgemäß im allerersten Testprogramm fast jedes Programmierers?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Quantenphänomen nannte Albert Einstein spöttisch „spukhafte Fernwirkung“?', 'Tunneleffekt', 'Verschränkung', 'Unschärferelation', 'Welle-Teilchen', 'B', 'medium', 'Zwei verschränkte Teilchen bleiben selbst über Lichtjahre hinweg untrennbar gekoppelt – misst man den Zustand des einen, steht der Zustand des anderen augenblicklich fest.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Quantenphänomen nannte Albert Einstein spöttisch „spukhafte Fernwirkung“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt der stumme Physiker mit Brecheisen, der im Klassiker „Half-Life“ (1998) kämpft?', 'Isaac Clarke', 'Commander Shepard', 'Gordon Freeman', 'Master Chief', 'C', 'medium', 'Dr. Gordon Freeman arbeitet in der geheimen Forschungsanlage Black Mesa – nach Half-Life 2: Episode Two warten Fans seit fast zwei Jahrzehnten sehnsüchtig auf Half-Life 3!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt der stumme Physiker mit Brecheisen, der im Klassiker „Half-Life“ (1998) kämpft?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die drei heiligen Juwelen, die der Elb Feanor in Tolkiens Mythen schmiedete?', 'Arkensteine', 'Palantíri', 'Mithril-Sterne', 'Silmaril', 'D', 'medium', 'In den drei Silmaril war das reine Licht der zerstörten Zwei Bäume von Valinor eingeschlossen – einer davon leuchtet als Abendstern Eärendils noch in Galadriels Phiole!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die drei heiligen Juwelen, die der Elb Feanor in Tolkiens Mythen schmiedete?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte Frage stellt das „Olberssche Paradoxon“ beim Blick in den Nachthimmel?', 'Warum ist es nachts dunkel trotz zahlloser Sterne', 'Warum leuchtet der Mond auch manchmal am Tag', 'Warum fallen Sterne nicht auf die Erde herab', 'Warum funkeln Planeten nie so stark wie Sterne', 'A', 'medium', 'Wäre das Universum unendlich alt und statisch, müsste jede Blickrichtung auf einen Stern treffen und der Nachthimmel taghell leuchten – die Dunkelheit beweist den Urknall und die Expansion!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte Frage stellt das „Olberssche Paradoxon“ beim Blick in den Nachthimmel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches ikonische Design aus „Alien“ (1979) schuf der Schweizer Surrealist H. R. Giger?', 'Der Sternenzerstörer', 'Der Xenomorph und das Wrack', 'Die rote Klingonen-Flotte', 'Der riesige Borg-Kubus', 'B', 'medium', 'H. R. Gigers biomechanische Ästhetik verlieh dem Xenomorph und dem mysteriösen „Space Jockey“-Schiff ihren unvergesslich verstörenden Look und brachte ihm 1980 den Oscar ein.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches ikonische Design aus „Alien“ (1979) schuf der Schweizer Surrealist H. R. Giger?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist eine „Googolplex“-Zahl im Vergleich zum ohnehin schon gigantischen Googol (10¹⁰⁰)?', 'Genau das Doppelte eines Googol', 'Eine 1 mit tausend Nullen dahinter', 'Eine 1 mit einem Googol Nullen dahinter', 'Das Quadrat von einer Milliarde', 'C', 'medium', 'Ein Googolplex (10 hoch Googol) hat so viele Nullen, dass man sie selbst dann nicht aufschreiben könnte, wenn man jedes einzelne Atom im gesamten sichtbaren Universum als Papier nutzt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist eine „Googolplex“-Zahl im Vergleich zum ohnehin schon gigantischen Googol (10¹⁰⁰)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche berühmte, 1986 eingeführte Regel der „Cyberpunk“- und Sci-Fi-Welt heißt „Clarke’s Drittes Gesetz“?', 'Jeder Roboter braucht drei Notfall-Schalter', 'Künstliche Intelligenz siegt immer über Menschen', 'Raumschiffe fliegen nie schneller als Licht', 'Hoch entwickelte Technik wirkt wie Magie', 'D', 'medium', 'Sci-Fi-Großmeister Arthur C. Clarke schrieb 1962: „Jede hinreichend fortschrittliche Technologie ist von Magie nicht zu unterscheiden.“'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche berühmte, 1986 eingeführte Regel der „Cyberpunk“- und Sci-Fi-Welt heißt „Clarke’s Drittes Gesetz“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Bug in „World of Warcraft“ (2005) löste eine echte virtuelle Seuche in Städten aus?', 'Corrupted-Blood-Vorfall', 'Leeroy-Jenkins-Bug', 'MissingNo-Pandemie', 'Ironforge-Crash', 'A', 'medium', 'Spieler verhielten sich dabei erstaunlich realistisch: Manche halfen als Heiler, andere flohen in Quarantäne, und manche Trolle steckten absichtlich andere an – ein Goldschatz für Seuchenforscher!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Bug in „World of Warcraft“ (2005) löste eine echte virtuelle Seuche in Städten aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der IT ein „Buffer Overflow“ (Pufferüberlauf)?', 'Wenn der Monitor zu viele Farben zeigt', 'Daten überschreiben benachbarten Speicher', 'Wenn eine Festplatte komplett voll ist', 'Wenn der Browser zu viele Tabs öffnet', 'B', 'medium', 'Schreibt ein Programm mehr Daten in einen Speicherpuffer als vorgesehen, können Angreifer über den übergelaufenen Speicher eigenen Schadcode einschleusen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der IT ein „Buffer Overflow“ (Pufferüberlauf)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautet der vollständige Borg-Name der ehemaligen Drohne „Seven of Nine“ aus „Star Trek: Voyager“?', 'Seven of Nine, Sektor 001', 'Seven of Nine, Kubus 42', 'Seven of Nine, Tertiäres Attribut', 'Seven of Nine, Alpha-Drohne', 'C', 'medium', 'Vollständig lautet ihre Bezeichnung „Seven of Nine, Tertiäres Attribut von Unimatrix Null-Eins“ – ihr menschlicher Geburtsname war Annika Hansen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautet der vollständige Borg-Name der ehemaligen Drohne „Seven of Nine“ aus „Star Trek: Voyager“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches seltsame physikalische Phänomen lässt heißes Wasser teils schneller gefrieren als kaltes?', 'Leidenfrost-Effekt', 'Doppler-Effekt', 'Magnus-Effekt', 'Mpemba-Effekt', 'D', 'medium', 'Der tansanische Schüler Erasto Mpemba entdeckte 1963 beim Speiseeis-Machen wieder, dass warme Milchmischung im Gefrierfach schneller fest wurde als kalte – die genaue Ursache wird bis heute erforscht.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches seltsame physikalische Phänomen lässt heißes Wasser teils schneller gefrieren als kaltes?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Effekt lässt Wassertropfen auf glühend heißen Herdplatten wie Perlen schwebend tanzen?', 'Leidenfrost-Effekt', 'Venturi-Effekt', 'Coriolis-Effekt', 'Casimir-Effekt', 'A', 'medium', 'Zwischen der heißen Platte und dem Tropfen bildet sich blitzschnell ein isolierendes Dampfpolster, sodass der Tropfen viel langsamer verdampft als auf einer nur mäßig heißen Platte!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Effekt lässt Wassertropfen auf glühend heißen Herdplatten wie Perlen schwebend tanzen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'In welchem berühmten Sci-Fi-Epos rund um Zylonen flucht die Crew im Alltag mit „Frak“?', 'Star Trek: DS9', 'Battlestar Galactica', 'Stargate SG-1', 'Babylon 5 Serie', 'B', 'medium', 'Um die strengen US-Fernsehzensoren auszutricksen, ersetzten die Autoren klassische Kraftausdrücke durch das fiktive „Frak“ (und in „Firefly“ fluchte man stattdessen auf Mandarin!).'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'In welchem berühmten Sci-Fi-Epos rund um Zylonen flucht die Crew im Alltag mit „Frak“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Mathematik zwei Primzahlen mit dem Abstand genau 2 (wie 11 und 13 oder 29 und 31)?', 'Goldbach-Paare', 'Euler-Ketten', 'Primzahlzwillinge', 'Fermat-Paare', 'C', 'medium', 'Ob es unendlich viele Primzahlzwillinge gibt, gehört zu den berühmtesten bis heute ungelösten Rätseln der Zahlentheorie.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Mathematik zwei Primzahlen mit dem Abstand genau 2 (wie 11 und 13 oder 29 und 31)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches bekannte Raumschiff aus „Star Wars“ lieferte den Sound für die kreischenden TIE-Fighter-Triebwerke?', 'Eine alte Kreissäge', 'Ein startender Düsenjet', 'Ein schreiender Gepard', 'Elefant plus nasser Asphalt', 'D', 'medium', 'Sound-Genie Ben Burtt mischte für das unverwechselbare TIE-Fighter-Heulen einfach einen verzerrten Elefantenschrei mit dem Geräusch eines Autos auf regennassem Asphalt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches bekannte Raumschiff aus „Star Wars“ lieferte den Sound für die kreischenden TIE-Fighter-Triebwerke?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der IT-Sicherheit eine „Salting“-Technik beim Speichern von Benutzerpasswörtern?', 'Zufällige Daten vor dem Hashen anhängen', 'Passwörter nach dreißig Tagen löschen', 'Jedes Passwort zweimal rückwärts speichern', 'Alle Vokale aus dem Passwort entfernen', 'A', 'medium', 'Durch ein individuelles zufälliges „Salt“ erhalten selbst zwei identische Passwörter völlig verschiedene Hashwerte, was vorberechnete Rainbow-Table-Angriffe nutzlos macht.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der IT-Sicherheit eine „Salting“-Technik beim Speichern von Benutzerpasswörtern?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche Raumsonde erreichte im August 2012 als erstes menschengemachtes Objekt den interstellaren Raum?', 'Pioneer 10', 'Voyager 1', 'New Horizons', 'Cassini', 'B', 'medium', 'Voyager 1 verließ im August 2012 die schützende Heliosphäre unserer Sonne und funkt noch heute aus über 24 Milliarden Kilometern Entfernung Daten zur Erde!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche Raumsonde erreichte im August 2012 als erstes menschengemachtes Objekt den interstellaren Raum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt „Amdahls Gesetz“ beim Beschleunigen von Computerprogrammen durch viele Prozessorkerne?', 'Speicherplatz verdoppelt sich alle zwei Jahre', 'Netzwerke werden im Quadrat immer wertvoller', 'Der serielle Anteil begrenzt Parallelisierung', 'Jedes Update macht Programme um zehn % langsamer', 'C', 'medium', 'Nach Amdahls Gesetz nutzt selbst ein Supercomputer mit 1.000 Kernen wenig, wenn die Hälfte des Programms zwingend Schritt für Schritt hintereinander laufen muss.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt „Amdahls Gesetz“ beim Beschleunigen von Computerprogrammen durch viele Prozessorkerne?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher skrupellose Megakonzern aus den „Alien“-Filmen wirbt mit „Building Better Worlds“?', 'Tyrell Corp', 'Umbrella Corp', 'Cyberdyne', 'Weyland-Yutani', 'D', 'medium', 'Der skrupellose Megakonzern Weyland-Yutani („Die Firma“) ist bereit, komplette Raumschiffbesatzungen zu opfern, um ein lebendes Alien als Biowaffe zu bergen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher skrupellose Megakonzern aus den „Alien“-Filmen wirbt mit „Building Better Worlds“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Astronomie ein „Roter Zwerg“ wie unser Nachbarstern Proxima Centauri?', 'Kleiner, kühler Stern mit Billionen Jahren Leben', 'Ein ausgebrannter Stern kurz vor der Explosion', 'Ein großer Gasplanet nahe an seiner Sonne', 'Ein Schwarzes Loch mit rötlichem Staubring', 'A', 'medium', 'Rote Zwerge (wie unser Nachbarstern Proxima Centauri) sind die häufigsten Sterne der Milchstraße und verbrennen ihren Wasserstoff so sparsam, dass sie Billionen Jahre leuchten!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Astronomie ein „Roter Zwerg“ wie unser Nachbarstern Proxima Centauri?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche weltweit dominierende Versionsverwaltung programmierte Linus Torvalds 2005 in nur zwei Wochen?', 'Docker', 'Git', 'Python', 'Kubernetes', 'B', 'medium', 'Als die Lizenz für ein bisheriges Verwaltungstool des Linux-Kernels wegfiel, programmierte Linus Torvalds im April 2005 kurzerhand selbst die Versionsverwaltung Git.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche weltweit dominierende Versionsverwaltung programmierte Linus Torvalds 2005 in nur zwei Wochen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt in „Dune“ der gezüchtete männliche Messias, der Vergangenheit und Zukunft sieht?', 'Shai-Hulud', 'Muad’Dib', 'Kwisatz Haderach', 'Gom Jabbar', 'C', 'medium', 'Die Bene Gesserit verfolgten über 90 Generationen hinweg ein geheimes Zuchtprogramm für den Kwisatz Haderach – doch Lady Jessica gebar eine Generation „zu früh“ Paul Atreides.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt in „Dune“ der gezüchtete männliche Messias, der Vergangenheit und Zukunft sieht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Auf welchen bekannten Schriftsteller verweist der Raumschiffname „Nostromo“ aus „Alien“?', 'Jules Verne', 'H. G. Wells', 'Isaac Asimov', 'Joseph Conrad', 'D', 'medium', 'Sowohl „Nostromo“ als auch „Sulaco“ (in Aliens) stammen aus Joseph Conrads gleichnamigem Roman von 1904.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Auf welchen bekannten Schriftsteller verweist der Raumschiffname „Nostromo“ aus „Alien“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche legendäre magische Konstante „0x5f375f39“ machte 1999 den Quellcode von „Quake III Arena“ unsterblich?', 'Schnelle inverse Quadratwurzel', 'Geheimer Cheat für unendlich Munition', 'Zufallsgenerator für alle Monster-Spawns', 'Komprimierung der gesamten Spielmusik', 'A', 'hard', 'Mithilfe eines genialen Bit-Hacks rund um 0x5f375f39 berechnete Quake III die Licht-Vektoren (1/√x) um ein Vielfaches schneller als normale Mathe-Funktionen – inklusive dem Kult-Kommentar „// what the fuck?“.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche legendäre magische Konstante „0x5f375f39“ machte 1999 den Quellcode von „Quake III Arena“ unsterblich?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt das extrem kontraintuitive „Banach-Tarski-Paradoxon“ aus der höheren Mathematik (1924)?', 'Kein Kreis lässt sich in drei Teile teilen', 'Eine Kugel lässt sich zu zwei identischen zerlegen', 'Jede unendliche Reihe ergibt immer minus 1/12', 'Parallele Linien schneiden sich immer im Raum', 'B', 'hard', 'Mit Hilfe des Auswahlaxioms lässt sich eine mathematische Vollkugel theoretisch in endlich viele nicht-messbare Stücke zerlegen und zu ZWEI exakt gleich großen Kugeln zusammensetzen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt das extrem kontraintuitive „Banach-Tarski-Paradoxon“ aus der höheren Mathematik (1924)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Quantenmechanik der sogenannte „Quanten-Zeno-Effekt“ („Ein beobachteter Topf kocht nie“)?', 'Teilchen fliegen bei Kälte doppelt so schnell', 'Licht krümmt sich um schwere Magnetfelder', 'Ständiges Messen bremst den Zerfall eines Systems', 'Zwei Elektronen tauschen spontan ihre Ladung', 'C', 'hard', 'Misst man ein instabiles Quantensystem extrem oft hintereinander, zwingt jede Messung es zurück in seinen Ausgangszustand – der Übergang wird quasi eingefroren!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Quantenmechanik der sogenannte „Quanten-Zeno-Effekt“ („Ein beobachteter Topf kocht nie“)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was meinen Kryptografen augenzwinkernd mit „Rubber-Hose Cryptanalysis“?', 'Knacken von Codes mit extrem vielen GPUs', 'Abhören von Glasfaserkabeln durch Biegen', 'Erraten von Schlüsseln über Stromverbrauch', 'Erpressen des Passworts durch rohe Gewalt', 'D', 'hard', 'Der bekannte Webcomic „xkcd“ verewigte das Prinzip: Gegen die beste 4096-Bit-Verschlüsselung der Welt hilft im Zweifel ein 5-Dollar-Schraubenschlüssel, bis der Nutzer das Passwort verrät.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was meinen Kryptografen augenzwinkernd mit „Rubber-Hose Cryptanalysis“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche gigantische endliche Zahl aus der Ramsey-Theorie hielt lang den Rekord in Beweisen?', 'Grahams Zahl', 'Googolplex', 'Skewes-Zahl', 'Avogadro-Zahl', 'A', 'hard', 'Grahams Zahl ist so unvorstellbar riesig, dass das gesamte beobachtbare Universum viel zu klein wäre, um auch nur die Anzahl ihrer Ziffern darzustellen – dennoch weiß man, dass sie auf „…7“ endet!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche gigantische endliche Zahl aus der Ramsey-Theorie hielt lang den Rekord in Beweisen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was passiert in „Star Trek: Voyager“, als Tom Paris im Shuttle die Grenze „Warp 10“ knackt?', 'Er reist direkt zurück zum Urknall', 'Er mutiert zu einer riesigen Amphibie', 'Er wird dauerhaft unsichtbar für Sensoren', 'Er altert binnen Minuten um hundert Jahre', 'B', 'hard', 'Die berüchtigte Folge „Die Schwelle“ (Threshold) ist unter Trekkies Kult-Trash: Warp 10 bedeutet unendliche Geschwindigkeit (überall gleichzeitig) – und endete damit, dass Paris und Janeway als Salamander Kinder bekamen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was passiert in „Star Trek: Voyager“, als Tom Paris im Shuttle die Grenze „Warp 10“ knackt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches seltsame physikalische Phänomen nennt man den „Casimir-Effekt“ im vermeintlich völlig leeren Vakuum?', 'Lichtstrahlen stoppen im absoluten Vakuum', 'Atome zerfallen im Vakuum doppelt so schnell', 'Zwei Platten ziehen sich durch Quantenvakuum an', 'Magnetfelder drehen sich im All spontan um', 'C', 'hard', 'Bringt man zwei ungeladene Metallplatten im Vakuum auf wenige Nanometer zusammen, passen dazwischen weniger virtuelle Quantenwellen als außen – der äußere Druck presst die Platten spürbar zusammen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches seltsame physikalische Phänomen nennt man den „Casimir-Effekt“ im vermeintlich völlig leeren Vakuum?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche extrem schwere Spaß-Programmiersprache wurde nach dem 8. Kreis von Dantes Hölle benannt?', 'Brainfuck', 'INTERCAL', 'Whitespace', 'Malbolge', 'D', 'hard', 'Malbolge verschlüsselt nach jedem Schritt seinen eigenen Code – es dauerte ganze zwei Jahre nach Veröffentlichung, bis überhaupt das allererste „Hello World“-Programm darin gefunden wurde (mithilfe einer KI-Suche)!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche extrem schwere Spaß-Programmiersprache wurde nach dem 8. Kreis von Dantes Hölle benannt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie hieß Saurons ursprünglicher, noch mächtigerer Meister in Tolkiens „Silmarillion“?', 'Morgoth', 'Saruman', 'Feanor', 'Glaurung', 'A', 'hard', 'Morgoth (ursprünglich der gefallene Vala Melkor) erschuf Orks, Drachen und Balrogs – Sauron war im Ersten Zeitalter lediglich sein oberster Leutnant.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie hieß Saurons ursprünglicher, noch mächtigerer Meister in Tolkiens „Silmarillion“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was zeigt der „Džanibekov-Effekt“ bei einer rotierenden Flügelmutter in der Schwerelosigkeit?', 'Schrauben fliegen im All immer im Kreis', 'Objekt klappt im freien Flug periodisch um', 'Metall dehnt sich im Vakuum doppelt aus', 'Flüssigkeiten bilden perfekte Würfel im All', 'B', 'hard', 'Dreht sich ein asymmetrischer Körper um seine mittlere Trägheitsachse, bleibt die Rotation instabil – die Flügelmutter schlägt alle paar Sekunden wie von Geisterhand um 180 Grad um!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was zeigt der „Džanibekov-Effekt“ bei einer rotierenden Flügelmutter in der Schwerelosigkeit?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kernproblem verteilter IT-Systeme heißt „Problem der Byzantinischen Generäle“?', 'Verschlüsselung mit drei Schlüsseln', 'Abhören über alte Kupferkabel', 'Konsens im Netzwerk trotz Verrätern', 'Ausfall von Servern bei Stromspitzen', 'C', 'hard', 'Das Problem der Byzantinischen Generäle fragt, wie verteilte Computer sich zuverlässig einigen können, obwohl einzelne Knoten lügen oder defekt sind – die Grundlage von Blockchains.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kernproblem verteilter IT-Systeme heißt „Problem der Byzantinischen Generäle“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt eine Zahl wie 6 oder 28, die genau der Summe ihrer echten Teiler entspricht?', 'Primzahlzwilling', 'Befreundete Zahl', 'Goldene Zahl', 'Vollkommene Zahl', 'D', 'hard', '6 = 1 + 2 + 3 und 28 = 1 + 2 + 4 + 7 + 14 – bis heute weiß niemand, ob es überhaupt eine einzige ungerade vollkommene Zahl gibt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt eine Zahl wie 6 oder 28, die genau der Summe ihrer echten Teiler entspricht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die einzigartige schwarze Lichtschwert-Klinge der Herrscher von Mandalore?', 'Dunkelschwert', 'Sternenklinge', 'Schattenklinge', 'Kyberschwert', 'A', 'hard', 'Das einzigartige schwarze Dunkelschwert (Darksaber) wurde vor über tausend Jahren von Tarre Vizsla geschmiedet, dem allerersten Mandalorianer im Jedi-Orden.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die einzigartige schwarze Lichtschwert-Klinge der Herrscher von Mandalore?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche verblüffende Eigenschaft besitzt das mathematische 3D-Objekt „Gabriels Horn“?', 'Ein Körper ohne Volumen, aber unendlich schwer', 'Endliches Volumen, aber unendliche Oberfläche', 'Ein Zylinder mit exakt sieben Seitenflächen', 'Eine Spirale, die sich niemals selbst schließt', 'B', 'hard', 'Das Paradoxon des Maler-Horns: Man kann das unendlich lange Gabriel-Horn mit einer endlichen Menge Farbe (Pi Liter) komplett füllen – aber theoretisch nie von innen anstreichen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche verblüffende Eigenschaft besitzt das mathematische 3D-Objekt „Gabriels Horn“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Rechenfehler von 1994 kostete Intel rund 475 Millionen Dollar bei Pentium-Chips?', 'Spectre-Bug', 'Meltdown-Bug', 'FDIV-Bug', 'Heartbleed-Bug', 'C', 'hard', 'Wegen fünf fehlender Einträge in einer Lookup-Tabelle rechnete der frühe Pentium-Chip bei bestimmten Gleitkomma-Divisionen leicht falsch – entdeckt vom Matheprofessor Thomas Nicely!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Rechenfehler von 1994 kostete Intel rund 475 Millionen Dollar bei Pentium-Chips?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das Geniale an Ken Thompsons berühmtem „Trusting Trust“-Hack von 1984?', 'Ein Virus direkt im BIOS-Chip', 'Gestohlener Master-Key im RAM', 'Fehler im DNS-Root-Server', 'Compiler vererbt Backdoor', 'D', 'hard', 'In seiner Turing-Award-Rede 1984 zeigte Ken Thompson, wie ein manipulierter Compiler beim Übersetzen seines eigenen Nachfolgers unsichtbar dieselbe Hintertür immer weitervererbt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das Geniale an Ken Thompsons berühmtem „Trusting Trust“-Hack von 1984?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche winzige Einheit (1,6 × 10⁻³⁵ m) gilt in der Physik als kleinste sinnvolle Distanz?', 'Planck-Länge', 'Fermi-Länge', 'Bohr-Radius', 'Angström', 'A', 'hard', 'Unterhalb der Planck-Länge brechen unsere bekannten Raumzeit-Gleichungen zusammen – selbst ein einzelnes Proton ist rund 10²⁰-mal größer als die Planck-Länge!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche winzige Einheit (1,6 × 10⁻³⁵ m) gilt in der Physik als kleinste sinnvolle Distanz?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißen die winzigen Insider-Grafiken auf den Displays der Enterprise-D in „Star Trek“?', 'Klingon-Log', 'Okudagramme', 'LCARS-Gags', 'Trekkie-Notes', 'B', 'hard', 'Designer Michael Okuda versteckte in den „Okudagrammen“ winzige Späße – von „GNDN“ („Goes Nowhere, Does Nothing“) auf Rohren bis zu fiktiven Raumschiffen namens USS Akira.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißen die winzigen Insider-Grafiken auf den Displays der Enterprise-D in „Star Trek“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt die Zahl 6,022 × 10²³, die angibt, wie viele Teilchen genau in einem Mol stecken?', 'Boltzmann-Konstante', 'Euler-Konstante', 'Avogadro-Konstante', 'Feigenbaum-Konstante', 'C', 'hard', 'Deshalb feiern Chemie- und Mathe-Nerds jedes Jahr am 23. Oktober zwischen 6:02 Uhr morgens und 18:02 Uhr den inoffiziellen „Mole Day“!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt die Zahl 6,022 × 10²³, die angibt, wie viele Teilchen genau in einem Mol stecken?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt auf Terry Pratchetts „Scheibenwelt“ die achte Farbe der Magie?', 'Ultraviolett', 'Magentarot', 'Infragrün', 'Oktarin', 'D', 'hard', 'Oktarin wird als ein fluoreszierendes grünlich-gelbes Violett beschrieben und gilt auf der Scheibenwelt als das pure Pigment der Fantasie.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt auf Terry Pratchetts „Scheibenwelt“ die achte Farbe der Magie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Informatik ein „Heisenbug“, benannt nach Quantenphysiker Werner Heisenberg?', 'Ein Fehler, der verschwindet, sobald man ihn sucht', 'Ein Fehler, der nur auf Quantencomputern auftritt', 'Ein Fehler, der exakt alle 24 Stunden entsteht', 'Ein Fehler, der den Bildschirm schwarz färbt', 'A', 'hard', 'Sobald man einen Debugger oder extra Print-Befehle startet, ändert sich das Timing im Speicher – und der gemeine Heisenbug scheint plötzlich spurlos verschwunden zu sein!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Informatik ein „Heisenbug“, benannt nach Quantenphysiker Werner Heisenberg?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Kultbuch von Douglas Hofstadter verbindet Musikfugen, optische Treppen und Logik?', 'Der Geist in der Maschine', 'Gödel, Escher, Bach', 'Die Struktur der Logik', 'Künstliche Schleifen', 'B', 'hard', '„Gödel, Escher, Bach – ein Endloses Geflochtenes Band“ gewann 1980 den Pulitzer-Preis und gilt als absolutes Kultbuch für Informatiker, Mathematiker und Philosophen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Kultbuch von Douglas Hofstadter verbindet Musikfugen, optische Treppen und Logik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Kosmologie das theoretische „Große Filter“-Konzept als Erklärung für das Fermi-Paradoxon?', 'Dunkle Staubwolken blockieren jedes Funksignal', 'Schwarze Löcher schlucken alle fremden Sonden', 'Eine extrem harte Entwicklungs-Hürde für Leben', 'Ein Schutzschild rund um unser Sonnensystem', 'C', 'hard', 'Die gruselige Frage am Großen Filter lautet: Liegt diese extrem seltene Hürde schon hinter uns (z. B. Entstehung komplexer Zellen) – oder steht sie der Menschheit erst noch bevor?'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Kosmologie das theoretische „Große Filter“-Konzept als Erklärung für das Fermi-Paradoxon?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Kampfschrei eines ungeduldigen „World of Warcraft“-Spielers wurde 2005 zum Welt-Meme?', 'For the Horde!', 'You shall not pass!', 'Finish him now!', 'Leeroy Jenkins!', 'D', 'hard', 'Während seine Gilde minutiös eine komplexe Boss-Taktik durchsprach, stürmte Leeroy Jenkins brüllend in den Drachenraum und löschte in Sekunden die gesamte Gruppe aus!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Kampfschrei eines ungeduldigen „World of Warcraft“-Spielers wurde 2005 zum Welt-Meme?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Topologie-Satz beweist, dass es auf der Erde stets mindestens einen windstillen Punkt gibt?', 'Satz vom Igel', 'Satz von Bayes', 'Satz von Euler', 'Satz von Gauss', 'A', 'hard', 'Man kann eine behaarte Kugel (wie einen Igel oder Kokosnuss) niemals glatt kämmen, ohne mindestens einen Wirbel zu erzeugen – übertragen auf Windvektoren bedeutet das mindestens einen windstillen Punkt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Topologie-Satz beweist, dass es auf der Erde stets mindestens einen windstillen Punkt gibt?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches erstaunliche Phänomen erklärt die „Feigenbaum-Konstante“ (ca. 4,669) in der Chaostheorie?', 'Das genaue Wachstum von Primzahlen', 'Universeller Übergang von Ordnung ins Chaos', 'Die maximale Größe von schwarzen Löchern', 'Die Dichte von Neutronensternen im All', 'B', 'hard', 'Egal ob tropfende Wasserhähne, Herzrhythmus oder Tierpopulationen: Wenn Systeme über Periodenverdopplung ins Chaos kippen, folgt das Verhältnis stets exakt derselben Konstante 4,669!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches erstaunliche Phänomen erklärt die „Feigenbaum-Konstante“ (ca. 4,669) in der Chaostheorie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie lautete Gandalfs ursprünglicher Maiar-Name in Valinor vor seiner Zeit in Mittelerde?', 'Mithrandir', 'Tharkûn', 'Olórin', 'Curunír', 'C', 'hard', 'Die Elben nannten ihn Mithrandir, die Zwerge Tharkûn, die Menschen Gandalf – aber sein ursprünglicher Maiar-Name in Valinor lautete Olórin (Saruman hieß Curunír).'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie lautete Gandalfs ursprünglicher Maiar-Name in Valinor vor seiner Zeit in Mittelerde?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kritische OpenSSL-Lücke von 2014 trug ein blutendes Herz als weltbekanntes Logo?', 'Shellshock', 'WannaCry', 'Log4Shell', 'Heartbleed', 'D', 'hard', 'Über eine fehlerhafte Längenprüfung in der „Heartbeat“-Erweiterung von OpenSSL konnten Angreifer 2014 heimlich geheime Schlüssel und Passwörter aus dem Arbeitsspeicher von Millionen Servern auslesen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kritische OpenSSL-Lücke von 2014 trug ein blutendes Herz als weltbekanntes Logo?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das „Borsuk-Ulam-Theorem“ der Topologie, angewendet auf unsere Erdkugel?', 'Zwei Gegenpunkte haben exakt gleiches Wetter', 'Alle Kontinente haben exakt gleiche Fläche', 'Der Nordpol ist immer wärmer als der Südpol', 'Kein Fluss kann exakt nach Norden fließen', 'A', 'hard', 'Mathematisch garantiert: Zu jedem Zeitpunkt gibt es auf der Erde zwei exakt gegenüberliegende Punkte (Antipoden), an denen gleichzeitig exakt dieselbe Temperatur und derselbe Luftdruck herrschen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das „Borsuk-Ulam-Theorem“ der Topologie, angewendet auf unsere Erdkugel?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchem Chaosgott in „Warhammer 40.000“ gilt der Ruf „Blut für den Blutgott!“?', 'Nurgle', 'Khorne', 'Tzeentch', 'Slaanesh', 'B', 'hard', 'Khorne ist der Chaosgott des Krieges und Zorns („Schädel für den Schädelthron!“) – die anderen drei großen Chaosgötter sind Nurgle, Tzeentch und Slaanesh.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchem Chaosgott in „Warhammer 40.000“ gilt der Ruf „Blut für den Blutgott!“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche kuriose Programmier-Auszeichnung „IOCCC“ prämiert seit 1984 jedes Jahr genau welches Kunststück?', 'Den kürzesten Code in unter zehn Bytes', 'Das schnellste Programm für Primzahlen', 'Den unleserlichsten, aber lauffähigen C-Code', 'Das lustigste Videospiel im Terminal', 'C', 'hard', 'Beim „International Obfuscated C Code Contest“ schreiben Programmierer absichtlich extrem verschleierten C-Code – oft sogar in Form von ASCII-Kunst, die gleichzeitig noch funktioniert!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche kuriose Programmier-Auszeichnung „IOCCC“ prämiert seit 1984 jedes Jahr genau welches Kunststück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der Informatik ein „Quine“ (benannt nach dem Logiker Willard Van Orman Quine)?', 'Algorithmus ohne jede Schleife', 'Virus, der sich selbst löscht', 'Datenbank ganz ohne Tabellen', 'Programm gibt eigenen Code aus', 'D', 'hard', 'Ein Quine darf seine eigene Datei nicht einfach von der Festplatte einlesen – es muss durch pure Logik exakt seinen eigenen Quelltext als Ausgabe produzieren!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der Informatik ein „Quine“ (benannt nach dem Logiker Willard Van Orman Quine)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was macht das Element Technetium (Ordnungszahl 43) mitten im Periodensystem so kurios?', 'Leichtestes Element ohne einziges stabiles Isotop', 'Schwerstes Metall mit flüssigem Zustand bei 0 °C', 'Einziges Element, das nur auf dem Mars vorkommt', 'Einziges Edelgas, das bei Raumtemperatur fest ist', 'A', 'hard', 'Obwohl Technetium mitten zwischen stabilen Metallen wie Molybdän (42) und Ruthenium (44) steht, sind alle seine Isotope radioaktiv – es war 1937 das erste künstlich erzeugte Element.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was macht das Element Technetium (Ordnungszahl 43) mitten im Periodensystem so kurios?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher 340-Meter-Asteroid fliegt im April 2029 näher vorbei als geostationäre Satelliten?', 'Bennu', 'Apophis', 'Oumuamua', 'Ryugu', 'B', 'hard', 'Nach dem ägyptischen Chaosgott (und dem Stargate-Bösewicht!) benannt, fliegt der 340-Meter-Brocken 2029 in nur 32.000 km Abstand sicher, aber mit bloßem Auge sichtbar vorbei.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher 340-Meter-Asteroid fliegt im April 2029 näher vorbei als geostationäre Satelliten?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was war das Sensationelle am zigarrenförmigen Objekt „1I/ʻOumuamua“ im Jahr 2017?', 'Erster beobachteter Einschlag auf dem Jupiter', 'Größter jemals gemessener Komet unseres Systems', 'Erster beobachteter Besucher aus anderem Sternsystem', 'Erster Asteroid mit einem eigenen kleinen Mond', 'C', 'hard', 'ʻOumuamua (hawaiianisch für „Kundschafter aus der Ferne“) flog auf einer hyperbolischen Bahn durch unser Sonnensystem und stammt aus dem interstellaren Raum.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was war das Sensationelle am zigarrenförmigen Objekt „1I/ʻOumuamua“ im Jahr 2017?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher peinliche Fehler ließ 1999 den „Mars Climate Orbiter“ in der Marsatmosphäre verglühen?', 'Vergessenes Semikolon im Code', 'Kurzschluss durch Sonnenwinde', 'Falsche Zeitzone beim Start', 'Pfund- statt Newton-Sekunden', 'D', 'hard', 'Lockheed Martin lieferte Triebwerksdaten im imperialen US-Maßsystem, während die NASA metrisch rechnete – die Sonde flog daraufhin viel zu tief in die Marsatmosphäre.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher peinliche Fehler ließ 1999 den „Mars Climate Orbiter“ in der Marsatmosphäre verglühen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist so verblüffend an der sogenannten „Ramanujan-Konstante“ e hoch (pi mal Wurzel 163)?', 'Fast eine ganze Zahl bis zur zwölften Stelle', 'Die kleinste irrationale Primzahl der Welt', 'Das genaue Verhältnis von Erde zu Mond', 'Exakt gleich der Zahl 262.537.412.640.768.744', 'A', 'hard', 'e^(π√163) = 262537412640768743,99999999999925… – Martin Gardner nutzte diese irre „Beinahe-Ganzzahl“ 1975 sogar für einen legendären Aprilscherz im Scientific American!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist so verblüffend an der sogenannten „Ramanujan-Konstante“ e hoch (pi mal Wurzel 163)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche zwei CPU-Lücken von 2018 nutzten spekulative Befehlsausführung in fast allen Chips aus?', 'Heartbleed und Poodle', 'Spectre und Meltdown', 'Rowhammer und Stuxnet', 'Log4Shell und EternalBlue', 'B', 'hard', 'Spectre und Meltdown betrafen plötzlich fast jeden modernen Mikroprozessor weltweit, weil CPUs zur Beschleunigung Befehle „auf Verdacht“ im Voraus ausführen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche zwei CPU-Lücken von 2018 nutzten spekulative Befehlsausführung in fast allen Chips aus?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Worauf geht die reale, auf der Harvard Bridge aufgemalte Längeneinheit „Smoot“ (1,70 m) zurück?', 'Länge des ersten MIT-Rechners', 'Spannweite eines Albatros', 'Körpergröße eines MIT-Studenten', 'Durchmesser einer alten Glocke', 'C', 'hard', '1958 maßen MIT-Studenten die Brücke, indem sie ihren Kommilitonen Oliver Smoot immer wieder der Länge nach auf den Boden legten (genau 364,4 Smoots plus ein Ohr!) – sogar Google Earth kennt „Smoot“ als Einheit!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Worauf geht die reale, auf der Harvard Bridge aufgemalte Längeneinheit „Smoot“ (1,70 m) zurück?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wofür gewann Maryna Viazovska 2022 in 8 und 24 Dimensionen die berühmte Fields-Medaille?', 'Kugeln lassen sich nur in 3D stapeln', 'In 8D passen keine zwei Kugeln nebeneinander', 'Alle Kugeln werden ab 8D zu Würfeln', 'Die dichteste mögliche Packung von Kugeln', 'D', 'hard', 'Während Johannes Kepler das 3D-Orangenstapel-Problem schon 1611 vermutete, löste die ukrainische Mathematikerin Viazovska überraschend elegant die extrem symmetrischen Fälle in 8 und 24 Dimensionen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wofür gewann Maryna Viazovska 2022 in 8 und 24 Dimensionen die berühmte Fields-Medaille?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wodurch entsteht das gespenstische blaue Leuchten der Cherenkov-Strahlung in Reaktoren?', 'Teilchen fliegen im Wasser schneller als Licht dort', 'Blaue LEDs beleuchten die Brennstäbe von unten', 'Wasserstoff verbrennt unter extremem Druck blau', 'Sauerstoff reagiert chemisch mit reinem Uran', 'A', 'hard', 'Nichts ist schneller als Licht im Vakuum – aber im Wasser bremst Licht auf 75 % ab, sodass schnelle Elektronen dort schneller als Licht reisen und einen optischen „Überschallknall“ in Blau erzeugen!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wodurch entsteht das gespenstische blaue Leuchten der Cherenkov-Strahlung in Reaktoren?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welchen kuriosen Namen wollte Linus Torvalds seinem Linux-Kernel 1991 ursprünglich geben?', 'TorvaldsOS', 'Freax', 'Minix2', 'TuxOS', 'B', 'hard', 'Linus wollte seinen Kernel eigentlich „Freax“ (aus free, freak und x für Unix) nennen – doch FTP-Server-Admin Ari Lemmke fand das furchtbar und nannte das Verzeichnis eigenmächtig „Linux“!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welchen kuriosen Namen wollte Linus Torvalds seinem Linux-Kernel 1991 ursprünglich geben?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche uralte Hyperraum-Route verband Coruscant schon vor 25.000 Jahren mit der Galaxis?', 'Kessel-Schmugglerroute', 'Outer-Rim-Handelspfad', 'Perlemianische Route', 'Mandalore-Korridor', 'C', 'hard', 'Die Perlemianische Handelsroute (zusammen mit dem Corellianischen Schnellweg) verband Coruscant schon vor 25.000 Jahren mit dem Rest der Galaxis.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche uralte Hyperraum-Route verband Coruscant schon vor 25.000 Jahren mit der Galaxis?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt „Postels Gesetz“ als wichtiges Robustheitsprinzip für Internet-Protokolle?', 'Jedes Paket braucht genau drei Prüfsummen', 'Verschlüssle immer doppelt bei offenen Netzen', 'Speichere niemals Daten ohne Backup-Server', 'Streng beim Senden, tolerant beim Empfangen', 'D', 'hard', 'Internet-Pionier Jon Postel formulierte damit das Geheimnis, warum Milliarden völlig verschiedener Geräte weltweit im Internet überhaupt miteinander reden können.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt „Postels Gesetz“ als wichtiges Robustheitsprinzip für Internet-Protokolle?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennt man in der Mathematik das kuriose „Buffonsche Nadelproblem“ aus dem Jahr 1777?', 'Man kann Pi durch Werfen von Nadeln annähern', 'Eine Nadel fällt nie exakt senkrecht zu Boden', 'Zwei Nadeln kreuzen sich immer im rechten Winkel', 'Man berechnet Primzahlen aus Nadellängen', 'A', 'hard', 'Wirft man tausende Streichhölzer zufällig auf parallele Linien auf dem Boden, hängt die Wahrscheinlichkeit, dass ein Holz eine Linie kreuzt, direkt von der Kreiszahl Pi ab!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennt man in der Mathematik das kuriose „Buffonsche Nadelproblem“ aus dem Jahr 1777?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie nennen die Fremen in „Dune“ die gigantischen Sandwürmer von Arrakis ehrfürchtig?', 'Kwisatz Haderach', 'Shai-Hulud', 'Lisan al-Gaib', 'Muad’Dib', 'B', 'hard', 'Die Fremen verehren die bis zu 400 Meter langen Sandwürmer als „Shai-Hulud“ – ihre Sandforellen-Larven schließen das Wasser tief im Boden ein und produzieren das wertvolle Spice.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie nennen die Fremen in „Dune“ die gigantischen Sandwürmer von Arrakis ehrfürchtig?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist der Clou am berühmten „Zwei-Umschläge-Paradoxon“ in der Wahrscheinlichkeitstheorie?', 'In beiden steckt immer null Euro', 'Der größere enthält weniger Geld', 'Tauschen wirkt immer vorteilhaft', 'Man verliert statistisch die Hälfte', 'C', 'hard', 'Steckt in einem Umschlag doppelt so viel Geld wie im anderen, scheint eine naive Erwartungswert-Rechnung zu sagen „Immer tauschen!“ – obwohl man vor dem Öffnen gar nichts über die Summe weiß.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist der Clou am berühmten „Zwei-Umschläge-Paradoxon“ in der Wahrscheinlichkeitstheorie?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher Informatik-Satz beweist, dass Sequenz, Verzweigung und Schleife für jedes Programm reichen?', 'Church-Turing-These', 'Shannon-Theorem', 'CAP-Theorem', 'Böhm-Jacopini-Satz', 'D', 'hard', 'Der Satz von Böhm und Jacopini (1966) bewies, dass man das gefürchtete „Spaghetti-Code“-Kommando GOTO in Programmiersprachen theoretisch komplett weglassen kann!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher Informatik-Satz beweist, dass Sequenz, Verzweigung und Schleife für jedes Programm reichen?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welche legendären „Doctor Who“-Gegner tragen den berühmten Schlachtruf „Exterminate!“?', 'Daleks', 'Cybermen', 'Weinende Engel', 'Silurianer', 'A', 'hard', 'Die Daleks vom Planeten Skaro sind in Wahrheit mutierte Lebewesen (Kaleds) im Inneren einer gepanzerten Metallhülle – und sie hatten ursprünglich Probleme mit Treppen, bis sie schweben lernten!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welche legendären „Doctor Who“-Gegner tragen den berühmten Schlachtruf „Exterminate!“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches 1927 in Australien gestartete Experiment gilt als längstes laufendes Laborexperiment?', 'Das ewige Pendel', 'Pechtropfenexperiment', 'Hundertjährige Batterie', 'Gefrorener Lichtstrahl', 'B', 'hard', 'Teerpech wirkt bei Raumtemperatur steinhart und spröde – doch im Trichter der Universität Queensland fällt ungefähr alle zehn Jahre ein einziger zäher Tropfen (erst 9 Tropfen in fast 100 Jahren!).'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches 1927 in Australien gestartete Experiment gilt als längstes laufendes Laborexperiment?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist in der modernen Kryptografie ein „Zero-Knowledge-Proof“ (Null-Wissen-Beweis)?', 'Ein Passwort, das niemand auf der Welt kennt', 'Eine Verschlüsselung ohne jeglichen Schlüssel', 'Beweisen, dass man etwas weiß, ohne es zu verraten', 'Ein Test, ob eine Datei komplett leer ist', 'C', 'hard', 'Wie bei Ali Babas geheimer Höhle kann man damit mathematisch beweisen, dass man ein Geheimnis oder Passwort kennt, ohne dem Prüfer auch nur ein einziges Bit davon zu zeigen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist in der modernen Kryptografie ein „Zero-Knowledge-Proof“ (Null-Wissen-Beweis)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches Prinzip besagt, dass jeder Mensch über höchstens sechs Bekannte verbunden ist?', 'Bacon-Zahl allein', 'Erdős-Zahl allein', 'Euler-Pfad-Regel', 'Kleine-Welt-Phänomen', 'D', 'hard', 'Unter Mathematikern ist die „Erdős-Zahl“ (Abstand über gemeinsame Fachartikel zu Paul Erdős) Kult – und Filmnerds kennen das Gegenstück als „Bacon-Zahl“ zu Kevin Bacon!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches Prinzip besagt, dass jeder Mensch über höchstens sechs Bekannte verbunden ist?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches ultraleichte Material aus über 99 % Luft trägt den Spitznamen „gefrorener Rauch“?', 'Aerogel', 'Graphen', 'Balsaholz', 'Styropor', 'A', 'hard', 'Silikat-Aerogel besteht zu über 99 Prozent aus Luft, ist ein unglaublicher Wärmeisolator (man kann eine Blume über einer Gasflamme darauf schützen) und wurde von der NASA zum Einfangen von Kometenstaub genutzt.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches ultraleichte Material aus über 99 % Luft trägt den Spitznamen „gefrorener Rauch“?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Wie heißt in Tolkiens Mythen die göttliche Schöpfungsmusik, mit der die Welt entstand?', 'Quenta Silmarillion', 'Ainulindalë', 'Valaquenta', 'Akallabêth', 'B', 'hard', 'In der Ainulindalë („Musik der Ainur“) sangen die Engelswesen vor Schöpfergott Eru Ilúvatar – bis Melkor (Morgoth) absichtlich schrille Misstöne einwebte und das Böse entstand.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Wie heißt in Tolkiens Mythen die göttliche Schöpfungsmusik, mit der die Welt entstand?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist das „Feynman-Diagramm“ in der modernen Teilchenphysik?', 'Eine Landkarte aller bekannten Galaxien', 'Ein Schaltplan für frühe Quantencomputer', 'Einfache Skizze für Wechselwirkungen von Teilchen', 'Eine Tabelle aller radioaktiven Halbwertszeiten', 'C', 'hard', 'Richard Feynman erfand diese genial schlichten Strichzeichnungen aus Pfeilen und Wellenlinien, um extrem komplizierte Gleichungen der Quantenelektrodynamik anschaulich zu berechnen.'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist das „Feynman-Diagramm“ in der modernen Teilchenphysik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welcher clevere Grafiktrick sparte 1985 im Original-Modul von „Super Mario Bros.“ Speicher?', 'Alle Level wurden zufällig neu gewürfelt', 'Die Musik lief einfach rückwärts ab', 'Gegner bestanden aus denselben Zahlen', 'Wolken und Büsche nutzten dieselbe Grafik', 'D', 'hard', 'Auf dem nur 40 Kilobyte großen NES-Modul waren die weißen Wolken am Himmel und die grünen Büsche am Boden exakt dieselbe Pixel-Grafik – einfach nur anders eingefärbt!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welcher clevere Grafiktrick sparte 1985 im Original-Modul von „Super Mario Bros.“ Speicher?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was kennzeichnet in der Mathematik eine sogenannte „Normale Zahl“ (wie vermutlich Pi)?', 'Jede Ziffernfolge taucht gleich häufig auf', 'Eine Zahl ohne jede Nachkommastelle', 'Eine Zahl, die genau zwischen 0 und 1 liegt', 'Eine Zahl mit genau zwei Primfaktoren', 'A', 'hard', 'Wenn Pi wirklich eine normale Zahl ist (was stark vermutet, aber noch nicht bewiesen ist), steckt dein Geburtsdatum, deine Telefonnummer und sogar Shakespeares Gesamtwerk binär codiert irgendwo in Pi!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was kennzeichnet in der Mathematik eine sogenannte „Normale Zahl“ (wie vermutlich Pi)?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was besagt das „No-Cloning-Theorem“, das abhörsichere Quantenkryptografie ermöglicht?', 'Kein Computer kann Primzahlen schnell teilen', 'Unbekannte Quantenzustände sind nicht kopierbar', 'Licht verliert im Glasfaserkabel keine Energie', 'Zwei Teilchen können nie denselben Ort haben', 'B', 'hard', 'Weil ein Lauscher ein fremdes Quantenbit (Qubit) nicht unbemerkt kopieren kann, hinterlässt jeder Abhörversuch sofort messbare Spuren!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was besagt das „No-Cloning-Theorem“, das abhörsichere Quantenkryptografie ermöglicht?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Welches 1975 digitalisierte Alltags-Objekt ist bis heute das Kult-Testmodell der 3D-Computergrafik?', 'Stanford-Hase', 'Blender-Affe', 'Utah-Teekanne', 'Cornell-Box', 'C', 'hard', 'Martin Newell digitalisierte 1975 die reale Melitta-Teekanne seiner Frau – seither taucht die „Utah Teapot“ als kultiges 3D-Testmodell und Easter Egg sogar in „Toy Story“ und den „Simpsons“ auf!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Welches 1975 digitalisierte Alltags-Objekt ist bis heute das Kult-Testmodell der 3D-Computergrafik?'
);
INSERT INTO public.questions (topic_id, question_text, option_a, option_b, option_c, option_d, correct_option, difficulty, explanation)
SELECT t.id, 'Was ist ein „Bose-Einstein-Kondensat“, oft als fünfter Aggregatzustand der Materie bezeichnet?', 'Extrem heißes Plasma im Inneren der Sonne', 'Flüssiges Metall unter tausend Bar Druck', 'Kristallines Gas in tiefen Meeresgräben', 'Ultrakalte Atome verhalten sich wie ein Superatom', 'D', 'hard', 'Nahe am absoluten Nullpunkt verschmelzen tausende abgekühlte Atome in denselben Quantenzustand und verhalten sich kollektiv wie eine einzige riesige Materiewelle – vorhergesagt von Bose und Einstein 1924!'
FROM public.topics t WHERE t.name = 'Deep-Lore'
AND NOT EXISTS (
  SELECT 1 FROM public.questions q WHERE q.topic_id = t.id AND q.question_text = 'Was ist ein „Bose-Einstein-Kondensat“, oft als fünfter Aggregatzustand der Materie bezeichnet?'
);

COMMIT;
