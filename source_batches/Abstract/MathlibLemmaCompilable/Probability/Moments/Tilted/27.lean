import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

variable {Ω : Type*} {mΩ : MeasurableSpace Ω}
variable {μ ν : MeasureTheory.Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Bound `cgf` by `log (mgf)` when the mgf is finite and positive. -/
lemma cgf_eq_log_mgf
    (ht : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hpos : 0 < ProbabilityTheory.mgf X μ t) :
    ProbabilityTheory.cgf X μ t = Real.log (ProbabilityTheory.mgf X μ t) := by
  sorry