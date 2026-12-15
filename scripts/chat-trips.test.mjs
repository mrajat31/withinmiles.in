import { test } from 'node:test'
import assert from 'node:assert/strict'
import { availableChatTrips, nextChatDeparture } from '../src/lib/chatTrips.ts'

const today = '2026-12-15'
const trip = (id, fields = {}) => ({ id, start_date: null, batches: null, ...fields })

test('excludes sold-out and past-only trips, but keeps undated trips', () => {
  const trips = [
    trip('sold-out', { is_sold_out: true, start_date: '2026-12-20' }),
    trip('past', { start_date: '2026-12-14' }),
    trip('undated'),
    trip('today', { start_date: today }),
    trip('upcoming', { start_date: '2026-12-20' }),
  ]
  assert.deepEqual(availableChatTrips(trips, today).map((item) => item.id), ['today', 'upcoming', 'undated'])
})

test('uses future batches instead of a stale mirrored start date', () => {
  const multiBatch = trip('multi', {
    start_date: '2026-11-01',
    batches: [{ start: '2026-11-01' }, { start: '2026-12-19' }, { start: '2026-12-17' }],
  })
  const expired = trip('expired', {
    start_date: '2026-12-20',
    batches: [{ start: '2026-12-14', end: '2026-12-16' }],
  })
  assert.equal(nextChatDeparture(multiBatch, today), '2026-12-17')
  assert.deepEqual(availableChatTrips([expired, multiBatch], today).map((item) => item.id), ['multi'])
})
