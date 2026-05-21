import Mathlib

open MeasureTheory ProbabilityTheory Filter Topology Set Real ENNReal

variable {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ ν : MeasureTheory.Measure Ω}
variable {X Y Z : Ω → ℝ} {t s u r : ℝ}
variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable [NormedAddCommGroup F] [NormedSpace ℝ F]

/-
  Lemmas about `integrableExpSet`, `mgf`, `cgf`, and basic properties around them.
-/
/-- The mgf of `-X` under `μ` is related to the mgf of `X` by `mgf (-X) μ t = mgf X μ (-t)`. -/
lemma mgf_neg (t : ℝ) :
    ProbabilityTheory.mgf (fun ω ↦ -X ω) μ t =
      ProbabilityTheory.mgf X μ (-t) := by
  classical
  -- Show the integrands are pointwise equal.
  have h_eq :
      (fun ω ↦ Real.exp (t * (-X ω))) =
        (fun ω ↦ Real.exp ((-t) * X ω)) := by
    funext ω
    -- Both sides become `Real.exp (-(t * X ω))`.
    simp [mul_neg, neg_mul, mul_comm, mul_left_comm, mul_assoc]
  -- Rewrite the definition of `mgf` using this equality.
  simp [ProbabilityTheory.mgf, h_eq]
