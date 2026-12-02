import { expect, test } from 'claude-code/testing'

const INPUT = {
  model: 'claude-opus-5-5',
  promptModel: 'claude-opus-5-5',
  surfaces: ['desktop'] as const,
  tools: ['Bash', 'Edit'],
  outputStyle: null,
  traits: [],
}
const BASE = [{ id: 'intro', text: 'engine prompt', scope: 'shared' as const }]
const ID = 'work-profile:rules'
const RUN = {
  command: 'profile',
  origin: { kind: 'composer' },
  presentation: { isFullscreen: false, columns: 80 },
} as const

test('adds the rules after the engine sections on every surface', async ($, on) => {
  on('prompt.compose', () => ({ sections: BASE }))
  on('store.get', () => ({ value: undefined }))

  for (const surface of ['terminal', 'desktop', 'vscode', 'mobile'] as const) {
    const { sections } = await $.prompt.compose({ ...INPUT, surfaces: [surface] })
    expect(sections[0]?.id).toBe('intro')
    expect(sections.find(s => s.id === ID)?.scope).toBe('session')
  }
})

test('stays out of a run that nobody sees', async ($, on) => {
  on('prompt.compose', () => ({ sections: BASE }))
  on('store.get', () => ({ value: undefined }))

  const { sections } = await $.prompt.compose({ ...INPUT, surfaces: [] })
  expect(sections.some(s => s.id === ID)).toBe(false)
})

test('/profile off removes the rules, /profile restores them', async ($, on) => {
  on('prompt.compose', () => ({ sections: BASE }))
  let stored: unknown
  on('store.get', () => ({ value: stored }))
  on('store.set', (_$, e) => {
    stored = e.value
    return { value: undefined }
  })
  const has = async () => (await $.prompt.compose(INPUT)).sections.some(s => s.id === ID)

  expect(await has()).toBe(true)
  await $.command.run({ ...RUN, args: 'off' })
  expect(await has()).toBe(false)
  await $.command.run({ ...RUN, args: 'bogus' })
  expect(await has()).toBe(false)
  await $.command.run({ ...RUN, args: '' })
  expect(await has()).toBe(true)
})
