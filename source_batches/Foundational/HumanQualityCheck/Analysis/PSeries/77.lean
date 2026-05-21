import Mathlib

lemma Real.summable_one_div_natCast_iff_not_tendsto_atTop :
    (¬ Summable (fun n : ℕ => 1 / (n : ℝ))) ↔
      Filter.Tendsto
        (fun n => ∑ i ∈ Finset.range n, (1 / (i + 1 : ℝ)))
        Filter.atTop
        Filter.atTop := by
  have hshift :
      Summable (fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ)) ↔ Summable (fun n : ℕ => 1 / (n : ℝ)) := by
    simpa using (summable_nat_add_iff (f := fun n : ℕ => 1 / (n : ℝ)) 1)

  have hnotshift :
      (¬ Summable (fun n : ℕ => 1 / (n : ℝ))) ↔ ¬ Summable (fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ)) := by
    simpa using (not_congr hshift).symm

  have htend :
      (¬ Summable (fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ))) ↔
        Filter.Tendsto (fun n : ℕ => ∑ i ∈ Finset.range n, (1 / (i + 1 : ℝ))) Filter.atTop Filter.atTop := by
    simpa using
      (not_summable_iff_tendsto_nat_atTop_of_nonneg
        (f := fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)))
        (by intro n; positivity))

  exact hnotshift.trans htend
