import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 67. Strong Markov property for discrete-time Markov chain stopped at stopping time (statement)
theorem markov_chain_strong_markov_stopped
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0}
    {X : ℕ → Ω → ℝ} (hMC : True) -- placeholder for Markov chain structure
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    True := by
  sorry
