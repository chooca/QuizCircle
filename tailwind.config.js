/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{js,ts,jsx,tsx}'],
  theme: {
    extend: {
      fontFamily: {
        sans: [
          'Inter',
          'system-ui',
          '-apple-system',
          'BlinkMacSystemFont',
          'Segoe UI',
          'Roboto',
          'sans-serif',
        ],
      },
      colors: {
        canvas: '#F8FAFC',
        surface: '#FFFFFF',
        ink: {
          DEFAULT: '#0F172A',
          muted: '#475569',
          subtle: '#64748B',
        },
        brand: {
          DEFAULT: '#0F766E',
          hover: '#0D9488',
          soft: '#CCFBF1',
          dark: '#115E59',
        },
        correct: {
          DEFAULT: '#15803D',
          soft: '#DCFCE7',
        },
        wrong: {
          DEFAULT: '#B91C1C',
          soft: '#FEE2E2',
        },
        amberwarm: {
          DEFAULT: '#B45309',
          soft: '#FEF3C7',
        },
      },
    },
  },
  plugins: [],
};
