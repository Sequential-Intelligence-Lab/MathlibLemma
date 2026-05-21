import Mathlib

lemma Basis.toMatrix_surjective_family
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Surjective (e.toMatrix : (ι → M) → Matrix ι ι R) := by
  sorry
