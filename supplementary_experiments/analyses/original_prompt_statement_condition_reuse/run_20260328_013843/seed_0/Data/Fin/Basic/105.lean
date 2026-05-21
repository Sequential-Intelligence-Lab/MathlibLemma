import Mathlib

open Fin

lemma Fin.castLE_strictMono {m n : ℕ} (h : m ≤ n) :
    StrictMono (Fin.castLT (by
      simpa [Fin.isLt] using Nat.lt_of_le_of_lt h (by decide : m < n+1))) := by
  sorry
```