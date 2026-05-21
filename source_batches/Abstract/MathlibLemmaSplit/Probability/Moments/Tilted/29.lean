import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The second derivative of `log (mgf X μ)` at `t` equals the variance under the tilted measure. -/
lemma secondDeriv_log_mgf_eq_variance_tilted
    (ht : t ∈ interior (integrableExpSet X μ)) :
    iteratedDeriv 2 (fun r ↦ Real.log (mgf X μ r)) t
      = Var[X; μ.tilted (t * X ·)] := by
  sorry
