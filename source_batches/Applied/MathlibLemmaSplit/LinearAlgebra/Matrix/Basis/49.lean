import Mathlib

lemma Basis.toMatrix_basis_change_involutive
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b₁ b₂ : Basis ι R M) :
  b₁.toMatrix b₂ ⬝ b₂.toMatrix b₁ = 1 := by
  sorry
