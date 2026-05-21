import Mathlib

lemma Finset.map_univ_injective {α β : Type*} [Fintype α] [DecidableEq β]
    (f : α ↪ β) :
    (Finset.univ.map f).card = Fintype.card α := by
  classical
  -- `card_map` tells us mapping via an embedding preserves cardinality
  -- here we specialize it to `Finset.univ`
  simpa [Finset.card_univ] using
    (Finset.card_map (f := f) (s := (Finset.univ : Finset α)))
