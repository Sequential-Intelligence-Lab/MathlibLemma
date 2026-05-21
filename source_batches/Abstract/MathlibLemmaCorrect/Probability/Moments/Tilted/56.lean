import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Expression for the third derivative of `cgf` in terms of centered third moment under the
    tilted measure. -/
lemma iteratedDeriv_three_cgf_eq_third_central_moment_tilted
    (ht : t ∈ interior (integrableExpSet X μ)) :
    iteratedDeriv 3 (cgf X μ) t
      = (μ.tilted (t * X ·))[fun ω ↦ (X ω - (μ.tilted (t * X ·))[X])^3] := by
  sorry
