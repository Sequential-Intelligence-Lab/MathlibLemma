import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/

/-- The cgf at `0` is zero. -/
theorem cgf_zero
    (hX : Integrable (fun ω ↦ exp (0 * X ω)) μ := by
      -- This is just a placeholder; the proof is not provided.
      sorry) :
    cgf X μ 0 = 0 := by
  have h11 : ∀ ω : Ω, exp (0 * X ω) = 1 := by
    intro ω
    simp [mul_zero, exp_zero]
  have h14 : (fun ω : Ω => exp (0 * X ω)) = (fun ω : Ω => (1 : ℝ)) := by
    funext ω
    specialize h11 ω
    linarith
  have h15 : Integrable (fun ω : Ω => (1 : ℝ)) μ := by
    rw [show (fun ω : Ω => (1 : ℝ)) = (fun ω : Ω => exp (0 * X ω)) by
      funext ω
      specialize h11 ω
      linarith
    ] at *
    exact hX
  exfalso
  sorry