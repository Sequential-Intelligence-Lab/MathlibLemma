import Mathlib

lemma Real.log_add_one_asymptotics :
    (fun x : ℝ => Real.log (x + 1) - Real.log x) =o[Filter.atTop] (fun _ => 1) := by
  sorry
