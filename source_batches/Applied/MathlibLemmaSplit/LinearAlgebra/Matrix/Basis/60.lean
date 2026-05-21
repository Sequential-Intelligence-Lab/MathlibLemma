import Mathlib

lemma Basis.toMatrix_mul_toMatrix_assoc
  {ι κ τ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι] [Fintype κ]
  (b₁ : Basis ι R M) (b₂ : Basis κ R M) (b₃ : τ → M) :
  b₁.toMatrix b₂ ⬝ b₂.toMatrix b₃ = b₁.toMatrix b₃ := by
  sorry
