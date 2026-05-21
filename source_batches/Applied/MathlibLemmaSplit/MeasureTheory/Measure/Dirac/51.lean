import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_sum_over_fiber {ι : Type*} [Fintype ι]
    (f : ι → α) :
    (∑ i, Measure.dirac (f i)) =
      Measure.sum (fun x : Set.range f =>
        Measure.dirac (Classical.choose x.2)) := by
  sorry
