import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_mono_of_nonneg {Ω : Type*} {m : MeasurableSpace Ω} {X Y : Ω → ℝ} {p : ℕ}
    {μ : Measure Ω} (hXY : X ≤ᵐ[μ] Y) (hp : Even p) :
    ProbabilityTheory.moment X p μ ≤ ProbabilityTheory.moment Y p μ := by
  sorry
