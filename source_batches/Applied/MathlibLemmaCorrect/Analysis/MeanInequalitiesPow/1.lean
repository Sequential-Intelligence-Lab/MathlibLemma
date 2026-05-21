import Mathlib

lemma Real.strictConcaveOn_rpow {p : ℝ} (hp0 : 0 < p) (hp1 : p < 1) :
    StrictConcaveOn ℝ (Set.Ici (0 : ℝ)) (fun x => x ^ p) := by
  sorry
