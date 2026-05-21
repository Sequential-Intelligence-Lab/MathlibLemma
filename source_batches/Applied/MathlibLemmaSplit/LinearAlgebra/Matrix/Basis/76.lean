import Mathlib

lemma Basis.toMatrix_map_linearEquiv
  {ι : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N]
  (eM : Basis ι R M) (eN : Basis ι R N)
  (f : M ≃ₗ[R] N) (v : ι → M) :
  eN.toMatrix (fun i ↦ f (v i)) =
    LinearMap.toMatrix eM eN f ⬝ eM.toMatrix v := by
  sorry
