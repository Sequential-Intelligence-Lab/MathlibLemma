import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_tendsto_in_weakTopology_seq
    [TopologicalSpace α] [MeasurableSingletonClass α] {x_n : ℕ → α} {x : α}
    (h : Tendsto x_n atTop (𝓝 x)) :
    Tendsto (fun n => (Measure.dirac (x_n n) : Measure α))
      atTop (𝓝 (Measure.dirac x)) := by
  sorry
