-- Bereinigung der 13 doppelten Fragetexte (alle 13 gelöschten IDs hatten 0 History-,
-- Attempt-, Duell- und Tageschallenge-Referenzen; die jeweilige gespielte bzw. ältere/passendere
-- Version bleibt erhalten).

BEGIN;

DELETE FROM public.questions
WHERE id IN (
  'f692f5f2-04ee-4ba3-adf9-b09b21a65662', -- Englischtest: plausible
  '8c7d2d9e-caa2-445c-94c7-71d32c061096', -- Englischtest: ubiquitous
  '7f2f14c6-16a5-4033-a148-6bca93aad00a', -- Englischtest: to get along with someone
  'ad2a203a-22fb-465f-812b-e91257da29c5', -- English for Kids: yellow
  'e5e2247d-7a17-40f2-9fdb-caa95a1c99c6', -- English for Kids: spring
  'c9fec0dc-a209-48db-b51e-3a2719abd010', -- English for Kids: carrot
  'ac8ac5b1-d1f5-4c64-aee8-586ca43b43cc', -- English for Kids: duck
  'bf9922bf-76eb-41ba-abc8-78b71fafb7b7', -- English for Kids: frog
  '1a1cbe93-8bec-4e67-890e-a13c2cb6a9e7', -- English for Kids: horse
  '8864074c-37e5-4af9-941c-d69facd4fab7', -- English for Kids: whale
  'f525fbd9-8deb-4916-a6ec-8766f71803f4', -- Erdkunde: Hauptstadt von Australien
  '4da78fe8-ae1f-42d4-ae97-b6b9882300e1', -- Hoops & Strings: Steal
  'e0fda53e-5e0e-4abe-a0ee-905e7ccfc2e2'  -- WWM-Style: Rochade (Kopie von Sport behalten)
);

COMMIT;
