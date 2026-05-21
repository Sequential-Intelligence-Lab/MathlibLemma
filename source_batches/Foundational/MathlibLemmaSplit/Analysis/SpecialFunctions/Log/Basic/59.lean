import Mathlib

lemma Real.tendsto_log_atTop_iff_mul {f : ℝ → ℝ} :
    Tendsto (fun x => Real.log (f x)) Filter.atTop Filter.atTop ↔
      Tendsto (fun x => f x) Filter.atTop Filter.atTop := by
  sorry
