import Mathlib

lemma lp.single_tendsto_zero_atTop
    {α : Type*} {E : α → Type*}
    [DecidableEq α] [Infinite α] [∀ i, NormedAddCommGroup (E i)]
    {p : ℝ≥0∞} (x : ∀ i, E i) :
    Tendsto (fun n : Finset α => ∑ i ∈ n, lp.single p i (x i)) atTop (𝓝 x) := by
  sorry
