export async function fetchLanguageAtlas() {
  const response = await fetch('/api/language-atlas', {
    credentials: 'omit',
    headers: { Accept: 'application/json' },
  })
  if (!response.ok) throw new Error(`Language atlas request failed (${response.status})`)
  return response.json()
}
