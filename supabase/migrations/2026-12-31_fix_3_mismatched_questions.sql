-- Korrigiert 3 inhaltlich unpassende / vertauschte Fragen (inkl. ausgewogener Antwortlängen)

BEGIN;

-- 1. Geschichte: Fragetext an die Antwortoptionen anpassen & richtige Option kürzen
UPDATE public.questions
SET question_text = 'Worum ging es im „Hundertjährigen Krieg“ (1337–1453) zwischen England (Plantagenet) und Frankreich (Valois)?',
    option_d = 'Thronfolge & englische Gebiete in Frankreich'
WHERE id = '3e19f539-d0c5-4a7a-817d-52688f063afd';

-- 2. Kneipenquiz: Overview-Effekt (Optionen & Erklärung passen zusammen, nur Fragetext war vertauscht)
UPDATE public.questions
SET question_text = 'Was bezeichnet in der Raumfahrt der sogenannte „Overview Effect“?',
    option_a = 'Bewusstseinswandel beim Blick auf die Erde aus dem All'
WHERE id = 'b74c9820-e664-4aac-87fb-9a802385a1a7';

-- 3. Kneipenquiz: Nocebo-Effekt (Optionen & Erklärung passen zusammen, nur Fragetext war vertauscht)
UPDATE public.questions
SET question_text = 'Was versteht man in der Medizin unter dem sogenannten „Nocebo-Effekt“?',
    option_c = 'Negative Symptome allein durch Erwartung eines Schadens'
WHERE id = '7a7fbef9-79cb-481e-843b-5b50129b5d8a';

COMMIT;
