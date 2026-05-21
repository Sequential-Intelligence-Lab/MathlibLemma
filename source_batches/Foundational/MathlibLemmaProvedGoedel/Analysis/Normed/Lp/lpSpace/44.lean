import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma lp.single_support_subset {α : Type*} {E : α → Type*}
    [DecidableEq α] [∀ i, NormedAddCommGroup (E i)]
    {p : ENNReal} (i : α) (x : E i) :
    {j : α | lp.single p i x j ≠ 0} ⊆ {i} := by
  have h_main : ∀ (j : α), lp.single p i x j ≠ 0 → j = i := by
    intro j hj
    by_contra hji
    -- If j ≠ i, then lp.single p i x j = 0, contradicting hj
    have h₁ : lp.single p i x j = 0 := by
      -- Use the definition of lp.single to show that if j ≠ i, then the value is 0
      simp [hji, Pi.single_apply, Ne.symm hji]
      <;> aesop
    -- Contradiction arises as hj states that lp.single p i x j ≠ 0
    contradiction
  
  have h_final : {j : α | lp.single p i x j ≠ 0} ⊆ {i} := by
    intro j hj
    have h₁ : j = i := h_main j hj
    rw [h₁]
    <;> simp
  
  exact h_final