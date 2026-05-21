import Mathlib

lemma Basis.toMatrix_congr_right
  {ι ι' κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v₁ v₂ : κ → M) (h : v₁ = v₂) :
  e.toMatrix v₁ = e.toMatrix v₂ := by
  sorry
