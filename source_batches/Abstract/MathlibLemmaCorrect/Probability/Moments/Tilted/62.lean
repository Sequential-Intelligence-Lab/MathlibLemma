import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `X` is bounded above, then the mgf is finite on a right half-line. -/
lemma integrableExpSet_of_bddAbove
    (hX : ∃ M, ∀ᵐ ω ∂μ, X ω ≤ M) :
    ∃ R : ℝ, Ici (-R) ⊆ integrableExpSet X μ := by
  sorry
