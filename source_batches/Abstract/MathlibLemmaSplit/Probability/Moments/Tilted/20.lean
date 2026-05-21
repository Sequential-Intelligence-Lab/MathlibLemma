import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- A bound on the mgf near `0` in terms of a moment bound. -/
lemma mgf_le_of_moment_bound
    (hX : MemLp X (2 : ℝ≥0∞) μ)
    (hc : ∀ᵐ ω ∂μ, |X ω| ≤ c)
    (hsmall : |t| ≤ (1 : ℝ)) :
    mgf X μ t ≤ exp (t^2 * c^2) := by
  sorry
