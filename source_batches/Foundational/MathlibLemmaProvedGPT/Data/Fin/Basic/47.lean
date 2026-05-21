import Mathlib

lemma Fin.range_eq_univ {n : ℕ} : (Set.range (fun k : Fin n => k) : Set (Fin n)) = Set.univ := by
  -- The function `fun k : Fin n => k` is the identity on `Fin n`,
  -- so we can use `Set.range_id`.
  simpa using (Set.range_id : (Set.range (id : Fin n → Fin n)) = Set.univ)