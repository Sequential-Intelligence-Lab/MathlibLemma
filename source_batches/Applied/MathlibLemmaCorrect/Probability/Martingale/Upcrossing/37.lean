import Mathlib

lemma upcrossingStrat_sum_le_total_variation
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ} (ω : Ω) :
    |∑ k ∈ Finset.range N, upcrossingStrat a b f N k ω * (f (k+1) ω - f k ω)| ≤
      ∑ k ∈ Finset.range N, |f (k+1) ω - f k ω| := by
  sorry
