import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 50. `ofMulAction` commutes with group homomorphisms
lemma Representation.ofMulAction_comp
    {k G H H' : Type*} [CommSemiring k] [Monoid G]
    [MulAction G H] [MulAction G H']
    (f : H → H') (hf : ∀ g x, f (g • x) = g • f x) :
    True := by
  sorry
