import Mathlib

lemma diag_smul_mul [Semiring R] [Semiring α] [SMul R α] [IsScalarTower R α α]
    (r : R) (A : Matrix n n α) :
    diag ((r • A) ⬝ A) = fun i => r • ∑ j, A i j * A j i := by
  sorry
