import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If the cgf of `X` is defined on all reals and finite, then `X` has finite moments of all orders. -/
lemma memLp_of_cgf_finite_all (h : ∀ t : ℝ, Integrable (fun ω ↦ exp (t * X ω)) μ) :
    ∀ p : ℝ≥0∞, MemLp X p μ := by
  sorry
