/** @type {import('tailwindcss').Config} */
export default {
  darkMode: 'class',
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
        canvas: 'rgb(var(--color-canvas) / <alpha-value>)',
        surface: 'rgb(var(--color-surface) / <alpha-value>)',
        borderline: 'rgb(var(--color-borderline) / <alpha-value>)',
        ink: {
          DEFAULT: 'rgb(var(--color-ink) / <alpha-value>)',
          muted: 'rgb(var(--color-ink-muted) / <alpha-value>)',
          subtle: 'rgb(var(--color-ink-subtle) / <alpha-value>)',
        },
        brand: {
          DEFAULT: 'rgb(var(--color-brand) / <alpha-value>)',
          secondary: '#14B8A6',
          hover: '#14B8A6',
          soft: 'rgb(var(--color-brand-soft) / <alpha-value>)',
          dark: 'rgb(var(--color-brand-dark) / <alpha-value>)',
        },
        accent: {
          DEFAULT: '#F59E0B',
          hover: '#D97706',
          soft: 'rgb(var(--color-accent-soft) / <alpha-value>)',
        },
        correct: {
          DEFAULT: 'rgb(var(--color-correct) / <alpha-value>)',
          soft: 'rgb(var(--color-correct-soft) / <alpha-value>)',
        },
        wrong: {
          DEFAULT: 'rgb(var(--color-wrong) / <alpha-value>)',
          soft: 'rgb(var(--color-wrong-soft) / <alpha-value>)',
        },
        amberwarm: {
          DEFAULT: '#F59E0B',
          soft: 'rgb(var(--color-accent-soft) / <alpha-value>)',
        },
      },
    },
  },
  plugins: [],
};
