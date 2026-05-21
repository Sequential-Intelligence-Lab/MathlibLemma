import Mathlib

lemma Fin.castLT_injective {n : ℕ} {s : Set (Fin n)} (hs : ∀ i ∈ s, i.val < n) :
    Function.Injective (fun i : {x // x ∈ s} => Fin.castLT i.1 (hs _ i.2)) := by
  sorry
