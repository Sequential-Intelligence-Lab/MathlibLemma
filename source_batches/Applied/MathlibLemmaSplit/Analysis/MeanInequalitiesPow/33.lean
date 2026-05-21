import Mathlib

lemma Real.convexOn_log_rpow {p : ℝ} (hp1 : 1 ≤ p) :
    ConvexOn ℝ (Set.Ioi (0 : ℝ)) (fun x => Real.log (x ^ p)) := by
  sorry
