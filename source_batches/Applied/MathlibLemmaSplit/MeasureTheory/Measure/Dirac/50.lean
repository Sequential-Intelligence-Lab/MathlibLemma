import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_sum_countable_apply_singleton
    {ι : Type*} [Countable ι] (μ : ι → Measure α) (x : α) :
    (Measure.sum μ) {x} = ∑' i, μ i {x} := by
  sorry
