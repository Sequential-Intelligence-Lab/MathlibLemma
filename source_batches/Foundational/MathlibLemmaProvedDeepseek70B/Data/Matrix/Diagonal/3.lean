import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_congr [Zero α] [DecidableEq n] {d₁ d₂ : n → α}
    (h : ∀ i, d₁ i = d₂ i) : Matrix.diagonal d₁ = Matrix.diagonal d₂ := by
  -- Use the extensionality principle to show that two matrices are equal if their corresponding entries are equal.
  ext i j
  -- Consider the cases where i = j and i ≠ j.
  by_cases h' : i = j
  -- Case 1: i = j
  -- If i = j, then the entries are on the diagonal, and we use the given equality of diagonal entries.
  simp_all [Matrix.diagonal]
  -- Case 2: i ≠ j
  -- If i ≠ j, then the entries are off-diagonal, and both matrices have zero in these positions.
  simp_all [Matrix.diagonal]
  -- Since the off-diagonal entries are zero in both matrices, the corresponding entries are equal.
  <;> aesop