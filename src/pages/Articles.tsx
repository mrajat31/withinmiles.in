import { useEffect, useState } from 'react'
import { Link } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import { fetchArticles, type Article } from '../lib/articles'
import { cdnUrl } from '../lib/cdn'

export default function Articles() {
  const { t } = useTranslation()
  const [articles, setArticles] = useState<Article[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(false)

  useEffect(() => {
    fetchArticles().then(setArticles).catch(() => setError(true)).finally(() => setLoading(false))
  }, [])

  return (
    <div className="mx-auto max-w-7xl px-4 py-14 sm:px-6">
      <h1 className="text-center font-display text-4xl font-bold text-slate-900">{t('articles.title')}</h1>
      <p className="mt-3 text-center text-slate-500">{t('articles.subtitle')}</p>
      {loading ? (
        <p className="py-20 text-center text-slate-400">{t('articles.loading')}</p>
      ) : error ? (
        <p role="alert" className="py-20 text-center text-rose-600">{t('articles.error')}</p>
      ) : articles.length === 0 ? (
        <p className="py-20 text-center text-slate-500">{t('articles.empty')}</p>
      ) : (
        <div className="mt-10 grid gap-8 sm:grid-cols-2 lg:grid-cols-3">
          {articles.map((article) => (
            <article key={article.id} className="overflow-hidden rounded-2xl bg-white shadow-sm ring-1 ring-slate-100">
              <Link to={`/articles/${article.slug}`} className="block">
                {article.image_url && <img src={cdnUrl(article.image_url, 800)} alt="" className="h-52 w-full object-cover" loading="lazy" />}
                <div className="p-5">
                  <h2 className="font-display text-xl font-semibold text-slate-900">{article.title}</h2>
                  <p className="mt-2 text-sm leading-relaxed text-slate-600">{article.summary}</p>
                  <span className="mt-4 inline-block text-sm font-semibold text-brand-700">{t('articles.readMore')} →</span>
                </div>
              </Link>
            </article>
          ))}
        </div>
      )}
    </div>
  )
}
