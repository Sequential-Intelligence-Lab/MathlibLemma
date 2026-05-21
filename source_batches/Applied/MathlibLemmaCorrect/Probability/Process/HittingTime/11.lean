import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingAfter_id_eq
    [Preorder ι] [InfSet ι] {s : Set ι} {n : ι} :
    hittingAfter (fun i (_ : Ω) => i) s n
      = fun _ ↦ if h : ∃ j, n ≤ j ∧ j ∈ s
                then (sInf {i : ι | n ≤ i ∧ i ∈ s} : ι)
                else (⊤ : WithTop ι) := by
  sorry
