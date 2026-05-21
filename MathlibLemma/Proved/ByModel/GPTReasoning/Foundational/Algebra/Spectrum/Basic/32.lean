import Mathlib

/-- Two elements have the same spectrum if and only if they have the same resolvent set,
i.e., `r - a` is a unit if and only if `r - b` is a unit for all `r`. -/
lemma spectrum.eq_of_isUnit_sub_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    {a b : A}
    (h : ∀ r : R, IsUnit (algebraMap R A r - a) ↔ IsUnit (algebraMap R A r - b)) :
    spectrum R a = spectrum R b := by
  ext r
  simp [spectrum, resolventSet, h r]
