import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_eq_iff_le_mem
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n m i : ι} {ω : Ω} :
    hittingBtwn u s n m ω = i ↔
      i ∈ Set.Icc n m ∧ u i ω ∈ s ∧
      (∀ j, j ∈ Set.Icc n i → u j ω ∉ s) := by
  sorry
