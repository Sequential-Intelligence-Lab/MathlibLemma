import Mathlib

/-
Invariant and forward invariant sets
-/
lemma IsInvariant_comap_subtype_val {τ α} (ϕ : τ → α → α) (s : Set α)
    (hs : IsInvariant ϕ s) :
    IsInvariant (fun t (x : s) => (⟨ϕ t x.1, hs t x.2⟩ : s)) (Set.univ : Set s) := by
  -- Unfold the definition of invariance for both `hs` and the goal
  unfold IsInvariant at hs ⊢
  -- Fix an arbitrary time parameter `t`
  intro t
  -- Unfold `MapsTo` by introducing an arbitrary point in `Set.univ`
  intro x hx
  -- Any element of `s` is in `Set.univ : Set s`
  simp
