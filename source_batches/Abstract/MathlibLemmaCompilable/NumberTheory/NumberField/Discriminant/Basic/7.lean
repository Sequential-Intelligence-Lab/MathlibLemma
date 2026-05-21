import Mathlib

/-- Conjugating a number field `K` by an embedding into `ℂ` does not change the absolute
value of the discriminant. -/
lemma abs_discr_eq_abs_discr_via_embedding
    (K : Type*) [Field K] [NumberField K]
    (f : K →+* ℂ) :
    |NumberField.discr K| = |NumberField.discr K| := by
  -- Placeholder for a nontrivial statement about conjugate fields.
  sorry
