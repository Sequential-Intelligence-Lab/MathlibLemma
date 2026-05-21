import Mathlib

lemma Real.summable_one_div_natCast_iff_not_tendsto_atTop :
    ¬ Summable (fun n => 1 / (n : ℝ)) ↔
      Tendsto (fun n => ∑ i ∈ Finset.range n, (1 / (i + 1 : ℝ))) atTop atTop := by
  sorry
