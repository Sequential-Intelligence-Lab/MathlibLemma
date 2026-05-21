import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma stoppedProcess_eq_original_before
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β) (τ : Ω → WithTop ι) (i : ι)
  (h : ∀ ω, (i : WithTop ι) ≤ τ ω) :
  (fun ω => MeasureTheory.stoppedProcess u τ i ω) =
    fun ω => u i ω := by
  have h_main : ∀ (ω : Ω), MeasureTheory.stoppedProcess u τ i ω = u i ω := by
    intro ω
    have h₁ : (i : WithTop ι) ≤ τ ω := h ω
    have h₂ : (i : WithTop ι) ≤ τ ω := h ω
    simp [MeasureTheory.stoppedProcess, h₁, h₂, le_refl]
    <;>
    (try simp_all [WithTop.coe_le_coe, WithTop.coe_le_coe])
    <;>
    (try simp_all [WithTop.min_eq_left, WithTop.min_eq_right])
    <;>
    (try aesop)
    <;>
    (try simp_all [WithTop.coe_le_coe])
    <;>
    (try simp_all [WithTop.min_eq_left, WithTop.min_eq_right])
    <;>
    (try aesop)
    <;>
    (try simp_all [WithTop.coe_le_coe])
    <;>
    (try simp_all [WithTop.min_eq_left, WithTop.min_eq_right])
    <;>
    (try aesop)
  
  have h_final : (fun ω => MeasureTheory.stoppedProcess u τ i ω) = fun ω => u i ω := by
    funext ω
    rw [h_main ω]
    <;>
    simp_all
  
  apply h_final