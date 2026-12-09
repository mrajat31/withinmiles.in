// Exports public site data from Supabase into src/data/snapshot.json.
// The site serves this snapshot when Supabase is unreachable (e.g. free-tier
// quota 402 restrictions), keeping public pages alive in read-only mode.
// Run with: node scripts/make-snapshot.mjs
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'

const root = join(dirname(fileURLToPath(import.meta.url)), '..')

function loadEnv() {
  const env = { ...process.env }
  try {
    for (const line of readFileSync(join(root, '.env'), 'utf8').split(/\r?\n/)) {
      const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/)
      if (m && !(m[1] in env)) env[m[1]] = m[2].replace(/^["']|["']$/g, '')
    }
  } catch {
    /* no .env file; rely on process.env */
  }
  return env
}

const env = loadEnv()
const url = env.VITE_SUPABASE_URL
const anonKey = env.VITE_SUPABASE_ANON_KEY
if (!url || !anonKey) {
  console.error('VITE_SUPABASE_URL / VITE_SUPABASE_ANON_KEY not set (in .env or environment)')
  process.exit(1)
}

async function rest(pathAndQuery) {
  const res = await fetch(`${url}/rest/v1/${pathAndQuery}`, {
    headers: { apikey: anonKey, Authorization: `Bearer ${anonKey}` },
  })
  if (!res.ok) throw new Error(`${pathAndQuery} -> HTTP ${res.status}: ${await res.text()}`)
  return res.json()
}

const [trips, reviews, gallery_photos, hero_images, profiles, site_settings] = await Promise.all([
  rest('trips?select=*&is_active=eq.true&order=is_featured.desc,created_at.desc'),
  rest('reviews?select=*&is_approved=eq.true&order=created_at.desc&limit=9'),
  rest('gallery_photos?select=*&order=sort_order.asc,created_at.desc'),
  rest('hero_images?select=image_url&order=created_at.asc'),
  rest('profiles?select=*&is_public=eq.true&order=created_at.asc'),
  rest('site_settings?select=key,value'),
])

const snapshot = {
  generated_at: new Date().toISOString(),
  trips,
  reviews,
  gallery_photos,
  hero_images: hero_images.map((r) => r.image_url),
  profiles,
  settings: Object.fromEntries(site_settings.map((r) => [r.key, r.value])),
}

mkdirSync(join(root, 'src', 'data'), { recursive: true })
writeFileSync(join(root, 'src', 'data', 'snapshot.json'), JSON.stringify(snapshot, null, 2) + '\n')
console.log(
  `Snapshot written: ${trips.length} trips, ${reviews.length} reviews, ` +
    `${gallery_photos.length} gallery photos, ${snapshot.hero_images.length} hero images, ` +
    `${profiles.length} profiles, ${site_settings.length} settings`,
)
