import Mathlib

lemma Basis.toMatrix_basis_change_assoc
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b₁ b₂ b₃ : Basis ι R M) :
  b₁.toMatrix b₂ ⬝ b₂.toMatrix b₃ =
    b₁.toMatrix b₃ := by
  sorry
