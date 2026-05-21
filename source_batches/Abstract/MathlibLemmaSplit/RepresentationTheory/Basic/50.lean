import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 51. ofMulAction preserves finite support
lemma Representation.ofMulAction_support
    {k G H : Type*} [CommSemiring k] [Monoid G]
    [MulAction G H] (g : G) (x : H →₀ k) :
    (Representation.ofMulAction k G H g x).support = x.support.map
      ⟨fun h => g • h, by intro; simp⟩ := by
  sorry
