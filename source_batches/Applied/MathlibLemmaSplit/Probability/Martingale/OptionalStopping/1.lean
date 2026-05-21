import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 2. Optional stopping equivalence for supermartingales
theorem supermartingale_iff_expected_stoppedValue_anti
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [IsFiniteMeasure μ]
    (hadp : Adapted 𝒢 f) (hint : ∀ i, Integrable (f i) μ) :
    Supermartingale f 𝒢 μ ↔
      ∀ τ π : Ω → ℕ∞,
        IsStoppingTime 𝒢 τ → IsStoppingTime 𝒢 π →
        τ ≤ π → (∃ N : ℕ, ∀ x, π x ≤ N) →
        μ[stoppedValue f π] ≤ μ[stoppedValue f τ] := by
  sorry

-- 3. Stopped process of a supermartingale is a supermartingale
protected theorem Supermartingale.stoppedProcess
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ} [IsFiniteMeasure μ]
    (h : Supermartingale f 𝒢 μ) {τ : Ω → ℕ∞} (hτ : IsStoppingTime 𝒢 τ) :
    Supermartingale (stoppedProcess f τ) 𝒢 μ := by
  sorry
