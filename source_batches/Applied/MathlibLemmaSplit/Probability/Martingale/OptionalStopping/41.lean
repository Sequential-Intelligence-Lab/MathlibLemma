import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 44. Expected value of maximum of a stopped martingale is finite
theorem Martingale.integrable_sup_stopped
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (h0 : ∀ n ω, 0 ≤ f n ω)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    Integrable (fun ω =>
      (Finset.range (N+1)).sup'
        Finset.nonempty_range_add_one (fun k => stoppedValue f τ ω)) μ := by
  sorry
