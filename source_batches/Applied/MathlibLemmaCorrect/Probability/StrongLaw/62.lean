
-/

/-! #### Measure / probability / truncation / integrability -/
lemma simpleFunc_nearestPt_Lp_converges
    {Ω E} [MeasureSpace Ω]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (X : Ω → E) (hX : MemLp X p) :
    ∃ (φ : ℕ → MeasureTheory.SimpleFunc Ω E),
      (∀ n, MemLp (φ n) p) ∧
      Tendsto (fun n => eLpNorm (fun ω => X ω - φ n ω) p μ) atTop (𝓝 0) := by
  sorry

/-! #### Auxiliary inequalities and estimates for floors / powers -/
