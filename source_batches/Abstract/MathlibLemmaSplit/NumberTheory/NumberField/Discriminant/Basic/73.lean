import Mathlib

/-- A lemma stating that the compositum of two number fields with small discriminant
has bounded discriminant. -/
lemma discr_compositum_le
    (K L : Type*) [Field K] [Field L]
    [NumberField K] [NumberField L]
    (N : ℕ)
    (hK : |NumberField.discr K| ≤ N)
    (hL : |NumberField.discr L| ≤ N) :
    |NumberField.discr (K ⊗[ℚ] L)| ≤ N ^ 4 := by
  sorry
