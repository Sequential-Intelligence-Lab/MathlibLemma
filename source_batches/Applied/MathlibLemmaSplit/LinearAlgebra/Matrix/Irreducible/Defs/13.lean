import Mathlib

/-- Strict positivity of one positive entry in each column is preserved under multiplication on the
left by a nonnegative matrix. -/
lemma Matrix.exists_pos_col_of_mul_left
    {m n p R : Type*} [LinearOrderedRing R]
    (A : Matrix m n R) (B : Matrix n p R)
    (hA : ∀ j, ∃ i, 0 < A i j)
    (hB : ∀ i j, 0 ≤ B i j) :
    ∀ j, ∃ k, 0 < (A ⬝ B) k j := by
  sorry
