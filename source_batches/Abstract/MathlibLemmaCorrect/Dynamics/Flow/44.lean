import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.comp_equiv_factor {τ α β}
    [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (e : α ≃ₜ β) :
    Flow.IsFactorOf (ϕ.comp_equiv e) ϕ := by
  sorry
