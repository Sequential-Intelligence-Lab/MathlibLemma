import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_comp_congr
  [Zero α] [DecidableEq n]
  {d : n → α} {e₁ e₂ : m → n}
  (he : ∀ i, e₁ i = e₂ i) :
  (Matrix.diagonal d).submatrix e₁ e₁ = (Matrix.diagonal d).submatrix e₂ e₂ := by
  -- We use the fact that the submatrix of a diagonal matrix is determined by the indices selected.
  -- Since e₁ and e₂ are the same, the submatrices will be the same.
  ext i j
  simp [Matrix.submatrix_apply, he]
  -- The above line simplifies the expression by applying the definition of submatrix and the given equality of indices.
  -- This shows that each entry of the submatrices is the same, hence the submatrices are equal.
  <;> aesop