import Mathlib

lemma integrableOn_Icc_rpow_iff {s t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x => x ^ s) (Icc (0 : ℝ) t) ↔ -1 < s := by
  sorry
