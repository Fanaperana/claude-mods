import type { Register } from 'claude-code'

import { INTENT_RULES } from './rules'

// The status line already shows the plugin's name as the label.
const STATUS_ON = '● on'
const SECTION_ID = 'intent-check:rules'
const KEY = 'enabled'

export const register: Register = on => {
  on('session.start', async ($, e, next) => {
    await $.command.register({
      name: 'intent',
      description: 'Confirm intent before a build: /intent on, /intent off, or /intent to toggle',
    })
    const isOn = (await $.store.get(KEY)) !== false
    $.ui.status(isOn ? STATUS_ON : undefined)

    return next(e)
  })

  on('command.run', { command: 'intent' }, async ($, e) => {
    const wasOn = (await $.store.get(KEY)) !== false
    const arg = e.args.trim().toLowerCase()
    if (arg !== '' && arg !== 'on' && arg !== 'off') {
      return {
        text: `Intent check is ${wasOn ? 'on' : 'off'}. Use /intent on, /intent off, or /intent to toggle.`,
      }
    }
    const isOn = arg === '' ? !wasOn : arg === 'on'
    await $.store.set(KEY, isOn)
    $.ui.status(isOn ? STATUS_ON : undefined)

    return { text: `Intent check is ${isOn ? 'on' : 'off'}. It applies from your next message.` }
  })

  on('prompt.compose', async ($, e, next) => {
    const result = await next(e)
    // No surface draws the session (`claude -p`, a script): nobody can confirm.
    if (e.surfaces.length === 0) return result
    if ((await $.store.get(KEY)) === false) return result

    return {
      sections: [
        ...result.sections.filter(s => s.id !== SECTION_ID),
        { id: SECTION_ID, text: INTENT_RULES, scope: 'session' as const },
      ],
    }
  })
}
