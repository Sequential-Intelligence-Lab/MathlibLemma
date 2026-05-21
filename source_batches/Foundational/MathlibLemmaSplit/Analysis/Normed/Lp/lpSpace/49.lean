import Mathlib

lemma lp.single_sum {α ι : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (i : α) (s : Finset ι) (f : ι → E i) :
    lp.single p i (∑ j ∈ s, f j) =
      ∑ j ∈ s, lp.single p i (f j) := by
  sorry
