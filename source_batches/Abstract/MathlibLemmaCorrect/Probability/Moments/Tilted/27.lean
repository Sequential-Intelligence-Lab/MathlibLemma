import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Bound `cgf` by `log (mgf)` when the mgf is finite and positive. -/
lemma cgf_eq_log_mgf
    (ht : Integrable (fun ω ↦ exp (t * X ω)) μ)
    (hpos : 0 < mgf X μ t) :
    cgf X μ t = Real.log (mgf X μ t) := by
  sorry
