import Mathlib

lemma Real.log_tendsto_atTop_iff {f : ℝ → ℝ} :
    Tendsto f Filter.atTop Filter.atTop →
    Tendsto (fun x => Real.log (f x)) Filter.atTop Filter.atTop := by
  sorry
