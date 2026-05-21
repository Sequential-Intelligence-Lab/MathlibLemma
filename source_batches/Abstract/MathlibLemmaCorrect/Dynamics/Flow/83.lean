import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.restrict_invariant_eq
    {τ α} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) {s : Set α} (hs : IsInvariant ϕ s)
    (t : τ) :
    (ϕ.restrict hs t : s → s) = (fun x => ⟨ϕ t x, hs t x.property⟩) := by
  rfl
