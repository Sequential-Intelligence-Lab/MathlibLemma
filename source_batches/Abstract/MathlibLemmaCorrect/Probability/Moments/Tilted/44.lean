import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The variance under the tilted measure is strictly positive for a non-degenerate `X`. -/
lemma variance_tilted_pos_of_nonconst
    (ht : t ∈ interior (integrableExpSet X μ))
    (hXnonconst : ¬ (X =ᵐ[μ] fun _ ↦ (μ.tilted (t * X ·))[X])) :
    0 < Var[X; μ.tilted (t * X ·)] := by
  sorry
