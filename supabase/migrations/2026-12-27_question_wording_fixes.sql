-- Bereinigt 4 unpräzise/verräterische Frageformulierungen aus dem Fragen-Audit.
-- Alle 619 Fragen hatten einen korrekten Lösungsschlüssel (correct_option).

UPDATE public.questions
SET question_text = 'In welcher Stadt befand sich das erste westdeutsche Bundeskanzleramt unter Konrad Adenauer?'
WHERE id = '1c207a6e-4ba0-4be3-b992-1db1e5bd0faa';

UPDATE public.questions
SET question_text = 'Wie heißt der Schuss im Fußball, den ein Spieler nach einem Foul im Strafraum direkt vom Punkt vor dem Torhüter ausführen darf?'
WHERE id = '7e41632a-b1b7-4014-85c9-8a0adaf08a50';

UPDATE public.questions
SET question_text = 'Wie heißt die klassische französische Schnitttechnik, bei der Gemüse fein in gleichmäßige Streifen geschnitten wird?'
WHERE id = 'ee99faac-967e-4282-9dae-70145bbf0943';

UPDATE public.questions
SET question_text = 'Aus welchem Land stammt die weltberühmte Malerin Frida Kahlo, die für ihre eindringlichen Selbstporträts bekannt ist?',
    option_b = 'Mexiko'
WHERE id = '259206c1-08ae-4f31-b634-40cc04f91394';

NOTIFY pgrst, 'reload schema';
