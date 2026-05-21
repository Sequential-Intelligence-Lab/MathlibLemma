import Mathlib

lemma LinearMap.trace_restrict_scalars_injective
    {R S : Type*} [CommSemiring R] [CommSemiring S] [Algebra R S]
    {M : Type*} [AddCommMonoid M] [Module S M]
    [Module R M] [IsScalarTower R S M]
    [Module.Free S M] [Module.Finite S M]
    (f g : M →ₗ[S] M)
    (h : LinearMap.trace S M f = LinearMap.trace S M g) :
    (LinearMap.trace R M (f.restrictScalars R)) =
      LinearMap.trace R M (g.restrictScalars R) := by
  sorry
