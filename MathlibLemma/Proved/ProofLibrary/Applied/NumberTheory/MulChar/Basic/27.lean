import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma MulChar.sum_units_one_eq_card
    {R : Type*} [CommMonoidWithZero R] [Fintype Rˣ]
    {R' : Type*} [CommRing R'] :
    (∑ u : Rˣ, (1 : MulChar R R') u) = Fintype.card Rˣ := by
  have h₁ : (∑ u : Rˣ, (1 : MulChar R R') u) = (Fintype.card Rˣ : R') := by
    calc
      (∑ u : Rˣ, (1 : MulChar R R') u) = ∑ u : Rˣ, (1 : R') := by
        -- Step 1: Show that the trivial character maps every unit to 1 : R'
        apply Finset.sum_congr rfl
        intro u _
        simp [MulChar.one_apply]
      _ = (Fintype.card Rˣ : ℕ) • (1 : R') := by
        -- Step 2: The sum of 1 over all units is equal to the cardinality of the units times 1
        simp [Finset.sum_const, nsmul_eq_mul]
        <;>
        ring_nf
      _ = (Fintype.card Rˣ : R') := by
        -- Step 3: Simplify the expression using the fact that n • 1 = (n : R')
        simp [nsmul_eq_mul, mul_one, Nat.cast_inj]
        <;>
        norm_cast
        <;>
        simp_all [Nat.cast_inj]
        <;>
        ring_nf
        <;>
        simp_all [Nat.cast_inj]
  
  -- Step 4: Use the fact that the sum equals (Fintype.card Rˣ : R') to conclude the proof
  have h₂ : (Fintype.card Rˣ : R') = (Fintype.card Rˣ : ℕ) := by
    norm_cast
    <;>
    simp_all [Nat.cast_inj]
    <;>
    norm_num
    <;>
    aesop
  
  -- Since Lean can automatically coerce Fintype.card Rˣ to R', the final step is straightforward
  norm_cast at h₁ ⊢
  <;>
  simp_all [h₁]
  <;>
  norm_cast
  <;>
  simp_all [h₁]
  <;>
  aesop
