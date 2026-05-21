import Mathlib

lemma Basis.toMatrix_comp_constr
  {ι κ : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N] [Fintype ι]
  (e : Basis ι R M) (f : M →ₗ[R] N) (v : κ → M) :
  e.toMatrix (fun j ↦ f (v j)) =
    LinearMap.toMatrix e e (f.comp (e.constr _ v)) := by
  sorry
