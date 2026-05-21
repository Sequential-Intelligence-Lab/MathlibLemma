import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_compl_ge
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι] [InfSet ι]
    {u : ι → Ω → β} {s : Set β} {n : ι} :
    (∀ ω, hittingAfter u s n ω ≤ hittingAfter u sᶜ n ω) ∨
    (∀ ω, hittingAfter u sᶜ n ω = ⊤) := by
  sorry
