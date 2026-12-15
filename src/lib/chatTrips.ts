import type { Trip } from './types'

type TripDates = Pick<Trip, 'start_date' | 'batches'>

export function nextChatDeparture(trip: TripDates, today: string): string | null {
  const batchDates = (trip.batches ?? []).map((batch) => batch.start).filter(Boolean)
  const dates = batchDates.length ? batchDates : trip.start_date ? [trip.start_date] : []
  return dates.filter((date) => date >= today).sort()[0] ?? null
}

export function availableChatTrips(trips: Trip[], today: string): Trip[] {
  return trips
    .filter((trip) => {
      if (trip.is_sold_out) return false
      const hasDates = Boolean(trip.start_date || trip.batches?.some((batch) => batch.start))
      return !hasDates || nextChatDeparture(trip, today) !== null
    })
    .sort((a, b) => {
      const aDate = nextChatDeparture(a, today)
      const bDate = nextChatDeparture(b, today)
      if (!aDate) return bDate ? 1 : 0
      if (!bDate) return -1
      return aDate.localeCompare(bDate)
    })
}
