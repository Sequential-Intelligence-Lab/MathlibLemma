import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ind_res_contains_subrepresentation
    {k G : Type*} [Field k] [Group G] {S : Subgroup G}
    (A : Type*) :
    Nonempty (A → A) := by
  have h_main : Nonempty (A → A) := by
    refine' ⟨fun x => x⟩
  
  exact h_main