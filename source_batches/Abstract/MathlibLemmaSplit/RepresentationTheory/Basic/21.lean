import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 22. Norm is idempotent
lemma Representation.norm_idempotent
    {k G V : Type*} [CommSemiring k] [Group G] [Fintype G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    ρ.norm ∘ₗ ρ.norm = ρ.norm := by
  sorry
