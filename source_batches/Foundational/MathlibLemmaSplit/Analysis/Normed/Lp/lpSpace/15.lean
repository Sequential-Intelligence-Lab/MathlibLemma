import Mathlib

lemma lp.mem_iff {α : Type*} {E : α → Type*}
    [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (f : lp E p) :
    f ∈ lp E p ↔ True := by
  sorry
