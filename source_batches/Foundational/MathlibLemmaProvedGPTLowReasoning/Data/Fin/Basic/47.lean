import Mathlib

lemma Fin.range_eq_univ {n : ℕ} :
    (Set.range (fun k : Fin n => k) : Set (Fin n)) = Set.univ := by
  simpa using (Set.range_id : Set.range (fun k : Fin n => k) = Set.univ)