import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_comp
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    [TopologicalSpace β] [TopologicalSpace γ]
    {u : ι → Ω → β} {f : β → γ} {t : Set γ} {n : ι}
    (hf : Continuous f) :
    hittingAfter (fun i ω => f (u i ω)) t n
      = hittingAfter u (f ⁻¹' t) n := by
  sorry
