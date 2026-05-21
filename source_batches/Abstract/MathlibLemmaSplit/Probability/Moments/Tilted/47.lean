import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The mean under the tilted measure can be expressed as a ratio of expectations. -/
lemma integral_tilted_ratio
    (ht : Integrable (fun ω ↦ exp (t * X ω)) μ)
    (hX : Integrable (fun ω ↦ X ω * exp (t * X ω)) μ) :
    (μ.tilted (t * X ·))[X]
      = (∫ ω, X ω * exp (t * X ω) ∂μ) / (∫ ω, exp (t * X ω) ∂μ) := by
  sorry
