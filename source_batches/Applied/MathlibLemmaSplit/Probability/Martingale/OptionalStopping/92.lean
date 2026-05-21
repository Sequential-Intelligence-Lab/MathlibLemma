import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 95. Optional stopping for stopped sum of independent variables (statement)
theorem sum_independent_optional_stopping
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsProbabilityMeasure μ]
    {X : ℕ → Ω → ℝ}
    (hindep : ∀ m n, m < n → Independent (fun ω => X m ω) (fun ω => X n ω))
    (hzero : ∀ n, μ[X n] = 0)
    {τ : Ω → ℕ∞} (hτ : IsStoppingTime (⟨fun n => by infer_instance⟩) τ)
    {N : ℕ} (hbdd : ∀ ω, τ ω ≤ N) :
    μ[(fun ω => ∑ k in Finset.range (τ ω).toNat, X k ω)] = 0 := by
  sorry
