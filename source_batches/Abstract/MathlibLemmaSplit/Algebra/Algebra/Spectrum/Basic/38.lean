import Mathlib

lemma spectrum.center_subset
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [DecidableEq A]
    (a : A) :
    spectrum R a ⊆ {r : R | algebraMap R A r ∈ Subsemiring.center A} := by
  sorry
