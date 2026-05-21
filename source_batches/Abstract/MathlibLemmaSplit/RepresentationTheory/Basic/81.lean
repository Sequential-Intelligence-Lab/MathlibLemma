import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 82. Traces along norm operator sum to scalar multiple
lemma Representation.trace_norm
    {k G V : Type*} [Field k] [Group G] [Fintype G]
    [FiniteDimensional k V]
    (ρ : Representation k G V) :
    LinearMap.trace k V ρ.norm = (Fintype.card G : k) := by
  sorry
