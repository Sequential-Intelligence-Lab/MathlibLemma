import Mathlib

lemma List.ofFn_fin_eq (n : ℕ) :
    List.ofFn (fun i : Fin n => (i : ℕ)) = List.finRange n := by
  sorry
