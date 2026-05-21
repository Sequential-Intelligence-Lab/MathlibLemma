import Mathlib

lemma Basis.toMatrix_map_comp
  {ι : Type*} {R M N P : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N]
  [AddCommMonoid P] [Module R P]
  (bM : Basis ι R M) (f : M ≃ₗ[R] N) (g : N ≃ₗ[R] P) (v : ι → P) :
  (bM.map (g.trans f)).toMatrix v =
    bM.toMatrix (f.symm ∘ g.symm ∘ v) := by
  sorry
