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
        surface: '#ECFDF5',
        borderline: '#E5E7EB',
        ink: {
          DEFAULT: '#1F2937',
          muted: '#6B7280',
          subtle: '#6B7280',
        },
        brand: {
          DEFAULT: '#0D9488',
          secondary: '#14B8A6',
          hover: '#14B8A6',
          soft: '#CCFBF1',
          dark: '#0F766E',
        },
        accent: {
          DEFAULT: '#F59E0B',
          hover: '#D97706',
          soft: '#FEF3C7',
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
          DEFAULT: '#F59E0B',
          soft: '#FEF3C7',
        },
      },
    },
  },
  plugins: [],
};
