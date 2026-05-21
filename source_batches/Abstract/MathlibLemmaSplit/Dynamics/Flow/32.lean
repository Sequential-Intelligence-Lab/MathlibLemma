import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.map_add_nsmul {τ α} [AddMonoid τ] [TopologicalSpace τ] [ContinuousAdd τ]
    [TopologicalSpace α] [SMul ℕ τ] [IsScalarTower ℕ τ τ]
    (ϕ : Flow τ α) (n : ℕ) (t u : τ) (x : α) :
    ϕ (t + n • u) x = Nat.rec (ϕ t x) (fun _ y => ϕ u y) n := by
  sorry
