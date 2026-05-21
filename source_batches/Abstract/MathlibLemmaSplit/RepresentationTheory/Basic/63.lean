import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 64. ofDistribMulAction is faithful if the action is faithful
lemma Representation.ofDistribMulAction_faithful
    {k G A : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid A] [Module k A]
    [DistribMulAction G A] [SMulCommClass G k A]
    (h : ∀ g ≠ (1 : G), ∃ a, g • a ≠ a) :
    Function.Injective fun g : G => (Representation.ofDistribMulAction k G A) g := by
  sorry
