import { supabase, isSupabaseConfigured } from './supabase'
import { createClient } from '@supabase/supabase-js'
import { snapshotProfiles, warnSnapshotFallback } from './snapshot'
import type { Profile } from './types'

/** Sample team shown until Supabase is connected. */
export const sampleTeam: Profile[] = [
  {
    id: 'sample-founder',
    full_name: 'Rajat',
    title: 'Founder & Trip Lead',
    bio: 'Started withinmiles.in with one belief, the best memories are made away from the crowds. Has led 100+ treks across the Sahyadris and Himalayas.',
    photo_url: null,
    instagram: 'withinmiles.in',
    role: 'owner',
    is_public: true,
  },
]

export async function fetchPublicProfiles(): Promise<Profile[]> {
  if (!isSupabaseConfigured || !supabase) return sampleTeam
  try {
    const { data, error } = await supabase
      .from('profiles')
      .select('*')
      .eq('is_public', true)
      .order('created_at', { ascending: true })
    if (error) throw error
    // No sample fallback once the real database is live:
    // hidden profiles stay hidden.
    return (data ?? []) as Profile[]
  } catch (err) {
    warnSnapshotFallback('team', err)
    return snapshotProfiles
  }
}

export async function fetchMyProfile(): Promise<Profile | null> {
  if (!supabase) return null
  const { data: userData } = await supabase.auth.getUser()
  const user = userData.user
  if (!user) return null
  const { data, error } = await supabase.from('profiles').select('*').eq('id', user.id).maybeSingle()
  if (error) throw error
  return data as Profile | null
}

export async function upsertMyProfile(input: {
  full_name: string
  title: string | null
  bio: string | null
  photo_url: string | null
  instagram: string | null
  is_public: boolean
}): Promise<void> {
  if (!supabase) throw new Error('Supabase is not configured')
  const { data: userData } = await supabase.auth.getUser()
  const user = userData.user
  if (!user) throw new Error('Not signed in')
  // Role is never sent from the client on self-upsert; new rows default to 'volunteer'.
  const { error } = await supabase.from('profiles').upsert({ id: user.id, ...input })
  if (error) throw error
}

/** Admin only (enforced by RLS). */
export async function fetchAllProfiles(): Promise<Profile[]> {
  if (!supabase) return []
  const { data, error } = await supabase
    .from('profiles')
    .select('*')
    .order('created_at', { ascending: true })
  if (error) throw error
  return (data ?? []) as Profile[]
}

/** Admin only (enforced by RLS). */
export async function updateProfileAdmin(
  id: string,
  input: Partial<Pick<Profile, 'role' | 'is_public'>>,
): Promise<void> {
  if (!supabase) throw new Error('Supabase is not configured')
  const { error } = await supabase.from('profiles').update(input).eq('id', id)
  if (error) throw error
}

/** Owner: create a new team login from the UI without losing the owner session.
 *  Uses a throwaway client so signUp doesn't replace the current session.
 *  The new user starts as 'volunteer' (profile auto-created by DB trigger). */
export async function createTeamLogin(email: string, password: string): Promise<void> {
  const url = import.meta.env.VITE_SUPABASE_URL as string | undefined
  const anonKey = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined
  if (!url || !anonKey) throw new Error('Supabase is not configured')
  const temp = createClient(url, anonKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  })
  const { error } = await temp.auth.signUp({ email, password })
  if (error) throw error
}
