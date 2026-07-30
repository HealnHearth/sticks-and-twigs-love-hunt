# Sticks & Twigs — Love Hunt

A premium, mobile-first relationship application experience. Built with Next.js, TypeScript, Tailwind CSS, Framer Motion, React Hook Form, Lucide, and Supabase.

## Run locally

1. Install Node.js 20 or newer.
2. Copy `.env.example` to `.env.local` and add your Supabase Project URL and publishable key.
3. In the Supabase SQL Editor, run `supabase/schema.sql` once.
4. Install dependencies with `npm install`.
5. Start the site with `npm run dev`.

Open http://localhost:3000.

## Supabase setup

The provided SQL creates:

- The private `applications` table with an insert-only public policy.
- A private `application-media` storage bucket for photos and voice notes.
- An anonymous upload policy. Files are deliberately not publicly readable.

Review applications and associated files from the Supabase dashboard. For a high-volume launch, add a server-side form endpoint and rate limiting before making the link public.

## Deploy to Vercel

1. Push this folder to a Git repository and import it in Vercel.
2. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY` to Vercel’s environment variables.
3. Optionally add `NEXT_PUBLIC_SITE_URL` to your production URL for canonical Open Graph metadata.
4. Deploy. Vercel automatically detects Next.js.

## Project structure

- `app/` — pages, metadata, global styling, dynamic Open Graph image
- `components/` — reusable navigation, footer, logo, animation primitives
- `lib/` — Supabase browser client
- `supabase/schema.sql` — database and private upload bucket setup
- `public/logo.svg` — reusable vector logo

## Quality notes

The UI uses semantic landmarks, visible keyboard focus, high-contrast palette combinations, clear labels and errors, reduced visual density on mobile, and CSS/SVG-only decorative art. Images are not used, keeping the experience very lightweight.
