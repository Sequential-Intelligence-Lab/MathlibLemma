import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_const_process_eq
    [ConditionallyCompleteLinearOrder ι] [InfSet ι]
    {x : β} {s : Set β} {n : ι} (hmem : x ∈ s) :
    hittingAfter (fun _ _ : Ω => x) s n = fun _ ↦ (n : WithTop ι) := by
  sorry
