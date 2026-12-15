import { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import { fetchArticle, type Article } from '../lib/articles'
import { cdnUrl } from '../lib/cdn'

export default function ArticleDetail() {
  const { slug } = useParams<{ slug: string }>()
  const { t } = useTranslation()
  const [article, setArticle] = useState<Article | null>(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState(false)

  useEffect(() => {
    if (!slug) return
    let cancelled = false
    setLoading(true)
    setError(false)
    fetchArticle(slug)
      .then((result) => { if (!cancelled) setArticle(result) })
      .catch(() => { if (!cancelled) setError(true) })
      .finally(() => { if (!cancelled) setLoading(false) })
    return () => { cancelled = true }
  }, [slug])

  return (
    <div className="mx-auto max-w-3xl px-4 py-14 sm:px-6">
      <Link to="/articles" className="text-sm font-semibold text-brand-700 hover:underline">← {t('articles.back')}</Link>
      {loading ? (
        <p className="py-20 text-center text-slate-400">{t('articles.loading')}</p>
      ) : error ? (
        <p role="alert" className="py-20 text-center text-rose-600">{t('articles.error')}</p>
      ) : !article ? (
        <p className="py-20 text-center text-slate-500">{t('articles.notFound')}</p>
      ) : (
        <article className="mt-8">
          <h1 className="font-display text-4xl font-bold text-slate-900">{article.title}</h1>
          <p className="mt-4 text-lg text-slate-500">{article.summary}</p>
          {article.image_url && <img src={cdnUrl(article.image_url, 1200)} alt="" className="mt-8 w-full rounded-2xl object-cover" />}
          <div className="mt-8 whitespace-pre-wrap leading-relaxed text-slate-700">{article.content}</div>
        </article>
      )}
    </div>
  )
}
