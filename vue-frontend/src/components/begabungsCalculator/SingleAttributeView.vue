<script setup>
import { computed } from 'vue'
import {
  MAX_BASE_ATTRIBUTE_VALUE,
  MIN_BASE_ATTRIBUTE_VALUE,
  useAttributeStore,
} from '@/stores/attributeStore'

const props = defineProps({
  attributeId: [String, Number],
  attributeShortName: String,
  attributeName: String,
  attributeValue: Number,
  increased: Number,
})

const store = useAttributeStore()
const currentValue = computed(() => store.getIncreasedValue(props.attributeId))
const baseValueOptions = Array.from(
  { length: MAX_BASE_ATTRIBUTE_VALUE - MIN_BASE_ATTRIBUTE_VALUE + 1 },
  (_, index) => MIN_BASE_ATTRIBUTE_VALUE + index,
)

function commitBaseValue(event) {
  const control = event.currentTarget
  const value = control.value === '' ? NaN : Number(control.value)
  const savedValue = store.setBaseValue(props.attributeId, value)
  control.value = savedValue ?? props.attributeValue
}
</script>

<template>
  <div class="app-panel attribute-info">
    <div class="attribute-header">
      <span class="attribute-name">{{ attributeName }} ({{ attributeShortName }})</span>
      <div class="attribute-values">
        <output
          class="current-value"
          :class="{ 'increased-value': increased > 0 }"
          :aria-label="`Aktueller Wert für ${attributeName}`"
          >{{ currentValue }}</output
        >
        <span
          class="base-value"
          :class="{ 'base-value-hidden': currentValue == null || currentValue === attributeValue }"
        >
          Basis {{ attributeValue }}
        </span>
      </div>
    </div>

    <div class="attribute-actions">
      <div class="action-group base-actions" role="group" aria-label="Basiswert">
        <span class="action-label" aria-hidden="true">Basiswert</span>
        <input
          class="app-button base-input"
          type="number"
          :min="MIN_BASE_ATTRIBUTE_VALUE"
          :max="MAX_BASE_ATTRIBUTE_VALUE"
          :value="attributeValue"
          :aria-label="`Basiswert für ${attributeName}`"
          @change="commitBaseValue"
          @keydown.enter.prevent="commitBaseValue"
        />
        <select
          class="app-button base-select"
          :value="attributeValue"
          :aria-label="`Basiswert für ${attributeName}`"
          @change="commitBaseValue"
        >
          <option v-for="value in baseValueOptions" :key="value" :value="value">
            {{ value }}
          </option>
        </select>
      </div>

      <div class="action-group talent-actions" role="group" aria-label="Begabung">
        <span class="action-label" aria-hidden="true">Begabung</span>
        <div class="action-buttons">
          <button
            type="button"
            class="app-button"
            :aria-pressed="increased === 1"
            @click="store.increaseAttribute(attributeId, 1)"
          >
            +
          </button>
          <button
            type="button"
            class="app-button"
            :aria-pressed="increased === 2"
            @click="store.increaseAttribute(attributeId, 2)"
          >
            ++
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.attribute-info {
  display: grid;
  gap: 0.75rem;
  padding: 0.85rem 1rem;
}

.attribute-header {
  display: flex;
  align-items: start;
  justify-content: space-between;
  gap: 0.75rem;
}

.attribute-name {
  color: var(--color-heading);
  font-weight: 600;
}

.attribute-values {
  display: grid;
  justify-items: end;
  font-variant-numeric: tabular-nums;
  white-space: nowrap;
}

.current-value {
  min-inline-size: 2ch;
  border-radius: 8px;
  padding-inline: 0.35rem;
  color: var(--color-heading);
  font-size: 1.75rem;
  font-weight: 700;
  line-height: 1.2;
  text-align: end;
}

.current-value.increased-value {
  color: var(--color-selection-accent);
}

.base-value,
.action-label {
  font-size: 0.85rem;
}

.base-value-hidden {
  visibility: hidden;
}

.attribute-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem 1rem;
}

.action-group {
  display: grid;
  gap: 0.25rem;
}

.base-actions {
  flex: 1 1 11.75rem;
  min-inline-size: 0;
}

.action-buttons {
  display: grid;
  gap: 0.25rem;
}

.base-input,
.base-select {
  inline-size: 100%;
  font: inherit;
}

.base-select {
  display: none;
}

@media (pointer: coarse) {
  .base-input {
    display: none;
  }

  .base-select {
    display: block;
  }
}

.talent-actions .action-buttons {
  grid-template-columns: repeat(2, 2.75rem);
}

.action-buttons .app-button {
  justify-content: center;
  padding-inline: 0.15rem;
}
</style>
