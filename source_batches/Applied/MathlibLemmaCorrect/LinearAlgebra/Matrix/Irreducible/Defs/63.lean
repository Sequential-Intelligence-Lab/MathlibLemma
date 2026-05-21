import Mathlib

/-- The support of a power of a nonnegative matrix is closed under path composition in its quiver. -/
lemma Matrix.pow_support_closed_under_paths
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R}
    (h_nonneg : ∀ i j, 0 ≤ A i j)
    (k : ℕ) :
    ∀ {i j l}, 0 < (A ^ k) i j →
      0 < (A ^ k) j l →
      0 < (A ^ (2 * k)) i l := by
  sorry
