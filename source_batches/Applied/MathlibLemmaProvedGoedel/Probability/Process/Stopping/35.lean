import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma stoppedProcess_add
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  [AddGroup β]
  (u v : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ
    =
  fun i ω => MeasureTheory.stoppedProcess u τ i ω
    + MeasureTheory.stoppedProcess v τ i ω := by
  have h_main : ∀ (i : ι) (ω : Ω), (MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ) i ω = (fun i ω => MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) i ω := by
    intro i ω
    by_cases h : (i : WithTop ι) ≤ τ ω
    · -- Case 1: (i : WithTop ι) ≤ τ ω
      have h₁ : (MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ) i ω = u i ω + v i ω := by
        have h₂ : (min (i : WithTop ι) (τ ω) : WithTop ι) = (i : WithTop ι) := by
          rw [min_eq_left h]
        have h₃ : (MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ) i ω = (fun i ω => u i ω + v i ω) (min (i : WithTop ι) (τ ω)).untopA ω := rfl
        rw [h₃]
        have h₄ : (min (i : WithTop ι) (τ ω) : WithTop ι) = (i : WithTop ι) := by
          rw [min_eq_left h]
        have h₅ : (min (i : WithTop ι) (τ ω)).untopA = i := by
          rw [h₄]
          <;> simp [WithTop.untopA]
          <;> aesop
        rw [h₅]
        <;> simp
      have h₂ : (fun i ω => MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) i ω = (MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) := rfl
      have h₃ : MeasureTheory.stoppedProcess u τ i ω = u i ω := by
        have h₄ : (min (i : WithTop ι) (τ ω) : WithTop ι) = (i : WithTop ι) := by
          rw [min_eq_left h]
        have h₅ : MeasureTheory.stoppedProcess u τ i ω = (fun i ω => u i ω) (min (i : WithTop ι) (τ ω)).untopA ω := rfl
        rw [h₅]
        have h₆ : (min (i : WithTop ι) (τ ω)).untopA = i := by
          rw [h₄]
          <;> simp [WithTop.untopA]
          <;> aesop
        rw [h₆]
        <;> simp
      have h₄ : MeasureTheory.stoppedProcess v τ i ω = v i ω := by
        have h₅ : (min (i : WithTop ι) (τ ω) : WithTop ι) = (i : WithTop ι) := by
          rw [min_eq_left h]
        have h₆ : MeasureTheory.stoppedProcess v τ i ω = (fun i ω => v i ω) (min (i : WithTop ι) (τ ω)).untopA ω := rfl
        rw [h₆]
        have h₇ : (min (i : WithTop ι) (τ ω)).untopA = i := by
          rw [h₅]
          <;> simp [WithTop.untopA]
          <;> aesop
        rw [h₇]
        <;> simp
      calc
        (MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ) i ω = u i ω + v i ω := h₁
        _ = (MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) := by
          rw [h₃, h₄]
          <;> simp [add_assoc]
        _ = (fun i ω => MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) i ω := by simp [h₂]
    · -- Case 2: ¬(i : WithTop ι) ≤ τ ω
      have h₁ : (min (i : WithTop ι) (τ ω) : WithTop ι) = τ ω := by
        have h₂ : ¬(i : WithTop ι) ≤ τ ω := h
        have h₃ : ¬(i : WithTop ι) ≤ τ ω := h₂
        have h₄ : τ ω ≤ (i : WithTop ι) := by
          -- Since the order on WithTop ι is total, we can use the fact that if a ≤ b is false, then b ≤ a must be true.
          have h₅ : (i : WithTop ι) ≤ τ ω ∨ τ ω ≤ (i : WithTop ι) := by
            apply le_total
          cases h₅ with
          | inl h₅ =>
            exfalso
            exact h₂ h₅
          | inr h₅ =>
            exact h₅
        rw [min_eq_right h₄]
      have h₂ : (MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ) i ω = (u (τ ω).untopA ω + v (τ ω).untopA ω) := by
        have h₃ : (MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ) i ω = (fun i ω => u i ω + v i ω) (min (i : WithTop ι) (τ ω)).untopA ω := rfl
        rw [h₃]
        have h₄ : (min (i : WithTop ι) (τ ω) : WithTop ι) = τ ω := h₁
        have h₅ : (min (i : WithTop ι) (τ ω)).untopA = (τ ω).untopA := by
          rw [h₄]
        rw [h₅]
        <;> simp
      have h₃ : (fun i ω => MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) i ω = (MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) := rfl
      have h₄ : MeasureTheory.stoppedProcess u τ i ω = u (τ ω).untopA ω := by
        have h₅ : MeasureTheory.stoppedProcess u τ i ω = (fun i ω => u i ω) (min (i : WithTop ι) (τ ω)).untopA ω := rfl
        rw [h₅]
        have h₆ : (min (i : WithTop ι) (τ ω) : WithTop ι) = τ ω := h₁
        have h₇ : (min (i : WithTop ι) (τ ω)).untopA = (τ ω).untopA := by
          rw [h₆]
        rw [h₇]
        <;> simp
      have h₅ : MeasureTheory.stoppedProcess v τ i ω = v (τ ω).untopA ω := by
        have h₆ : MeasureTheory.stoppedProcess v τ i ω = (fun i ω => v i ω) (min (i : WithTop ι) (τ ω)).untopA ω := rfl
        rw [h₆]
        have h₇ : (min (i : WithTop ι) (τ ω) : WithTop ι) = τ ω := h₁
        have h₈ : (min (i : WithTop ι) (τ ω)).untopA = (τ ω).untopA := by
          rw [h₇]
        rw [h₈]
        <;> simp
      calc
        (MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ) i ω = (u (τ ω).untopA ω + v (τ ω).untopA ω) := h₂
        _ = (MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) := by
          rw [h₄, h₅]
          <;> simp [add_assoc]
        _ = (fun i ω => MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω) i ω := by simp [h₃]
  
  have h_final : MeasureTheory.stoppedProcess (fun i ω => u i ω + v i ω) τ = fun i ω => MeasureTheory.stoppedProcess u τ i ω + MeasureTheory.stoppedProcess v τ i ω := by
    funext i ω
    apply h_main
  
  exact h_final