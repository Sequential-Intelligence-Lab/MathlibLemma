import Mathlib

def fin_fintype_le_fixed (n m : ℕ) (h : n ≤ m) : Fintype (Fin n → Fin m) := by
  classical
  infer_instance
