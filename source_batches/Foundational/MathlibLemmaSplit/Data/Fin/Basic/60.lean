import Mathlib

lemma Fin.rec_last {n : ℕ} {C : Fin (n + 1) → Sort _}
    (h0 : C 0)
    (hl : C (Fin.last n))
    (hs : ∀ i : Fin (n - 1), C (Fin.castLT i (by sorry))) :
    ∀ i : Fin (n + 1), C i := by
  sorry
