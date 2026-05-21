import Mathlib

lemma LinearMap.trace_mul_aeval_eq
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (p : Polynomial R) :
    LinearMap.trace R M (Polynomial.aeval f p) =
      Polynomial.eval₂ (fun r => r * LinearMap.trace R M (LinearMap.id)) f p := by
  sorry
