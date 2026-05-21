import Mathlib

lemma sqrt_pos_iff' {x : ℝ} :
    0 < √x ↔ 0 < x := by
  simpa using (Real.sqrt_pos : 0 < Real.sqrt x ↔ 0 < x)
