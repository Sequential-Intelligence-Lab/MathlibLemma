import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.IsFactorOf.of_isSemiconjugacy_injective
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    {π : α → β} (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (hinj : Function.Injective π) :
    Flow.IsFactorOf ψ ϕ := by
  exact hπ.isFactorOf
