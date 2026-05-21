import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `X` is square-integrable, then there exists `ε > 0` such that `[-ε, ε] ⊆ integrableExpSet X μ`. -/
lemma subset_integrableExpSet_of_memLp_two
    (hX : MemLp X (2 : ℝ≥0∞) μ) :
    ∃ ε > (0 : ℝ), Icc (-ε) ε ⊆ integrableExpSet X μ := by
  sorry
