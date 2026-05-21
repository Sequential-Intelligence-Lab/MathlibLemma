import Mathlib

lemma univ_fin_eq_bind_singleton_fixed (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      (Finset.range n).biUnion (fun k => {⟨k, by
        have : k < n := by
          -- placeholder proof
          sorry
        exact this⟩}) := by
  sorry