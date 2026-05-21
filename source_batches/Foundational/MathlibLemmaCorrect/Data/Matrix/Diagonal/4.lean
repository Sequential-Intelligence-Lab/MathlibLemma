import Mathlib

lemma diagonal_comp_congr [Zero α] [DecidableEq n] {d : n → α} {e₁ e₂ : m → n}
    (he : ∀ i, e₁ i = e₂ i) :
    (diagonal d).submatrix e₁ e₁ = (diagonal d).submatrix e₂ e₂ := by
  sorry
