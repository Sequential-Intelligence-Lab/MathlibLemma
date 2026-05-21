import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 65. ofMulDistribMulAction faithful if action faithful
lemma Representation.ofMulDistribMulAction_faithful
    {M G : Type*} [Monoid M] [CommGroup G]
    [MulDistribMulAction M G]
    (h : ∀ m ≠ (1 : M), ∃ g, m • g ≠ g) :
    Function.Injective fun m : M => (Representation.ofMulDistribMulAction M G) m := by
  sorry
