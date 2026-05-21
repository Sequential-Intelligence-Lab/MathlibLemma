import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `X` is integrable against `μ`, then `0 ∈ integrableExpSet X μ`. -/
lemma zero_mem_integrableExpSet_of_integrable (hX : Integrable X μ) :
    (0 : ℝ) ∈ integrableExpSet X μ := by
  sorry
