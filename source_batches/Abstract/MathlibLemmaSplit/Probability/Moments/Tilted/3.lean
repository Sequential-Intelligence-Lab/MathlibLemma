import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- If `X` is essentially bounded, then `integrableExpSet X μ` is all of `ℝ`. -/
lemma integrableExpSet_univ_of_essBounded
    (hX : EssentiallyBounded X μ) :
    integrableExpSet X μ = (⊤ : Set ℝ) := by
  sorry
