import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Strict convexity of `cgf X μ` if `X` is non-constant under `μ`. -/
lemma strictConvexOn_cgf
    (hnonconst : ¬ ∀ᵐ ω ∂μ, X ω = X (Classical.choice inferInstance)) :
    StrictConvexOn ℝ (univ : Set ℝ) (fun t ↦ cgf X μ t) := by
  sorry
