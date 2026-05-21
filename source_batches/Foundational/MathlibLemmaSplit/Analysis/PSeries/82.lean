import Mathlib

lemma Real.summable_nat_rpow_inv_mul {p : ℝ} {α : Type*} [NormedRing α]
    (f : ℕ → α) (hf : Summable f) :
    Summable (fun n : ℕ => ((n + 1 : ℝ) ^ p)⁻¹ • f n) ↔ 1 < p := by
  sorry
