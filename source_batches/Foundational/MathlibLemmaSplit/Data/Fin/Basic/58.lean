import Mathlib

lemma Fin.map_val_embedding (n : ℕ) :
    (fun i : Fin n => i.val) = (OrderIso.toEquiv Fin.orderIsoSubtype).toEmbedding := by
  sorry
