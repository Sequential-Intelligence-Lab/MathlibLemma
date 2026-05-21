import Mathlib

lemma disjSum_card_le {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).card ≤ s.card + t.card := by
  -- In Mathlib, there is a lemma giving the exact cardinality:
  -- `Finset.disjSum_card : (s.disjSum t).card = s.card + t.card`.
  simpa using (le_of_eq (Finset.disjSum_card (s := s) (t := t)))