import Mathlib

lemma Real.rpow_strictAntiOn_Ici {r : ℝ} (hr : r < 0) :
    StrictAntiOn (fun x : ℝ => x ^ r) (Set.Ici 0) := by
  sorry
