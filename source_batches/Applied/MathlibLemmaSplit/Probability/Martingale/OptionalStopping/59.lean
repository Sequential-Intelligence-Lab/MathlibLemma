import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 62. Convergence of stopped process to original martingale as τ→∞
theorem Martingale.ae_tendsto_stopped_to_process
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (τ : ℕ → Ω → ℕ∞)
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω)
    (hlim : ∀ ω, (fun n => τ n ω) ⟶ ⊤) :
    ∀ n, (fun k ω => stoppedProcess f (τ k) n ω) ⟶ f n in Measure.ae μ := by
  sorry
