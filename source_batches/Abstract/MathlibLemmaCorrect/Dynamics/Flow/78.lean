import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.continuous_uncurry'
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) :
    Continuous fun p : τ × α => ϕ p.1 p.2 := by
  simpa [Function.uncurry] using ϕ.cont'
