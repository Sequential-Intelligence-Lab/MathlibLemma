import Mathlib

lemma spectrum.eq_empty_iff_isUnit_subsingleton
    {R A : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a = ∅ ↔ (∀ r : R, IsUnit (algebraMap R A r - a)) := by
  classical
  constructor
  · intro h r
    -- From equality with ∅, r is not in the spectrum
    have : r ∉ (∅ : Set R) := by simp
    have hnot : r ∉ spectrum R a := by
      simpa [h] using this
    -- Unfold the definition of the spectrum and remove double negation
    have : ¬ ¬ IsUnit (algebraMap R A r - a) := by
      simpa [spectrum] using hnot
    exact not_not.mp this
  · intro h
    -- Show that no r is in the spectrum
    apply Set.eq_empty_iff_forall_notMem.mpr
    intro r
    have hr : IsUnit (algebraMap R A r - a) := h r
    -- Goal: r ∉ spectrum R a, i.e. ¬ r ∈ spectrum R a
    -- This is ¬ ¬ IsUnit (algebraMap R A r - a) by definition
    have : ¬ ¬ IsUnit (algebraMap R A r - a) := not_not.mpr hr
    simpa [spectrum] using this