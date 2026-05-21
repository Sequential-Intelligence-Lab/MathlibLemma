import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Continuity of expectations under the tilted measures as a function of `t`. -/
lemma continuous_t_integral_tilted
    (g : Ω → ℝ)
    (hg : Integrable g μ)
    (hExp : ∀ t ∈ interior (integrableExpSet X μ),
      Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ContinuousOn (fun t ↦ ∫ ω, g ω ∂(μ.tilted (t * X ·)))
      (interior (integrableExpSet X μ)) := by
  sorry
