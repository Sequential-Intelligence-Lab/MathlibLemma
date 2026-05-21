import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_congr'
    {α} {n : Type _} [Zero α] [DecidableEq n]
    (d₁ d₂ : n → α)
    (h : d₁ = d₂) :
    Matrix.diagonal d₁ = (Matrix.diagonal d₂ : Matrix n n α) := by
  ext i j
  -- We need to show that for all i, j, the (i, j)-th element of diag(d₁) is equal to the (i, j)-th element of diag(d₂).
  rw [Matrix.diagonal_apply]
  -- By the definition of diag(d), the (i, j)-th element is d[i] if i = j, and 0 otherwise.
  rw [Matrix.diagonal_apply]
  -- Since d₁ = d₂, we have d₁[i] = d₂[i] for all i.
  -- Therefore, if i = j, diag(d₁)[i, j] = d₁[i] = d₂[i] = diag(d₂)[i, j].
  -- If i ≠ j, diag(d₁)[i, j] = 0 = diag(d₂)[i, j].
  <;> simp_all