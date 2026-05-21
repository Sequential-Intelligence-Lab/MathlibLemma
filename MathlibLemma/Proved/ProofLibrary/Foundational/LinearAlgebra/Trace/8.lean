import Mathlib

lemma LinearMap.trace_comp_self
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M (f ∘ₗ f) =
      LinearMap.trace R M (f * f) := by
  -- On `Module.End R M`, multiplication is by definition composition.
  -- So `f * f` is definitionally `f ∘ₗ f`.
  have h : f ∘ₗ f = f * f := rfl
  simpa [h]
