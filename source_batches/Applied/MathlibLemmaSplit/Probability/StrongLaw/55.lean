
-/

/-! #### Measure / probability / truncation / integrability -/
lemma independence_of_sigmaAlgebras_of_indepFun
    {Ω} [MeasureSpace Ω] (X : ℕ → Ω → ℝ) :
    Pairwise fun i j => i ≠ j →
      MeasureTheory.Indep (MeasureTheory.sigma (X i))
                          (MeasureTheory.sigma (X j)) := by
  sorry
