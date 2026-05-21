import Mathlib


variable {Ω β γ ι ι' : Type*} {m : MeasurableSpace Ω}

open MeasureTheory
lemma hittingBtwn_eq_of_finite_no_gap
    [LinearOrder ι] [BoundedLattice ι]
    {u : ι → Ω → β} {s : Set β} {n m i : ι} {ω : Ω}
    (hfin : (Set.Icc n m).Finite)
    (hi : i ∈ Set.Icc n m)
    (hmin : ∀ j ∈ Set.Icc n i, u j ω ∉ s)
    (himem : u i ω ∈ s) :
    hittingBtwn u s n m ω = i := by
  sorry
