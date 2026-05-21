import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The mgf of a centered normal random variable with variance `σ^2` equals `exp (t^2 σ^2 / 2)`. -/
lemma mgf_gaussian
    (σ : ℝ)
    (hσpos : 0 < σ)
    (hX : IsGaussian μ X (0 : ℝ) σ) :
    mgf X μ t = Real.exp (t^2 * σ^2 / 2) := by
  sorry
