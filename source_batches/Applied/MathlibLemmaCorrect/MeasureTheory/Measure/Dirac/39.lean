import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_prod_right (μ : Measure α) {b : β}
    [MeasurableSingletonClass β] :
    μ ⊗ₘ Measure.dirac b = μ.map (fun a => (a, b)) := by
  sorry
