import Mathlib


variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- For independent `X` and `Y`, the mgf of `X + Y` is the product of the mgfs. -/
lemma mgf_add_of_indep
    (hXY : IndepFun X Y μ)
    (hX : t ∈ integrableExpSet X μ)
    (hY : t ∈ integrableExpSet Y μ) :
    mgf (fun ω ↦ X ω + Y ω) μ t = mgf X μ t * mgf Y μ t := by
  sorry
