import { useEffect, useState, type FormEvent } from 'react'
import { useTranslation } from 'react-i18next'
import { deleteArticle, fetchArticles, saveArticle, type Article, type ArticleInput } from '../../lib/articles'
import { slugify, uploadTripImage } from '../../lib/trips'
import { cdnUrl } from '../../lib/cdn'

const inputCls = 'mt-1.5 w-full rounded-xl border border-slate-200 px-4 py-2.5 text-sm outline-none focus:border-brand-500 focus:ring-2 focus:ring-brand-100'
const emptyForm: ArticleInput = { title: '', slug: '', summary: '', content: '', image_url: null, is_published: false }

export default function ArticlesManager() {
  const { t } = useTranslation()
  const f = (key: string) => t(`articles.admin.${key}`)
  const [articles, setArticles] = useState<Article[]>([])
  const [editing, setEditing] = useState<Article | 'new' | null>(null)
  const [form, setForm] = useState<ArticleInput>(emptyForm)
  const [loading, setLoading] = useState(true)
  const [saving, setSaving] = useState(false)
  const [uploading, setUploading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  async function reload() {
    setLoading(true)
    try {
      setArticles(await fetchArticles(false))
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e))
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => { reload() }, [])

  function edit(article: Article | 'new') {
    setError(null)
    setEditing(article)
    setForm(article === 'new' ? emptyForm : {
      title: article.title,
      slug: article.slug,
      summary: article.summary,
      content: article.content,
      image_url: article.image_url,
      is_published: article.is_published,
    })
  }

  async function handleSubmit(e: FormEvent) {
    e.preventDefault()
    if (!editing) return
    const input = {
      ...form,
      title: form.title.trim(),
      slug: form.slug.trim(),
      summary: form.summary.trim(),
      content: form.content.trim(),
      image_url: form.image_url?.trim() || null,
    }
    if (!input.title || !input.summary || !input.content) {
      setError(f('required'))
      return
    }
    setSaving(true)
    setError(null)
    try {
      await saveArticle(input, editing === 'new' ? undefined : editing.id)
      setEditing(null)
      await reload()
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e))
    } finally {
      setSaving(false)
    }
  }

  async function handleUpload(file: File) {
    setUploading(true)
    setError(null)
    try {
      const url = await uploadTripImage(file)
      setForm((prev) => ({ ...prev, image_url: url }))
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e))
    } finally {
      setUploading(false)
    }
  }

  async function handleInlineUpload(file: File) {
    setUploading(true)
    setError(null)
    try {
      const url = await uploadTripImage(file)
      setForm((prev) => ({ ...prev, content: `${prev.content.trimEnd()}\n\n![${f('imageDescription')}](${url})\n` }))
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e))
    } finally {
      setUploading(false)
    }
  }

  async function handleDelete(article: Article) {
    if (!window.confirm(f('deleteConfirm'))) return
    setError(null)
    try {
      await deleteArticle(article.id)
      await reload()
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e))
    }
  }

  return (
    <div className="mt-8">
      {editing ? (
        <form onSubmit={handleSubmit} className="space-y-5">
          <h2 className="font-display text-2xl font-semibold text-slate-900">{f(editing === 'new' ? 'new' : 'edit')}</h2>
          <label className="block text-sm font-medium text-slate-700">
            {f('title')} *
            <input required value={form.title} onChange={(e) => setForm((prev) => ({ ...prev, title: e.target.value, slug: editing === 'new' ? slugify(e.target.value) : prev.slug }))} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('slug')} *
            <input required pattern="[a-z0-9]+(-[a-z0-9]+)*" readOnly={editing !== 'new'} value={form.slug} onChange={(e) => setForm((prev) => ({ ...prev, slug: e.target.value }))} className={inputCls} />
            <span className="mt-1 block text-xs font-normal text-slate-500">{f('slugHint')}</span>
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('summary')} *
            <textarea required rows={3} value={form.summary} onChange={(e) => setForm((prev) => ({ ...prev, summary: e.target.value }))} className={inputCls} />
          </label>
          <label className="block text-sm font-medium text-slate-700">
            {f('content')} *
            <textarea required rows={16} value={form.content} onChange={(e) => setForm((prev) => ({ ...prev, content: e.target.value }))} className={inputCls} />
            <span className="mt-1 block text-xs font-normal text-slate-500">{f('contentHint')}</span>
          </label>
          <label className="inline-block cursor-pointer rounded-full bg-brand-50 px-4 py-2 text-sm font-semibold text-brand-700">
            {uploading ? t('admin.form.uploading') : f('addInlineImage')}
            <input type="file" accept="image/*" className="hidden" disabled={uploading} onChange={(e) => { const file = e.target.files?.[0]; if (file) void handleInlineUpload(file); e.target.value = '' }} />
          </label>
          <div>
            <p className="text-sm font-medium text-slate-700">{f('image')}</p>
            {form.image_url && <img src={cdnUrl(form.image_url, 800)} alt="" className="mt-2 h-40 w-full rounded-xl object-cover" />}
            <div className="mt-2 flex flex-wrap items-center gap-3">
              <label className="cursor-pointer rounded-full bg-brand-50 px-4 py-2 text-sm font-semibold text-brand-700">
                {uploading ? t('admin.form.uploading') : t('admin.form.uploadImage')}
                <input type="file" accept="image/*" className="hidden" disabled={uploading} onChange={(e) => { const file = e.target.files?.[0]; if (file) void handleUpload(file) }} />
              </label>
              <input aria-label={f('image')} value={form.image_url ?? ''} onChange={(e) => setForm((prev) => ({ ...prev, image_url: e.target.value }))} placeholder={t('admin.form.imageUrl')} className="min-w-0 flex-1 rounded-xl border border-slate-200 px-4 py-2 text-sm" />
            </div>
          </div>
          <label className="flex items-center gap-2 text-sm font-medium text-slate-700">
            <input type="checkbox" checked={form.is_published} onChange={(e) => setForm((prev) => ({ ...prev, is_published: e.target.checked }))} className="h-4 w-4 accent-brand-600" />
            {f('published')}
          </label>
          {error && <p role="alert" className="text-sm font-medium text-rose-600">{error}</p>}
          <div className="flex gap-3">
            <button type="submit" disabled={saving || uploading} className="rounded-full bg-brand-600 px-7 py-3 font-semibold text-white disabled:opacity-50">{saving ? t('admin.saving') : f('save')}</button>
            <button type="button" onClick={() => { setEditing(null); setError(null) }} className="rounded-full border border-slate-200 px-7 py-3 text-slate-600">{t('admin.cancel')}</button>
          </div>
        </form>
      ) : (
        <>
          <button onClick={() => edit('new')} className="rounded-full bg-brand-600 px-5 py-2.5 text-sm font-semibold text-white">+ {f('new')}</button>
          {error && <p role="alert" className="mt-4 text-sm font-medium text-rose-600">{error}</p>}
          {loading ? <p className="py-10 text-center text-slate-400">{t('articles.loading')}</p> : articles.length === 0 ? (
            <p className="py-10 text-center text-slate-500">{f('empty')}</p>
          ) : (
            <ul className="mt-6 space-y-3">
              {articles.map((article) => (
                <li key={article.id} className="flex flex-wrap items-center gap-3 rounded-2xl bg-white p-5 shadow-sm ring-1 ring-slate-100">
                  <span className="flex-1 font-semibold text-slate-900">{article.title}</span>
                  <span className="text-sm text-slate-500">{f(article.is_published ? 'live' : 'draft')}</span>
                  <button onClick={() => edit(article)} className="rounded-full border border-brand-200 px-4 py-2 text-sm text-brand-700">{t('admin.edit')}</button>
                  <button onClick={() => void handleDelete(article)} className="rounded-full border border-rose-200 px-4 py-2 text-sm text-rose-600">{t('admin.delete')}</button>
                </li>
              ))}
            </ul>
          )}
        </>
      )}
    </div>
  )
}
