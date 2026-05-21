import Mathlib

lemma integrableOn_Ioo_cpow_abs_iff {s : ℂ} {t : ℝ} (ht : 0 < t) :
    IntegrableOn (fun x : ℝ => Complex.abs ((x : ℂ) ^ s)) (Ioo 0 t) ↔ -1 < s.re := by
  sorry
