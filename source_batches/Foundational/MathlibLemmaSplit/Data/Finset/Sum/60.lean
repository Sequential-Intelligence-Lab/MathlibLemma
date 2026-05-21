import Mathlib

lemma sumEquiv_map_emb {α β γ δ}
    (f : α ↪ γ) (g : β ↪ δ) (u : Finset (α ⊕ β)) :
    (u.map (Sum.map f g).toEmbedding).sumEquiv =
      (u.sumEquiv).map f g := by
  sorry
