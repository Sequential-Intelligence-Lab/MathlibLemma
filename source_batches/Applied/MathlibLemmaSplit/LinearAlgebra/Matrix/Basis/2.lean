import Mathlib

lemma Basis.toMatrix_comp_linear
  {ι κ : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [AddCommMonoid N] [Module R N]
  (e : Basis ι R M) (f : M →ₗ[R] N) (v : κ → M) :
  e.toMatrix (fun i ↦ f (v i)) =
    (Basis.toMatrix (e.map f) v) := by
  sorry
