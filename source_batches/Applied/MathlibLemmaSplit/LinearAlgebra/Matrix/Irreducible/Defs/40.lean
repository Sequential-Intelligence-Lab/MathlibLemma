import Mathlib

/-- A primitive stochastic matrix has all entries bounded below by a positive constant in
sufficiently high powers. -/
lemma Matrix.IsPrimitive.exists_pos_lowerBound_pow_stochastic
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h_prim : A.IsPrimitive)
    (h_stoch : ∀ i, ∑ j, A i j = 1 ∧ ∀ j, 0 ≤ A i j) :
    ∃ N ε > (0 : ℝ), ∀ k ≥ N, ∀ i j, ε ≤ (A ^ k) i j := by
  sorry
