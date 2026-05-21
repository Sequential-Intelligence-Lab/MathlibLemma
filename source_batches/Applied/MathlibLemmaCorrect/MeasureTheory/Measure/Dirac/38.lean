import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_prod_left {a : α} (μ : Measure β)
    [MeasurableSingletonClass α] :
    Measure.dirac a ⊗ₘ μ = μ.map (fun b => (a, b)) := by
  sorry
