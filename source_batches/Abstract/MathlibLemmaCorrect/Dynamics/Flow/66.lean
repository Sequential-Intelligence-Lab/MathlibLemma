import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.IsFactorOf.comp_equiv_left
    {τ α β γ}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    (ϕ : Flow τ α) (ψ : Flow τ β) (χ : Flow τ γ)
    (e : β ≃ₜ γ)
    (h : Flow.IsFactorOf ψ ϕ) :
    Flow.IsFactorOf (ψ.comp_equiv e) ϕ := by
  sorry
