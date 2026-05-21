import Mathlib

lemma Real.tendsto_sum_range_one_div_nat_succ_atTop_iff :
    Tendsto (fun n => ∑ i ∈ Finset.range n, (1 / (i + 1 : ℝ))) atTop atTop := by
  sorry
