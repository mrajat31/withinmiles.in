import { supabase } from './supabase'

export interface Article {
  id: string
  slug: string
  title: string
  summary: string
  content: string
  image_url: string | null
  is_published: boolean
  created_at: string
}

export type ArticleInput = Pick<Article, 'slug' | 'title' | 'summary' | 'content' | 'image_url' | 'is_published'>

function client() {
  if (!supabase) throw new Error('Supabase is not configured')
  return supabase
}

export async function fetchArticles(publishedOnly = true): Promise<Article[]> {
  let query = client().from('articles').select('*').order('created_at', { ascending: false })
  if (publishedOnly) query = query.eq('is_published', true)
  const { data, error } = await query
  if (error) throw new Error(error.message)
  return data as Article[]
}

export async function fetchArticle(slug: string): Promise<Article | null> {
  const { data, error } = await client().from('articles').select('*').eq('slug', slug).eq('is_published', true).maybeSingle()
  if (error) throw new Error(error.message)
  return data as Article | null
}

export async function saveArticle(input: ArticleInput, id?: string): Promise<void> {
  const query = id
    ? client().from('articles').update(input).eq('id', id)
    : client().from('articles').insert(input)
  const { data, error } = await query.select('id')
  if (error) throw new Error(error.message)
  if (!data?.length) throw new Error('The article was not saved. Check your permissions and try again.')
}

export async function deleteArticle(id: string): Promise<void> {
  const { data, error } = await client().from('articles').delete().eq('id', id).select('id')
  if (error) throw new Error(error.message)
  if (!data?.length) throw new Error('The article was not deleted. Check your permissions and try again.')
}
