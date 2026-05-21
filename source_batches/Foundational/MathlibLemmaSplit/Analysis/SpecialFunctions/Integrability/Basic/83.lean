import Mathlib

lemma integrableOn_Icc_cpow_iff {s : ℂ} {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x : ℝ => (x : ℂ) ^ s) (Icc 0 t) ↔ -1 < s.re := by
  sorry
