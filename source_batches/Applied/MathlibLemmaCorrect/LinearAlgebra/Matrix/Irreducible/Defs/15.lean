import Mathlib

/-- If all diagonal entries of a nonnegative matrix are strictly positive, then all diagonal entries
of a sufficiently large power are strictly positive. -/
lemma Matrix.exists_pow_diag_pos_of_diag_pos
    {n R : Type*} [LinearOrderedRing R]
    (A : Matrix n n R)
    (hA : ∀ i j, 0 ≤ A i j)
    (hdiag : ∀ i, 0 < A i i) :
    ∃ k > 0, ∀ i, 0 < (A ^ k) i i := by
  sorry
