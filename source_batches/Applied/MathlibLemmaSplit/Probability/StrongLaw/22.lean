
-/

/-! #### Measure / probability / truncation / integrability -/
lemma Pairwise_indepFun_truncation {Ω} [MeasurableSpace Ω] {μ : Measure Ω}
    (X : ℕ → Ω → ℝ) (A : ℕ → ℝ)
    (hindep : Pairwise ((· ⟂ᵢ[μ] ·) on X)) :
    Pairwise ((· ⟂ᵢ[μ] ·) on fun n ω => truncation (X n) (A n) ω) := by
  sorry
