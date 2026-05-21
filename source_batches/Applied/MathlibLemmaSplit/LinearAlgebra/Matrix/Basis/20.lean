import Mathlib

lemma Basis.toMatrix_of_subsingleton_index
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [Subsingleton ι] [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) :
  e.toMatrix v = 0 := by
  sorry
