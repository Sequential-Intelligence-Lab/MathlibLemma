import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The derivative of `log (mgf X μ)` equals the derivative of `cgf X μ` at points where both exist. -/
lemma deriv_log_mgf_eq_deriv_cgf
    (ht : t ∈ interior (integrableExpSet X μ)) :
    deriv (fun r ↦ Real.log (mgf X μ r)) t = deriv (cgf X μ) t := by
  sorry
