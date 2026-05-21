import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_nonneg_even_of_integrable
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : Ω → ℝ} {p : ℕ}
    (hp : Even p) (hX : Integrable (fun ω ↦ X ω ^ p) μ) :
    0 ≤ ProbabilityTheory.moment X p μ := by
  sorry
