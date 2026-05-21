import Mathlib

lemma Real.tendsto_log_atTop_iff {l : Filter ℝ} :
    Tendsto Real.log l Filter.atTop ↔
      Tendsto (fun x => Real.exp x) Filter.atTop l := by
  sorry
