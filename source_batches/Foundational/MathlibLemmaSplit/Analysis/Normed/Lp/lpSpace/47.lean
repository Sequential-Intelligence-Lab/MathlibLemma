import Mathlib

lemma lp.single_injective {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) :
    Function.Injective (lp.single p i : E i → lp E p) := by
  sorry
