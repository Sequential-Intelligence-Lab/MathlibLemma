import Mathlib

lemma Basis.toMatrix_map_comp_symm
  {ι : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N]
  (b : Basis ι R M) (f : M ≃ₗ[R] N) (v : ι → M) :
  (b.map f).toMatrix (f ∘ v) = b.toMatrix v := by
  sorry
