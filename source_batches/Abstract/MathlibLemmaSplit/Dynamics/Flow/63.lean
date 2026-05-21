import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.IsSemiconjugacy.injective_of_orbit_eq
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    {π : α → β} (hπ : Flow.IsSemiconjugacy π ϕ ψ)
    (h : ∀ x, Flow.orbit ψ (π x) = Set.image π (Flow.orbit ϕ x)) :
    Function.Injective π := by
  sorry
