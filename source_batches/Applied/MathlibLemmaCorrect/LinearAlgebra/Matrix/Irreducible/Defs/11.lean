import Mathlib

/-- Nonnegativity is preserved under matrix multiplication over a `LinearOrderedRing`. -/
lemma Matrix.mul_nonneg
    {m n p R : Type*} [LinearOrderedRing R]
    (A : Matrix m n R) (B : Matrix n p R)
    (hA : ∀ i j, 0 ≤ A i j) (hB : ∀ i j, 0 ≤ B i j) :
    ∀ i j, 0 ≤ (A ⬝ B) i j := by
  sorry
