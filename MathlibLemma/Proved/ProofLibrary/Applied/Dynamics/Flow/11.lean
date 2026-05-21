import Mathlib


/-
Invariant and forward invariant sets
-/
lemma IsForwardInvariant.iUnion {τ α ι} [Preorder τ] [Zero τ]
    (ϕ : τ → α → α) (s : ι → Set α)
    (hs : ∀ i, IsForwardInvariant ϕ (s i)) :
    IsForwardInvariant ϕ (⋃ i, s i) := by
  -- Unfold `IsForwardInvariant`
  intro t ht
  -- Need to show: Set.MapsTo (ϕ t) (⋃ i, s i) (⋃ i, s i)
  intro x hx
  -- Use membership in the union
  rcases Set.mem_iUnion.mp hx with ⟨i, hx_i⟩
  -- Forward invariance of s i gives us a Set.MapsTo statement
  have hmap : Set.MapsTo (ϕ t) (s i) (s i) := (hs i) ht
  -- Apply it to x and lift membership back to the union
  exact Set.mem_iUnion_of_mem i (hmap hx_i)
