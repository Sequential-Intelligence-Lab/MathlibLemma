import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_sum_finite {ι : Type*} [Fintype ι] (a : ι → α) :
    (∑ i, Measure.dirac (a i)) (Set.univ : Set α) = (Fintype.card ι) := by
  classical
  -- Turn sum of measures into sum of their values, then simplify each value
  -- and finally sum the constant `1` over the finite index type.
  simpa [Finset.sum_apply, Finset.card_univ]
