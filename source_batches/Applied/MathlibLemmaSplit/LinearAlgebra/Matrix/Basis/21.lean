import Mathlib

lemma Basis.toMatrix_eq_iff
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v w : κ → M) :
  e.toMatrix v = e.toMatrix w ↔ v = w := by
  sorry
