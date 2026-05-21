import Mathlib

/-- If `G` is a separator then `op G` is a coseparator. -/
lemma isCoseparator_op_of_isSeparator
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G) :
  IsCoseparator (Opposite.op G) := by
  sorry
