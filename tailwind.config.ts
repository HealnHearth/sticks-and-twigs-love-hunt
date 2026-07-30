import type { Config } from 'tailwindcss';
const config: Config = { content: ['./app/**/*.{ts,tsx}', './components/**/*.{ts,tsx}'], theme: { extend: { colors: { forest: '#2F5D50', sage: '#A8B89A', cream: '#F7F4EE', bark: '#8C6A52', gold: '#C2A15A' }, fontFamily: { display: ['var(--font-playfair)', 'serif'], sans: ['var(--font-inter)', 'sans-serif'] }, boxShadow: { soft: '0 18px 50px rgba(47,93,80,.12)' } } }, plugins: [] };
export default config;
