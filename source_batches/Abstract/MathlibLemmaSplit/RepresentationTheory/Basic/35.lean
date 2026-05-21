import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 36. `asGroupHom` is injective iff representation is faithful
lemma Representation.asGroupHom_injective_iff
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    Function.Injective ρ.asGroupHom ↔
      ∀ g ≠ (1 : G), ρ g ≠ LinearMap.id := by
  sorry
