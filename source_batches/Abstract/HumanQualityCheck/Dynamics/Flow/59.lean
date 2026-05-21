import Mathlib


/-
Invariant and forward invariant sets
-/
lemma Flow.image_orbit
    {τ α β} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ]
    [TopologicalSpace α] [TopologicalSpace β]
    (ϕ : Flow τ α) (ψ : Flow τ β)
    (π : α → β) (hπ : Flow.IsSemiconjugacy π ϕ ψ) (x : α) :
    π '' Flow.orbit ϕ x ⊆ Flow.orbit ψ (π x) := by
  rintro y ⟨z, hz, rfl⟩
  rcases (Flow.mem_orbit_iff (ϕ := ϕ) (x₁ := x) (x₂ := z)).1 hz with ⟨t, rfl⟩
  refine (Flow.mem_orbit_iff (ϕ := ψ) (x₁ := π x) (x₂ := π (ϕ t x))).2 ?_
  exact ⟨t, ((hπ.semiconj t) x).symm⟩
