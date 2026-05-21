import Mathlib

/-- A nonnegative real sequence with divergent sum must have a subsequence tending to `0`. -/
lemma exists_subseq_tendsto_zero_of_sum_infinite {u : ℕ → ℝ}
    (hpos : ∀ n, 0 ≤ u n) (hdiv : ¬ Summable u) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun n => u (φ n)) atTop (𝓝 0) := by
  sorry
