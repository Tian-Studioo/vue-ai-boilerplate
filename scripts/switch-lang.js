#!/usr/bin/env node
/**
 * Language switch script for Vue AI Boilerplate
 * Copies the active language directories to their canonical locations
 * Used by: npm run lang:en | npm run lang:vn | npm run lang:status
 */

import fs from 'fs'
import path from 'path'
import { fileURLToPath } from 'url'

const __dirname = path.dirname(fileURLToPath(import.meta.url))
const ROOT = path.resolve(__dirname, '..')
const LANG_FILE = path.join(ROOT, '.claudelang')
const VALID_LANGS = ['en', 'vn']

function readCurrentLang() {
  try {
    return fs.readFileSync(LANG_FILE, 'utf8').trim()
  } catch {
    return 'en'
  }
}

function writeLang(lang) {
  fs.writeFileSync(LANG_FILE, lang + '\n', 'utf8')
}

function copyDir(src, dest) {
  if (!fs.existsSync(src)) {
    console.warn(`  ⚠ Source not found: ${src}`)
    return
  }
  if (fs.existsSync(dest)) {
    fs.rmSync(dest, { recursive: true, force: true })
  }
  fs.cpSync(src, dest, { recursive: true })
}

function switchLang(lang) {
  if (!VALID_LANGS.includes(lang)) {
    console.error(`✗ Unknown language: "${lang}". Valid options: ${VALID_LANGS.join(', ')}`)
    process.exit(1)
  }

  const current = readCurrentLang()
  if (current === lang) {
    console.log(`✓ Already using language: ${lang}`)
    return
  }

  console.log(`Switching language: ${current} → ${lang}`)

  // .claude/ directories
  const claudeBase = path.join(ROOT, '.claude')
  const claudeDirs = ['agents', 'commands', 'skills']
  for (const dir of claudeDirs) {
    const src = path.join(claudeBase, `${dir}-${lang}`)
    const dest = path.join(claudeBase, dir)
    copyDir(src, dest)
    console.log(`  ✓ .claude/${dir}-${lang}/ → .claude/${dir}/`)
  }

  // .github/ directories
  const githubBase = path.join(ROOT, '.github')
  const githubDirs = [
    { src: `agents-${lang}`, dest: 'agents' },
    { src: `prompts-${lang}`, dest: 'prompts' },
    { src: `instructions-${lang}`, dest: 'instructions' },
  ]
  for (const { src, dest } of githubDirs) {
    copyDir(path.join(githubBase, src), path.join(githubBase, dest))
    console.log(`  ✓ .github/${src}/ → .github/${dest}/`)
  }

  // Copy CLAUDE.{lang}.md → CLAUDE.md
  const claudeSrc = path.join(ROOT, `CLAUDE.${lang}.md`)
  const claudeDest = path.join(ROOT, 'CLAUDE.md')
  if (fs.existsSync(claudeSrc)) {
    fs.copyFileSync(claudeSrc, claudeDest)
    console.log(`  ✓ CLAUDE.${lang}.md → CLAUDE.md`)
  }

  // Copy copilot-instructions.{lang}.md → .github/copilot-instructions.md
  const copilotSrc = path.join(githubBase, `copilot-instructions.${lang}.md`)
  const copilotDest = path.join(githubBase, 'copilot-instructions.md')
  if (fs.existsSync(copilotSrc)) {
    fs.copyFileSync(copilotSrc, copilotDest)
    console.log(`  ✓ .github/copilot-instructions.${lang}.md → .github/copilot-instructions.md`)
  }

  writeLang(lang)
  console.log(`\n✓ Language switched to: ${lang}`)
  console.log(`  Active AI config now uses "${lang}" variants.`)
}

function showStatus() {
  const lang = readCurrentLang()
  console.log(`Current language: ${lang}`)
  console.log(`Available: ${VALID_LANGS.join(', ')}`)

  // Show what directories are active
  const checkPaths = [
    ['.claude/agents', '.claude'],
    ['.github/prompts', '.github'],
  ]
  console.log('\nActive directories:')
  for (const [relPath] of checkPaths) {
    const full = path.join(ROOT, relPath)
    const exists = fs.existsSync(full)
    console.log(`  ${exists ? '✓' : '✗'} ${relPath}/`)
  }
}

// CLI entrypoint
const arg = process.argv[2]
if (arg === 'status') {
  showStatus()
} else if (VALID_LANGS.includes(arg)) {
  switchLang(arg)
} else {
  console.log('Usage:')
  console.log('  node scripts/switch-lang.js en      # Switch to English')
  console.log('  node scripts/switch-lang.js vn      # Switch to Vietnamese')
  console.log('  node scripts/switch-lang.js status  # Show current language')
}
