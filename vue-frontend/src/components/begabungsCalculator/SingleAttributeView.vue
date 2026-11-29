<script setup>
import { computed } from 'vue'
import {
  MAX_BASE_ATTRIBUTE_VALUE,
  MIN_BASE_ATTRIBUTE_VALUE,
  useAttributeStore,
} from '@/stores/attributeStore'

const props = defineProps({
  attributeId: [String, Number],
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
  <li class="attribute-row">
    <span class="attribute-name">{{ attributeName }}</span>
    <div class="attribute-controls">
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
        <option v-for="value in baseValueOptions" :key="value" :value="value">{{ value }}</option>
      </select>
      <button
        v-for="bonus in [1, 2]"
        :key="bonus"
        type="button"
        class="app-button bonus"
        :aria-label="`Begabung +${bonus} für ${attributeName}`"
        :aria-pressed="increased === bonus"
        @click="store.increaseAttribute(attributeId, bonus)"
      >
        {{ '+'.repeat(bonus) }}
      </button>
      <output
        class="result-value"
        :class="{ 'increased-value': increased > 0 }"
        :aria-label="`Aktueller Wert für ${attributeName}`"
        >{{ currentValue }}</output
      >
    </div>
  </li>
</template>

<style scoped>
.attribute-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 0.3rem;
  padding: 0.15rem 0.4rem;
}

.attribute-row + .attribute-row {
  border-top: 1px solid var(--color-border);
}

.attribute-name {
  color: var(--color-heading);
  font-size: 0.875rem;
  font-weight: 600;
}

.attribute-controls {
  display: grid;
  flex: none;
  grid-template-columns: 3.1rem repeat(2, 2.25rem) 2.1rem;
  align-items: center;
  gap: 0.25rem;
  font-variant-numeric: tabular-nums;
}

.attribute-controls .app-button {
  min-width: 0;
  padding-inline: 0.25rem;
}

.bonus {
  justify-content: center;
}

.result-value {
  white-space: nowrap;
}

.base-select {
  display: none;
}

@media (prefers-color-scheme: dark) {
  .base-input {
    color-scheme: dark;
  }
}

@media (pointer: coarse) {
  .base-input {
    display: none;
  }

  .base-select {
    display: block;
  }
}

@media (pointer: fine) {
  @container (min-width: 19rem) {
    .attribute-row {
      padding: 0.25rem 0.65rem;
    }

    .attribute-controls {
      grid-template-columns: 4rem repeat(2, 2.5rem) 2.1rem;
      gap: 0.45rem;
    }

    .attribute-controls .base-input {
      padding-inline: 0.5rem;
    }
  }

  @container (min-width: 22rem) {
    .attribute-controls {
      grid-template-columns: 4.5rem repeat(2, 2.75rem) 2.1rem;
      gap: 0.6rem;
    }
  }
}
</style>
