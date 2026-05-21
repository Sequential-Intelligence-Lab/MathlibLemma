import Mathlib


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/
-- 16. Inequality for supremum process of submartingale
theorem Submartingale.integrable_sup_process
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    [IsFiniteMeasure μ] {𝒢 : Filtration ℕ m0}
    {f : ℕ → Ω → ℝ} (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n, 0 ≤ f n) (n : ℕ) :
    Integrable
      (fun ω => (Finset.range (n + 1)).sup'
        Finset.nonempty_range_add_one (fun k => f k ω)) μ := by
  sorry
