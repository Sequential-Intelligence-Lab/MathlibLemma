import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- Non-emptiness of the interior of `integrableExpSet X μ` assuming some exponential integrability. -/
lemma interior_integrableExpSet_nonempty
    (ht : ∃ t ≠ 0, Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    (interior (integrableExpSet X μ)).Nonempty := by
  sorry
