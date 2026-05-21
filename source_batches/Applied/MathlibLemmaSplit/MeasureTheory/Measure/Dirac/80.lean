import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_condKernel_eq_const
    {a : α} {μ : Measure β} :
    (Measure.dirac a).condKernel μ = fun _ => μ := by
  sorry
