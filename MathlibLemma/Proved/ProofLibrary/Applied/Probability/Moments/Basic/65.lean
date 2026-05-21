import Mathlib

/-! ### Brainstormed lemmas about `moment` -/

open MeasureTheory ProbabilityTheory

universe u

lemma cgf_zero_of_mgf_one
    {Ω : Type u} {m : MeasurableSpace Ω}
    (μ : Measure Ω) {X : Ω → ℝ} {t : ℝ}
    (h : ProbabilityTheory.mgf X μ t = 1) :
    ProbabilityTheory.cgf X μ t = 0 := by
  -- `cgf` is defined as the logarithm of `mgf`
  unfold ProbabilityTheory.cgf
  -- Now we have `(ProbabilityTheory.mgf X μ t).log = 0`
  -- Rewrite using `h` and simplify `log 1 = 0`
  simpa [h]
