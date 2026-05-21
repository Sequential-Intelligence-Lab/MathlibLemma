import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 77. Kernel dimension preserved under group action
lemma Representation.kernel_dim_preserved
    {k G V : Type*} [Field k] [Group G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V)
    (g : G) (f : V →ₗ[k] V) :
    FiniteDimensional.finrank k (LinearMap.ker (ρ g ∘ₗ f ∘ₗ ρ g⁻¹)) =
    FiniteDimensional.finrank k (LinearMap.ker f) := by
  sorry
