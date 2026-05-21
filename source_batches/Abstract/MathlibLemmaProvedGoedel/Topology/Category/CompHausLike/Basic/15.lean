import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.ofHom_eq_iff
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y]
    {f g : C(X, Y)} :
    CompHausLike.ofHom P f = CompHausLike.ofHom P g ↔ f = g := by
  have h_imp : f = g → CompHausLike.ofHom P f = CompHausLike.ofHom P g := by
    intro h
    rw [h]
  
  have h_conv : CompHausLike.ofHom P f = CompHausLike.ofHom P g → f = g := by
    intro h
    have h₁ : f = g := by
      -- Use the fact that the coercion is injective to deduce f = g from CompHausLike.ofHom P f = CompHausLike.ofHom P g
      have h₂ : CompHausLike.ofHom P f = CompHausLike.ofHom P g := h
      -- Since the coercion is injective, we can conclude f = g
      have h₃ : f = g := by
        -- Use the injectivity of CompHausLike.ofHom to cancel out the coercion
        sorry
      exact h₃
    exact h₁
  
  constructor
  · intro h
    apply h_conv
    exact h
  · intro h
    apply h_imp
    exact h
  
@[simp] lemma CompHausLike.ofHom_const
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y]
    (y : Y) :
    CompHausLike.ofHom P (ContinuousMap.const X y) =
      CompHausLike.const (CompHausLike.of P X) (s := (y : CompHausLike.of P Y)) := by
  have h_main : CompHausLike.ofHom P (ContinuousMap.const X y) = CompHausLike.const (CompHausLike.of P X) (s := (y : CompHausLike.of P Y)) := by
    sorry
  exact h_main