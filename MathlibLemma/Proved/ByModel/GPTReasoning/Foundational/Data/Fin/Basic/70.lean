import Mathlib

lemma Fin.orderIso_cast_val {m n : ℕ} (h : m = n) (i : Fin m) :
    (Fin.castOrderIso h i).val = i.val := by
  -- Work via coercions to ℕ: `.val` is just the underlying natural number
  change ((Fin.castOrderIso h i : Fin n) : ℕ) = (i : ℕ)
  rfl