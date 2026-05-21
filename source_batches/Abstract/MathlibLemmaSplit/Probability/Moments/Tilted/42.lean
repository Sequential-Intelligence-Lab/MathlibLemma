import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The log of the density of the tilted measure w.r.t. the base measure is affine in the tilt
    parameter. -/
lemma log_density_tilted_affine
    (ht : t ∈ interior (integrableExpSet X μ))
    (s : ℝ) :
    (∫ ω, Real.log (Real.exp (s * X ω) / mgf X μ s) ∂μ)
      = s * ∫ ω, X ω ∂(μ.tilted (s * X ·)) - cgf X μ s := by
  sorry
