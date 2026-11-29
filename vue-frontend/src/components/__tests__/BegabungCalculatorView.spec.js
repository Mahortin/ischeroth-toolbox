import { mount } from '@vue/test-utils'
import { createPinia } from 'pinia'
import { expect, it } from 'vitest'
import BegabungCalculatorView from '../begabungsCalculator/BegabungCalculatorView.vue'
import { useAttributeStore } from '@/stores/attributeStore'
import { useSkillStore } from '@/stores/skillStore'

it('commits typed and selected base values and updates the effective attribute', async () => {
  const pinia = createPinia()
  const attributeStore = useAttributeStore(pinia)
  attributeStore.loadedAt = Date.now()
  useSkillStore(pinia).loadedAt = Date.now()
  attributeStore.attributes = [
    { id: 'Mu', name: 'Mut', shortName: 'Mu', value: 16, increased: 2 },
  ]

  const wrapper = mount(BegabungCalculatorView, { global: { plugins: [pinia] } })
  const input = wrapper.get('.base-input')
  const select = wrapper.get('.base-select')
  expect(select.element.value).toBe('16')
  expect(select.findAll('option').map((option) => Number(option.element.value))).toEqual([
    6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16,
  ])

  await input.setValue('99')
  expect(attributeStore.attributes[0].value).toBe(16)
  expect(input.element.value).toBe('16')

  input.element.value = '2'
  await input.trigger('keydown.enter')
  expect(input.element.value).toBe('6')
  expect(select.element.value).toBe('6')
  expect(wrapper.get('output').text()).toBe('8')

  await select.setValue('12')
  expect(attributeStore.attributes[0].value).toBe(12)
  expect(input.element.value).toBe('12')
  expect(wrapper.get('output').text()).toBe('14')

  await input.setValue('')
  expect(input.element.value).toBe('12')
  expect(attributeStore.attributes[0].value).toBe(12)
  wrapper.unmount()
})
