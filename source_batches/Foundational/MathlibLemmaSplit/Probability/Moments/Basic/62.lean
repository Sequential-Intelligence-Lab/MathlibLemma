import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_of_ae_eq_zero_measure
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ ν : Measure Ω} {X : Ω → ℝ} {t : ℝ}
    (h : μ =ᵐ[ν] 0) :
    ProbabilityTheory.mgf X μ t =
      ProbabilityTheory.mgf X (0 : Measure Ω) t := by
  sorry
