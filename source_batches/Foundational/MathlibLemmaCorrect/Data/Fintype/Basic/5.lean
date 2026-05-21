import Mathlib

lemma Fin.fintype_le (n m : ℕ) (h : n ≤ m) : Fintype (Fin n → Fin m) := by
  classical
  refine Fintype.ofFinite ?_; infer_instance
