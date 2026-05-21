import Mathlib

lemma integrableOn_Ioc_rpow_iff {s t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x => x ^ s) (Ioc (0 : ℝ) t) ↔ -1 < s := by
  sorry
