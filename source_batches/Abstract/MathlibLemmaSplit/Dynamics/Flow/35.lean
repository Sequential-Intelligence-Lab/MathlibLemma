import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.comp_left {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β) (f : β → α)
    (hsem : ∀ t, Function.Semiconj f (ψ t) (ϕ t)) :
    Flow τ β := by
  classical
  refine
    { toFun := fun t y => Classical.choose ?h t y
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry
