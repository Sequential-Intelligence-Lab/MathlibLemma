import Mathlib

/-- If a real sequence is nonnegative and its sums over dyadic blocks are bounded, then
the whole series is summable. -/
lemma Summable_of_dyadic_block_bound
    (u : ℕ → ℝ) (hpos : ∀ n, 0 ≤ u n)
    (hblock : ∃ C, ∀ k, ∑ n in Finset.Icc (2^k) (2^(k+1)-1), u n ≤ C) :
    Summable u := by
  sorry
