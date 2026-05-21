import Mathlib

lemma Filter.atBot_inf_eq {α} [SemilatticeInf α] [IsDirected α (· ≥ ·)] :
    (Filter.atBot : Filter α) = Filter.comap (fun a : α × α => a.1 ⊓ a.2) Filter.atBot := by
  sorry
