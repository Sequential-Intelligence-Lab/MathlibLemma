import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 30. Doob decomposition: submartingale as martingale + predictable increasing process (statement)
theorem exists_martingale_compensator_submartingale
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hf : Submartingale f 𝒢 μ) :
    ∃ (M A : ℕ → Ω → ℝ),
      Martingale M 𝒢 μ ∧
      (∀ n ω, 0 ≤ A (n+1) ω - A n ω) ∧
      (∀ n, Measurable[𝒢 n] (A (n+1))) ∧
      (∀ n ω, f n ω = M n ω + A n ω) := by
  sorry
