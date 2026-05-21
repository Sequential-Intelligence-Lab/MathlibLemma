import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 48. asAlgebraHom is injective for faithful representation
lemma Representation.asAlgebraHom_injective
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (hρ : Function.Injective fun g : G => ρ g) :
    Function.Injective ρ.asAlgebraHom := by
  sorry
