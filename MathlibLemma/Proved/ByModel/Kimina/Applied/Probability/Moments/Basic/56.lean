import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-! ### Brainstormed lemmas about `moment` -/
theorem mgf_eq_one_of_zero
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.Measure Ω) [MeasureTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} :
    ProbabilityTheory.mgf X μ 0 = 1 := by
  have h1 : ProbabilityTheory.mgf X μ 0 = ∫ ω : Ω, Real.exp (0 * X ω) ∂μ := by
    simp [ProbabilityTheory.mgf]
  rw [h1]
  have h2 : ∫ ω : Ω, Real.exp (0 * X ω) ∂μ = 1 := by
    have h3 : ∀ ω : Ω, Real.exp (0 * X ω) = (1 : ℝ) := by
      intro ω
      simp
    have h4 : ∫ ω : Ω, Real.exp (0 * X ω) ∂μ = ∫ ω : Ω, (1 : ℝ) ∂μ := by
      congr
      funext ω
      exact h3 ω
    rw [h4]
    simp
    all_goals
      try { 
        have h5 : μ Set.univ = 1 := by
          exact MeasureTheory.IsProbabilityMeasure.measure_univ
        rw [h5]
        all_goals norm_num
      }
  exact h2