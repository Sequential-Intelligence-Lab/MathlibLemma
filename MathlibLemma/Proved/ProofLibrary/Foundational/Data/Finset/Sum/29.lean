import Mathlib

lemma disjSum_card_le {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).card ≤ s.card + t.card := by
  classical
  -- Use the existing equality for the cardinality of `disjSum`
  have h := Finset.card_disjSum (s := s) (t := t)
  -- Turn the equality into a ≤ and finish
  simpa using h.le
