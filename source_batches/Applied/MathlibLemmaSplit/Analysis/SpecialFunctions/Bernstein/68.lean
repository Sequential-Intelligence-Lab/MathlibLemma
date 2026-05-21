import Mathlib

-- 69. A lemma about summation interchange in gauge estimates
lemma gauge_sum_smul_le
    {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    (U : Set E) (hUc : Convex ℝ U) (hUabs : Bornology.Absorbent ℝ U)
    (a : Finset ℕ) (λ : ℕ → ℝ) (f : ℕ → E) (hle : ∀ i ∈ a, 0 ≤ λ i) :
    gauge U (∑ i in a, λ i • f i) ≤
      ∑ i in a, λ i * gauge U (f i) := by
  sorry
