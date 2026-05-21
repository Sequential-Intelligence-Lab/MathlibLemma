
-/

/-! #### Measure / probability / truncation / integrability -/
lemma isLittleO_ceil_pow {c : ℝ} (hc : 1 < c) :
    (fun n : ℕ => (⌈c^n⌉₊ : ℝ) - c^n) =o[atTop] fun n : ℕ => c^n := by
  sorry
