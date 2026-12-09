import snapshot from '../data/snapshot.json'
import type { Trip, Review, GalleryPhoto, Profile } from './types'

/**
 * Bundled read-only copy of the public site data, exported from Supabase
 * with `node scripts/make-snapshot.mjs`. Public fetchers fall back to this
 * when Supabase errors (e.g. free-tier quota 402 restrictions), so the
 * site keeps working in read-only mode.
 */
export const snapshotTrips = snapshot.trips as unknown as Trip[]
export const snapshotReviews = snapshot.reviews as unknown as Review[]
export const snapshotGalleryPhotos = snapshot.gallery_photos as unknown as GalleryPhoto[]
export const snapshotHeroImages = snapshot.hero_images as string[]
export const snapshotProfiles = snapshot.profiles as unknown as Profile[]
export const snapshotSettings = snapshot.settings as Record<string, string>

export function warnSnapshotFallback(what: string, err: unknown): void {
  console.warn(`Supabase unavailable, serving bundled snapshot for ${what}`, err)
}
