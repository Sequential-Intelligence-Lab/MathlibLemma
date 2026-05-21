import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open CategoryTheory

lemma comp_eq_id_of_isIso
    {V : Type*} [Category V]
    {M N : V} (f : M ⟶ N) [IsIso f] :
    f ≫ (inv f) = 𝟙 M := by
  rw [IsIso.hom_inv_id]
  all_goals simp