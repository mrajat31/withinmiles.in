import { test } from 'node:test'
import assert from 'node:assert/strict'
import { parseTripTemplate } from '../src/lib/templateParser.ts'

test('recognizes Ladakh in the destination template', () => {
  for (const region of ['Ladakh', 'Leh Ladakh']) {
    assert.equal(parseTripTemplate(`Trip name: Test trip\nRegion: ${region}`).region, 'ladakh')
  }
})
