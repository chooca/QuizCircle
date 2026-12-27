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
    <rect width="64" height="64" rx="16" fill="#0D9488" />
    <circle cx="31" cy="31" r="16" stroke="#FFFFFF" strokeWidth="5" strokeLinecap="round" />
    <path d="M42.5 42.5L48 48" stroke="#FFFFFF" strokeWidth="5" strokeLinecap="round" />
    <path
      d="M27.2 26.8C27.2 24.7 28.9 23.2 31.1 23.2C33.3 23.2 34.8 24.6 34.8 26.5C34.8 28.3 33.4 29.1 32 29.9C31.3 30.3 31 30.9 31 31.8V32.5"
      stroke="#FFFFFF"
      strokeWidth="3.6"
      strokeLinecap="round"
    />
    <circle cx="31" cy="38.2" r="2.1" fill="#FFFFFF" />
  </svg>
);
