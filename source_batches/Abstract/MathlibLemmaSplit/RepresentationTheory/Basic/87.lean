import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 88. Representation isomorphism induces `G`-equivariant linear equivalence
lemma Representation.equiv_equivariant
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W)
    (e : V ≃ₗ[k] W)
    (h : ∀ g, e ∘ₗ ρV g = ρW g ∘ₗ e) :
    True := by
  sorry
