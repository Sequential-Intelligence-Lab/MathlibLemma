import Mathlib

lemma Fin.cases_succ {n : ℕ} {C : Fin (n + 1) → Sort _}
    (h0 : C 0)
    (hs : ∀ i : Fin n, C i.succ) :
    ∀ i : Fin (n + 1), C i := by
  sorry
