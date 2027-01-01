import React from 'react';

interface AppLogoProps {
  className?: string;
}

export const AppLogo: React.FC<AppLogoProps> = ({ className = 'h-9 w-9' }) => (
  <svg
    viewBox="0 0 64 64"
    fill="none"
    xmlns="http://www.w3.org/2000/svg"
    className={`shrink-0 ${className}`}
    aria-hidden="true"
  >
    {/* Open rounded Q/circle */}
    <path
      d="M49.54 37.49A20 20 0 1 0 38.49 48.54"
      className="stroke-[#0D9488] dark:stroke-[#14B8A6]"
      strokeWidth="8.2"
      strokeLinecap="round"
    />
    {/* Friendly inner smile */}
    <path
      d="M23.2 33.8A9.2 9.2 0 0 0 38.8 33.8"
      className="stroke-[#0D9488] dark:stroke-[#14B8A6]"
      strokeWidth="4.8"
      strokeLinecap="round"
    />
    {/* Orange accent dot completing the Q */}
    <circle cx="49.5" cy="48.5" r="4.5" className="fill-[#F59E0B] dark:fill-[#FBBF24]" />
  </svg>
);
