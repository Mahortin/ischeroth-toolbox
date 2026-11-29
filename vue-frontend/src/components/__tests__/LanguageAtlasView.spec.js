import { flushPromises, mount } from '@vue/test-utils'
import { expect, it, vi } from 'vitest'
import { fetchLanguageAtlas } from '@/services/languageAtlasService'
import LanguageAtlasView from '../languageAtlas/LanguageAtlasView.vue'

vi.mock('@/services/languageAtlasService', () => ({ fetchLanguageAtlas: vi.fn() }))

it('keeps area and type filters when switching layouts and shows shared scripts', async () => {
  const entries = (names) => names.map((name, index) => ({ id: index + 1, name }))
  const assignments = (rows) =>
    rows.map(([entryId, areaId, important]) => ({
      entryId,
      areaId,
      important,
    }))
  vi.mocked(fetchLanguageAtlas).mockResolvedValueOnce({
    areas: entries(['Land der Riesen', 'Amon', 'Tairam', 'Akadam']),
    languages: entries(['Thyri', 'Amonal', 'Wulnari', 'Meral', 'Rosella', 'Thalorai']),
    scripts: entries([
      'Thyri-Ikonografie',
      'Amonale-Linien',
      'Pachatal-Knoten',
      'Ilargia',
      'Malereien',
    ]),
    languageAreas: assignments([
      [1, 1, true],
      [1, 2, false],
      [2, 1, true],
      [2, 2, true],
      [3, 1, false],
      [4, 4, true],
      [5, 4, true],
      [6, 1, false],
    ]),
    scriptAreas: assignments([
      [1, 1, true],
      [2, 1, true],
      [3, 1, false],
      [4, 4, true],
    ]),
    languageScripts: [
      [1, 1],
      [2, 2],
      [3, 1],
      [3, 5],
      [4, 4],
      [5, 4],
      [6, 1],
    ].map(([languageId, scriptId]) => ({ languageId, scriptId })),
    languageRelations: [
      { languageId: 1, relatedLanguageId: 6, relationType: 'old' },
      { languageId: 4, relatedLanguageId: 5, relationType: 'close' },
    ],
  })
  const wrapper = mount(LanguageAtlasView)
  expect(wrapper.get('[role="status"]').text()).toContain('geladen')
  await flushPromises()
  const choose = (label) =>
    wrapper
      .findAll('button')
      .find((button) => button.text() === label)
      .trigger('click')
  const names = () => wrapper.findAll('.entry-heading strong').map((name) => name.text())
  const entry = (name) =>
    wrapper.findAll('.entry').find((card) => card.get('.entry-name').text() === name)

  expect(entry('Thyri').text()).toContain('Thalorai (älter)')
  expect(entry('Thalorai').text()).toContain('Thyri (jünger)')
  expect(entry('Meral').text()).toContain('Rosella (nah verwandt)')
  expect(entry('Rosella').text()).toContain('Meral (nah verwandt)')

  const thyriDetails = entry('Thyri').get('details')
  expect(thyriDetails.element.open).toBe(false)
  const toggleAll = wrapper.get('button.toggle-all-info')
  const panelStates = () => wrapper.findAll('details').map((panel) => panel.element.open)
  await toggleAll.trigger('click')
  expect(panelStates()).not.toContain(false)
  await toggleAll.trigger('click')
  expect(panelStates()).not.toContain(true)
  await thyriDetails.get('summary').trigger('click')
  expect(thyriDetails.element.open).toBe(true)
  expect(thyriDetails.text()).toContain('Land der Riesen, Amon')
  expect(thyriDetails.text()).toContain('Thyri-Ikonografie')
  expect(thyriDetails.text()).toContain('Thalorai (älter)')
  const scriptDetails = entry('Thyri-Ikonografie').get('details')
  expect(scriptDetails.element.open).toBe(false)
  await scriptDetails.get('summary').trigger('click')
  expect(scriptDetails.element.open).toBe(true)
  expect(scriptDetails.text()).toContain('Thyri, Thalorai, Wulnari')
  await toggleAll.trigger('click')
  expect(panelStates()).not.toContain(false)
  await toggleAll.trigger('click')
  expect(thyriDetails.element.open).toBe(false)
  expect(scriptDetails.element.open).toBe(false)
  await thyriDetails.get('summary').trigger('click')
  expect(thyriDetails.element.open).toBe(true)
  await thyriDetails.get('summary').trigger('click')
  expect(thyriDetails.element.open).toBe(false)

  const search = wrapper.get('input[type="search"]')
  await search.setValue(' tH ')
  expect(names()).toEqual(['Thyri', 'Thalorai', 'Thyri-Ikonografie'])
  await search.setValue('YrI')
  expect(names()).toEqual(['Thyri', 'Thyri-Ikonografie'])
  await search.setValue('xyz')
  expect(names()).toEqual([])
  await search.setValue('')

  expect(wrapper.findAll('option').map((option) => option.text())).toContain('Tairam')
  await wrapper.get('select').setValue('2')
  await choose('Sprachen')
  await choose('Essentiell')
  expect(names()).toEqual(['Amonal'])
  await choose('Essentiell')

  await wrapper.get('select').setValue('1')
  await choose('Schriften')
  expect(names()).toEqual(['Amonale-Linien', 'Thyri-Ikonografie', 'Malereien', 'Pachatal-Knoten'])
  await choose('Essentiell')
  expect(names()).toEqual(['Amonale-Linien', 'Thyri-Ikonografie'])
  expect(wrapper.text()).toContain('Thyri, Thalorai, Wulnari')

  await choose('Gebietsatlas')
  expect(wrapper.get('.group h2').text()).toBe('Land der Riesen')
  expect(wrapper.findAll('.entry-section')).toHaveLength(1)

  await choose('Beides')
  expect(names()).toEqual(['Amonal', 'Thyri', 'Amonale-Linien', 'Thyri-Ikonografie'])
  expect(wrapper.text()).toContain('Thyri, Thalorai, Wulnari')
  await choose('Essentiell')
  expect(names()).toContain('Wulnari')
  await wrapper.get('select').setValue('4')
  expect(names()).toEqual(['Meral', 'Rosella', 'Ilargia'])
  const ilargia = wrapper
    .findAll('.entry')
    .find((entry) => entry.get('.entry-name').text() === 'Ilargia')
  expect(ilargia.text()).toContain('Meral, Rosella')
  wrapper.unmount()
})
