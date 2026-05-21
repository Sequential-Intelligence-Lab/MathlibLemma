import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- An alternative expression of `integrableExpSet` in terms of exponential integrability. -/
lemma integrableExpSet_iff :
    integrableExpSet X μ
      = { t : ℝ | Integrable (fun ω ↦ Real.exp (t * X ω)) μ } := by
  sorry
