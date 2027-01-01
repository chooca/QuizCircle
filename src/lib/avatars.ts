export type AvatarCategory = 'animals' | 'monsters' | 'smileys' | 'dumplings';

export type AvatarCharacterId =
  | 'cat'
  | 'puppy'
  | 'bunny'
  | 'fox'
  | 'panda'
  | 'frog'
  | 'duck'
  | 'koala'
  | 'bear'
  | 'penguin'
  | 'owl'
  | 'piglet'
  | 'blob'
  | 'cyclops'
  | 'horn'
  | 'alien'
  | 'cloud'
  | 'dino'
  | 'slime'
  | 'cactus'
  | 'ghost'
  | 'bat'
  | 'octopus'
  | 'mushroom'
  | 'happy'
  | 'wink'
  | 'love'
  | 'star_eyes'
  | 'sleepy'
  | 'blush'
  | 'cool'
  | 'party_face'
  | 'laugh'
  | 'surprised'
  | 'silly'
  | 'angel'
  | 'dump_happy'
  | 'dump_wink'
  | 'dump_love'
  | 'dump_laugh'
  | 'dump_shy'
  | 'dump_peace'
  | 'dump_wow'
  | 'dump_cool'
  | 'dump_angry'
  | 'dump_party'
  | 'dump_think'
  | 'dump_star';

export type AvatarBgId =
  | 'teal'
  | 'sky'
  | 'lavender'
  | 'peach'
  | 'rose'
  | 'sun'
  | 'sage'
  | 'coral'
  | 'indigo'
  | 'slate';

export type AvatarAccessoryId =
  | 'none'
  | 'bow'
  | 'crown'
  | 'glasses'
  | 'party'
  | 'leaf'
  | 'halo'
  | 'star'
  | 'headphones';

export interface AvatarConfig {
  character: AvatarCharacterId;
  bg: AvatarBgId;
  accessory: AvatarAccessoryId;
}

export interface AvatarCharacterMeta {
  id: AvatarCharacterId;
  label: string;
  category: AvatarCategory;
}

export interface AvatarBgMeta {
  id: AvatarBgId;
  label: string;
  fill: string;
  ring: string;
}

export interface AvatarAccessoryMeta {
  id: AvatarAccessoryId;
  label: string;
}

export const AVATAR_CHARACTERS: AvatarCharacterMeta[] = [
  // Tierbabys
  { id: 'cat', label: 'Kätzchen', category: 'animals' },
  { id: 'puppy', label: 'Welpe', category: 'animals' },
  { id: 'bunny', label: 'Häschen', category: 'animals' },
  { id: 'fox', label: 'Füchschen', category: 'animals' },
  { id: 'panda', label: 'Panda', category: 'animals' },
  { id: 'frog', label: 'Fröschchen', category: 'animals' },
  { id: 'duck', label: 'Küken', category: 'animals' },
  { id: 'koala', label: 'Koala', category: 'animals' },
  { id: 'bear', label: 'Bärchen', category: 'animals' },
  { id: 'penguin', label: 'Pinguin', category: 'animals' },
  { id: 'owl', label: 'Eulchen', category: 'animals' },
  { id: 'piglet', label: 'Ferkel', category: 'animals' },
  // Monster
  { id: 'blob', label: 'Flausch-Blob', category: 'monsters' },
  { id: 'cyclops', label: 'Einauge', category: 'monsters' },
  { id: 'horn', label: 'Hörnchen', category: 'monsters' },
  { id: 'alien', label: 'Mini-Alien', category: 'monsters' },
  { id: 'cloud', label: 'Wolki', category: 'monsters' },
  { id: 'dino', label: 'Dino-Baby', category: 'monsters' },
  { id: 'slime', label: 'Sterni', category: 'monsters' },
  { id: 'cactus', label: 'Kakti', category: 'monsters' },
  { id: 'ghost', label: 'Geisti', category: 'monsters' },
  { id: 'bat', label: 'Fleder', category: 'monsters' },
  { id: 'octopus', label: 'Oktopi', category: 'monsters' },
  { id: 'mushroom', label: 'Pilzi', category: 'monsters' },
  // Kawaii-Smileys
  { id: 'happy', label: 'Strahli', category: 'smileys' },
  { id: 'wink', label: 'Zwinki', category: 'smileys' },
  { id: 'love', label: 'Verliebt', category: 'smileys' },
  { id: 'star_eyes', label: 'Stauni', category: 'smileys' },
  { id: 'sleepy', label: 'Schlafmütze', category: 'smileys' },
  { id: 'blush', label: 'Schüchtern', category: 'smileys' },
  { id: 'cool', label: 'Coolie', category: 'smileys' },
  { id: 'party_face', label: 'Jubel', category: 'smileys' },
  { id: 'laugh', label: 'Lachflash', category: 'smileys' },
  { id: 'surprised', label: 'Oh-oh!', category: 'smileys' },
  { id: 'silly', label: 'Frech', category: 'smileys' },
  { id: 'angel', label: 'Engel', category: 'smileys' },
  // Dumplings
  { id: 'dump_happy', label: 'Fröhlich', category: 'dumplings' },
  { id: 'dump_wink', label: 'Zwinki', category: 'dumplings' },
  { id: 'dump_love', label: 'Verliebt', category: 'dumplings' },
  { id: 'dump_laugh', label: 'Lachflash', category: 'dumplings' },
  { id: 'dump_shy', label: 'Treuherz', category: 'dumplings' },
  { id: 'dump_peace', label: 'Zufrieden', category: 'dumplings' },
  { id: 'dump_wow', label: 'Erstaunt', category: 'dumplings' },
  { id: 'dump_cool', label: 'Cool', category: 'dumplings' },
  { id: 'dump_angry', label: 'Grummelig', category: 'dumplings' },
  { id: 'dump_party', label: 'Party', category: 'dumplings' },
  { id: 'dump_think', label: 'Grübel', category: 'dumplings' },
  { id: 'dump_star', label: 'Funkel', category: 'dumplings' },
];

export const AVATAR_BACKGROUNDS: AvatarBgMeta[] = [
  { id: 'teal', label: 'Mint', fill: '#CCFBF1', ring: '#5EEAD4' },
  { id: 'sky', label: 'Himmel', fill: '#E0F2FE', ring: '#7DD3FC' },
  { id: 'lavender', label: 'Lavendel', fill: '#EDE9FE', ring: '#C4B5FD' },
  { id: 'peach', label: 'Pfirsich', fill: '#FFEDD5', ring: '#FDBA74' },
  { id: 'rose', label: 'Rosa', fill: '#FFE4E6', ring: '#FDA4AF' },
  { id: 'sun', label: 'Sonne', fill: '#FEF3C7', ring: '#FCD34D' },
  { id: 'sage', label: 'Salbei', fill: '#DCFCE7', ring: '#86EFAC' },
  { id: 'coral', label: 'Koralle', fill: '#FEE2E2', ring: '#FCA5A5' },
  { id: 'indigo', label: 'Indigo', fill: '#E0E7FF', ring: '#A5B4FC' },
  { id: 'slate', label: 'Schiefer', fill: '#E2E8F0', ring: '#94A3B8' },
];

export const AVATAR_ACCESSORIES: AvatarAccessoryMeta[] = [
  { id: 'none', label: 'Ohne' },
  { id: 'bow', label: 'Schleife' },
  { id: 'crown', label: 'Krone' },
  { id: 'glasses', label: 'Brille' },
  { id: 'party', label: 'Partyhut' },
  { id: 'leaf', label: 'Blatt' },
  { id: 'halo', label: 'Heiligenschein' },
  { id: 'star', label: 'Stern' },
  { id: 'headphones', label: 'Kopfhörer' },
];

const CHAR_SET = new Set<string>(AVATAR_CHARACTERS.map((c) => c.id));
const BG_SET = new Set<string>(AVATAR_BACKGROUNDS.map((b) => b.id));
const ACC_SET = new Set<string>(AVATAR_ACCESSORIES.map((a) => a.id));

export const AVATAR_BG_MAP: Record<AvatarBgId, AvatarBgMeta> = AVATAR_BACKGROUNDS.reduce(
  (acc, item) => {
    acc[item.id] = item;
    return acc;
  },
  {} as Record<AvatarBgId, AvatarBgMeta>
);

export function formatAvatarKey(config: AvatarConfig): string {
  return `${config.character}:${config.bg}:${config.accessory}`;
}

export function parseAvatarKey(raw: string | null | undefined): AvatarConfig | null {
  if (!raw || typeof raw !== 'string') return null;
  const parts = raw.trim().toLowerCase().split(':');
  if (parts.length !== 3) return null;
  const [character, bg, accessory] = parts;
  if (!CHAR_SET.has(character) || !BG_SET.has(bg) || !ACC_SET.has(accessory)) {
    return null;
  }
  return {
    character: character as AvatarCharacterId,
    bg: bg as AvatarBgId,
    accessory: accessory as AvatarAccessoryId,
  };
}

function hashString(input: string): number {
  let h = 2166136261;
  for (let i = 0; i < input.length; i++) {
    h ^= input.charCodeAt(i);
    h = Math.imul(h, 16777619);
  }
  return h >>> 0;
}

export function getDefaultAvatarConfig(seed: string | null | undefined): AvatarConfig {
  const safe = (seed || 'quizcircle').trim().toLowerCase();
  const h = hashString(safe);
  const character = AVATAR_CHARACTERS[h % AVATAR_CHARACTERS.length].id;
  const bg = AVATAR_BACKGROUNDS[(h >>> 4) % AVATAR_BACKGROUNDS.length].id;
  return { character, bg, accessory: 'none' };
}

export function resolveAvatarConfig(
  avatarKey: string | null | undefined,
  seed: string | null | undefined
): AvatarConfig {
  return parseAvatarKey(avatarKey) ?? getDefaultAvatarConfig(seed);
}

export function randomAvatarConfig(): AvatarConfig {
  const character = AVATAR_CHARACTERS[Math.floor(Math.random() * AVATAR_CHARACTERS.length)].id;
  const bg = AVATAR_BACKGROUNDS[Math.floor(Math.random() * AVATAR_BACKGROUNDS.length)].id;
  // Slightly favor clean avatars without accessory (~30% none)
  const accessory =
    Math.random() < 0.25
      ? 'none'
      : AVATAR_ACCESSORIES[1 + Math.floor(Math.random() * (AVATAR_ACCESSORIES.length - 1))].id;
  return { character, bg, accessory };
}
