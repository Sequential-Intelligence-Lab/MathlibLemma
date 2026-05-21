import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The mean under the tilted measure is a strictly increasing function of the tilt parameter
    for a non-degenerate `X`. -/
lemma integral_tilted_strictMono
    (hXnonconst : ∀ᵐ ω ∂μ, X ω ≠ X (Classical.choice inferInstance))
    (ht : t ∈ interior (integrableExpSet X μ)) :
    StrictMono fun r ↦ (μ.tilted (r * X ·))[X] := by
  sorry
