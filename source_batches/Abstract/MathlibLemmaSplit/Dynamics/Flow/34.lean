import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.comp_flow {τ α}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ ψ : Flow τ α)
    (h : ∀ t x, ϕ t (ψ t x) = ψ t (ϕ t x)) :
    Flow τ α := by
  -- constructing diagonal composition flow, example lemma statement
  classical
  refine
    { toFun := fun t x => ϕ t (ψ t x)
      cont' := ?_
      map_add' := ?_
      map_zero' := ?_ }
  all_goals
    sorry
