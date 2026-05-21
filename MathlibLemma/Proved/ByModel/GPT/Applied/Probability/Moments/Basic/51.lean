import Mathlib

/-! ### Brainstormed lemmas about `moment` -/

open scoped ProbabilityTheory

lemma mgf_symm_neg
    {Ω : Type*} [MeasurableSpace Ω] (μ : MeasureTheory.Measure Ω) (X : Ω → ℝ) :
    ProbabilityTheory.mgf (fun ω => -X ω) μ =
      fun t ↦ ProbabilityTheory.mgf (fun ω => X ω) μ (-t) := by
  -- extensionality on the parameter `t : ℝ`
  funext t
  -- unfold the definition of `mgf` and normalize products with negatives
  simp [ProbabilityTheory.mgf, mul_comm, mul_left_comm, mul_assoc, mul_neg, neg_mul]