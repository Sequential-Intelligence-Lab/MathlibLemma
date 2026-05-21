import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.comp_equiv {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (e : α ≃ₜ β) :
    Flow τ β := by
  classical
  refine
    { toFun := fun t y => e (ϕ t (e.symm y))
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry
