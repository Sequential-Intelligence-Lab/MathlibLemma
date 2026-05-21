import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If the moment generating function exists in a neighborhood of `t`, then it is differentiable
    there as a function `ℝ → ℝ`. -/
lemma differentiableOn_mgf_of_mem_interior_integrableExpSet
    (ht : t ∈ interior (integrableExpSet X μ)) :
    DifferentiableOn ℝ (fun r ↦ mgf X μ r) (interior (integrableExpSet X μ)) := by
  sorry
