import { useEffect, useState } from 'react'
import { Link, useParams } from 'react-router-dom'
import { useTranslation } from 'react-i18next'
import Markdown from 'react-markdown'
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
    <div className="mx-auto max-w-6xl px-4 py-12 sm:px-6 sm:py-16">
      <Link to="/articles" className="text-sm font-semibold text-brand-700 hover:underline">← {t('articles.back')}</Link>
      {loading ? (
        <p className="py-20 text-center text-slate-400">{t('articles.loading')}</p>
      ) : error ? (
        <p role="alert" className="py-20 text-center text-rose-600">{t('articles.error')}</p>
      ) : !article ? (
        <p className="py-20 text-center text-slate-500">{t('articles.notFound')}</p>
      ) : (
        <article className="mt-8">
          <header className={article.image_url ? 'grid items-center gap-8 lg:grid-cols-2 lg:gap-12' : 'max-w-3xl'}>
            <div>
              <p className="text-xs font-bold uppercase tracking-[0.2em] text-sand-600">{t('articles.title')}</p>
              <h1 className="mt-4 font-display text-4xl font-semibold leading-tight text-brand-900 sm:text-5xl">{article.title}</h1>
              <p className="mt-5 text-lg leading-relaxed text-slate-600">{article.summary}</p>
              <div className="mt-7 h-1 w-16 rounded-full bg-sand-400" />
            </div>
            {article.image_url && (
              <img src={cdnUrl(article.image_url, 1200)} alt="" className="aspect-[4/3] w-full rounded-3xl object-cover shadow-lg sm:aspect-[16/10]" />
            )}
          </header>
          <div className="mx-auto mt-12 max-w-3xl border-t border-brand-100 pt-4 sm:mt-16">
            <Markdown
              components={{
                h2: ({ children }) => <h2 className="mb-4 mt-12 font-display text-3xl font-semibold leading-tight text-brand-900">{children}</h2>,
                h3: ({ children }) => <h3 className="mb-3 mt-8 font-display text-2xl font-semibold text-brand-900">{children}</h3>,
                p: ({ children }) => <p className="my-5 whitespace-pre-line text-base leading-8 text-slate-700 sm:text-lg">{children}</p>,
                ul: ({ children }) => <ul className="my-5 list-disc space-y-2 pl-6 leading-7 text-slate-700">{children}</ul>,
                ol: ({ children, start }) => <ol start={start} className="my-5 list-decimal space-y-2 pl-6 leading-7 text-slate-700">{children}</ol>,
                blockquote: ({ children }) => <blockquote className="my-8 rounded-r-2xl border-l-4 border-sand-400 bg-sand-50 px-6 py-1">{children}</blockquote>,
                a: ({ href, children }) => <a href={href} target="_blank" rel="noreferrer" className="break-words font-medium text-brand-700 underline decoration-sand-400 underline-offset-4">{children}</a>,
                img: ({ src, alt }) => <img src={cdnUrl(src, 1200)} alt={alt ?? ''} loading="lazy" className="my-7 max-h-[34rem] w-full rounded-2xl object-cover" />,
              }}
            >
              {article.content}
            </Markdown>
          </div>
        </article>
      )}
    </div>
  )
}
