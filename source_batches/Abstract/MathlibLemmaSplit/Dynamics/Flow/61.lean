import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.comp_time_change
    {τ σ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace σ] [AddMonoid σ] [ContinuousAdd σ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (θ : Flow σ τ)
    (hmono : ∀ s t, s ≤ t → ∀ x, θ s x ≤ θ t x) :
    Flow σ α := by
  classical
  refine
    { toFun := fun s x => ϕ (θ s 0) x
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry

/-
Semiconjugacy and factors
-/
