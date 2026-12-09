/**
 * Free image CDN proxy (wsrv.nl, Cloudflare-backed) in front of Supabase
 * Storage. Images get resized to the display size, re-encoded as WebP and
 * cached on the proxy's edge for up to a year, so Supabase egress stays
 * near zero. Local/bundled assets, external images and videos pass
 * through untouched.
 */
const SUPABASE_STORAGE_PATH = '/storage/v1/object/public/'
const VIDEO_RE = /\.(mp4|webm|ogg|mov)(\?|#|$)/i

export function cdnUrl(url: string | null | undefined, width?: number): string {
  if (!url) return ''
  if (!url.includes(SUPABASE_STORAGE_PATH) || VIDEO_RE.test(url)) return url
  const params = new URLSearchParams({ url, output: 'webp', q: '80' })
  if (width) {
    params.set('w', String(width))
    params.set('we', '1') // never upscale beyond the original
  }
  return `https://wsrv.nl/?${params.toString()}`
}
