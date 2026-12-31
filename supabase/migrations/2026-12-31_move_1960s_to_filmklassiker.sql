-- Option A: Move 39 genuine 1960-1969 film classics + 9 unambiguous timeless
-- classic-cinema questions (no year) from 'Film & Serien' to 'Filmklassiker'.
-- Keeps 7 timeless franchise/award/theory/modern-AppleTV+ questions in 'Film & Serien':
--   Jump Cut, James Bond/007, Spider-Man, Doctor Who, Grimme-Preis, Star Trek, For All Mankind.

UPDATE public.questions
SET topic_id = (SELECT id FROM public.topics WHERE name = 'Filmklassiker' LIMIT 1)
WHERE topic_id = '18e4b7de-d430-46bd-8a53-4dc3b7651d77'
  AND id IN (
    '465cf0fb-af73-4275-b332-193faf2b7cfe'::uuid,
    'be2955a5-cae2-4549-b96c-a799eb0abeaa'::uuid,
    'dd81cd73-30cd-4958-946e-ff4a2b4671be'::uuid,
    'a1511760-1701-4381-85a1-a0e567521bfc'::uuid,
    '865c0f2c-43d9-41bc-b5ef-597ed54e1b7a'::uuid,
    'f4c93480-58bd-49ae-831b-8f58c01c50f8'::uuid,
    'e1aa6f22-fe24-46cc-b332-75e3655b7278'::uuid,
    '3a3fe7a2-fede-4897-b77e-961ededf2ed8'::uuid,
    '2b7f9832-811c-498a-9979-370b3f5972b7'::uuid,
    '5478e886-8cf6-4b13-b434-2e6b05249c21'::uuid,
    'f567af41-dde6-4cdc-b38b-a872f657e374'::uuid,
    '4eabd136-bd3d-4de3-bf4b-ec538913e891'::uuid,
    '14990f6f-2120-4cf2-b72d-882b22f2dd21'::uuid,
    '30abd655-44d8-48e5-9972-b3eb7afc9318'::uuid,
    '04193c0e-24ef-46c4-b6dc-7d8def1c218f'::uuid,
    '8b460c50-29f6-44a9-8006-a78ce14c0b35'::uuid,
    '524715a6-b379-4e68-8545-cdaf7709e51c'::uuid,
    '5015d517-f251-4e19-8a7a-4580be394a34'::uuid,
    '6bc4ac9f-3fed-472a-bc8c-afa2719e1a93'::uuid,
    '79b52b82-8e1d-463d-8052-5417af372dd0'::uuid,
    '2684f090-6741-4990-b2ba-e6901c12c469'::uuid,
    'a7982b85-cdfe-4251-96ac-a21ce0e2261e'::uuid,
    '05e62e10-16ad-4947-8dfc-cf60bb28e854'::uuid,
    'f2679eca-b238-46a8-aacb-e617b1a81ba1'::uuid,
    'e1c1b5b6-df31-4139-bec2-2089bed78b0a'::uuid,
    '98bc3bae-c586-40ab-a9d2-88245148006f'::uuid,
    '768688b8-0474-44c1-9b3f-0f5152fc3ec7'::uuid,
    '39a39e2b-535a-4f0b-bc52-4ae7c97040e1'::uuid,
    '848beb32-b225-4293-9d36-256e1405a567'::uuid,
    'ad8a21cf-9e6e-4bc4-9aa4-da16efae2df7'::uuid,
    '3aa9e3b2-ca8d-4693-8849-1706094825f2'::uuid,
    '540c2238-77f6-41fb-b3e4-86adeaec6cbc'::uuid,
    'b237a254-2023-4ff2-9495-6e6a874a3a12'::uuid,
    'b32ec974-a051-4443-8458-ad5d8ea54e54'::uuid,
    '7c035c5e-2683-4a43-99a4-fb75032738b8'::uuid,
    '29685add-9e60-447c-a6d4-b2bfe1549b43'::uuid,
    'c5a93248-42cf-420b-b2ae-0ac240a2e377'::uuid,
    '7f40545a-4038-4465-8d5b-54c5f89d2d09'::uuid,
    '37ede4c0-c8a8-4c34-989f-f5213f9d8c06'::uuid,
    '002e3cd6-0b49-48f4-924d-4e78d11ddddc'::uuid,
    '72f96265-8969-4b6c-a695-715c2112c058'::uuid,
    'e0cad90c-8ff7-4459-8e12-f88a2a78ac11'::uuid,
    'd46d279b-d825-4935-a257-f63edaaa6a37'::uuid,
    '8859f6a0-4be8-47db-8545-93ce0f2616b2'::uuid,
    '0a513977-9d33-4d59-8f7c-f6062fa92d3e'::uuid,
    'a5eb641d-8a27-44dd-a08f-5f2978fb3c42'::uuid,
    'cc609af6-8a07-4ce8-9d4d-3e75304fcb23'::uuid,
    '96655d5a-0fb9-4afc-8cfc-55a812214eb2'::uuid
  );
