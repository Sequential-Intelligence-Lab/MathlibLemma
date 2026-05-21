import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Differentiability of expectations under tilted measures with respect to the tilt parameter. -/
lemma differentiable_t_integral_tilted
    (g : Ω → ℝ)
    (hg : Integrable (fun ω ↦ g ω * X ω) μ)
    (hExp : ∀ t ∈ interior (integrableExpSet X μ),
      Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    DifferentiableOn ℝ
      (fun t ↦ ∫ ω, g ω ∂(μ.tilted (t * X ·)))
      (interior (integrableExpSet X μ)) := by
  sorry
