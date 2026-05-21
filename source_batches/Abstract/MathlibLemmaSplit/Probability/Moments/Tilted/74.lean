import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Expression for the derivative of expectations under tilted measures. -/
lemma deriv_integral_tilted
    (g : Ω → ℝ)
    (hg : Integrable (fun ω ↦ g ω * X ω) μ)
    (ht : t ∈ interior (integrableExpSet X μ)) :
    deriv (fun r ↦ ∫ ω, g ω ∂(μ.tilted (r * X ·))) t
      = Covar g X (μ.tilted (t * X ·)) := by
  sorry
