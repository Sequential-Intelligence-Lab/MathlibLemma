import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Reverse Chernoff bound in terms of the cgf under some regularity assumptions. -/
lemma large_deviation_lower_bound
    (a : ℝ)
    (ht : t > 0)
    (hExp : Integrable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hVarPos : Var[X; μ] > 0) :
    Real.exp (-t * a + cgf X μ t) / 2 ≤ μ {ω | X ω ≥ a} := by
  sorry
