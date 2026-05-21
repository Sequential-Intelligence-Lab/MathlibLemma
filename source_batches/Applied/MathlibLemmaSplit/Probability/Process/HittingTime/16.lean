import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_compl_ge
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} :
    fun ω => hittingBtwn u s n m ω
      ≤ hittingBtwn u sᶜ n m ω ∨
      hittingBtwn u sᶜ n m ω = m := by
  sorry
