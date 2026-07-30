import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = { title: { default: 'Sticks & Twigs — Love Hunt', template: '%s | Sticks & Twigs' }, description: 'An intentional relationship application for the open position of Life Partner.', metadataBase: new URL(process.env.NEXT_PUBLIC_SITE_URL || 'http://localhost:3000'), openGraph: { title: 'Sticks & Twigs — Love Hunt', description: 'A quieter way to meet someone worth building with.', type: 'website' }, robots: { index: true, follow: true } };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) { return <html lang="en"><body>{children}</body></html>; }
