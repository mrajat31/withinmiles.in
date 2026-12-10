import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import type { Review } from '../lib/types'
import { fetchAllApprovedReviews, reviewPhotos } from '../lib/reviews'
import { cdnUrl } from '../lib/cdn'

function Stars({ value }: { value: number }) {
  return (
    <div className="flex gap-0.5 text-xl leading-none" aria-label={`${value} out of 5 stars`}>
      {[1, 2, 3, 4, 5].map((n) => (
        <span key={n} className={n <= value ? 'text-sand-400' : 'text-slate-200'}>★</span>
      ))}
    </div>
  )
}

export default function ReviewsPage() {
  const { t } = useTranslation()
  const [reviews, setReviews] = useState<Review[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(false)

  useEffect(() => {
    let cancelled = false
    fetchAllApprovedReviews()
      .then((data) => {
        if (!cancelled) setReviews(data)
      })
      .catch(() => {
        if (!cancelled) setError(true)
      })
      .finally(() => {
        if (!cancelled) setLoading(false)
      })
    return () => { cancelled = true }
  }, [])

  return (
    <section className="mx-auto max-w-7xl px-4 py-14 sm:px-6">
      <div className="text-center">
        <h1 className="font-display text-4xl font-bold text-slate-900">{t('reviews.title')}</h1>
        <p className="mx-auto mt-3 max-w-xl text-slate-500">{t('reviews.subtitle')}</p>
        <Link
          to="/review"
          className="mt-6 inline-block rounded-full bg-brand-600 px-6 py-3 font-semibold text-white transition hover:bg-brand-700"
        >
          {t('reviews.writeReview')}
        </Link>
      </div>

      {loading ? (
        <p className="py-16 text-center text-slate-400">{t('trips.loading')}</p>
      ) : error ? (
        <p className="py-16 text-center text-rose-600">{t('trips.error')}</p>
      ) : reviews.length === 0 ? (
        <p className="py-16 text-center text-slate-500">{t('reviews.noReviews')}</p>
      ) : (
        <div className="mt-12 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {reviews.map((review) => {
            const photos = reviewPhotos(review)
            return (
              <figure
                key={review.id}
                className="overflow-hidden rounded-2xl bg-white shadow-sm ring-1 ring-slate-100"
              >
                {photos[0] && (
                  <img
                    src={cdnUrl(photos[0], 800)}
                    alt=""
                    loading="lazy"
                    className="h-52 w-full object-cover"
                  />
                )}
                <div className="p-6">
                  <Stars value={review.rating} />
                  <blockquote className="mt-4 text-sm leading-relaxed text-slate-600">
                    "{review.text}"
                  </blockquote>
                  {photos.length > 1 && (
                    <div className="mt-4 flex gap-2">
                      {photos.slice(1, 4).map((photo) => (
                        <img
                          key={photo}
                          src={cdnUrl(photo, 200)}
                          alt=""
                          loading="lazy"
                          className="h-14 w-14 rounded-lg object-cover"
                        />
                      ))}
                      {photos.length > 4 && (
                        <span className="grid h-14 w-14 place-items-center rounded-lg bg-slate-100 text-xs font-semibold text-slate-500">
                          +{photos.length - 4}
                        </span>
                      )}
                    </div>
                  )}
                  <figcaption className="mt-5">
                    <p className="font-semibold text-slate-900">{review.name}</p>
                    {review.trip_name && <p className="text-xs text-slate-400">{review.trip_name}</p>}
                  </figcaption>
                </div>
              </figure>
            )
          })}
        </div>
      )}
    </section>
  )
}
