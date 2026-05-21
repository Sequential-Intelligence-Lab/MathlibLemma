import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.restrictAddSubmonoid_orbit
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (S : AddSubmonoid τ) (x : α) :
    Flow.orbit (ϕ.restrictAddSubmonoid S) x =
      {y | ∃ t : S, ϕ t x = y} := by
  rfl
