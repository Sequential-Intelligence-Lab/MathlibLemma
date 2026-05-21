
-/

/-! #### Measure / probability / truncation / integrability -/
lemma tendsto_floor_pow_inv_mul {c : ℝ} (hc : 1 < c) :
    Tendsto (fun n : ℕ => (⌊c^n⌋₊ : ℝ)⁻¹ * c^n) atTop (𝓝 1) := by
  sorry
