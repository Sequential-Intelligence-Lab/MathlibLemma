import Mathlib

/-- If a real function is continuous and has a finite limit at infinity, then the limit at
infinity equals the limit of the function along any sequence tending to infinity. -/
lemma Tendsto.comp_tendsto_atTop_real
    {f : ℝ → ℝ} {u : ℕ → ℝ} {L : ℝ}
    (hf : Tendsto f atTop (𝓝 L)) (hu : Tendsto u atTop atTop) :
    Tendsto (fun n => f (u n)) atTop (𝓝 L) := by
  sorry
