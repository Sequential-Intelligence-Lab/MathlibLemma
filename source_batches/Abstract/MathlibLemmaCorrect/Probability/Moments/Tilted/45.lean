import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- An expression for the relative entropy between a tilted measure and the base measure. -/
lemma relativeEntropy_tilted
    (ht : t ∈ interior (integrableExpSet X μ)) :
    Measure.relativeEntropy (μ.tilted (t * X ·)) μ
      = t * (μ.tilted (t * X ·))[X] - cgf X μ t := by
  sorry
