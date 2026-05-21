import Mathlib

lemma resolventSet.eq_empty_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    resolventSet R a = ∅ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  constructor
  · intro h r
    -- From `resolventSet R a = ∅` we get that `r` is not in the resolvent set
    have hn : r ∉ resolventSet R a := by simpa [h]
    -- Unfold the definition of `resolventSet` to obtain the desired statement
    simpa [resolventSet] using hn
  · intro h
    -- Use the standard characterization of an empty set
    apply Set.eq_empty_iff_forall_not_mem.mpr
    intro r
    -- From the hypothesis on units, we get that `r` is not in the resolvent set
    have h' := h r
    simpa [resolventSet] using h'
