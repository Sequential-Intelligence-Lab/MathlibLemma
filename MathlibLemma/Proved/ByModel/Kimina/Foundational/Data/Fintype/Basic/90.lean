import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.univ_filter_card {α : Type*} [Fintype α]
    (p : α → Prop) [DecidablePred p] :
    (Finset.univ.filter fun x : α => p x).card =
      Fintype.card {x // p x} := by
  have h : Fintype.card {x // p x} = (Finset.filter p Finset.univ).card := by
    rw [Fintype.card_subtype]
  rw [h]
  all_goals simp