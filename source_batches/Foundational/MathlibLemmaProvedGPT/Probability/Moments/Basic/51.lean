import Mathlib

/-! ### Brainstormed lemmas about `moment` -/

open scoped ProbabilityTheory

lemma mgf_symm_neg
    {Ω : Type*} [MeasurableSpace Ω] (μ : MeasureTheory.Measure Ω) (X : Ω → ℝ) :
    ProbabilityTheory.mgf (fun ω => -X ω) μ =
      fun t ↦ ProbabilityTheory.mgf (fun ω => X ω) μ (-t) := by
  funext t
  -- unfold the definition of mgf and simplify the algebra in the exponent
  simp [ProbabilityTheory.mgf, mul_comm, mul_left_comm, mul_assoc]