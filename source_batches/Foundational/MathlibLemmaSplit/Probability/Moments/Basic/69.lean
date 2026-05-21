import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_map_identDistrib
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {μ' : Measure Ω'}
    {X : Ω → ℝ} {Y : Ω' → ℝ}
    (h : ProbabilityTheory.IdentDistrib X Y μ μ') :
    ProbabilityTheory.cgf X μ = ProbabilityTheory.cgf Y μ' := by
  sorry
