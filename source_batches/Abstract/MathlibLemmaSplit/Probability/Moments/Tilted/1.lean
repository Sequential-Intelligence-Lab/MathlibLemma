import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `t` is in `integrableExpSet X μ` and `s ≤ t`, then `s` is in `integrableExpSet X μ`. -/
lemma integrableExpSet_downward_closed
    (ht : t ∈ integrableExpSet X μ) (hst : s ≤ t) :
    s ∈ integrableExpSet X μ := by
  sorry
