import Mathlib

-- Could not produce a full proof without changing the statement text.
-- The right-hand side contains an explicit witness `⟨k, by ... sorry ...⟩`,
-- so the statement itself already embeds a proof hole for `k < n`.
-- This does not look like missing assumptions; it is a hole inside the encoded term.
lemma univ_fin_eq_bind_singleton_fixed (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      (Finset.range n).biUnion (fun k => {⟨k, by
        have : k < n := by
          -- placeholder proof
          sorry
        exact this⟩}) := by
  sorry
