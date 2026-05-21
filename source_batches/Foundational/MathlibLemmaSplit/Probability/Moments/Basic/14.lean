import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_smul_left_abs_even
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (a : ℝ) {X : Ω → ℝ} {p : ℕ} (hp : Even p) :
    ProbabilityTheory.moment (a • X) p μ =
      |a| ^ p * ProbabilityTheory.moment X p μ := by
  sorry
