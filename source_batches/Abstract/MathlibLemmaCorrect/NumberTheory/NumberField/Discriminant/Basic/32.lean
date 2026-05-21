import Mathlib

/-- Subfields of a fixed number field with bounded discriminant form a finite set. -/
lemma finite_subfields_of_discr_bdd
    (K : Type*) [Field K] [NumberField K] (N : ℕ) :
    {L : IntermediateField ℚ K // have _ : NumberField L := NumberField.subtype L
      |NumberField.discr L| ≤ N}.Finite := by
  sorry
