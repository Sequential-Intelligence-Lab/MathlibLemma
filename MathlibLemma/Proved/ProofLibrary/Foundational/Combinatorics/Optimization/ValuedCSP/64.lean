import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_sum_update
    {n} [DecidableEq (Fin n)] [AddCommMonoid β]
    (i : Fin n) (x : β) (f : Fin n → β) :
    (Finset.univ : Finset (Fin n)).sum (fun j => if j = i then x else f j)
      = (Finset.univ.erase i).sum f + x := by
  have h₁ : (Finset.univ : Finset (Fin n)) = {i} ∪ (Finset.univ.erase i) := by
    apply Finset.ext
    intro j
    simp [Finset.mem_union, Finset.mem_singleton, Finset.mem_erase]
    <;>
    by_cases h : j = i <;>
    simp_all [h]
    <;>
    aesop
  
  have h₂ : Disjoint ({i} : Finset (Fin n)) (Finset.univ.erase i) := by
    rw [Finset.disjoint_left]
    intro j hj₁ hj₂
    simp only [Finset.mem_singleton] at hj₁
    simp only [Finset.mem_erase] at hj₂
    aesop
  
  have h₃ : (Finset.univ : Finset (Fin n)).sum (fun j => if j = i then x else f j)
      = ({i} : Finset (Fin n)).sum (fun j => if j = i then x else f j) +
          (Finset.univ.erase i).sum (fun j => if j = i then x else f j) := by
    rw [h₁]
    rw [Finset.sum_union h₂]
    <;>
    simp [Finset.sum_const, Finset.card_singleton]
  
  have h₄ : ({i} : Finset (Fin n)).sum (fun j => if j = i then x else f j) = x := by
    calc
      ({i} : Finset (Fin n)).sum (fun j => if j = i then x else f j)
        = (if i = i then x else f i) := by
          simp [Finset.sum_singleton]
        _ = x := by
          simp
  
  have h₅ : (Finset.univ.erase i).sum (fun j => if j = i then x else f j) = (Finset.univ.erase i).sum f := by
    apply Finset.sum_congr rfl
    intro j hj
    have h : j ≠ i := by
      simp only [Finset.mem_erase] at hj
      tauto
    simp [h]
  
  have h₆ : (Finset.univ : Finset (Fin n)).sum (fun j => if j = i then x else f j)
      = (Finset.univ.erase i).sum f + x := by
    calc
      (Finset.univ : Finset (Fin n)).sum (fun j => if j = i then x else f j)
        = ({i} : Finset (Fin n)).sum (fun j => if j = i then x else f j) +
            (Finset.univ.erase i).sum (fun j => if j = i then x else f j) := by rw [h₃]
      _ = x + (Finset.univ.erase i).sum (fun j => if j = i then x else f j) := by
        rw [h₄]
      _ = x + (Finset.univ.erase i).sum f := by
        rw [h₅]
      _ = (Finset.univ.erase i).sum f + x := by
        rw [add_comm]
  
  apply h₆
