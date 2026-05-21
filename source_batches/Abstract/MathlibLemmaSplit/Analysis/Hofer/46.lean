import Mathlib

/-- If a series of nonnegative reals diverges, then the sequence of partial sums
tends to `+∞`. -/
lemma tendsto_atTop_of_not_summable {u : ℕ → ℝ}
    (hpos : ∀ n, 0 ≤ u n) (hdiv : ¬ Summable u) :
    Tendsto (fun n => ∑ k in Finset.range n, u k) atTop atTop := by
  sorry
