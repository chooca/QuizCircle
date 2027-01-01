import React from 'react';
import {
  AVATAR_BG_MAP,
  resolveAvatarConfig,
  type AvatarAccessoryId,
  type AvatarCharacterId,
  type AvatarConfig,
} from '../lib/avatars';
import { isBotName } from './BotBadge';

interface PlayerAvatarProps {
  /** Explizit gespeicherter Avatar-Key (z. B. "cat:peach:bow") */
  avatarKey?: string | null;
  /** Spielername oder ID als Fallback-Seed für einen konsistenten Standard-Avatar */
  seed?: string | null;
  /** Optionaler Spielername zur Erkennung des Qu·Ci-Bots */
  name?: string | null;
  /** Direkte Avatar-Konfiguration (z. B. Live-Vorschau im Editor) */
  config?: AvatarConfig;
  /** Größe in Pixeln (Standard: 32) */
  size?: number;
  className?: string;
  title?: string;
}

const Blush: React.FC<{ cx1?: number; cx2?: number; cy?: number; r?: number }> = ({
  cx1 = 20,
  cx2 = 44,
  cy = 39,
  r = 3.2,
}) => (
  <>
    <ellipse cx={cx1} cy={cy} rx={r * 1.2} ry={r * 0.72} fill="#FB7185" opacity="0.45" />
    <ellipse cx={cx2} cy={cy} rx={r * 1.2} ry={r * 0.72} fill="#FB7185" opacity="0.45" />
  </>
);

const CuteEyes: React.FC<{ x1?: number; x2?: number; y?: number; r?: number }> = ({
  x1 = 24,
  x2 = 40,
  y = 33,
  r = 2.8,
}) => (
  <>
    <circle cx={x1} cy={y} r={r} fill="#1E293B" />
    <circle cx={x1 - 0.8} cy={y - 0.9} r={r * 0.36} fill="#FFFFFF" />
    <circle cx={x2} cy={y} r={r} fill="#1E293B" />
    <circle cx={x2 - 0.8} cy={y - 0.9} r={r * 0.36} fill="#FFFFFF" />
  </>
);

const DumplingBase: React.FC = () => (
  <g>
    {/* Main plump bao silhouette */}
    <path
      d="M32 51 C19.5 51 11.5 44.8 12.2 35.8 C12.8 29.2 18 24.5 23.2 21.5 C24.6 19.8 24.8 17.6 26.8 16.8 C27.8 16.4 28.6 17.1 29.3 16 C30.1 14.8 31.1 14.3 32 14.3 C32.9 14.3 33.9 14.8 34.7 16 C35.4 17.1 36.2 16.4 37.2 16.8 C39.2 17.6 39.4 19.8 40.8 21.5 C46 24.5 51.2 29.2 51.8 35.8 C52.5 44.8 44.5 51 32 51 Z"
      fill="#FFF9EE"
      stroke="#5D3A24"
      strokeWidth="2.2"
      strokeLinejoin="round"
      strokeLinecap="round"
    />
    {/* Soft warm inner bottom-right crescent shade */}
    <path
      d="M15.8 41.2 C20.4 47 26.8 49.4 33.8 49.2 C42.8 48.9 49.2 43.8 50.4 36.4 C51.2 44.2 43.8 49.9 32 49.9 C23.2 49.9 17.6 46.8 14.6 41.8 Z"
      fill="#F2E0C2"
    />
    {/* Top knot pleats */}
    <g fill="none" stroke="#D5BC96" strokeWidth="1.5" strokeLinecap="round">
      <path d="M27.4 18.2 C27.2 21.2 25.4 24.4 23.6 26.5" />
      <path d="M30.4 16.4 C30.1 19.8 29.2 23.4 28.4 26" />
      <path d="M33.6 16.4 C33.9 19.8 34.8 23.4 35.6 26" />
      <path d="M36.6 18.2 C36.8 21.2 38.6 24.4 40.4 26.5" />
    </g>
    {/* Soft glossy upper-left highlight */}
    <path
      d="M21 26.8 C18.2 29.2 16.5 31.8 16.1 34.6"
      fill="none"
      stroke="#FFFFFF"
      strokeWidth="2.4"
      strokeLinecap="round"
      opacity="0.9"
    />
  </g>
);

const DumplingBlush: React.FC<{ strong?: boolean }> = ({ strong = false }) => (
  <>
    <ellipse cx="19.5" cy="40.5" rx={strong ? 4.4 : 3.2} ry={strong ? 2.5 : 1.9} fill="#F99AA8" opacity={strong ? 0.65 : 0.72} />
    <ellipse cx="44.5" cy="40.5" rx={strong ? 4.4 : 3.2} ry={strong ? 2.5 : 1.9} fill="#F99AA8" opacity={strong ? 0.65 : 0.72} />
  </>
);

const DumplingHappyMouth: React.FC<{ wide?: boolean }> = ({ wide = false }) => (
  <g>
    <path
      d={
        wide
          ? 'M24.8 39.2 Q32 37.8 39.2 39.2 C39.4 44.5 36.2 46.8 32 46.8 C27.8 46.8 24.6 44.5 24.8 39.2 Z'
          : 'M27.6 40.4 Q32 39.4 36.4 40.4 C36.4 44.2 34.4 46 32 46 C29.6 46 27.6 44.2 27.6 40.4 Z'
      }
      fill="#7A3E36"
      stroke="#5D3A24"
      strokeWidth="1.6"
      strokeLinejoin="round"
    />
    <path
      d={
        wide
          ? 'M27.4 44.6 C28.8 42.8 35.2 42.8 36.6 44.6 C35.3 46.1 33.7 46.7 32 46.7 C30.3 46.7 28.7 46.1 27.4 44.6 Z'
          : 'M29.2 44.2 C30.2 42.8 33.8 42.8 34.8 44.2 C34 45.3 33.1 45.9 32 45.9 C30.9 45.9 30 45.3 29.2 44.2 Z'
      }
      fill="#F28593"
    />
  </g>
);

function renderCharacter(id: AvatarCharacterId): React.ReactNode {
  switch (id) {
    /* -------------------- TIERBABYS -------------------- */
    case 'cat':
      return (
        <g>
          {/* Ears */}
          <path d="M16 30 L13 13 L28 21 Z" fill="#FDBA74" />
          <path d="M48 30 L51 13 L36 21 Z" fill="#FDBA74" />
          <path d="M17.5 27 L16 17 L25.5 22 Z" fill="#FDA4AF" />
          <path d="M46.5 27 L48 17 L38.5 22 Z" fill="#FDA4AF" />
          {/* Head */}
          <ellipse cx="32" cy="36" rx="19" ry="16" fill="#FDBA74" />
          {/* Forehead stripes */}
          <path d="M29 21 Q32 25 35 21" fill="none" stroke="#EA580C" strokeWidth="2.2" strokeLinecap="round" opacity="0.6" />
          <path d="M32 21 V26" stroke="#EA580C" strokeWidth="2" strokeLinecap="round" opacity="0.6" />
          {/* Muzzle patch */}
          <ellipse cx="32" cy="40.5" rx="8" ry="5.5" fill="#FFF7ED" />
          {/* Whiskers */}
          <g stroke="#9A3412" strokeWidth="1.2" strokeLinecap="round" opacity="0.45">
            <line x1="11" y1="37" x2="18" y2="38" />
            <line x1="12" y1="41" x2="18" y2="40.5" />
            <line x1="53" y1="37" x2="46" y2="38" />
            <line x1="52" y1="41" x2="46" y2="40.5" />
          </g>
          <Blush cx1={19.5} cx2={44.5} cy={39.5} />
          <CuteEyes x1={24} x2={40} y={33.5} />
          {/* Nose & smile */}
          <path d="M29.8 38.2 L34.2 38.2 L32 40.7 Z" fill="#F43F5E" />
          <path d="M28.5 41.8 Q32 44.5 35.5 41.8" fill="none" stroke="#1E293B" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    case 'puppy':
      return (
        <g>
          {/* Floppy ears */}
          <ellipse cx="14.5" cy="36" rx="6.5" ry="12" transform="rotate(14 14.5 36)" fill="#B45309" />
          <ellipse cx="49.5" cy="36" rx="6.5" ry="12" transform="rotate(-14 49.5 36)" fill="#B45309" />
          {/* Head */}
          <ellipse cx="32" cy="35" rx="18" ry="17" fill="#FCD34D" />
          {/* Cute eye spot */}
          <ellipse cx="40.5" cy="32.5" rx="6.5" ry="5.8" fill="#B45309" opacity="0.35" />
          {/* Muzzle */}
          <ellipse cx="32" cy="41.5" rx="9" ry="6.5" fill="#FEF3C7" />
          {/* Happy tongue */}
          <path d="M29.8 44 Q32 49.5 34.2 44 Z" fill="#FB7185" />
          <Blush cx1={19.5} cx2={44.5} cy={39.5} />
          <CuteEyes x1={24} x2={40} y={32.5} />
          {/* Big puppy nose */}
          <ellipse cx="32" cy="38.5" rx="3.4" ry="2.4" fill="#1E293B" />
          <circle cx="30.9" cy="37.7" r="0.8" fill="#FFFFFF" opacity="0.7" />
          <path d="M28 42.3 Q32 45 36 42.3" fill="none" stroke="#1E293B" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    case 'bunny':
      return (
        <g>
          {/* Tall ears */}
          <ellipse cx="22.5" cy="18" rx="5.5" ry="13" transform="rotate(-10 22.5 18)" fill="#F8FAFC" />
          <ellipse cx="41.5" cy="18" rx="5.5" ry="13" transform="rotate(10 41.5 18)" fill="#F8FAFC" />
          <ellipse cx="22.5" cy="19" rx="2.9" ry="8.5" transform="rotate(-10 22.5 19)" fill="#FBCFE8" />
          <ellipse cx="41.5" cy="19" rx="2.9" ry="8.5" transform="rotate(10 41.5 19)" fill="#FBCFE8" />
          {/* Head */}
          <ellipse cx="32" cy="39" rx="18" ry="15" fill="#FFFFFF" />
          <Blush cx1={20} cx2={44} cy={41.5} />
          <CuteEyes x1={24.5} x2={39.5} y={36.5} />
          {/* Nose & bunny mouth */}
          <path d="M29.8 40.5 L34.2 40.5 L32 42.8 Z" fill="#F472B6" />
          <path d="M28.8 43.8 Q32 46 35.2 43.8" fill="none" stroke="#334155" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    case 'fox':
      return (
        <g>
          {/* Ears */}
          <path d="M15 30 L13 12 L29 22 Z" fill="#EA580C" />
          <path d="M49 30 L51 12 L35 22 Z" fill="#EA580C" />
          <path d="M16 20 L13 12 L21 17 Z" fill="#1E293B" />
          <path d="M48 20 L51 12 L43 17 Z" fill="#1E293B" />
          <path d="M18 27 L17 19 L25.5 23 Z" fill="#FFEDD5" />
          <path d="M46 27 L47 19 L38.5 23 Z" fill="#FFEDD5" />
          {/* Head */}
          <ellipse cx="32" cy="35" rx="19" ry="16" fill="#F97316" />
          {/* Cream cheek ruff */}
          <path d="M13.5 36 Q18 51 32 51 Q46 51 50.5 36 Q42 35 37 42 Q32 37 27 42 Q22 35 13.5 36 Z" fill="#FFF7ED" />
          <Blush cx1={19.5} cx2={44.5} cy={39.5} />
          <CuteEyes x1={24} x2={40} y={33} />
          <ellipse cx="32" cy="40.5" rx="3" ry="2.2" fill="#1E293B" />
          <path d="M28.5 43.5 Q32 45.8 35.5 43.5" fill="none" stroke="#1E293B" strokeWidth="1.4" strokeLinecap="round" />
        </g>
      );

    case 'panda':
      return (
        <g>
          {/* Round dark ears */}
          <circle cx="17" cy="21" r="7.5" fill="#1E293B" />
          <circle cx="47" cy="21" r="7.5" fill="#1E293B" />
          {/* Head */}
          <ellipse cx="32" cy="36" rx="19" ry="16.5" fill="#FFFFFF" />
          {/* Eye patches */}
          <ellipse cx="23.5" cy="34.5" rx="6.2" ry="5.5" transform="rotate(-14 23.5 34.5)" fill="#1E293B" />
          <ellipse cx="40.5" cy="34.5" rx="6.2" ry="5.5" transform="rotate(14 40.5 34.5)" fill="#1E293B" />
          {/* Sparkly eyes inside patches */}
          <circle cx="24" cy="34.5" r="2.2" fill="#FFFFFF" />
          <circle cx="24.5" cy="34.8" r="1.2" fill="#0F172A" />
          <circle cx="40" cy="34.5" r="2.2" fill="#FFFFFF" />
          <circle cx="39.5" cy="34.8" r="1.2" fill="#0F172A" />
          <Blush cx1={18.5} cx2={45.5} cy={41.5} />
          {/* Nose & smile */}
          <ellipse cx="32" cy="40.2" rx="3" ry="2.1" fill="#1E293B" />
          <path d="M28.5 43.2 Q32 45.5 35.5 43.2" fill="none" stroke="#1E293B" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    case 'frog':
      return (
        <g>
          {/* Top eye bumps */}
          <circle cx="21" cy="22" r="7.5" fill="#4ADE80" />
          <circle cx="43" cy="22" r="7.5" fill="#4ADE80" />
          {/* Head */}
          <ellipse cx="32" cy="37" rx="20" ry="15" fill="#4ADE80" />
          {/* Lighter belly chin */}
          <ellipse cx="32" cy="43.5" rx="12" ry="6.5" fill="#BBF7D0" />
          {/* Eyes on bumps */}
          <circle cx="21" cy="22" r="4.8" fill="#FFFFFF" />
          <circle cx="43" cy="22" r="4.8" fill="#FFFFFF" />
          <CuteEyes x1={21.5} x2={42.5} y={22} r={2.6} />
          <Blush cx1={18.5} cx2={45.5} cy={38.5} />
          {/* Cute wide smile */}
          <path d="M23.5 39 Q32 44.5 40.5 39" fill="none" stroke="#14532D" strokeWidth="1.8" strokeLinecap="round" />
          {/* Tiny nostrils */}
          <circle cx="29.5" cy="33.5" r="1" fill="#15803D" />
          <circle cx="34.5" cy="33.5" r="1" fill="#15803D" />
        </g>
      );

    case 'duck':
      return (
        <g>
          {/* Little head tuft */}
          <path d="M29 19 Q30 11 34 16 Q37 12 37 19" fill="#FBBF24" />
          {/* Chubby chick head */}
          <ellipse cx="32" cy="36" rx="18.5" ry="17" fill="#FDE047" />
          {/* Soft highlight */}
          <ellipse cx="26" cy="26" rx="6" ry="3.2" transform="rotate(-18 26 26)" fill="#FEF9C3" opacity="0.7" />
          <Blush cx1={19.5} cx2={44.5} cy={39.5} />
          <CuteEyes x1={23.5} x2={40.5} y={33} />
          {/* Cute beak */}
          <ellipse cx="32" cy="40.5" rx="6.2" ry="4" fill="#FB923C" />
          <path d="M26.5 40.6 Q32 42.6 37.5 40.6" fill="none" stroke="#C2410C" strokeWidth="1.2" strokeLinecap="round" />
        </g>
      );

    case 'koala':
      return (
        <g>
          {/* Big fuzzy ears */}
          <circle cx="14.5" cy="27" r="9.5" fill="#94A3B8" />
          <circle cx="49.5" cy="27" r="9.5" fill="#94A3B8" />
          <circle cx="14.5" cy="27" r="5.5" fill="#E2E8F0" />
          <circle cx="49.5" cy="27" r="5.5" fill="#E2E8F0" />
          {/* Head */}
          <ellipse cx="32" cy="36.5" rx="17.5" ry="15.5" fill="#CBD5E1" />
          <Blush cx1={19.5} cx2={44.5} cy={40} />
          <CuteEyes x1={23.5} x2={40.5} y={33.5} />
          {/* Signature koala nose */}
          <ellipse cx="32" cy="39" rx="4.4" ry="6" fill="#334155" />
          <ellipse cx="30.6" cy="36.5" rx="1.2" ry="1.8" fill="#FFFFFF" opacity="0.35" />
        </g>
      );

    case 'bear':
      return (
        <g>
          {/* Round ears */}
          <circle cx="17.5" cy="21" r="7" fill="#92400E" />
          <circle cx="46.5" cy="21" r="7" fill="#92400E" />
          <circle cx="17.5" cy="21" r="3.8" fill="#D97706" />
          <circle cx="46.5" cy="21" r="3.8" fill="#D97706" />
          {/* Head */}
          <ellipse cx="32" cy="36" rx="18.5" ry="16.5" fill="#B45309" />
          {/* Muzzle */}
          <ellipse cx="32" cy="41" rx="8.5" ry="6.2" fill="#FDE68A" />
          <Blush cx1={19} cx2={45} cy={38.5} />
          <CuteEyes x1={23.5} x2={40.5} y={32.5} />
          {/* Nose & gentle smile */}
          <ellipse cx="32" cy="38.2" rx="3.4" ry="2.3" fill="#451A03" />
          <path d="M29 41.5 Q32 44.2 35 41.5" fill="none" stroke="#451A03" strokeWidth="1.6" strokeLinecap="round" />
        </g>
      );

    case 'penguin':
      return (
        <g>
          {/* Feet */}
          <ellipse cx="24" cy="50.5" rx="5" ry="2.6" fill="#F97316" />
          <ellipse cx="40" cy="50.5" rx="5" ry="2.6" fill="#F97316" />
          {/* Dark flippers */}
          <ellipse cx="14.5" cy="37" rx="4.5" ry="9" transform="rotate(14 14.5 37)" fill="#1E293B" />
          <ellipse cx="49.5" cy="37" rx="4.5" ry="9" transform="rotate(-14 49.5 37)" fill="#1E293B" />
          {/* Plump body */}
          <ellipse cx="32" cy="35" rx="17" ry="17" fill="#334155" />
          {/* Heart-shaped white belly/face */}
          <path
            d="M32 49.5 C21 49.5 18 41.5 18 35 C18 28.5 22 25 26.5 25 C29.5 25 31 27 32 28.5 C33 27 34.5 25 37.5 25 C42 25 46 28.5 46 35 C46 41.5 43 49.5 32 49.5 Z"
            fill="#F8FAFC"
          />
          <Blush cx1={21.5} cx2={42.5} cy={38} />
          <CuteEyes x1={25.5} x2={38.5} y={32.5} />
          {/* Cute orange beak */}
          <path d="M28.5 36.2 Q32 34.8 35.5 36.2 L32 40.6 Z" fill="#F97316" />
        </g>
      );

    case 'owl':
      return (
        <g>
          {/* Ear tufts */}
          <path d="M18 24 L15 13 L25 20 Z" fill="#9A3412" />
          <path d="M46 24 L49 13 L39 20 Z" fill="#9A3412" />
          {/* Round feathery head */}
          <ellipse cx="32" cy="35.5" rx="18" ry="16.5" fill="#C2410C" />
          {/* Belly patch */}
          <ellipse cx="32" cy="46.5" rx="10" ry="5.5" fill="#FED7AA" opacity="0.85" />
          {/* Big cream eye masks */}
          <circle cx="24" cy="32.5" r="7.2" fill="#FFF7ED" />
          <circle cx="40" cy="32.5" r="7.2" fill="#FFF7ED" />
          <CuteEyes x1={24} x2={40} y={32.5} r={3.2} />
          <Blush cx1={19} cx2={45} cy={40} r={2.6} />
          {/* Golden beak */}
          <path d="M29.4 37.2 L34.6 37.2 L32 42.2 Z" fill="#F59E0B" />
        </g>
      );

    case 'piglet':
      return (
        <g>
          {/* Floppy pink ears */}
          <path d="M17 29 L13 16 L26 21 Z" fill="#F472B6" />
          <path d="M47 29 L51 16 L38 21 Z" fill="#F472B6" />
          <path d="M17.5 26.5 L15.8 19.5 L23.5 22 Z" fill="#FBCFE8" />
          <path d="M46.5 26.5 L48.2 19.5 L40.5 22 Z" fill="#FBCFE8" />
          {/* Plump pink head */}
          <ellipse cx="32" cy="36" rx="18.5" ry="16" fill="#F9A8D4" />
          <Blush cx1={18.5} cx2={45.5} cy={38.5} />
          <CuteEyes x1={23.5} x2={40.5} y={31.5} />
          {/* Cute snout */}
          <ellipse cx="32" cy="40.2" rx="7.2" ry="5" fill="#F472B6" />
          <ellipse cx="29.4" cy="40.2" rx="1.4" ry="2" fill="#9D174D" />
          <ellipse cx="34.6" cy="40.2" rx="1.4" ry="2" fill="#9D174D" />
        </g>
      );

    /* -------------------- SÜSSE MONSTER -------------------- */
    case 'blob':
      return (
        <g>
          {/* Top tuft */}
          <path d="M28 19 Q32 10 36 19" fill="#A78BFA" />
          {/* Squishy blob body */}
          <path
            d="M14 40 C13 24 21 17 32 17 C43 17 51 24 50 40 C50 49 44 53 38 51 C35 50 29 50 26 51 C20 53 14 49 14 40 Z"
            fill="#A78BFA"
          />
          <ellipse cx="24" cy="25" rx="5.5" ry="2.8" transform="rotate(-24 24 25)" fill="#DDD6FE" opacity="0.65" />
          <Blush cx1={20} cx2={44} cy={38.5} />
          <CuteEyes x1={24.5} x2={39.5} y={33} />
          <path d="M27.5 40 Q32 45 36.5 40" fill="none" stroke="#1E293B" strokeWidth="1.7" strokeLinecap="round" />
          {/* Tiny tooth */}
          <path d="M30.5 42 L32 44.2 L33.5 42 Z" fill="#FFFFFF" />
        </g>
      );

    case 'cyclops':
      return (
        <g>
          {/* Tiny horns */}
          <path d="M21 20 L17 11 L26 17 Z" fill="#FDE68A" />
          <path d="M43 20 L47 11 L38 17 Z" fill="#FDE68A" />
          {/* Body */}
          <ellipse cx="32" cy="36" rx="18" ry="17" fill="#38BDF8" />
          <ellipse cx="25" cy="25" rx="5" ry="2.5" transform="rotate(-20 25 25)" fill="#BAE6FD" opacity="0.65" />
          {/* Big single eye */}
          <circle cx="32" cy="32" r="9.5" fill="#FFFFFF" />
          <circle cx="32" cy="32.5" r="5.2" fill="#0F172A" />
          <circle cx="30" cy="30.2" r="1.9" fill="#FFFFFF" />
          <circle cx="34.2" cy="34.5" r="0.9" fill="#FFFFFF" opacity="0.8" />
          <Blush cx1={19.5} cx2={44.5} cy={41} />
          <path d="M26 43.5 Q32 47.5 38 43.5" fill="none" stroke="#0F172A" strokeWidth="1.7" strokeLinecap="round" />
        </g>
      );

    case 'horn':
      return (
        <g>
          {/* Curved pastel horns */}
          <path d="M18 23 Q13 13 21 11 Q21 17 25 20 Z" fill="#FEF3C7" />
          <path d="M46 23 Q51 13 43 11 Q43 17 39 20 Z" fill="#FEF3C7" />
          {/* Chubby coral body */}
          <rect x="14" y="19" width="36" height="33" rx="16" fill="#FB7185" />
          <ellipse cx="24" cy="25" rx="5" ry="2.5" transform="rotate(-15 24 25)" fill="#FECDD3" opacity="0.7" />
          <Blush cx1={20} cx2={44} cy={38.5} />
          <CuteEyes x1={24} x2={40} y={33} />
          {/* Cute grin with two tiny fangs */}
          <path d="M25.5 41 Q32 46 38.5 41" fill="none" stroke="#1E293B" strokeWidth="1.7" strokeLinecap="round" />
          <path d="M27.5 42.3 L28.7 44.5 L29.9 42.8 Z" fill="#FFFFFF" />
          <path d="M34.1 42.8 L35.3 44.5 L36.5 42.3 Z" fill="#FFFFFF" />
        </g>
      );

    case 'alien':
      return (
        <g>
          {/* Antennae */}
          <line x1="23" y1="20" x2="18" y2="11" stroke="#14B8A6" strokeWidth="2.8" strokeLinecap="round" />
          <circle cx="17.5" cy="10.5" r="3.4" fill="#5EEAD4" />
          <line x1="41" y1="20" x2="46" y2="11" stroke="#14B8A6" strokeWidth="2.8" strokeLinecap="round" />
          <circle cx="46.5" cy="10.5" r="3.4" fill="#5EEAD4" />
          {/* Head */}
          <ellipse cx="32" cy="36" rx="18" ry="16" fill="#2DD4BF" />
          {/* Three cute alien eyes */}
          <circle cx="32" cy="27.5" r="2.1" fill="#0F172A" />
          <circle cx="31.4" cy="26.9" r="0.7" fill="#FFFFFF" />
          <CuteEyes x1={23.5} x2={40.5} y={34.5} r={2.8} />
          <Blush cx1={19.5} cx2={44.5} cy={39.5} />
          <path d="M28 42 Q32 44.5 36 42" fill="none" stroke="#0F172A" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    case 'cloud':
      return (
        <g>
          {/* Fluffy ghost-cloud shape */}
          <path
            d="M16 44 C11 43 11 33 17 31 C16 21 25 15 32 17 C39 15 48 21 47 31 C53 33 53 43 48 44 C48 51 42 52 39 48 C36 52 28 52 25 48 C22 52 16 51 16 44 Z"
            fill="#FFFFFF"
          />
          <path
            d="M19 31 C18.5 24 25 19.5 32 20.5"
            fill="none"
            stroke="#E0E7FF"
            strokeWidth="2.2"
            strokeLinecap="round"
          />
          <Blush cx1={20.5} cx2={43.5} cy={39} />
          <CuteEyes x1={24.5} x2={39.5} y={34} />
          <path d="M29 40.5 Q32 43 35 40.5" fill="none" stroke="#334155" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    case 'dino':
      return (
        <g>
          {/* Orange back spikes */}
          <path d="M22 20 L25 12 L29 19 Z" fill="#FB923C" />
          <path d="M29 18 L33 10 L37 18 Z" fill="#FB923C" />
          <path d="M36 19 L40 13 L43 21 Z" fill="#FB923C" />
          {/* Round dino head */}
          <ellipse cx="32" cy="36.5" rx="18.5" ry="16" fill="#34D399" />
          <ellipse cx="32" cy="43.5" rx="11" ry="6" fill="#A7F3D0" />
          <Blush cx1={19.5} cx2={44.5} cy={39.5} />
          <CuteEyes x1={23.5} x2={40.5} y={33} />
          {/* Tiny nostrils & happy mouth */}
          <circle cx="29.5" cy="36" r="1" fill="#065F46" />
          <circle cx="34.5" cy="36" r="1" fill="#065F46" />
          <path d="M26 42 Q32 46 38 42" fill="none" stroke="#064E3B" strokeWidth="1.7" strokeLinecap="round" />
        </g>
      );

    case 'slime':
      return (
        <g>
          {/* Droplet slime monster */}
          <path
            d="M32 13 C38 22 50 28 50 40 C50 49 42 53 32 53 C22 53 14 49 14 40 C14 28 26 22 32 13 Z"
            fill="#E879F9"
          />
          <ellipse cx="23" cy="32" rx="4.5" ry="2.2" transform="rotate(-38 23 32)" fill="#FAE8FF" opacity="0.7" />
          {/* Forehead star mark */}
          <path
            d="M32 23.5 L33.1 26 L35.8 26.2 L33.7 27.9 L34.3 30.5 L32 29.1 L29.7 30.5 L30.3 27.9 L28.2 26.2 L30.9 26 Z"
            fill="#FEF08A"
          />
          <Blush cx1={20} cx2={44} cy={41.5} />
          <CuteEyes x1={24.5} x2={39.5} y={36.5} />
          <path d="M28.5 43 Q32 46 35.5 43" fill="none" stroke="#4A044E" strokeWidth="1.6" strokeLinecap="round" />
        </g>
      );

    case 'cactus':
      return (
        <g>
          {/* Cute pink flower on top */}
          <circle cx="28.5" cy="15.5" r="3.4" fill="#F472B6" />
          <circle cx="35.5" cy="15.5" r="3.4" fill="#F472B6" />
          <circle cx="32" cy="12.5" r="3.4" fill="#F472B6" />
          <circle cx="32" cy="15.5" r="2.2" fill="#FDE047" />
          {/* Little cactus arms */}
          <rect x="9" y="30" width="9" height="12" rx="4.5" fill="#4ADE80" />
          <rect x="46" y="30" width="9" height="12" rx="4.5" fill="#4ADE80" />
          {/* Round cactus head */}
          <rect x="16" y="18" width="32" height="33" rx="15" fill="#22C55E" />
          {/* Soft vertical ribs */}
          <line x1="26" y1="21" x2="26" y2="48" stroke="#16A34A" strokeWidth="1.4" opacity="0.4" />
          <line x1="38" y1="21" x2="38" y2="48" stroke="#16A34A" strokeWidth="1.4" opacity="0.4" />
          <Blush cx1={21.5} cx2={42.5} cy={38} />
          <CuteEyes x1={25} x2={39} y={32.5} />
          <path d="M29 39.5 Q32 42.2 35 39.5" fill="none" stroke="#14532D" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    case 'ghost':
      return (
        <g>
          {/* Floating cute ghost sheet */}
          <path
            d="M16 49 L16 32 C16 21.5 23 15 32 15 C41 15 48 21.5 48 32 L48 49 Q44 45 40 49 Q36 45 32 49 Q28 45 24 49 Q20 45 16 49 Z"
            fill="#F8FAFC"
            stroke="#CBD5E1"
            strokeWidth="1.6"
            strokeLinejoin="round"
          />
          <ellipse cx="25" cy="23" rx="4.5" ry="2.2" transform="rotate(-22 25 23)" fill="#FFFFFF" />
          <Blush cx1={21.5} cx2={42.5} cy={36.5} r={2.8} />
          <CuteEyes x1={25.5} x2={38.5} y={31.5} r={2.9} />
          {/* Little cheerful oo mouth */}
          <ellipse cx="32" cy="39" rx="2.6" ry="3.2" fill="#334155" />
        </g>
      );

    case 'bat':
      return (
        <g>
          {/* Cute bat wings */}
          <path d="M18 33 L7 25 Q9 34 11 38 Q14 37 16 41 Z" fill="#4C1D95" />
          <path d="M46 33 L57 25 Q55 34 53 38 Q50 37 48 41 Z" fill="#4C1D95" />
          {/* Pointy ears */}
          <path d="M21 26 L18 14 L29 21 Z" fill="#6D28D9" />
          <path d="M43 26 L46 14 L35 21 Z" fill="#6D28D9" />
          <path d="M22 24 L20.5 17.5 L27 21.5 Z" fill="#F472B6" />
          <path d="M42 24 L43.5 17.5 L37 21.5 Z" fill="#F472B6" />
          {/* Round fluffy bat body */}
          <ellipse cx="32" cy="35.5" rx="15.5" ry="14.5" fill="#7C3AED" />
          <Blush cx1={21.5} cx2={42.5} cy={38} r={2.7} />
          <CuteEyes x1={25.5} x2={38.5} y={33} />
          {/* Tiny fang smile */}
          <path d="M27.5 39.5 Q32 43 36.5 39.5" fill="none" stroke="#1E1B4B" strokeWidth="1.6" strokeLinecap="round" />
          <path d="M29.2 40.5 L30.2 42.6 L31.2 40.8 Z" fill="#FFFFFF" />
          <path d="M32.8 40.8 L33.8 42.6 L34.8 40.5 Z" fill="#FFFFFF" />
        </g>
      );

    case 'octopus':
      return (
        <g>
          {/* Wiggling tentacles */}
          <circle cx="17" cy="46.5" r="4.8" fill="#FB7185" />
          <circle cx="24.5" cy="48.5" r="4.6" fill="#F43F5E" />
          <circle cx="32" cy="49.2" r="4.6" fill="#FB7185" />
          <circle cx="39.5" cy="48.5" r="4.6" fill="#F43F5E" />
          <circle cx="47" cy="46.5" r="4.8" fill="#FB7185" />
          {/* Big bulbous head */}
          <ellipse cx="32" cy="32" rx="17.5" ry="16" fill="#FB7185" />
          <ellipse cx="24.5" cy="22.5" rx="5.2" ry="2.4" transform="rotate(-22 24.5 22.5)" fill="#FFE4E6" opacity="0.6" />
          <Blush cx1={20.5} cx2={43.5} cy={36} r={2.9} />
          <CuteEyes x1={24.5} x2={39.5} y={31.5} />
          {/* O-shaped cute spout */}
          <circle cx="32" cy="37.5" r="2.7" fill="#9F1239" />
        </g>
      );

    case 'mushroom':
      return (
        <g>
          {/* Cream stem face */}
          <path d="M22 33 H42 V44.5 C42 48.5 38 50.5 32 50.5 C26 50.5 22 48.5 22 44.5 Z" fill="#FEF3C7" />
          {/* Spotted red cap */}
          <path
            d="M11.5 33.5 C12.5 19.5 21 13.5 32 13.5 C43 13.5 51.5 19.5 52.5 33.5 Q42 36.5 32 36.5 Q22 36.5 11.5 33.5 Z"
            fill="#EF4444"
          />
          <circle cx="23" cy="23.5" r="3.4" fill="#FFFBEB" />
          <circle cx="36" cy="20" r="4.2" fill="#FFFBEB" />
          <circle cx="44" cy="28" r="2.8" fill="#FFFBEB" />
          <circle cx="17.5" cy="29.5" r="2.2" fill="#FFFBEB" />
          <Blush cx1={24.5} cx2={39.5} cy={43.5} r={2.2} />
          <CuteEyes x1={27.5} x2={36.5} y={40.5} r={2.3} />
          <path d="M29.8 44.8 Q32 46.8 34.2 44.8" fill="none" stroke="#78350F" strokeWidth="1.5" strokeLinecap="round" />
        </g>
      );

    /* -------------------- KAWAII-SMILEYS -------------------- */
    case 'happy':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FDE047" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FEF9C3" opacity="0.75" />
          <Blush cx1={19.5} cx2={44.5} cy={38} r={3.5} />
          {/* Joyful ^ ^ eyes */}
          <path d="M20.5 32 Q24 27 27.5 32" fill="none" stroke="#1E293B" strokeWidth="2.4" strokeLinecap="round" />
          <path d="M36.5 32 Q40 27 43.5 32" fill="none" stroke="#1E293B" strokeWidth="2.4" strokeLinecap="round" />
          {/* Wide happy smile */}
          <path d="M23 38.5 Q32 49.5 41 38.5 Z" fill="#FFFFFF" stroke="#1E293B" strokeWidth="2" strokeLinejoin="round" />
          <path d="M26 42.5 Q32 47.5 38 42.5 Z" fill="#FB7185" />
        </g>
      );

    case 'wink':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FCD34D" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FEF3C7" opacity="0.75" />
          <Blush cx1={19.5} cx2={44.5} cy={38.5} r={3.4} />
          {/* Left open eye */}
          <circle cx="24" cy="32" r="3" fill="#1E293B" />
          <circle cx="23.1" cy="31" r="1.1" fill="#FFFFFF" />
          {/* Right wink eye */}
          <path d="M36.5 32 Q40 28 43.5 32" fill="none" stroke="#1E293B" strokeWidth="2.4" strokeLinecap="round" />
          {/* Playful smile + tongue */}
          <path d="M24 39.5 Q32 45 40 39.5" fill="none" stroke="#1E293B" strokeWidth="2.1" strokeLinecap="round" />
          <path d="M30.5 42.2 Q32 48.5 35.8 44 Q35.2 41.2 32.5 41.6 Z" fill="#FB7185" stroke="#E11D48" strokeWidth="0.9" />
          {/* Tiny floating sparkle */}
          <path d="M49 20 L50.2 22.8 L53 24 L50.2 25.2 L49 28 L47.8 25.2 L45 24 L47.8 22.8 Z" fill="#F59E0B" />
        </g>
      );

    case 'love':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FDBA74" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FFEDD5" opacity="0.7" />
          <Blush cx1={19.5} cx2={44.5} cy={39.5} r={3.6} />
          {/* Left heart eye */}
          <path
            d="M24 36.2 C19.5 32.5 18 29.5 20.5 27.6 C22 26.5 23.4 27.4 24 28.5 C24.6 27.4 26 26.5 27.5 27.6 C30 29.5 28.5 32.5 24 36.2 Z"
            fill="#F43F5E"
          />
          <circle cx="21.4" cy="29.3" r="1" fill="#FFE4E6" opacity="0.85" />
          {/* Right heart eye */}
          <path
            d="M40 36.2 C35.5 32.5 34 29.5 36.5 27.6 C38 26.5 39.4 27.4 40 28.5 C40.6 27.4 42 26.5 43.5 27.6 C46 29.5 44.5 32.5 40 36.2 Z"
            fill="#F43F5E"
          />
          <circle cx="37.4" cy="29.3" r="1" fill="#FFE4E6" opacity="0.85" />
          {/* Sweet smile */}
          <path d="M26 41.5 Q32 46.5 38 41.5" fill="none" stroke="#1E293B" strokeWidth="2" strokeLinecap="round" />
        </g>
      );

    case 'star_eyes':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FDE047" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FEF9C3" opacity="0.75" />
          <Blush cx1={19} cx2={45} cy={39.5} r={3.2} />
          {/* Left star eye */}
          <path
            d="M23.5 25.5 L25.1 29.4 L29.2 29.7 L26 32.3 L27 36.3 L23.5 34.1 L20 36.3 L21 32.3 L17.8 29.7 L21.9 29.4 Z"
            fill="#F59E0B"
            stroke="#B45309"
            strokeWidth="0.9"
            strokeLinejoin="round"
          />
          {/* Right star eye */}
          <path
            d="M40.5 25.5 L42.1 29.4 L46.2 29.7 L43 32.3 L44 36.3 L40.5 34.1 L37 36.3 L38 32.3 L34.8 29.7 L38.9 29.4 Z"
            fill="#F59E0B"
            stroke="#B45309"
            strokeWidth="0.9"
            strokeLinejoin="round"
          />
          {/* Excited open grin */}
          <path d="M24 40 Q32 49 40 40 Z" fill="#FFFFFF" stroke="#1E293B" strokeWidth="2" strokeLinejoin="round" />
        </g>
      );

    case 'sleepy':
      return (
        <g>
          <circle cx="32" cy="35" r="18" fill="#FDE68A" />
          <ellipse cx="25" cy="25" rx="5.5" ry="2.6" transform="rotate(-20 25 25)" fill="#FFFBEB" opacity="0.7" />
          <Blush cx1={19.5} cx2={44.5} cy={39} r={3.1} />
          {/* Closed curved sleepy eyes */}
          <path d="M20 32.5 Q24 36.5 28 32.5" fill="none" stroke="#334155" strokeWidth="2.2" strokeLinecap="round" />
          <path d="M36 32.5 Q40 36.5 44 32.5" fill="none" stroke="#334155" strokeWidth="2.2" strokeLinecap="round" />
          {/* Tiny peaceful mouth */}
          <ellipse cx="32" cy="41.5" rx="2.8" ry="2.2" fill="#FB7185" opacity="0.8" />
          {/* Dreamy snot/sleep bubble */}
          <circle cx="36.5" cy="40.5" r="4" fill="#BAE6FD" fillOpacity="0.8" stroke="#38BDF8" strokeWidth="1" />
          <circle cx="35.3" cy="39.3" r="1.1" fill="#FFFFFF" />
          {/* Cute floating zZ */}
          <path d="M44 15 H49 L44 20 H49" fill="none" stroke="#6366F1" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" />
          <path d="M50 11 H53.5 L50 14.5 H53.5" fill="none" stroke="#818CF8" strokeWidth="1.4" strokeLinecap="round" strokeLinejoin="round" />
        </g>
      );

    case 'blush':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FDE68A" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FFFBEB" opacity="0.75" />
          {/* Extra rosy cheeks */}
          <Blush cx1={19.5} cx2={44.5} cy={38.5} r={4.2} />
          {/* Big glistening kawaii eyes */}
          <circle cx="23.5" cy="32.5" r="4" fill="#1E293B" />
          <circle cx="22.1" cy="30.9" r="1.5" fill="#FFFFFF" />
          <circle cx="24.9" cy="34.1" r="0.75" fill="#FFFFFF" opacity="0.9" />
          <circle cx="40.5" cy="32.5" r="4" fill="#1E293B" />
          <circle cx="39.1" cy="30.9" r="1.5" fill="#FFFFFF" />
          <circle cx="41.9" cy="34.1" r="0.75" fill="#FFFFFF" opacity="0.9" />
          {/* Shy little cat/wavy mouth */}
          <path d="M27.5 41.5 Q29.8 44 32 41.5 Q34.2 44 36.5 41.5" fill="none" stroke="#1E293B" strokeWidth="1.9" strokeLinecap="round" />
        </g>
      );

    case 'cool':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FCD34D" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FEF3C7" opacity="0.7" />
          <Blush cx1={19} cx2={45} cy={39.5} r={2.9} />
          {/* Flat-vector sunglasses */}
          <path d="M15 28 H49 V31 C49 36.2 45 38 41 38 C37 38 34.5 35.5 33.5 32.2 H30.5 C29.5 35.5 27 38 23 38 C19 38 15 36.2 15 31 Z" fill="#0F172A" />
          <line x1="20" y1="30" x2="23.5" y2="34.5" stroke="#FFFFFF" strokeWidth="1.6" strokeLinecap="round" opacity="0.45" />
          <line x1="36.5" y1="30" x2="40" y2="34.5" stroke="#FFFFFF" strokeWidth="1.6" strokeLinecap="round" opacity="0.45" />
          {/* Confident smirk */}
          <path d="M26 42.5 Q33 45.8 39 41.2" fill="none" stroke="#1E293B" strokeWidth="2.1" strokeLinecap="round" />
        </g>
      );

    case 'party_face':
      return (
        <g>
          {/* Floating confetti dots */}
          <circle cx="13" cy="20" r="2.2" fill="#F43F5E" />
          <circle cx="51" cy="19" r="2" fill="#38BDF8" />
          <rect x="48" y="29" width="4" height="2.4" rx="1" transform="rotate(28 50 30)" fill="#A78BFA" />
          <rect x="11" y="31" width="4" height="2.4" rx="1" transform="rotate(-24 13 32)" fill="#34D399" />
          <circle cx="32" cy="35" r="18" fill="#FDE047" />
          <ellipse cx="25" cy="24.5" rx="5.5" ry="2.6" transform="rotate(-20 25 24.5)" fill="#FEF9C3" opacity="0.75" />
          <Blush cx1={19.5} cx2={44.5} cy={38.5} r={3.3} />
          {/* Happy squinting eyes */}
          <path d="M20.5 32.5 Q24 27.5 27.5 32.5" fill="none" stroke="#1E293B" strokeWidth="2.3" strokeLinecap="round" />
          <path d="M36.5 32.5 Q40 27.5 43.5 32.5" fill="none" stroke="#1E293B" strokeWidth="2.3" strokeLinecap="round" />
          {/* Little cheerful party mouth */}
          <circle cx="32" cy="41.8" r="3.6" fill="#FB7185" stroke="#1E293B" strokeWidth="1.8" />
        </g>
      );

    case 'laugh':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FDE047" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FEF9C3" opacity="0.75" />
          <Blush cx1={19} cx2={45} cy={38} r={3.2} />
          {/* Happy squinting arcs */}
          <path d="M20 31.5 Q23.8 27 27.6 31.5" fill="none" stroke="#1E293B" strokeWidth="2.3" strokeLinecap="round" />
          <path d="M36.4 31.5 Q40.2 27 44 31.5" fill="none" stroke="#1E293B" strokeWidth="2.3" strokeLinecap="round" />
          {/* Joy tears */}
          <path d="M18.2 32.5 C14.5 34.8 13.8 37.5 15.2 38.8 C16.6 40 18.8 38.8 18.2 32.5 Z" fill="#38BDF8" stroke="#0284C7" strokeWidth="1" strokeLinejoin="round" />
          <path d="M45.8 32.5 C49.5 34.8 50.2 37.5 48.8 38.8 C47.4 40 45.2 38.8 45.8 32.5 Z" fill="#38BDF8" stroke="#0284C7" strokeWidth="1" strokeLinejoin="round" />
          {/* Wide open laugh mouth */}
          <path d="M23.5 37.2 Q32 35.8 40.5 37.2 C40.5 43.2 36.8 46.2 32 46.2 C27.2 46.2 23.5 43.2 23.5 37.2 Z" fill="#7F1D1D" stroke="#1E293B" strokeWidth="1.6" strokeLinejoin="round" />
          <path d="M26.8 43.6 C28.6 41.4 35.4 41.4 37.2 43.6 C35.8 45.4 34 46.1 32 46.1 C30 46.1 28.2 45.4 26.8 43.6 Z" fill="#FB7185" />
        </g>
      );

    case 'surprised':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FDE047" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FEF9C3" opacity="0.75" />
          {/* Raised brows */}
          <path d="M20.5 26 Q23.8 23.2 27.2 25.5" fill="none" stroke="#1E293B" strokeWidth="1.9" strokeLinecap="round" />
          <path d="M36.8 25.5 Q40.2 23.2 43.5 26" fill="none" stroke="#1E293B" strokeWidth="1.9" strokeLinecap="round" />
          <Blush cx1={19} cx2={45} cy={38} r={3.1} />
          <CuteEyes x1={23.8} x2={40.2} y={32} r={3} />
          {/* Big surprised O mouth */}
          <ellipse cx="32" cy="41.2" rx="4.2" ry="5.2" fill="#7F1D1D" stroke="#1E293B" strokeWidth="1.7" />
          <ellipse cx="32" cy="43.8" rx="2.4" ry="1.6" fill="#FB7185" />
        </g>
      );

    case 'silly':
      return (
        <g>
          <circle cx="32" cy="34" r="18.5" fill="#FDE047" />
          <ellipse cx="25" cy="23.5" rx="6" ry="2.8" transform="rotate(-20 25 23.5)" fill="#FEF9C3" opacity="0.75" />
          <Blush cx1={19} cx2={45} cy={37.5} r={3.2} />
          {/* Playful wink + bright eye */}
          <path d="M20.5 29.8 L27 32 L20.5 34.2" fill="none" stroke="#1E293B" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" />
          <CuteEyes x1={40.2} x2={40.2} y={32} r={3} />
          {/* Grin + cheeky sticking-out tongue */}
          <path d="M23.5 38.2 Q32 42.2 40.5 38.2" fill="none" stroke="#1E293B" strokeWidth="2.1" strokeLinecap="round" />
          <path d="M29 39.8 V43.2 C29 46.2 31.2 47.4 33.2 47.4 C35.2 47.4 37.2 46.2 37.2 43.2 V39.5 Z" fill="#FB7185" stroke="#1E293B" strokeWidth="1.5" strokeLinejoin="round" />
          <line x1="33.1" y1="40.5" x2="33.1" y2="44.8" stroke="#E11D48" strokeWidth="1.2" strokeLinecap="round" />
        </g>
      );

    case 'angel':
      return (
        <g>
          {/* Floating golden halo */}
          <ellipse cx="32" cy="11.5" rx="12" ry="3.4" fill="none" stroke="#38BDF8" strokeWidth="2.6" />
          <ellipse cx="32" cy="11.5" rx="12" ry="3.4" fill="none" stroke="#BAE6FD" strokeWidth="1" />
          <circle cx="32" cy="35" r="18" fill="#FDE047" />
          <ellipse cx="25" cy="24.5" rx="5.5" ry="2.6" transform="rotate(-20 25 24.5)" fill="#FEF9C3" opacity="0.75" />
          <Blush cx1={19.5} cx2={44.5} cy={38.5} r={3.4} />
          {/* Sweet happy arcs */}
          <path d="M20.5 32.5 Q24 27.8 27.5 32.5" fill="none" stroke="#1E293B" strokeWidth="2.2" strokeLinecap="round" />
          <path d="M36.5 32.5 Q40 27.8 43.5 32.5" fill="none" stroke="#1E293B" strokeWidth="2.2" strokeLinecap="round" />
          {/* Gentle innocent smile */}
          <path d="M26.5 40 Q32 44.5 37.5 40" fill="none" stroke="#1E293B" strokeWidth="2.1" strokeLinecap="round" />
        </g>
      );

    /* -------------------- DUMPLINGS -------------------- */
    case 'dump_happy':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          <path d="M20.5 36.2 Q23.8 31.4 27.2 36.2" fill="none" stroke="#5D3A24" strokeWidth="2.3" strokeLinecap="round" />
          <path d="M36.8 36.2 Q40.2 31.4 43.5 36.2" fill="none" stroke="#5D3A24" strokeWidth="2.3" strokeLinecap="round" />
          <DumplingHappyMouth />
        </g>
      );

    case 'dump_wink':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Left wink */}
          <path d="M20.8 33.4 L26.5 35.6 L20.8 37.8" fill="none" stroke="#5D3A24" strokeWidth="2.2" strokeLinecap="round" strokeLinejoin="round" />
          {/* Right shiny eye */}
          <circle cx="40" cy="35.6" r="2.9" fill="#5D3A24" />
          <circle cx="39.1" cy="34.6" r="1.05" fill="#FFFFFF" />
          {/* Cute smile */}
          <path d="M27.6 41.2 Q32 45 36.4 41.2" fill="none" stroke="#5D3A24" strokeWidth="2.1" strokeLinecap="round" />
        </g>
      );

    case 'dump_love':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Left tilted heart eye */}
          <path
            d="M23.5 39.2 C19.5 36.8 18.2 33.8 19.6 32.1 C20.7 30.8 22.5 31.2 23.5 32.6 C24.5 31.2 26.3 30.8 27.4 32.1 C28.8 33.8 27.5 36.8 23.5 39.2 Z"
            fill="#F26378"
            stroke="#5D3A24"
            strokeWidth="1.4"
            strokeLinejoin="round"
            transform="rotate(-8 23.5 35)"
          />
          <ellipse cx="21.4" cy="33.4" rx="1.1" ry="0.7" fill="#FFFFFF" opacity="0.7" transform="rotate(-25 21.4 33.4)" />
          {/* Right tilted heart eye */}
          <path
            d="M40.5 39.2 C36.5 36.8 35.2 33.8 36.6 32.1 C37.7 30.8 39.5 31.2 40.5 32.6 C41.5 31.2 43.3 30.8 44.4 32.1 C45.8 33.8 44.5 36.8 40.5 39.2 Z"
            fill="#F26378"
            stroke="#5D3A24"
            strokeWidth="1.4"
            strokeLinejoin="round"
            transform="rotate(8 40.5 35)"
          />
          <ellipse cx="38.4" cy="33.4" rx="1.1" ry="0.7" fill="#FFFFFF" opacity="0.7" transform="rotate(-25 38.4 33.4)" />
          <DumplingHappyMouth />
        </g>
      );

    case 'dump_laugh':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Happy squinting arcs */}
          <path d="M20.2 34.4 Q23.8 29.8 27.4 34.4" fill="none" stroke="#5D3A24" strokeWidth="2.3" strokeLinecap="round" />
          <path d="M36.6 34.4 Q40.2 29.8 43.8 34.4" fill="none" stroke="#5D3A24" strokeWidth="2.3" strokeLinecap="round" />
          {/* Joy tears */}
          <path d="M18.6 35.6 C15.2 37.8 14.4 40.2 15.8 41.4 C17.1 42.5 19.2 41.4 18.6 35.6 Z" fill="#67C8F5" stroke="#3B82A6" strokeWidth="1.1" strokeLinejoin="round" />
          <path d="M45.4 35.6 C48.8 37.8 49.6 40.2 48.2 41.4 C46.9 42.5 44.8 41.4 45.4 35.6 Z" fill="#67C8F5" stroke="#3B82A6" strokeWidth="1.1" strokeLinejoin="round" />
          {/* Wide open laugh mouth */}
          <DumplingHappyMouth wide />
        </g>
      );

    case 'dump_shy':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush strong />
          {/* Soft tilted brows */}
          <path d="M20.6 30.8 Q23.2 29.4 25.4 28.4" fill="none" stroke="#5D3A24" strokeWidth="1.7" strokeLinecap="round" />
          <path d="M43.4 30.8 Q40.8 29.4 38.6 28.4" fill="none" stroke="#5D3A24" strokeWidth="1.7" strokeLinecap="round" />
          {/* Big pleading eyes */}
          <circle cx="23.8" cy="36" r="3.4" fill="#5D3A24" />
          <circle cx="22.8" cy="34.8" r="1.35" fill="#FFFFFF" />
          <circle cx="25.2" cy="37" r="0.65" fill="#FFFFFF" />
          <circle cx="40.2" cy="36" r="3.4" fill="#5D3A24" />
          <circle cx="39.2" cy="34.8" r="1.35" fill="#FFFFFF" />
          <circle cx="41.6" cy="37" r="0.65" fill="#FFFFFF" />
          {/* Tiny gentle smile */}
          <path d="M29 41.4 Q32 43.8 35 41.4" fill="none" stroke="#5D3A24" strokeWidth="1.9" strokeLinecap="round" />
        </g>
      );

    case 'dump_peace':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Calm closed downward eyes */}
          <path d="M20.4 35.6 Q24 39.2 27.6 35.6" fill="none" stroke="#5D3A24" strokeWidth="2.2" strokeLinecap="round" />
          <path d="M36.4 35.6 Q40 39.2 43.6 35.6" fill="none" stroke="#5D3A24" strokeWidth="2.2" strokeLinecap="round" />
          {/* Gentle tiny smile */}
          <path d="M28.8 41.8 Q32 43.8 35.2 41.8" fill="none" stroke="#5D3A24" strokeWidth="1.9" strokeLinecap="round" />
        </g>
      );

    case 'dump_wow':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Raised brows */}
          <path d="M20.8 29.8 Q23.8 27.4 26.8 29.4" fill="none" stroke="#5D3A24" strokeWidth="1.8" strokeLinecap="round" />
          <path d="M37.2 29.4 Q40.2 27.4 43.2 29.8" fill="none" stroke="#5D3A24" strokeWidth="1.8" strokeLinecap="round" />
          {/* Shiny wide eyes */}
          <circle cx="24" cy="35.6" r="2.9" fill="#5D3A24" />
          <circle cx="23.1" cy="34.6" r="1.1" fill="#FFFFFF" />
          <circle cx="40" cy="35.6" r="2.9" fill="#5D3A24" />
          <circle cx="39.1" cy="34.6" r="1.1" fill="#FFFFFF" />
          {/* Surprised O mouth */}
          <ellipse cx="32" cy="42.8" rx="3.2" ry="4.1" fill="#7A3E36" stroke="#5D3A24" strokeWidth="1.6" />
          <ellipse cx="32" cy="44.8" rx="1.9" ry="1.3" fill="#F28593" />
        </g>
      );

    case 'dump_cool':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Dark brown chunky sunglasses */}
          <path
            d="M15.2 31.2 H48.8 V34.6 C48.8 39.2 45.2 41 41.2 41 C37.2 41 34.6 38.6 33.6 35.2 H30.4 C29.4 38.6 26.8 41 22.8 41 C18.8 41 15.2 39.2 15.2 34.6 Z"
            fill="#4B3426"
          />
          <line x1="19.8" y1="33" x2="23.6" y2="38.2" stroke="#FFFFFF" strokeWidth="1.7" strokeLinecap="round" opacity="0.38" />
          <line x1="36.2" y1="33" x2="40" y2="38.2" stroke="#FFFFFF" strokeWidth="1.7" strokeLinecap="round" opacity="0.38" />
          {/* Cool smirk */}
          <path d="M27.6 44.2 Q32.6 46.2 36.8 43.2" fill="none" stroke="#5D3A24" strokeWidth="2.0" strokeLinecap="round" />
        </g>
      );

    case 'dump_angry':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush strong />
          {/* Slanted angry brows */}
          <path d="M19.8 31.6 L27.2 34.2" fill="none" stroke="#5D3A24" strokeWidth="2.2" strokeLinecap="round" />
          <path d="M44.2 31.6 L36.8 34.2" fill="none" stroke="#5D3A24" strokeWidth="2.2" strokeLinecap="round" />
          {/* Intense dot eyes */}
          <circle cx="24" cy="36.8" r="2.6" fill="#5D3A24" />
          <circle cx="23.3" cy="36" r="0.85" fill="#FFFFFF" />
          <circle cx="40" cy="36.8" r="2.6" fill="#5D3A24" />
          <circle cx="39.3" cy="36" r="0.85" fill="#FFFFFF" />
          {/* Grumpy puffed frown */}
          <path d="M28.6 44.6 Q32 41.2 35.4 44.6" fill="none" stroke="#5D3A24" strokeWidth="2.0" strokeLinecap="round" />
          <path d="M27.8 42.6 Q28.8 44 27.6 45.2" fill="none" stroke="#5D3A24" strokeWidth="1.4" strokeLinecap="round" />
          <path d="M36.2 42.6 Q35.2 44 36.4 45.2" fill="none" stroke="#5D3A24" strokeWidth="1.4" strokeLinecap="round" />
        </g>
      );

    case 'dump_party':
      return (
        <g>
          {/* Floating confetti */}
          <circle cx="11.5" cy="24" r="1.7" fill="#F472B6" />
          <circle cx="52.5" cy="24.5" r="1.6" fill="#38BDF8" />
          <rect x="8.5" y="34" width="3.8" height="2" rx="0.8" transform="rotate(-24 10.4 35)" fill="#34D399" />
          <rect x="51.5" y="32" width="3.8" height="2" rx="0.8" transform="rotate(26 53.4 33)" fill="#FBBF24" />
          <circle cx="17.5" cy="17.5" r="1.5" fill="#FBBF24" />
          <DumplingBase />
          {/* Striped party hat */}
          <g transform="translate(36.5, 11) rotate(22)">
            <path d="M0 14 L5.5 0 L11 14 Z" fill="#FDE047" stroke="#5D3A24" strokeWidth="1.4" strokeLinejoin="round" />
            <path d="M2 9.5 H9" stroke="#FB7185" strokeWidth="2.2" />
            <path d="M3.5 5.5 H7.5" stroke="#2DD4BF" strokeWidth="2.0" />
            <circle cx="5.5" cy="-0.6" r="2.2" fill="#F59E0B" stroke="#5D3A24" strokeWidth="1.2" />
          </g>
          <DumplingBlush />
          <path d="M20.5 36.2 Q23.8 31.4 27.2 36.2" fill="none" stroke="#5D3A24" strokeWidth="2.3" strokeLinecap="round" />
          <path d="M36.8 36.2 Q40.2 31.4 43.5 36.2" fill="none" stroke="#5D3A24" strokeWidth="2.3" strokeLinecap="round" />
          <DumplingHappyMouth />
        </g>
      );

    case 'dump_think':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Raised left brow & flat right brow */}
          <path d="M20 30.8 Q23 28.4 26.2 30.6" fill="none" stroke="#5D3A24" strokeWidth="1.9" strokeLinecap="round" />
          <path d="M37.4 31.2 Q40.2 30.2 43.2 31.2" fill="none" stroke="#5D3A24" strokeWidth="1.9" strokeLinecap="round" />
          {/* Eyes looking slightly right/up */}
          <circle cx="24.4" cy="35.8" r="2.7" fill="#5D3A24" />
          <circle cx="23.6" cy="34.9" r="0.95" fill="#FFFFFF" />
          <circle cx="40.4" cy="35.2" r="2.9" fill="#5D3A24" />
          <circle cx="39.5" cy="34.2" r="1.05" fill="#FFFFFF" />
          {/* Slight skeptical mouth */}
          <path d="M28.6 42.6 Q32 41.4 35.4 42.4" fill="none" stroke="#5D3A24" strokeWidth="1.9" strokeLinecap="round" />
          {/* Cute little dumpling hand thinking at chin */}
          <path
            d="M25 46.8 C25 44.8 27.2 44.2 28.6 45.2 C29.8 44 31.4 44.6 31.2 46.4 C30.8 49.4 28.4 51.6 25.4 51.4 C23.2 51.2 22.8 49.2 24 47.8 Z"
            fill="#FFF9EE"
            stroke="#5D3A24"
            strokeWidth="1.8"
            strokeLinejoin="round"
          />
        </g>
      );

    case 'dump_star':
      return (
        <g>
          <DumplingBase />
          <DumplingBlush />
          {/* Sparkling golden 4-point star eyes */}
          <path
            d="M23.5 29.5 L25.1 33.8 L29.4 35.4 L25.1 37 L23.5 41.3 L21.9 37 L17.6 35.4 L21.9 33.8 Z"
            fill="#FCD34D"
            stroke="#5D3A24"
            strokeWidth="1.4"
            strokeLinejoin="round"
          />
          <path
            d="M40.5 29.5 L42.1 33.8 L46.4 35.4 L42.1 37 L40.5 41.3 L38.9 37 L34.6 35.4 L38.9 33.8 Z"
            fill="#FCD34D"
            stroke="#5D3A24"
            strokeWidth="1.4"
            strokeLinejoin="round"
          />
          {/* Tiny extra sparkles */}
          <circle cx="17.8" cy="28.6" r="1.1" fill="#FDE047" />
          <circle cx="46.4" cy="28.4" r="1.2" fill="#FDE047" />
          <DumplingHappyMouth />
        </g>
      );
  }
}

function renderAccessory(accessory: AvatarAccessoryId): React.ReactNode {
  switch (accessory) {
    case 'none':
      return null;

    case 'bow':
      return (
        <g transform="translate(38, 17) rotate(14)">
          <path d="M0 0 L-7 -4.5 L-7 4.5 Z" fill="#F43F5E" />
          <path d="M0 0 L7 -4.5 L7 4.5 Z" fill="#F43F5E" />
          <circle cx="0" cy="0" r="2.6" fill="#FFE4E6" />
        </g>
      );

    case 'crown':
      return (
        <g transform="translate(22, 8)">
          <path d="M0 11 L2 2 L7 6.5 L10 0 L13 6.5 L18 2 L20 11 Z" fill="#FBBF24" stroke="#D97706" strokeWidth="1" strokeLinejoin="round" />
          <circle cx="10" cy="7.5" r="1.4" fill="#F43F5E" />
        </g>
      );

    case 'glasses':
      return (
        <g fill="none" stroke="#1E293B" strokeWidth="2.1">
          <circle cx="23.5" cy="33.5" r="5.6" fill="#FFFFFF" fillOpacity="0.18" />
          <circle cx="40.5" cy="33.5" r="5.6" fill="#FFFFFF" fillOpacity="0.18" />
          <line x1="29.1" y1="33.5" x2="34.9" y2="33.5" strokeLinecap="round" />
        </g>
      );

    case 'party':
      return (
        <g transform="translate(22, 3) rotate(-8 10 14)">
          <path d="M2 16 L10 0 L18 16 Z" fill="#6366F1" />
          <path d="M5 11 L15 11" stroke="#FDE047" strokeWidth="2.2" />
          <circle cx="10" cy="0" r="2.6" fill="#FB7185" />
        </g>
      );

    case 'leaf':
      return (
        <g transform="translate(32, 17)">
          <path d="M0 2 Q0 -5 -4 -7" fill="none" stroke="#15803D" strokeWidth="2" strokeLinecap="round" />
          <ellipse cx="4" cy="-5" rx="5.5" ry="2.8" transform="rotate(-24 4 -5)" fill="#22C55E" />
        </g>
      );

    case 'halo':
      return (
        <ellipse
          cx="32"
          cy="10"
          rx="11"
          ry="3.2"
          fill="none"
          stroke="#FBBF24"
          strokeWidth="2.6"
        />
      );

    case 'star':
      return (
        <path
          d="M44 13 L45.8 17 L50 17.4 L46.8 20.1 L47.7 24.2 L44 22 L40.3 24.2 L41.2 20.1 L38 17.4 L42.2 17 Z"
          fill="#FBBF24"
          stroke="#D97706"
          strokeWidth="0.8"
          strokeLinejoin="round"
        />
      );

    case 'headphones':
      return (
        <g>
          <path d="M13 33 C13 17 51 17 51 33" fill="none" stroke="#0F766E" strokeWidth="3.5" strokeLinecap="round" />
          <rect x="9.5" y="29" width="7" height="12" rx="3.5" fill="#14B8A6" />
          <rect x="47.5" y="29" width="7" height="12" rx="3.5" fill="#14B8A6" />
        </g>
      );
  }
}

const BotAvatarSvg: React.FC<{ size: number; className?: string; title?: string }> = ({
  size,
  className = '',
  title,
}) => (
  <svg
    width={size}
    height={size}
    viewBox="0 0 64 64"
    className={`shrink-0 rounded-full select-none ${className}`}
    role={title ? 'img' : undefined}
    aria-label={title || undefined}
    aria-hidden={title ? undefined : true}
  >
    <circle cx="32" cy="32" r="32" fill="#E0E7FF" />
    <circle cx="32" cy="32" r="30.5" fill="none" stroke="#A5B4FC" strokeWidth="1.5" />
    {/* Antenna */}
    <line x1="32" y1="12" x2="32" y2="20" stroke="#4F46E5" strokeWidth="3" strokeLinecap="round" />
    <circle cx="32" cy="11" r="3.6" fill="#38BDF8" />
    {/* Ear knobs */}
    <rect x="11" y="29" width="6" height="11" rx="3" fill="#6366F1" />
    <rect x="47" y="29" width="6" height="11" rx="3" fill="#6366F1" />
    {/* Head */}
    <rect x="16" y="20" width="32" height="28" rx="10" fill="#FFFFFF" stroke="#6366F1" strokeWidth="2.4" />
    {/* Visor */}
    <rect x="20" y="26" width="24" height="13" rx="6" fill="#1E1B4B" />
    {/* Glowing eyes */}
    <circle cx="26.5" cy="32.5" r="2.6" fill="#38BDF8" />
    <circle cx="37.5" cy="32.5" r="2.6" fill="#38BDF8" />
    {/* Smile */}
    <path d="M27 42.5 Q32 45 37 42.5" fill="none" stroke="#6366F1" strokeWidth="1.8" strokeLinecap="round" />
  </svg>
);

export const PlayerAvatar: React.FC<PlayerAvatarProps> = ({
  avatarKey,
  seed,
  name,
  config,
  size = 32,
  className = '',
  title,
}) => {
  if (isBotName(name)) {
    return <BotAvatarSvg size={size} className={className} title={title ?? 'Qu·Ci Bot'} />;
  }

  const resolved = config ?? resolveAvatarConfig(avatarKey, seed ?? name);
  const bg = AVATAR_BG_MAP[resolved.bg];

  return (
    <svg
      width={size}
      height={size}
      viewBox="0 0 64 64"
      className={`shrink-0 rounded-full select-none ${className}`}
      role={title ? 'img' : undefined}
      aria-label={title || undefined}
      aria-hidden={title ? undefined : true}
    >
      <circle cx="32" cy="32" r="32" fill={bg.fill} />
      <circle cx="32" cy="32" r="30.5" fill="none" stroke={bg.ring} strokeWidth="1.6" />
      {renderCharacter(resolved.character)}
      {renderAccessory(resolved.accessory)}
    </svg>
  );
};
