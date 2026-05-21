import Mathlib

lemma Basis.toMatrix_congr_left
  {ι ι' κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M]
  (e₁ e₂ : Basis ι R M) (v : κ → M) (h : e₁ = e₂) :
  e₁.toMatrix v = e₂.toMatrix v := by
  sorry
