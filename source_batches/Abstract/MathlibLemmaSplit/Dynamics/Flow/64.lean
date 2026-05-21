import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.IsFactorOf.trans'
    {τ α β γ} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    {ϕ : Flow τ α} {ψ : Flow τ β} {χ : Flow τ γ}
    (h₁ : Flow.IsFactorOf ψ ϕ) (h₂ : Flow.IsFactorOf χ ψ) :
    Flow.IsFactorOf χ ϕ := by
  simpa using Flow.IsFactorOf.trans (ϕ:=χ) (ψ:=ψ) (χ:=ϕ) h₂ h₁
