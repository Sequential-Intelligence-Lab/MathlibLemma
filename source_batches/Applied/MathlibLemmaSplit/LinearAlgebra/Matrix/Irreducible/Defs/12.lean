import Mathlib

/-- Strict positivity of one positive entry in each row is preserved under multiplication on the
right by a nonnegative matrix. -/
lemma Matrix.exists_pos_row_of_mul_right
    {m n p R : Type*} [LinearOrderedRing R]
    (A : Matrix m n R) (B : Matrix n p R)
    (hA : ∀ i, ∃ j, 0 < A i j)
    (hB : ∀ i j, 0 ≤ B i j) :
    ∀ i, ∃ k, 0 < (A ⬝ B) i k := by
  sorry
