import Mathlib

lemma Real.rpow_antitoneOn_Icc {r : ℝ} (hr : r ≤ 0) :
    AntitoneOn (fun x : ℝ => x ^ r) (Set.Icc 0 1) := by
  sorry
