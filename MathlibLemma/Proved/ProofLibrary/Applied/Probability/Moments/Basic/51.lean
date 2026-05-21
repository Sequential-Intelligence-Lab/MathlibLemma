import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma mgf_symm_neg
    {Ω : Type*} [MeasurableSpace Ω] (μ : MeasureTheory.Measure Ω) (X : Ω → ℝ) :
    ProbabilityTheory.mgf (fun ω => -X ω) μ =
      fun t ↦ ProbabilityTheory.mgf (fun ω => X ω) μ (-t) := by
  have h_main : ProbabilityTheory.mgf (fun ω => -X ω) μ = fun t => ProbabilityTheory.mgf (fun ω => X ω) μ (-t) := by
    funext t
    have h₁ : (fun ω : Ω => Real.exp (t * (-X ω))) = (fun ω : Ω => Real.exp ((-t) * X ω)) := by
      funext ω
      have h₂ : t * (-X ω) = (-t) * X ω := by ring
      rw [h₂]
      <;> simp [Real.exp_neg]
    calc
      ProbabilityTheory.mgf (fun ω => -X ω) μ t = ∫ ω : Ω, Real.exp (t * (-X ω)) ∂μ := by rfl
      _ = ∫ ω : Ω, Real.exp ((-t) * X ω) ∂μ := by
        -- Use the fact that the functions are equal to show their integrals are equal
        rw [h₁]
      _ = ProbabilityTheory.mgf (fun ω => X ω) μ (-t) := by rfl
  exact h_main
