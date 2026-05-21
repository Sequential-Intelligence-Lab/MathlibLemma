import Mathlib

lemma Finset.univ_fin_eq_bind_singleton (n : ℕ) :
    (Finset.univ : Finset (Fin n)) =
      (Finset.range n).bind (fun k => {⟨k, Nat.lt_of_lt_of_le ?h ?h'⟩}) := by
  sorry
