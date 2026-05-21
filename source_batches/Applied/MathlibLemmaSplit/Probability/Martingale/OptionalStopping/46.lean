import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 49. Convergence in L¹ of stopped martingale under uniform integrability (statement)
theorem Martingale.L1_convergence_stopped_of_UI
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ]
    {𝒢 : Filtration ℕ m0} {f : ℕ → Ω → ℝ}
    (hM : Martingale f 𝒢 μ)
    (hUI : UniformIntegrable f)
    (τ : ℕ → Ω → ℕ∞)
    (hτ : ∀ n, IsStoppingTime 𝒢 (τ n))
    (hmono : ∀ n ω, τ n ω ≤ τ (n+1) ω)
    (hbdd : ∀ ω, (τ n ω) ⟶ ⊤) :
    ∃ g, (fun n => stoppedValue f (τ n)) →L[MeasureTheory.L1 μ] g := by
  sorry
