import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Characterization of expectations under the tilted measure in terms of covariance. -/
lemma integral_tilted_eq_integral_add_cov
    (ht : t ∈ interior (integrableExpSet X μ))
    (g : Ω → ℝ)
    (hg : Integrable g μ) :
    ∫ ω, g ω ∂(μ.tilted (t * X ·))
      = ∫ ω, g ω ∂μ
        + t * Covar X g μ / (mgf X μ t) := by
  sorry
