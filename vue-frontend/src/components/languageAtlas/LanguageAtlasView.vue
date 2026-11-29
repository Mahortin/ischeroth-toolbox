<script setup>
import { computed, onMounted, ref } from 'vue'
import { fetchLanguageAtlas } from '@/services/languageAtlasService'

const layouts = [
  { id: 'catalog', label: 'Katalog' },
  { id: 'areas', label: 'Gebietsatlas' },
  { id: 'links', label: 'Schriften & Verbindungen' },
]
const types = [
  { id: 'all', label: 'Beides' },
  { id: 'languages', label: 'Sprachen' },
  { id: 'scripts', label: 'Schriften' },
]
const layout = ref('catalog')
const area = ref(null)
const type = ref('all')
const nameQuery = ref('')
const normalizedNameQuery = computed(() => nameQuery.value.trim().toLocaleLowerCase('de'))
const essentialOnly = ref(false)
const atlas = ref(null)
const loadFailed = ref(false)
const collator = new Intl.Collator('de')
const byImportance = (a, b) =>
  Number(b.important) - Number(a.important) || collator.compare(a.name, b.name)

async function loadAtlas() {
  loadFailed.value = false
  try {
    atlas.value = await fetchLanguageAtlas()
  } catch {
    loadFailed.value = true
  }
}

onMounted(loadAtlas)

function sectionsFor(selectedArea) {
  const data = atlas.value
  const project = (entry, assignments, inferred = []) => {
    const areaIds = new Set([...assignments.map((assignment) => assignment.areaId), ...inferred])
    const essentialAreas = assignments.filter((assignment) => assignment.important)
    return {
      ...entry,
      areaIds,
      areas: data.areas.filter(({ id }) => areaIds.has(id)).map(({ name }) => name),
      important: essentialAreas.some(
        ({ areaId }) => selectedArea === null || areaId === selectedArea,
      ),
      related: [],
    }
  }
  const languages = data.languages.map((entry) =>
    project(
      entry,
      data.languageAreas.filter(({ entryId }) => entryId === entry.id),
    ),
  )
  const languagesById = new Map(languages.map((entry) => [entry.id, entry]))
  const scripts = data.scripts.map((entry) => {
    const related = data.languageScripts
      .filter(({ scriptId }) => scriptId === entry.id)
      .map(({ languageId }) => languagesById.get(languageId))
    const script = project(
      entry,
      data.scriptAreas.filter(({ entryId }) => entryId === entry.id),
      related.flatMap((language) => [...language.areaIds]),
    )
    for (const language of related) language.related.push(script)
    script.related = related
    return script
  })
  const matchesAreaAndName = (entry) =>
    (selectedArea === null || entry.areaIds.has(selectedArea)) &&
    entry.name.toLocaleLowerCase('de').includes(normalizedNameQuery.value)
  const matches = (entry) => matchesAreaAndName(entry) && (!essentialOnly.value || entry.important)

  for (const entry of [...languages, ...scripts]) {
    entry.related = entry.related.filter(matchesAreaAndName).sort(byImportance)
  }

  return [
    { id: 'languages', label: 'Sprachen', relation: 'Schriften', entries: languages },
    { id: 'scripts', label: 'Schriften', relation: 'Sprachen', entries: scripts },
  ]
    .filter((section) => type.value === 'all' || type.value === section.id)
    .map((section) => ({ ...section, entries: section.entries.filter(matches).sort(byImportance) }))
}

const groups = computed(() => {
  if (layout.value !== 'areas') return [{ id: null, name: '', sections: sectionsFor(area.value) }]
  return atlas.value.areas
    .filter(({ id }) => area.value === null || area.value === id)
    .map((region) => ({ ...region, sections: sectionsFor(region.id) }))
})
const showConnections = computed(() => layout.value === 'links' && type.value === 'all')
const connections = computed(() => {
  const [languages, scripts] = sectionsFor(area.value).map((section) => section.entries)
  const visibleScriptIds = new Set(scripts.map(({ id }) => id))
  return [
    ...scripts.map((script) => ({ ...script, kind: 'Schrift' })),
    ...languages
      .filter((language) => !language.related.some(({ id }) => visibleScriptIds.has(id)))
      .map((language) => ({ ...language, kind: 'Sprache' })),
  ].sort(byImportance)
})
</script>

<template>
  <div class="atlas">
    <header>
      <h1 class="font-display">Sprachen &amp; Schriften</h1>
      <p>Entdecke Sprachen und Schriften aus Ischeroth nach Gebiet.</p>
    </header>

    <div v-if="loadFailed">
      <p role="alert">Sprachen und Schriften konnten nicht geladen werden.</p>
      <button type="button" class="app-button" @click="loadAtlas">Erneut laden</button>
    </div>
    <p v-else-if="!atlas" role="status">Sprachen und Schriften werden geladen …</p>
    <template v-else>
      <div class="app-panel filters">
        <label class="area-filter">
          <strong>Nach Gebiet filtern</strong>
          <select v-model="area" class="app-button">
            <option :value="null">Alle Gebiete</option>
            <option v-for="region in atlas.areas" :key="region.id" :value="region.id">
              {{ region.name }}
            </option>
          </select>
        </label>

        <label class="name-filter">
          <strong>Nach Namen filtern</strong>
          <input v-model="nameQuery" class="app-button" type="search" placeholder="z. B. Thyri" />
        </label>

        <fieldset>
          <legend>Einträge anzeigen</legend>
          <div class="choices">
            <button
              v-for="option in types"
              :key="option.id"
              type="button"
              class="app-button"
              :aria-pressed="type === option.id"
              @click="type = option.id"
            >
              {{ option.label }}
            </button>
            <button
              type="button"
              class="app-button"
              :aria-pressed="essentialOnly"
              @click="essentialOnly = !essentialOnly"
            >
              Essentiell
            </button>
          </div>
        </fieldset>
      </div>

      <fieldset>
        <legend>Entwurf wählen</legend>
        <div class="choices">
          <button
            v-for="option in layouts"
            :key="option.id"
            type="button"
            class="app-button"
            :aria-pressed="layout === option.id"
            @click="layout = option.id"
          >
            {{ option.label }}
          </button>
        </div>
      </fieldset>

      <section v-if="showConnections" aria-label="Verbindungen">
        <ul v-if="connections.length" class="connections">
          <li
            v-for="entry in connections"
            :key="`${entry.kind}-${entry.id}`"
            class="app-panel connection"
            :class="{ featured: entry.important }"
          >
            <div>
              <p class="entry-meta">
                {{ entry.kind }} · {{ entry.areas.join(', ') }}
                <template v-if="entry.important"> · Essentiell</template>
              </p>
              <h2 class="entry-name">{{ entry.name }}</h2>
              <p v-if="entry.description" class="entry-description">{{ entry.description }}</p>
            </div>
            <div class="connection-languages">
              <p class="entry-meta">
                Verknüpfte {{ entry.kind === 'Schrift' ? 'Sprachen' : 'Schriften' }}
              </p>
              <ul v-if="entry.related.length" class="related-list">
                <li
                  v-for="related in entry.related"
                  :key="related.id"
                  :class="{ 'featured-link': related.important }"
                >
                  {{ related.name }}
                </li>
              </ul>
              <p v-else>Keine erfasst</p>
            </div>
          </li>
        </ul>
        <p v-else>Keine Einträge für diese Auswahl.</p>
      </section>

      <div v-else class="groups" :class="{ 'area-groups': layout === 'areas' }">
        <section v-for="group in groups" :key="group.id" class="group">
          <h2 v-if="group.name" class="font-display">{{ group.name }}</h2>
          <div class="entry-columns">
            <section v-for="section in group.sections" :key="section.id" class="entry-section">
              <component :is="group.name ? 'h3' : 'h2'" class="font-display">
                {{ section.label }}
              </component>
              <ul v-if="section.entries.length" class="entries">
                <li
                  v-for="entry in section.entries"
                  :key="entry.id"
                  class="app-panel entry"
                  :class="{ featured: entry.important }"
                >
                  <div class="entry-heading">
                    <strong class="entry-name">{{ entry.name }}</strong>
                    <span v-if="entry.important" class="entry-meta">Essentiell</span>
                  </div>
                  <p v-if="entry.description" class="entry-description">{{ entry.description }}</p>
                  <p v-if="!group.name && entry.areas.length" class="entry-meta">
                    <strong>Wo</strong>
                    {{ entry.areas.join(', ') }}
                  </p>
                  <p v-if="entry.related.length" class="entry-meta">
                    <strong>{{ section.relation }}</strong>
                    {{ entry.related.map((related) => related.name).join(', ') }}
                  </p>
                </li>
              </ul>
              <p v-else>Keine Einträge für diese Auswahl.</p>
            </section>
          </div>
        </section>
      </div>
    </template>
  </div>
</template>

<style scoped>
.atlas,
.groups,
.group,
.entry-section,
.entries,
.connections {
  display: grid;
  gap: 0.75rem;
}

.atlas {
  gap: 1.25rem;
}

.filters {
  display: flex;
  flex-wrap: wrap;
  gap: 0.85rem 1.5rem;
  padding: 0.85rem;
}

.area-filter,
.name-filter {
  display: grid;
  gap: 0.35rem;
}

.name-filter input {
  max-inline-size: 100%;
  cursor: text;
}

fieldset {
  min-width: 0;
  padding: 0;
  border: 0;
}

legend {
  padding: 0;
  margin-bottom: 0.35rem;
}

legend,
strong,
.entry-heading {
  color: var(--color-heading);
  font-weight: 600;
}

.choices,
.related-list {
  display: flex;
  flex-wrap: wrap;
  gap: 0.35rem;
}

.entry-columns {
  display: grid;
  align-items: start;
  gap: 1rem;
}

.entries,
.connections,
.related-list {
  list-style: none;
  padding: 0;
}

.entry,
.connection {
  padding: 0.65rem 0.85rem;
}

.entry-heading {
  display: flex;
  align-items: baseline;
  flex-wrap: wrap;
  gap: 0.25rem 0.6rem;
}

.featured {
  border-inline-start: 3px solid var(--color-selection-accent);
}

.entry-meta {
  font-size: 0.85rem;
}

.entry-description {
  font-size: 1.25rem;
}

.entry-description,
.entry-heading + .entry-meta,
.entry-description + .entry-meta {
  margin-block-start: 0.4rem;
}

.area-groups .group {
  padding: 0.85rem;
  border: 1px solid var(--color-border);
  border-radius: 12px;
}

.area-groups .entries {
  gap: 0;
}

.area-groups .entry {
  border-radius: 0;
  border-block-start: 0;
}

.area-groups .entry:first-child {
  border-block-start: 1px solid var(--color-border);
}

.connection {
  display: grid;
  gap: 0.65rem;
}

.entry-name {
  font-size: 1.2rem;
  font-weight: 700;
  line-height: 1.3;
  color: var(--color-heading);
}

.connection-languages {
  border-inline-start: 1px solid var(--color-border-hover);
  padding-inline-start: 0.75rem;
}

.related-list li {
  padding: 0.15rem 0.5rem;
  border: 1px solid var(--color-border);
  border-radius: 6px;
}

.related-list .featured-link {
  font-weight: 600;
  border-color: var(--color-selection-accent);
}

@media (min-width: 700px) {
  .entry-columns,
  .connection {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .entry-section:only-child {
    grid-column: 1 / -1;
  }
}
</style>
