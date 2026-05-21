
-/

/-! #### Measure / probability / truncation / integrability -/
lemma strong_law_Lp_zero_mean
    {Ω} [MeasureSpace Ω]
    {E} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    [MeasurableSpace E] [BorelSpace E]
    {p : ℝ≥0∞} (hp : 1 ≤ p) (hp' : p ≠ ∞)
    (X : ℕ → Ω → E) (hmean : 𝔼[X 0] = (0 : E))
    (hℒp : MemLp (X 0) p)
    (hindep : Pairwise (IndepFun on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0)) :
    Tendsto (fun n => eLpNorm (fun ω => (n : ℝ)⁻¹ • (∑ i ∈ Finset.range n, X i ω)) p) atTop (𝓝 0) := by
  sorry

/-! #### Asymptotics / sequences / Cesàro -/
