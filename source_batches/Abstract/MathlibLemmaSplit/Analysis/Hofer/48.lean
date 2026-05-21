import Mathlib

/-- In a normed group, the difference of partial sums of a summable series tends to zero. -/
lemma tendsto_partial_sum_diff_of_summable {G : Type*} [NormedGroup G]
    (a : ℕ → G) (h : Summable a) :
    Tendsto (fun n => ∑ k in Finset.range (n+1), a k - ∑ k in Finset.range n, a k) atTop (𝓝 0) := by
  sorry
