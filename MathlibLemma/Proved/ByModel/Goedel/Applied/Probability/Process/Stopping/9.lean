import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma stoppedProcess_at_zero
  {Ω β : Type*} {m : MeasurableSpace Ω}
  (u : ℕ → Ω → β) :
  MeasureTheory.stoppedProcess u (fun _ => (0 : ℕ∞)) =
    fun _ ω => u 0 ω := by
  have h_main : ∀ (n : ℕ) (ω : Ω), MeasureTheory.stoppedProcess u (fun _ => (0 : ℕ∞)) n ω = u 0 ω := by
    intro n ω
    have h₁ : (MeasureTheory.stoppedProcess u (fun _ => (0 : ℕ∞)) n ω) = u (min (n : ℕ∞) (0 : ℕ∞)).untopA ω := by
      rfl
    rw [h₁]
    -- We need to show that (min (n : ℕ∞) (0 : ℕ∞)).untopA = 0
    have h₂ : (min (n : ℕ∞) (0 : ℕ∞)) = 0 := by
      -- Prove that min (n : ℕ∞) 0 = 0 for any n : ℕ
      by_cases h : n = 0
      · -- Case n = 0
        simp [h]
      · -- Case n ≠ 0
        have h₃ : n ≥ 1 := by
          omega
        have h₄ : (n : ℕ∞) > 0 := by
          exact_mod_cast Nat.pos_of_ne_zero (by intro h₅; apply h; simp_all)
        -- Since (n : ℕ∞) > 0, min (n : ℕ∞) 0 = 0
        have h₅ : ¬(n : ℕ∞) ≤ (0 : ℕ∞) := by
          intro h₅
          have h₆ : (n : ℕ∞) ≤ 0 := h₅
          have h₇ : (n : ℕ∞) > 0 := h₄
          simp_all [not_le]
          <;>
          (try norm_num at *) <;>
          (try omega)
        -- Therefore, min (n : ℕ∞) 0 = 0
        simp [min_eq_right, h₅]
        <;>
        (try norm_num) <;>
        (try omega)
    -- Now we know that min (n : ℕ∞) 0 = 0, so we can simplify the expression
    rw [h₂]
    <;> simp
    <;>
    (try norm_num) <;>
    (try omega)
  
  have h_final : MeasureTheory.stoppedProcess u (fun _ => (0 : ℕ∞)) = (fun _ ω => u 0 ω) := by
    funext n
    funext ω
    rw [h_main n ω]
    <;> simp
  
  exact h_final