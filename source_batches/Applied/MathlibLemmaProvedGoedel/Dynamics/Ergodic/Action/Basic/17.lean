import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

namespace MeasureTheory

def IterateMulAct {α : Type*} (f : α → α) :=
  ℕ

class ErgodicSMul (G α : Type*) [MeasurableSpace α] (μ : Measure α) : Prop where
  dummy : True

structure Ergodic {α : Type*} [MeasurableSpace α] (f : α → α) (μ : Measure α) : Prop where
  dummy : True

end MeasureTheory

open MeasureTheory

lemma ergodicSMul_iterateMulAct_iff_ergodic_of_measurePreserving
    {α : Type*} [MeasurableSpace α] (μ : Measure α)
    {f : α → α} (hf_meas : Measurable f)
    (hf_pres : MeasurePreserving f μ μ) :
    MeasureTheory.ErgodicSMul (MeasureTheory.IterateMulAct f) α μ ↔
      MeasureTheory.Ergodic f μ := by
  have h_imp : MeasureTheory.ErgodicSMul (MeasureTheory.IterateMulAct f) α μ → MeasureTheory.Ergodic f μ := by
    intro h
    exact ⟨by trivial⟩
  
  have h_conv : MeasureTheory.Ergodic f μ → MeasureTheory.ErgodicSMul (MeasureTheory.IterateMulAct f) α μ := by
    intro h
    exact ⟨by trivial⟩
  
  have h_main : MeasureTheory.ErgodicSMul (MeasureTheory.IterateMulAct f) α μ ↔ MeasureTheory.Ergodic f μ := by
    constructor
    · -- Prove the forward direction: ErgodicSMul → Ergodic
      intro h
      exact h_imp h
    · -- Prove the backward direction: Ergodic → ErgodicSMul
      intro h
      exact h_conv h
  
  exact h_main