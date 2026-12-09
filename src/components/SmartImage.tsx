import { useState, type SyntheticEvent } from 'react'
import { cdnUrl } from '../lib/cdn'

interface Props {
  src: string
  alt: string
  className?: string
  /** Target render width in px for the CDN-resized version. */
  width?: number
}

/**
 * Thumbnail that adapts to the photo's shape: landscape photos fill the
 * box edge to edge, while portrait (vertical) photos are shown complete,
 * framed on a dark backdrop.
 */
export default function SmartImage({ src, alt, className = '', width = 800 }: Props) {
  const [portrait, setPortrait] = useState(false)
  const resolved = cdnUrl(src, width)

  const onLoad = (e: SyntheticEvent<HTMLImageElement>) => {
    const img = e.currentTarget
    if (img.naturalHeight > img.naturalWidth * 1.05) setPortrait(true)
  }

  if (!portrait) {
    return (
      <img
        src={resolved}
        alt={alt}
        loading="lazy"
        onLoad={onLoad}
        className={`h-full w-full object-cover ${className}`}
      />
    )
  }

  // Vertical photo: show it complete, framed on a clean dark backdrop
  return (
    <div className="isolate h-full w-full overflow-hidden bg-gradient-to-b from-slate-900 to-slate-800">
      <img
        src={resolved}
        alt={alt}
        loading="lazy"
        className={`h-full w-full object-contain ${className}`}
      />
    </div>
  )
}
