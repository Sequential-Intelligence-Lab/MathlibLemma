import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.comp_right {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β) (f : α → β)
    (hsem : ∀ t, Function.Semiconj f (ϕ t) (ψ t)) :
    Flow τ α := by
  classical
  refine
    { toFun := fun t x => Classical.choose ?h t x
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry
