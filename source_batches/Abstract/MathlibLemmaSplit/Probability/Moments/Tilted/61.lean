import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `X` is bounded below, then the mgf is finite on a left half-line. -/
lemma integrableExpSet_of_bddBelow
    (hX : ∃ M, ∀ᵐ ω ∂μ, M ≤ X ω) :
    ∃ R : ℝ, Iic R ⊆ integrableExpSet X μ := by
  sorry
