import Mathlib

lemma List.ofFn_eq_univ_val {n : ℕ} (f : Fin n → α) :
    List.ofFn f = (Finset.univ.val.map f) := by
  sorry
