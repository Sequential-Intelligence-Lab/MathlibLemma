import Mathlib

lemma lp.single_sum_apply {α ι : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (s : Finset ι) (f : ι → E i) :
    (∑ j ∈ s, lp.single p i (f j)) i =
      ∑ j ∈ s, f j := by
  sorry
