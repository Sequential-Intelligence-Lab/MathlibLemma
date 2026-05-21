import Mathlib

lemma Basis.toMatrix_eq_zero_iff
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] (e : Basis ι R M) (v : κ → M) :
  e.toMatrix v = 0 ↔ (∀ j, v j = 0) := by
  sorry
