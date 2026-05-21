import Mathlib

lemma LinearMap.trace_basisChange
    {R : Type*} [CommSemiring R]
    {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (b : Basis ι R M) (c : Basis κ R M) (f : M →ₗ[R] M) :
    Matrix.trace (LinearMap.toMatrix b b f) =
      Matrix.trace (LinearMap.toMatrix c c f) := by
  sorry
