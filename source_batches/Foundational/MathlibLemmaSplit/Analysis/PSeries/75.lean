import Mathlib

lemma Real.tendsto_sum_range_one_div_nat_succ_atTop_of_ge
    (a : ℕ) :
    Tendsto (fun n => ∑ i ∈ Finset.Icc a n, (1 / (i : ℝ))) atTop atTop := by
  sorry
