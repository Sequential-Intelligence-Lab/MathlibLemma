import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]


/-! ### Order / lattice related lemmas -/
lemma Finset.univ_sum_update
    {n} [DecidableEq (Fin n)] [AddCommMonoid β]
    (i : Fin n) (x : β) (f : Fin n → β) :
    (Finset.univ : Finset (Fin n)).sum (fun j => if j = i then x else f j)
      = (Finset.univ.erase i).sum f + x := by
  have h8 : (Finset.univ : Finset (Fin n)).sum (fun j : Fin n => if j = i then x else f j) = (fun j : Fin n => if j = i then x else f j) i + (Finset.univ \ {i}).sum (fun j : Fin n => if j = i then x else f j) := by
    rw [Finset.sum_eq_add_sum_diff_singleton (show i ∈ (Finset.univ : Finset (Fin n)) by simp)]
  have h9 : (fun j : Fin n => if j = i then x else f j) i = x := by
    simp
  have h10 : (Finset.univ \ {i} : Finset (Fin n)).sum (fun j : Fin n => if j = i then x else f j) = (Finset.univ \ {i} : Finset (Fin n)).sum f := by
    apply Finset.sum_congr
    · rfl
    · intro j hj
      have h11 : j ≠ i := by
        simp at *
        all_goals
          try tauto
      simp [h11]
  have h12 : (Finset.univ \ {i} : Finset (Fin n)) = (Finset.univ.erase i : Finset (Fin n)) := by
    ext j
    simp
  rw [h8, h9, h10, h12]
  all_goals
    try simp [add_comm]