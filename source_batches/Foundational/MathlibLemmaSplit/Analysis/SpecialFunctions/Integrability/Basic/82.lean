import Mathlib

lemma integrableOn_Ioc_cpow_iff {s : ℂ} {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x : ℝ => (x : ℂ) ^ s) (Ioc 0 t) ↔ -1 < s.re := by
  sorry
