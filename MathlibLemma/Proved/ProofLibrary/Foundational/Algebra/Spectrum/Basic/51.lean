import Mathlib

lemma spectrum.eq_univ_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = Set.univ ↔ ∀ r : R, ¬ IsUnit (algebraMap R A r - a) := by
  constructor
  · intro h r
    -- From equality to membership in the spectrum
    have hr_spec : r ∈ spectrum R a := by
      have : r ∈ (Set.univ : Set R) := trivial
      simpa [h] using this
    -- Unfold the definition of `spectrum`
    simpa [spectrum] using hr_spec
  · intro h
    -- Prove set equality by extensionality
    ext r
    constructor
    · intro _; trivial
    · intro _
      have hr : ¬ IsUnit (algebraMap R A r - a) := h r
      simpa [spectrum] using hr
