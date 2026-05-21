import Mathlib

lemma Basis.toMatrix_injective_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Injective (e.toMatrix : (κ → M) → Matrix ι κ R) := by
  sorry
