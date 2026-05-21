import Mathlib

open Real

lemma summable_nat_rpow_iff {p : ℝ} :
    Summable (fun n : ℕ => (n : ℝ) ^ p) ↔ p < -1 := by
  -- Shift the index using `summable_nat_add_1_iff` and compose with
  -- the existing `Real.summable_nat_rpow_iff`.
  simpa using
    ((summable_nat_add_1_iff (f := fun n : ℕ => (n : ℝ) ^ p)).symm.trans
      (Real.summable_nat_rpow_iff (p := p)))
