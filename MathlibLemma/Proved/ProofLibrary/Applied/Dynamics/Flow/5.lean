import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsInvariant.iUnion {τ α ι} (ϕ : τ → α → α) (s : ι → Set α)
    (hs : ∀ i, IsInvariant ϕ (s i)) :
    IsInvariant ϕ (⋃ i, s i) := by
  -- Work with the definition of IsInvariant
  unfold IsInvariant at hs ⊢
  -- We must show: for every time parameter t, ϕ t maps the union to itself
  intro t
  -- Now we are proving: Set.MapsTo (ϕ t) (⋃ i, s i) (⋃ i, s i)
  intro x hx
  -- x is in the union, so pick an index j such that x ∈ s j
  rcases Set.mem_iUnion.mp hx with ⟨j, hxj⟩
  -- From hs j, we know s j is invariant under every ϕ t
  have hMap : Set.MapsTo (ϕ t) (s j) (s j) := hs j t
  -- Hence ϕ t x ∈ s j
  have hx' : ϕ t x ∈ s j := hMap hxj
  -- And therefore ϕ t x lies in the union of all s i
  exact Set.mem_iUnion.mpr ⟨j, hx'⟩
