import Mathlib

lemma Matrix.rank_eq_card_pivot_positions {R m n} [Field R] [Fintype m] [Fintype n]
    (A : Matrix m n R) :
    ∃ P : Matrix m m R, ∃ Q : Matrix n n R,
      IsUnit P.det ∧ IsUnit Q.det ∧
      (P * A * Q).rank =
        Fintype.card {ij : m × n // (P * A * Q) ij.1 ij.2 ≠ 0 ∧
                                    ∀ j < ij.2, (P * A * Q) ij.1 j = 0} := by
  sorry
