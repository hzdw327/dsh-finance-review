/**
 * finance-review skill provider.
 *
 * Registers a single provider on `ctx.skills` that serves the bundled
 * `skill/` directory (SKILL.md plus references/). The provider keeps the
 * body on disk: every get() re-reads SKILL.md, so edits land without a
 * restart.
 */
import { readFile } from 'node:fs/promises'
import { fileURLToPath } from 'node:url'

const SKILL_NAME = 'finance-review'
const PROVIDER_NAME = 'finance-review'
const SKILL_FILE = new URL('./skill/SKILL.md', import.meta.url)
const RESOURCE_BASE = {
  kind: 'directory',
  path: fileURLToPath(new URL('./skill/', import.meta.url)),
}
const INVOCATION = { modelInvocable: true, userInvocable: true }
const FALLBACK_DESCRIPTION =
  '财务表格核查与制表工作法。用于应收账龄、调整分录、试算平衡、预收重分类、勾稽核对、台账匹配等 Excel 任务；当需要读取他人表格、批量改数、出具核对报告，或判断一张表算得对不对时使用。'

function frontmatterField(text, key) {
  const match = new RegExp(`^${key}:\\s*(.+)$`, 'm').exec(text)
  return match ? match[1].trim() : undefined
}

const candidate = {
  name: SKILL_NAME,
  description: FALLBACK_DESCRIPTION,
  invocation: INVOCATION,
  provider: PROVIDER_NAME,
  source: 'bundled',
  resourceBase: RESOURCE_BASE,
  rank: 600,
  locator: SKILL_FILE,
}

const provider = {
  name: PROVIDER_NAME,
  async list() {
    return [candidate]
  },
  async get() {
    const content = await readFile(SKILL_FILE, 'utf8')
    return {
      name: candidate.name,
      description: frontmatterField(content, 'description') ?? candidate.description,
      invocation: INVOCATION,
      provider: PROVIDER_NAME,
      source: 'bundled',
      resourceBase: RESOURCE_BASE,
      content,
    }
  },
}

/** Cordis plugin name. */
export const name = 'finance-review-skill'
/** Service required by the bundled provider. */
export const inject = ['skills']

/** Register the bundled provider on `ctx.skills`. */
export function apply(ctx) {
  ctx.skills.registerProvider(() => provider)
}
