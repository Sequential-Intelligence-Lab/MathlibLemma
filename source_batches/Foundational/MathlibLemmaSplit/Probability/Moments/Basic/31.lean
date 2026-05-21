import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_map_identDistrib
    {Ω Ω' : Type*} {m : MeasurableSpace Ω} {m' : MeasurableSpace Ω'}
    {μ : Measure Ω} {μ' : Measure Ω'}
    {X : Ω → ℝ} {Y : Ω' → ℝ} {p : ℕ}
    (h : ProbabilityTheory.IdentDistrib X Y μ μ') :
    ProbabilityTheory.centralMoment X p μ =
      ProbabilityTheory.centralMoment Y p μ' := by
  sorry
