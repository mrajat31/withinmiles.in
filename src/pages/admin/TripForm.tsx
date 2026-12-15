import { useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import type { Trip, TripInput } from '../../lib/types'
import { TRIP_CATEGORIES, REGIONS } from '../../lib/types'
import { createTrip, updateTrip, uploadTripImage, slugify } from '../../lib/trips'
import { cdnUrl } from '../../lib/cdn'

interface Props {
  trip: Trip | null
  /** Optional pre-fill values when creating a new trip (e.g. from a template). */
  initial?: Partial<TripInput> | null
  photoOnly?: boolean
  onDone: () => void
  onCancel: () => void
}

const inputCls =
  'mt-1.5 w-full rounded-xl border border-slate-200 px-4 py-2.5 text-sm outline-none transition focus:border-brand-500 focus:ring-2 focus:ring-brand-100'

export default function TripForm({ trip, initial = null, photoOnly = false, onDone, onCancel }: Props) {
  const { t } = useTranslation()
  const f = (key: string) => t(`admin.form.${key}`)

  const seed: Partial<Trip> | null = trip ?? (initial as Partial<Trip> | null)

  const [form, setForm] = useState({
    title_en: seed?.title_en ?? '',
    title_hi: seed?.title_hi ?? '',
    title_mr: seed?.title_mr ?? '',
    description_en: seed?.description_en ?? '',
    description_hi: seed?.description_hi ?? '',
    description_mr: seed?.description_mr ?? '',
    destination: seed?.destination ?? '',
    region: seed?.region ?? 'maharashtra',
    difficulty: seed?.difficulty ?? '',
    duration_days: seed?.duration_days ?? 2,
    duration_nights: seed?.duration_nights ?? 1,
    price: seed?.price ?? 0,
    image_url: seed?.image_url ?? '',
    highlights: (seed?.highlights ?? []).join('\n'),
    best_months: seed?.best_months ?? '',
    pickup_points: seed?.pickup_points ?? '',
    departure_note: seed?.departure_note ?? '',
    price_note: seed?.price_note ?? '',
    itinerary: seed?.itinerary ?? '',
    includes: (seed?.includes ?? []).join('\n'),
    excludes: (seed?.excludes ?? []).join('\n'),
    things_to_carry: (seed?.things_to_carry ?? []).join('\n'),
    is_active: seed?.is_active ?? true,
    is_featured: seed?.is_featured ?? false,
    is_sold_out: seed?.is_sold_out ?? false,
  })
  const [saving, setSaving] = useState(false)
  const [uploading, setUploading] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const [categories, setCategories] = useState<string[]>(
    seed?.categories && seed.categories.length > 0
      ? seed.categories
      : seed?.category
        ? [seed.category]
        : ['trek'],
  )

  function toggleTag(tag: string) {
    setCategories((prev) => (prev.includes(tag) ? prev.filter((x) => x !== tag) : [...prev, tag]))
  }

  type BatchRow = { start: string; end: string; note: string }
  const [batches, setBatches] = useState<BatchRow[]>(() => {
    if (seed?.batches && seed.batches.length > 0) {
      return seed.batches.map((b) => ({ start: b.start ?? '', end: b.end ?? '', note: b.note ?? '' }))
    }
    if (seed?.start_date) {
      return [{ start: seed.start_date, end: seed.end_date ?? '', note: '' }]
    }
    return []
  })

  function setBatch(i: number, key: keyof BatchRow, value: string) {
    setBatches((prev) => prev.map((b, idx) => (idx === i ? { ...b, [key]: value } : b)))
  }

  function set<K extends keyof typeof form>(key: K, value: (typeof form)[K]) {
    setForm((prev) => ({ ...prev, [key]: value }))
  }

  async function handleImageUpload(file: File) {
    setUploading(true)
    setError(null)
    try {
      const url = await uploadTripImage(file)
      set('image_url', url)
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e))
    } finally {
      setUploading(false)
    }
  }

  async function handleSubmit(e: FormEvent) {
    e.preventDefault()
    setSaving(true)
    setError(null)
    if (!photoOnly && categories.length === 0) {
      setError(t('admin.form.categoryRequired'))
      setSaving(false)
      return
    }
    // Volunteers: only the photo is sent (the database enforces this too)
    if (photoOnly && trip) {
      try {
        await updateTrip(trip.id, { image_url: form.image_url.trim() })
        onDone()
      } catch (err) {
        setError(err instanceof Error ? err.message : String(err))
        setSaving(false)
      }
      return
    }
    const cleanBatches = batches
      .filter((b) => b.start)
      .map((b) => ({ start: b.start, end: b.end || null, note: b.note.trim() || null }))
      .sort((a, b) => a.start.localeCompare(b.start))
    // Mirror the next upcoming batch (or the first) into the legacy date fields
    const today = new Date().toISOString().slice(0, 10)
    const nextBatch = cleanBatches.find((b) => (b.end ?? b.start) >= today) ?? cleanBatches[0] ?? null
    const input: TripInput = {
      slug: trip?.slug ?? slugify(form.title_en),
      title_en: form.title_en.trim(),
      title_hi: form.title_hi.trim() || null,
      title_mr: form.title_mr.trim() || null,
      description_en: form.description_en.trim(),
      description_hi: form.description_hi.trim() || null,
      description_mr: form.description_mr.trim() || null,
      destination: form.destination.trim(),
      region: form.region,
      category: categories[0] as TripInput['category'],
      categories,
      difficulty: (form.difficulty || null) as TripInput['difficulty'],
      duration_days: Number(form.duration_days),
      duration_nights: Number(form.duration_nights),
      price: Number(form.price),
      start_date: nextBatch?.start ?? null,
      end_date: nextBatch?.end ?? null,
      batches: cleanBatches,
      image_url: form.image_url.trim(),
      highlights: form.highlights
        .split('\n')
        .map((h) => h.trim())
        .filter(Boolean),
      best_months: form.best_months.trim() || null,
      pickup_points: form.pickup_points.trim() || null,
      departure_note: form.departure_note.trim() || null,
      price_note: form.price_note.trim() || null,
      itinerary: form.itinerary.trim() || null,
      includes: form.includes.split('\n').map((x) => x.trim()).filter(Boolean),
      excludes: form.excludes.split('\n').map((x) => x.trim()).filter(Boolean),
      things_to_carry: form.things_to_carry.split('\n').map((x) => x.trim()).filter(Boolean),
      is_active: form.is_active,
      is_featured: form.is_featured,
      is_sold_out: form.is_sold_out,
    }
    try {
      if (trip) {
        await updateTrip(trip.id, input)
      } else {
        await createTrip(input)
      }
      onDone()
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e))
      setSaving(false)
    }
  }

  return (
    <div className="mx-auto max-w-3xl px-4 py-12 sm:px-6">
      <h1 className="font-display text-3xl font-bold text-slate-900">
        {trip ? t('admin.editTrip') : t('admin.newTrip')}
      </h1>

      <form onSubmit={handleSubmit} className="mt-8 space-y-5">
        {!photoOnly && <>
        <div className="grid gap-5 sm:grid-cols-3">
          <label className="block text-sm font-medium text-slate-700 sm:col-span-3">
            {f('titleEn')} *
            <input required value={form.title_en} onChange={(e) => set('title_en', e.target.value)} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700 sm:col-span-3 sm:col-start-1">
            {f('titleHi')}
            <input value={form.title_hi} onChange={(e) => set('title_hi', e.target.value)} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700 sm:col-span-3">
            {f('titleMr')}
            <input value={form.title_mr} onChange={(e) => set('title_mr', e.target.value)} className={inputCls} />
          </label>
        </div>

        <label className="block text-sm font-medium text-slate-700">
          {f('descEn')} *
          <textarea required rows={4} value={form.description_en} onChange={(e) => set('description_en', e.target.value)} className={inputCls} />
        </label>
        <label className="block text-sm font-medium text-slate-700">
          {f('descHi')}
          <textarea rows={3} value={form.description_hi} onChange={(e) => set('description_hi', e.target.value)} className={inputCls} />
        </label>
        <label className="block text-sm font-medium text-slate-700">
          {f('descMr')}
          <textarea rows={3} value={form.description_mr} onChange={(e) => set('description_mr', e.target.value)} className={inputCls} />
        </label>

        <div className="grid gap-5 sm:grid-cols-2">
          <label className="block text-sm font-medium text-slate-700">
            {f('destination')} *
            <input required value={form.destination} onChange={(e) => set('destination', e.target.value)} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('region')} *
            <select value={form.region} onChange={(e) => set('region', e.target.value)} className={inputCls}>
              {REGIONS.map((r) => (
                <option key={r} value={r}>
                  {t(`regions.${r}`)}
                </option>
              ))}
            </select>
          </label>
          <div className="block text-sm font-medium text-slate-700">
            {f('category')} *
            <p className="mt-0.5 text-xs font-normal text-slate-400">{f('categoryHint')}</p>
            <div className="mt-1.5 flex flex-wrap gap-2">
              {TRIP_CATEGORIES.map((c) => {
                const selected = categories.includes(c)
                return (
                  <button
                    key={c}
                    type="button"
                    onClick={() => toggleTag(c)}
                    className={`rounded-full px-3.5 py-1.5 text-xs font-semibold transition ${
                      selected
                        ? 'bg-brand-600 text-white'
                        : 'bg-slate-100 text-slate-600 hover:bg-slate-200'
                    }`}
                  >
                    {selected ? '✓ ' : ''}
                    {t(`categories.${c}`)}
                  </button>
                )
              })}
            </div>
          </div>
          <label className="block text-sm font-medium text-slate-700">
            {f('difficulty')}
            <select value={form.difficulty} onChange={(e) => set('difficulty', e.target.value)} className={inputCls}>
              <option value="">-</option>
              <option value="beginner">{t('difficulty.beginner')}</option>
              <option value="moderate">{t('difficulty.moderate')}</option>
              <option value="advanced">{t('difficulty.advanced')}</option>
            </select>
          </label>
        </div>

        <div className="grid gap-5 sm:grid-cols-3">
          <label className="block text-sm font-medium text-slate-700">
            {f('days')} *
            <input type="number" min={1} required value={form.duration_days} onChange={(e) => set('duration_days', Number(e.target.value))} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('nights')} *
            <input type="number" min={0} required value={form.duration_nights} onChange={(e) => set('duration_nights', Number(e.target.value))} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('price')} *
            <input type="number" min={0} required value={form.price} onChange={(e) => set('price', Number(e.target.value))} className={inputCls} />
          </label>
        </div>

        <div>
          <p className="text-sm font-medium text-slate-700">{f('batches')}</p>
          <p className="mt-0.5 text-xs text-slate-400">{f('batchesHint')}</p>
          <div className="mt-2 space-y-3">
            {batches.map((b, i) => (
              <div key={i} className="grid gap-3 rounded-xl bg-slate-50 p-3 sm:grid-cols-[1fr_1fr_1.2fr_auto]">
                <label className="block text-xs font-medium text-slate-500">
                  {f('startDate')}
                  <input
                    type="date"
                    value={b.start}
                    onChange={(e) => setBatch(i, 'start', e.target.value)}
                    className={inputCls}
                  />
                </label>
                <label className="block text-xs font-medium text-slate-500">
                  {f('endDate')}
                  <input
                    type="date"
                    value={b.end}
                    onChange={(e) => setBatch(i, 'end', e.target.value)}
                    className={inputCls}
                  />
                </label>
                <label className="block text-xs font-medium text-slate-500">
                  {f('batchNote')}
                  <input
                    value={b.note}
                    onChange={(e) => setBatch(i, 'note', e.target.value)}
                    placeholder={f('batchNotePlaceholder')}
                    className={inputCls}
                  />
                </label>
                <button
                  type="button"
                  aria-label={f('removeBatch')}
                  onClick={() => setBatches((prev) => prev.filter((_, idx) => idx !== i))}
                  className="self-end rounded-full px-3 py-2.5 text-sm font-semibold text-rose-500 transition hover:bg-rose-50"
                >
                  ✕
                </button>
              </div>
            ))}
          </div>
          <button
            type="button"
            onClick={() => setBatches((prev) => [...prev, { start: '', end: '', note: '' }])}
            className="mt-3 rounded-full bg-brand-50 px-4 py-2 text-sm font-semibold text-brand-800 transition hover:bg-brand-100"
          >
            + {f('addBatch')}
          </button>
        </div>
        </>}

        <div>
          <p className="text-sm font-medium text-slate-700">{f('image')} *</p>
          {form.image_url && (
            <img src={cdnUrl(form.image_url, 800)} alt="" className="mt-2 h-40 w-full rounded-xl object-cover" />
          )}
          <div className="mt-2 flex flex-wrap items-center gap-3">
            <label className="cursor-pointer rounded-full bg-brand-50 px-4 py-2 text-sm font-semibold text-brand-700 transition hover:bg-brand-100">
              {uploading ? f('uploading') : f('uploadImage')}
              <input
                type="file"
                accept="image/*"
                className="hidden"
                disabled={uploading}
                onChange={(e) => {
                  const file = e.target.files?.[0]
                  if (file) handleImageUpload(file)
                }}
              />
            </label>
            <input
              placeholder={f('imageUrl')}
              value={form.image_url}
              onChange={(e) => set('image_url', e.target.value)}
              className="min-w-0 flex-1 rounded-xl border border-slate-200 px-4 py-2 text-sm outline-none focus:border-brand-500"
            />
          </div>
        </div>

        {!photoOnly && <>
        <label className="block text-sm font-medium text-slate-700">
          {f('highlights')}
          <textarea rows={4} value={form.highlights} onChange={(e) => set('highlights', e.target.value)} className={inputCls} />
        </label>

        <div className="grid gap-5 sm:grid-cols-2">
          <label className="block text-sm font-medium text-slate-700">
            {f('bestMonths')}
            <input value={form.best_months} onChange={(e) => set('best_months', e.target.value)} placeholder="June-September" className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('departureNote')}
            <input value={form.departure_note} onChange={(e) => set('departure_note', e.target.value)} placeholder="Every weekend" className={inputCls} />
          </label>
        </div>

        <label className="block text-sm font-medium text-slate-700">
          {f('pickup')}
          <input value={form.pickup_points} onChange={(e) => set('pickup_points', e.target.value)} className={inputCls} />
        </label>

        <label className="block text-sm font-medium text-slate-700">
          {f('priceNote')}
          <input value={form.price_note} onChange={(e) => set('price_note', e.target.value)} className={inputCls} />
        </label>

        <label className="block text-sm font-medium text-slate-700">
          {f('itinerary')}
          <textarea rows={8} value={form.itinerary} onChange={(e) => set('itinerary', e.target.value)} className={inputCls} />
        </label>

        <div className="grid gap-5 sm:grid-cols-2">
          <label className="block text-sm font-medium text-slate-700">
            {f('includes')}
            <textarea rows={5} value={form.includes} onChange={(e) => set('includes', e.target.value)} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('excludes')}
            <textarea rows={5} value={form.excludes} onChange={(e) => set('excludes', e.target.value)} className={inputCls} />
          </label>
        </div>

        <label className="block text-sm font-medium text-slate-700">
          {f('carry')}
          <textarea rows={4} value={form.things_to_carry} onChange={(e) => set('things_to_carry', e.target.value)} className={inputCls} />
        </label>

        <div className="flex flex-wrap gap-6">
          <label className="flex items-center gap-2 text-sm font-medium text-slate-700">
            <input type="checkbox" checked={form.is_active} onChange={(e) => set('is_active', e.target.checked)} className="h-4 w-4 accent-brand-600" />
            {f('isActive')}
          </label>
          <label className="flex items-center gap-2 text-sm font-medium text-slate-700">
            <input type="checkbox" checked={form.is_featured} onChange={(e) => set('is_featured', e.target.checked)} className="h-4 w-4 accent-brand-600" />
            {f('isFeatured')}
          </label>
          <label className="flex items-center gap-2 text-sm font-medium text-slate-700">
            <input type="checkbox" checked={form.is_sold_out} onChange={(e) => set('is_sold_out', e.target.checked)} className="h-4 w-4 accent-brand-600" />
            {f('isSoldOut')}
          </label>
        </div>
        </>}

        {error && <p className="text-sm font-medium text-rose-600">{error}</p>}

        <div className="flex gap-3 pt-2">
          <button
            type="submit"
            disabled={saving || uploading || !form.image_url}
            className="rounded-full bg-brand-600 px-7 py-3 font-semibold text-white transition hover:bg-brand-700 disabled:opacity-50"
          >
            {saving ? t('admin.saving') : t('admin.save')}
          </button>
          <button
            type="button"
            onClick={onCancel}
            className="rounded-full border border-slate-200 px-7 py-3 font-medium text-slate-600 transition hover:bg-slate-50"
          >
            {t('admin.cancel')}
          </button>
        </div>
      </form>
    </div>
  )
}
