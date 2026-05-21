import Mathlib

lemma Fin.cast_mono {m n : ℕ} (h : m ≤ n) :
    (Fin.castLE h : Fin m → Fin n) = fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩ := by
  funext i
  -- Now the goal is: Fin.castLE h i = ⟨i.val, Nat.lt_of_lt_of_le i.isLt h⟩
  ext <;> rfl