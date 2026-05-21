import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 85. Character of dual representation is complex conjugate in `ℂ`
lemma Representation.trace_dual_complex
    (G V : Type*) [Group G] [Fintype G]
    [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ G V) :
    True := by
  sorry
