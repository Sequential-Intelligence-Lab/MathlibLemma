import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma centralMoment_zero_mean
    {Ω : Type*} {m : MeasurableSpace Ω}
    (X : Ω → ℝ) {p : ℕ} (μ : MeasureTheory.Measure Ω)
    (hμ : ∫ x : Ω, X x ∂μ = 0) :
    ProbabilityTheory.centralMoment X p μ =
      ProbabilityTheory.moment X p μ := by
  have h1 : ProbabilityTheory.centralMoment X p μ = ∫ x : Ω, (X x - ∫ x : Ω, X x ∂μ) ^ p ∂μ := by
    rfl
  
  have h2 : ProbabilityTheory.moment X p μ = ∫ x : Ω, (X x) ^ p ∂μ := by
    rfl
  
  have h3 : ∫ x : Ω, (X x - ∫ x : Ω, X x ∂μ) ^ p ∂μ = ∫ x : Ω, (X x) ^ p ∂μ := by
    have h4 : ∫ x : Ω, (X x - ∫ x : Ω, X x ∂μ) ^ p ∂μ = ∫ x : Ω, (X x - 0) ^ p ∂μ := by
      congr
      ext x
      rw [hμ]
      <;> simp
    rw [h4]
    have h5 : ∫ x : Ω, (X x - 0) ^ p ∂μ = ∫ x : Ω, (X x) ^ p ∂μ := by
      congr
      ext x
      ring_nf
    rw [h5]
  
  have h_main : ProbabilityTheory.centralMoment X p μ = ProbabilityTheory.moment X p μ := by
    rw [h1, h2]
    rw [h3]
  
  exact h_main