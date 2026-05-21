import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 60. Pathwise inequality for stopped submartingale
theorem Submartingale.pathwise_ineq_at_stopping_le_succ
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hf : Submartingale f 𝒢 μ)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    ∀ᵐ ω ∂μ, stoppedValue f τ ω ≤ stoppedValue f (fun ω => (τ ω).map (· + 1)) ω := by
  sorry
