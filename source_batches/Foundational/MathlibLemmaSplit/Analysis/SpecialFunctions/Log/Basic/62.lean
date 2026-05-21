import Mathlib

lemma Real.tendsto_log_atBot_nhds_zero :
    Tendsto Real.log (Filter.nhdsWithin (0 : ℝ) {0}ᶜ) Filter.atBot := by
  sorry
