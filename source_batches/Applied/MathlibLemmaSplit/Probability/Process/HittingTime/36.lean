import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_const_process_eq_top
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {x : β} {s : Set β} {n : ι} (hmem : x ∉ s) :
    hittingAfter (fun _ _ : Ω => x) s n = fun _ ↦ (⊤ : WithTop ι) := by
  sorry
