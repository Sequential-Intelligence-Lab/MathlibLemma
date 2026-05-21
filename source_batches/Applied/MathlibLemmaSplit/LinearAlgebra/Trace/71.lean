import Mathlib

lemma LinearMap.trace_pos_of_posDef
    {R : Type*} [IsROrC R]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace R M]
    [FiniteDimensional R M]
    (f : M →ₗ[R] M)
    (hf : ∀ x ≠ 0, 0 < ⟪f x, x⟫_R) :
    0 < LinearMap.trace R M f := by
  sorry
