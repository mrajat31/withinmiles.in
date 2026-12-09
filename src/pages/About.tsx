import { useEffect, useState } from 'react'
import { useTranslation } from 'react-i18next'
import type { Profile } from '../lib/types'
import { fetchPublicProfiles } from '../lib/team'
import { fetchSetting } from '../lib/settings'
import { cdnUrl } from '../lib/cdn'

const ABOUT_FALLBACK =
  'https://images.unsplash.com/photo-1533130061792-64b345e4a833?auto=format&fit=crop&w=1600&q=80'

export default function About() {
  const { t } = useTranslation()
  const [team, setTeam] = useState<Profile[]>([])
  const [aboutImage, setAboutImage] = useState<string>(ABOUT_FALLBACK)

  useEffect(() => {
    fetchPublicProfiles().then(setTeam).catch(() => setTeam([]))
    fetchSetting('about_image')
      .then((url) => {
        if (url) setAboutImage(url)
      })
      .catch(() => {})
  }, [])

  const missions = [
    { title: t('about.mission1Title'), text: t('about.mission1Text') },
    { title: t('about.mission2Title'), text: t('about.mission2Text') },
    { title: t('about.mission3Title'), text: t('about.mission3Text') },
  ]

  const why = [
    { title: t('home.why1Title'), text: t('home.why1Text') },
    { title: t('home.why2Title'), text: t('home.why2Text') },
    { title: t('home.why3Title'), text: t('home.why3Text') },
    { title: t('home.why4Title'), text: t('home.why4Text') },
  ]

  return (
    <div>
      {/* Story over the owner-managed background image */}
      <section className="relative flex min-h-[75vh] items-center overflow-hidden">
        <img
          src={cdnUrl(aboutImage, 1920)}
          alt="Travellers on a trail"
          className="absolute inset-0 h-full w-full object-cover"
        />
        <div className="absolute inset-0 bg-gradient-to-r from-brand-950/90 via-brand-950/70 to-brand-950/40" />
        <div className="relative mx-auto w-full max-w-7xl px-4 py-20 sm:px-6">
          <div className="max-w-2xl">
            <p className="text-sm font-semibold uppercase tracking-[0.3em] text-sand-300">
              withinmiles.in
            </p>
            <p className="mt-6 text-xl font-medium leading-relaxed text-white sm:text-2xl">
              {t('about.story1')}
            </p>
            <p className="mt-6 text-base leading-relaxed text-white/75 sm:text-lg">
              {t('about.story2')}
            </p>
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
        <div className="text-center">
          <h2 className="font-display text-3xl font-bold text-slate-900">{t('home.whyTitle')}</h2>
          <p className="mt-2 text-slate-500">{t('home.whySubtitle')}</p>
        </div>
        <div className="mt-10 grid gap-6 sm:grid-cols-2 lg:grid-cols-4">
          {why.map((item) => (
            <div key={item.title} className="rounded-2xl bg-white p-7 shadow-sm ring-1 ring-slate-100">
              <h3 className="text-lg font-semibold text-slate-900">{item.title}</h3>
              <p className="mt-2 text-sm leading-relaxed text-slate-500">{item.text}</p>
            </div>
          ))}
        </div>
      </section>

      {/* Meet the team */}
      {team.length > 0 && (
        <section className="mx-auto max-w-7xl px-4 py-16 sm:px-6">
          <div className="text-center">
            <h2 className="font-display text-3xl font-bold text-slate-900">{t('team.title')}</h2>
            <p className="mt-2 text-slate-500">{t('team.subtitle')}</p>
          </div>
          <div className="mt-10 grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
            {team.map((member) => (
              <div
                key={member.id}
                className="rounded-2xl bg-white p-7 text-center shadow-sm ring-1 ring-slate-100"
              >
                <span className="mx-auto grid h-24 w-24 place-items-center overflow-hidden rounded-full bg-brand-900 font-display text-3xl font-semibold text-sand-300">
                  {member.photo_url ? (
                    <img src={cdnUrl(member.photo_url, 200)} alt={member.full_name} className="h-full w-full object-cover" />
                  ) : (
                    (member.full_name.trim()[0] ?? '?').toUpperCase()
                  )}
                </span>
                <h3 className="mt-4 font-display text-xl font-semibold text-slate-900">
                  {member.full_name}
                </h3>
                {member.title && (
                  <p className="mt-1 text-sm font-medium text-sand-600">{member.title}</p>
                )}
                {member.bio && (
                  <p className="mt-3 text-sm leading-relaxed text-slate-500">{member.bio}</p>
                )}
                {member.instagram && (
                  <a
                    href={`https://www.instagram.com/${member.instagram}/`}
                    target="_blank"
                    rel="noreferrer"
                    className="mt-3 inline-block text-sm font-medium text-rose-600 hover:underline"
                  >
                    @{member.instagram}
                  </a>
                )}
              </div>
            ))}
          </div>
        </section>
      )}

      <section className="bg-slate-50 py-16">
        <div className="mx-auto max-w-7xl px-4 sm:px-6">
          <h2 className="text-center font-display text-3xl font-bold text-slate-900">
            {t('about.missionTitle')}
          </h2>
          <div className="mt-10 grid gap-6 md:grid-cols-3">
            {missions.map((m, i) => (
              <div key={m.title} className="rounded-2xl bg-white p-8 shadow-sm ring-1 ring-slate-100">
                <span className="font-display text-4xl font-bold text-brand-200">0{i + 1}</span>
                <h3 className="mt-3 text-lg font-semibold text-slate-900">{m.title}</h3>
                <p className="mt-2 text-sm leading-relaxed text-slate-500">{m.text}</p>
              </div>
            ))}
          </div>
        </div>
      </section>
    </div>
  )
}
