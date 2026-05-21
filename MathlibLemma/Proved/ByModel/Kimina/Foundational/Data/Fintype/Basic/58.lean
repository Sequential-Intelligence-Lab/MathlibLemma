import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Multiset.map_univ_val_surjective {α β} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Surjective f) :
    (Finset.univ : Finset β).val ⊆
      Multiset.map f (Finset.univ : Finset α).val := by
  intro x hx
  have h1 : x ∈ (Finset.univ : Finset β).val := by
    simpa using hx
  have h5 : ∃ a : α, f a = x := by
    apply hf x
  rcases h5 with ⟨a, ha⟩
  have h8 : x ∈ Multiset.map f (Finset.univ : Finset α).val := by
    rw [Multiset.mem_map]
    use a
    constructor
    · -- Show that `a` is in `(Finset.univ : Finset α).val`.
      have h6 : a ∈ (Finset.univ : Finset α).val := by
        simp
      exact h6
    · -- Show that `f a = x`.
      exact_mod_cast ha
  exact h8