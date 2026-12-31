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
