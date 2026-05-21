import Mathlib

/-- Entrywise nonnegativity is preserved under taking powers of a square matrix. -/
lemma Matrix.pow_nonneg
    {n R : Type*} [LinearOrderedRing R]
    (A : Matrix n n R)
    (hA : ∀ i j, 0 ≤ A i j) :
    ∀ k i j, 0 ≤ (A ^ k) i j := by
  sorry
