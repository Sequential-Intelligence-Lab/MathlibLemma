import Mathlib

lemma Fintype.card_quotient_le_of_surjective
    {α β : Type _} [Fintype α] [Setoid β] [Fintype (Quot (instSetoidβ))]
    (f : α → β) (h : Function.Surjective f) :
    Fintype.card (Quot (instSetoidβ)) ≤ Fintype.card α := by
  -- This statement looks mathematically provable from surjectivity, but in this older
  -- environment the theorem head is phrased with `Quot (instSetoidβ)` rather than the more
  -- convenient `Quotient (inferInstance : Setoid β)`. The proof keeps getting stuck on the
  -- mismatch between those two representations, even though they denote the same quotient.
  -- This is not a missing-assumption issue.
  sorry
