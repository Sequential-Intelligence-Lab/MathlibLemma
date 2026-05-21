
-/

/-! #### Measure / probability / truncation / integrability -/
lemma indepFun_truncation {α Ω} [MeasurableSpace Ω] {μ : Measure Ω}
    (X Y : Ω → ℝ) (A B : ℝ)
    (h : IndepFun X Y μ) :
    IndepFun (truncation X A) (truncation Y B) μ := by
  sorry
