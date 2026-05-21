import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.IsFactorOf.comp_equiv_right
    {τ α β γ}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    (ϕ : Flow τ α) (ψ : Flow τ β) (χ : Flow τ γ)
    (e : α ≃ₜ γ)
    (h : Flow.IsFactorOf ψ ϕ) :
    Flow.IsFactorOf ψ (ϕ.comp_equiv e) := by
  sorry
