import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If two real-valued random variables have the same cgf near `0`, then they have the same law. -/
lemma law_eq_of_cgf_eq_near_zero
    (hX : ∀ᵐ ω ∂μ, True)
    (hY : ∀ᵐ ω ∂μ, True)
    (hcgf : ∀ᶠ t in 𝓝 (0 : ℝ),
      cgf X μ t = cgf Y μ t) :
    (Measure.map X μ) = (Measure.map Y μ) := by
  sorry

/-
  Lemmas involving the tilted measure more systematically.
-/
