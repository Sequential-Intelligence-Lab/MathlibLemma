import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.comp_apply {τ α} [AddMonoid τ] [TopologicalSpace τ] [ContinuousAdd τ]
    [TopologicalSpace α] (ϕ : Flow τ α) (t : τ) :
    (ϕ.toFun t) = ϕ t := by
  rfl
